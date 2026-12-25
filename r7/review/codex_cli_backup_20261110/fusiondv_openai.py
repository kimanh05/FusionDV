import copy
import json
import math
import os
import time


def rates():
    names = ("INPUT", "CACHED_INPUT", "OUTPUT")
    values = tuple(float(os.environ["FUSIONDV_OPENAI_" + name + "_USD_PER_MTOK"]) for name in names)
    if any(not math.isfinite(value) or value < 0 for value in values):
        raise ValueError("OpenAI token prices must be finite and nonnegative")
    return values


def preflight(model):
    if not model or os.getenv("FUSIONDV_ALLOW_OPENAI") != "1":
        raise ValueError("Select a GPT model and explicitly enable OpenAI with FUSIONDV_ALLOW_OPENAI=1")
    rates()
    import openai
    return openai


def strict_schema(schema):
    schema = copy.deepcopy(schema)
    knobs = schema["properties"]["knobs"]
    knobs["required"] = list(knobs["properties"])
    for name, spec in knobs["properties"].items():
        knobs["properties"][name] = {"anyOf": [spec, {"type": "null"}]}
    return schema


def choose(model, effort, system, user, schema, out, stem, timeout, metrics):
    sdk = preflight(model)
    input_rate, cached_rate, output_rate = rates()
    deadline = time.monotonic() + timeout
    metrics.update(provider="openai", model=model)
    with sdk.OpenAI(max_retries=0, base_url="https://api.openai.com/v1") as client:
        for attempt in range(3):
            metrics["request_attempts"] = attempt + 1
            try:
                response = client.with_options(timeout=max(0.001, deadline - time.monotonic())).responses.create(
                    model=model, instructions=system + " Use null for omitted knobs.", input=user,
                    reasoning={"effort": effort}, max_output_tokens=4096, store=False,
                    text={"format": {"type": "json_schema", "name": "fusiondv_decision",
                                     "strict": True, "schema": strict_schema(schema)}},
                )
                break
            except sdk.APIStatusError as exc:
                status = exc.status_code
                delay = 2 ** attempt
                if (status not in (408, 409, 429) and status < 500) or attempt == 2 or time.monotonic() + delay >= deadline:
                    raise RuntimeError(f"OpenAI request failed (HTTP {status})") from None
                time.sleep(delay)
            except sdk.APIConnectionError:
                raise RuntimeError("OpenAI connection failed or timed out") from None

    metrics.update(model=response.model, response_id=response.id, response_status=response.status)
    usage = response.usage
    if usage is not None:
        cached = getattr(usage.input_tokens_details, "cached_tokens", 0) or 0
        metrics.update(input_tokens=usage.input_tokens, cached_input_tokens=cached,
                       output_tokens=usage.output_tokens,
                       cost_usd_list_price=((usage.input_tokens - cached) * input_rate +
                                            cached * cached_rate + usage.output_tokens * output_rate) / 1e6)
    if response.status != "completed" or not response.output_text:
        raise ValueError("OpenAI did not return a completed planner decision")
    raw = json.loads(response.output_text)
    raw["knobs"] = {key: value for key, value in raw["knobs"].items() if value is not None}
    (out / (stem + ".json")).write_text(json.dumps(raw, indent=2) + "\n")
    return raw
