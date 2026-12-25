"""Coverage planning interface and provider adapters for the WT campaign."""
import json
import os
import subprocess
import time
from dataclasses import dataclass
from typing import Protocol
from urllib.request import Request, HTTPRedirectHandler, build_opener

FIRST_CHECK = "Generate one new ELF testcase."
API_VERSION = "2026-10-21"
AGENT_VERSION = "2"
OLLAMA_DEFAULT = "http://127.0.0.1:11434/api/chat"
SYSTEM = ("You are the FusionDV coverage planner. Select one candidate id using the supplied "
          "evidence and recent measured outcomes. Return action_id, a short reason, and "
          f"first_check exactly '{FIRST_CHECK}'. Do not predict verified coverage.")


class Agent(Protocol):
    def choose(self, context, out, stem, timeout, metrics): ...


class AgentUnavailable(ValueError):
    pass


class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
        return None


def post(endpoint, headers, payload, timeout):
    data = json.dumps(payload, ensure_ascii=False).encode()
    request = Request(endpoint, data=data, headers={"Content-Type": "application/json", **headers})
    with build_opener(NoRedirect()).open(request, timeout=timeout) as response:
        raw = response.read(65537)
    if len(raw) > 65536:
        raise ValueError("Provider response too large")
    return json.loads(raw)


def parse_choice(raw):
    def unique_fields(pairs):
        result = {}
        for key, value in pairs:
            if key in result:
                raise ValueError("Duplicate key in agent decision")
            result[key] = value
        return result

    return json.loads(raw, object_pairs_hook=unique_fields)


def schema(context):
    return dict(type="object", additionalProperties=False,
                required=["action_id", "reason", "first_check"],
                properties=dict(action_id=dict(type="string", enum=[c["id"] for c in context["candidates"]]),
                                reason=dict(type="string"),
                                first_check=dict(type="string", enum=[FIRST_CHECK])))


@dataclass(frozen=True)
class ProviderAgent:
    provider: str
    model: str
    endpoint: str = OLLAMA_DEFAULT

    def choose(self, context, out, stem, timeout, metrics):
        metrics.update(provider=self.provider, requested_model=self.model, adapter_version=AGENT_VERSION)
        user = json.dumps(context, ensure_ascii=False, separators=(",", ":"))
        if len(user.encode()) > 9000:
            raise ValueError("Agent context exceeds 9000 bytes")
        if self.provider == "deterministic":
            return dict(action_id=context["candidates"][0]["id"],
                        reason="Selected the highest-ranked available coverage candidate.",
                        first_check=FIRST_CHECK)
        messages = [dict(role="user", content=user)]
        if self.provider == "claude":
            key = os.environ.get("ANTHROPIC_API_KEY")
            if not key:
                raise ValueError("ANTHROPIC_API_KEY is required for Claude API")
            metrics["api_version"] = API_VERSION
            payload = dict(model=self.model, max_tokens=512, messages=messages, system=SYSTEM,
                           output_config=dict(format=dict(type="json_schema", schema=schema(context))))
            result = post("https://api.anthropic.com/v1/messages",
                          {"x-api-key": key, "anthropic-version": API_VERSION}, payload, timeout)
            metrics.update(returned_model=result.get("model"), usage=result.get("usage"),
                           request_id=result.get("id"), stop_reason=result.get("stop_reason"))
            if result.get("stop_reason") != "end_turn":
                raise ValueError("Claude response was incomplete or refused")
            blocks = [item["text"] for item in result["content"] if item["type"] == "text"]
            if len(blocks) != 1:
                raise ValueError("Expected one Claude text block")
            return parse_choice(blocks[0])
        if self.provider == "windows-ollama":
            from cva6_qwen_compact_v116 import live_choose
            choice = live_choose(context, out, stem + "_bridge", timeout, model=self.model,
                                 provider="windows-ollama")
            bridge = json.loads((out / f"{stem}_bridge_metrics.json").read_text())
            metrics.update(returned_model=bridge.get("model"),
                           usage=dict(input_tokens=bridge.get("prompt_eval_count"),
                                      output_tokens=bridge.get("eval_count")))
            return choice
        payload = dict(model=self.model, stream=False, think=False, format=schema(context),
                       messages=[dict(role="system", content=SYSTEM), *messages],
                       options=dict(num_ctx=4096, num_predict=256, temperature=0))
        result = post(self.endpoint, {}, payload, timeout)
        metrics.update(returned_model=result.get("model"), stop_reason=result.get("done_reason"),
                       usage=dict(input_tokens=result.get("prompt_eval_count"),
                                  output_tokens=result.get("eval_count")))
        if (result.get("model") != self.model or result.get("done") is not True
                or result.get("done_reason") != "stop"):
            raise ValueError("Unexpected model or incomplete Ollama response")
        return parse_choice(result["message"]["content"])


def select(agent: Agent, context, out, timeout, retries, fallback, validate, save):
    for attempt in range(retries + 1):
        stem = f"decision_{attempt}"
        started = time.monotonic()
        metrics = {}
        try:
            raw = agent.choose(context, out, stem, timeout, metrics)
            decision = validate(raw)
            save(out / f"{stem}.json", decision)
            metrics["status"] = "ACCEPTED"
            return decision, metrics.get("provider", "custom")
        except (OSError, ValueError, RuntimeError, KeyError, TypeError, subprocess.SubprocessError) as exc:
            metrics.update(status="REJECTED", error_type=type(exc).__name__)
            if isinstance(exc, ValueError):
                metrics["reason"] = str(exc)[:200]
        finally:
            metrics["seconds"] = round(time.monotonic() - started, 3)
            save(out / f"{stem}_metrics.json", metrics)
    if fallback != "ranked":
        raise AgentUnavailable("Agent exhausted its bounded attempts")
    raw = dict(action_id=context["candidates"][0]["id"],
               reason="Used the highest-ranked available candidate after agent attempts failed.",
               first_check=FIRST_CHECK)
    decision = validate(raw)
    save(out / "decision_fallback.json", decision)
    return decision, "ranked-fallback"
