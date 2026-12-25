"""Coverage planning interface and provider adapters for the WT campaign."""
import json
import os
import shutil
import subprocess
import time
from dataclasses import dataclass
from typing import Protocol
from urllib.request import Request, HTTPRedirectHandler, build_opener

FIRST_CHECK = "Generate one new ELF testcase."
AGENT_VERSION = "3"
CLAUDE_MODEL = "claude-opus-5-5"
CLAUDE_EFFORT = "high"
CLAUDE_MAX_TOKENS = 16000  # Thinking counts against this limit, so a low cap truncates the answer.
CLAUDE_FALLBACK_BETA = "server-side-fallback-2026-07-01"
CLAUDE_PROVIDERS = ("claude", "claude-code")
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


def default_provider():
    """Prefer an explicit choice, then API credentials, then the local Claude Code login."""
    explicit = os.environ.get("FUSIONDV_PROVIDER")
    if explicit:
        return explicit
    return "claude" if os.environ.get("ANTHROPIC_API_KEY") or os.environ.get("ANTHROPIC_AUTH_TOKEN") else "claude-code"


def claude_client():
    try:
        import anthropic
    except ImportError as exc:
        raise RuntimeError("--provider claude needs the Anthropic SDK; "
                           "install requirements-claude.txt or use --provider claude-code") from exc
    return anthropic.Anthropic()


def claude_api_choose(model, effort, system, messages, format_schema, out, stem, timeout, metrics):
    request = dict(model=model, max_tokens=CLAUDE_MAX_TOKENS, system=system, messages=messages,
                   thinking=dict(type="adaptive", display="summarized"),
                   output_config=dict(effort=effort, format=dict(type="json_schema", schema=format_schema)))
    if not model.startswith("claude-haiku"):  # Haiku has no server-side fallback.
        request.update(betas=[CLAUDE_FALLBACK_BETA], fallbacks="default")
    (out / f"{stem}_request.json").write_text(json.dumps(request), encoding="utf-8")
    client = claude_client()
    try:
        # select() owns retries, so --llm-timeout bounds each attempt.
        result = client.with_options(timeout=timeout, max_retries=0).beta.messages.create(**request)
    except Exception as exc:
        if type(exc).__module__.split(".")[0] != "anthropic":
            raise
        raise RuntimeError(f"Claude API {type(exc).__name__} status={getattr(exc, 'status_code', None)}") from exc
    (out / f"{stem}_response.json").write_text(json.dumps(result.to_dict()), encoding="utf-8")
    fallbacks = [block for block in result.content if block.type == "fallback"]
    metrics.update(returned_model=result.model, request_id=result.id, stop_reason=result.stop_reason,
                   usage=result.to_dict().get("usage"), fallback_used=bool(fallbacks))
    if result.stop_reason == "refusal":
        details = getattr(result, "stop_details", None)
        raise RuntimeError(f"Claude refused the request: {getattr(details, 'category', None)}")
    if result.stop_reason != "end_turn":
        raise ValueError(f"Claude response was incomplete: {result.stop_reason}")
    blocks = [block.text for block in result.content if block.type == "text"]
    if len(blocks) != 1:
        raise ValueError("Expected one Claude text block")
    return parse_choice(blocks[0])


def claude_code_choose(model, effort, system, user, format_schema, out, stem, timeout, metrics):
    """Run one schema-bound request through the logged-in Claude Code CLI, with no tools."""
    binary = shutil.which("claude")
    if not binary:
        raise RuntimeError("claude CLI not found; install Claude Code or use --provider claude")
    command = [binary, "-p", "--model", model, "--effort", effort, "--output-format", "json",
               "--tools", "", "--no-session-persistence", "--setting-sources=", "--strict-mcp-config",
               "--system-prompt", system, "--json-schema", json.dumps(format_schema)]
    (out / f"{stem}_request.json").write_text(json.dumps(dict(argv=command[1:], user=user)), encoding="utf-8")
    run = subprocess.run(command, input=user, text=True, capture_output=True, timeout=timeout, cwd=out, check=False)
    (out / f"{stem}_response.json").write_text(run.stdout, encoding="utf-8")
    try:
        result = json.loads(run.stdout)
    except ValueError as exc:
        raise RuntimeError(f"claude CLI exit {run.returncode}: {run.stderr[:200]}") from exc
    used = result.get("modelUsage") or {}
    metrics.update(returned_model=next(iter(used), None), request_id=result.get("session_id"),
                   stop_reason=result.get("stop_reason"), usage=result.get("usage"),
                   cost_usd_list_price=result.get("total_cost_usd"))
    if run.returncode or result.get("is_error"):
        raise RuntimeError(f"claude CLI failed: {str(result.get('result'))[:200]}")
    choice = result.get("structured_output")
    if not isinstance(choice, dict):
        raise ValueError("claude CLI returned no structured output")
    return choice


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


def with_pinned_controls(choice, evidence_mode):
    if evidence_mode and isinstance(choice, dict):
        # The live schema exposes proposal text, while executable controls are
        # supplied by the registered binding and checked by the validator.
        return {"constraints": [], "stimulus_plan": None, **choice}
    return choice


@dataclass(frozen=True)
class ProviderAgent:
    provider: str
    model: str
    endpoint: str = OLLAMA_DEFAULT
    effort: str = CLAUDE_EFFORT

    def choose(self, context, out, stem, timeout, metrics):
        metrics.update(provider=self.provider, requested_model=self.model, adapter_version=AGENT_VERSION)
        evidence_mode = "targets" in context
        if evidence_mode:
            import cva6_wt_planner as planner
            system, format_schema = planner.SYSTEM, planner.schema(context)
        else:
            system, format_schema = SYSTEM, schema(context)
        if self.provider == "deterministic" and evidence_mode:
            return planner.deterministic(context)
        if evidence_mode:
            context = planner.model_packet(context)
        user = json.dumps(context, ensure_ascii=False, separators=(",", ":"))
        metrics["context_bytes"] = len(user.encode())
        if metrics["context_bytes"] > (16500 if evidence_mode else 9000):
            raise ValueError("Agent context exceeds byte budget")
        if self.provider == "deterministic":
            return dict(action_id=context["candidates"][0]["id"],
                        reason="Selected the highest-ranked available coverage candidate.",
                        first_check=FIRST_CHECK)
        messages = [dict(role="user", content=user)]
        if self.provider == "claude":
            metrics["effort"] = self.effort
            choice = claude_api_choose(self.model, self.effort, system, messages, format_schema,
                                       out, stem, timeout, metrics)
            return with_pinned_controls(choice, evidence_mode)
        if self.provider == "claude-code":
            metrics["effort"] = self.effort
            choice = claude_code_choose(self.model, self.effort, system, user, format_schema,
                                        out, stem, timeout, metrics)
            return with_pinned_controls(choice, evidence_mode)
        if self.provider == "windows-ollama":
            from cva6_qwen_compact_v116 import live_choose
            choice = live_choose(context, out, stem + "_bridge", timeout, model=self.model,
                                 provider="windows-ollama",
                                 **(dict(num_ctx=4096, num_predict=480, custom_prompt=(system, format_schema))
                                    if evidence_mode else {}))
            bridge = json.loads((out / f"{stem}_bridge_metrics.json").read_text())
            metrics.update(returned_model=bridge.get("model"),
                           usage=dict(input_tokens=bridge.get("prompt_eval_count"),
                                      output_tokens=bridge.get("eval_count")))
            return with_pinned_controls(choice, evidence_mode)
        payload = dict(model=self.model, stream=False, think=False, format=format_schema,
                       messages=[dict(role="system", content=system), *messages],
                       options=dict(num_ctx=4096, num_predict=480 if evidence_mode else 256, temperature=0))
        if evidence_mode:
            payload["options"]["num_thread"] = 4
        if evidence_mode:
            (out / f"{stem}_request.json").write_text(json.dumps(payload), encoding="utf-8")
        result = post(self.endpoint, {}, payload, timeout)
        metrics.update(returned_model=result.get("model"), stop_reason=result.get("done_reason"),
                       ollama_duration_ns={field: result.get(field) for field in
                                           ("total_duration", "load_duration", "prompt_eval_duration", "eval_duration")},
                       usage=dict(input_tokens=result.get("prompt_eval_count"),
                                  output_tokens=result.get("eval_count")))
        if (result.get("model") != self.model or result.get("done") is not True
                or result.get("done_reason") != "stop"):
            raise ValueError("Unexpected model or incomplete Ollama response")
        return with_pinned_controls(parse_choice(result["message"]["content"]), evidence_mode)


def served_by(metrics):
    """Name who produced an accepted decision, including a server-side model fallback."""
    provider = metrics.get("provider", "custom")
    return f"{provider}:fallback:{metrics.get('returned_model')}" if metrics.get("fallback_used") else provider


def select(agent: Agent, context, out, timeout, retries, fallback, validate, save):
    rejection = None
    for attempt in range(retries + 1):
        stem = f"decision_{attempt}"
        started = time.monotonic()
        metrics = {}
        raw = None
        try:
            current = {**context, "validator_feedback": rejection} if rejection else context
            raw = agent.choose(current, out, stem, timeout, metrics)
            if "targets" in context:
                save(out / f"{stem}_unvalidated.json", raw)
            decision = validate(raw)
            save(out / f"{stem}.json", decision)
            metrics["status"] = "ACCEPTED"
            return decision, served_by(metrics)
        except (OSError, ValueError, RuntimeError, KeyError, TypeError, AttributeError,
                subprocess.SubprocessError) as exc:
            metrics.update(status="REJECTED", error_type=type(exc).__name__, reason=str(exc)[:200])
            if isinstance(exc, ValueError) and "targets" in context and raw is not None:
                rejection = metrics["reason"]
        finally:
            metrics["seconds"] = round(time.monotonic() - started, 3)
            save(out / f"{stem}_metrics.json", metrics)
    if fallback != "ranked":
        raise AgentUnavailable("Agent exhausted its bounded attempts")
    if "targets" in context:
        import cva6_wt_planner as planner
        decision = validate(planner.deterministic(context))
        save(out / "decision_fallback.json", decision)
        return decision, "ranked-fallback"
    raw = dict(action_id=context["candidates"][0]["id"],
               reason="Used the highest-ranked available candidate after agent attempts failed.",
               first_check=FIRST_CHECK)
    decision = validate(raw)
    save(out / "decision_fallback.json", decision)
    return decision, "ranked-fallback"
