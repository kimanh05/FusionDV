#!/usr/bin/env python3
"""FusionDV v0.7: agent-controlled ISS experiment using real DRVFuzz + SDModel.

Runs on Windows (Python 3.11+, requests installed, Ollama reachable at localhost).
The DRVFuzz adapter and trace checker execute inside Ubuntu WSL2.

This experiment reads REAL RISCV-DV -> GCC -> Spike ISS feedback from v0.5,
then asks a Qwen tool-calling agent (or a deterministic baseline policy) to
choose backend settings for further independently executed ISS testcases.

DEFAULT backend: the original DRVFuzz SDModel through its existing adapter.
Optional legacy Python directed worker is retained ONLY as an explicitly
labelled experimental baseline, not as DRVFuzz or an upstream test generator.

NO DUT RTL simulation, NO DUT functional coverage, NO formal BMC.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import secrets
import subprocess
import sys
import time
from typing import Any

import requests

ROOT = Path(__file__).resolve().parents[2]
BASELINE_HISTORY = ROOT / "run_history_pipeline_v05.jsonl"
HISTORY = ROOT / "run_history_fusiondv_v07.jsonl"
RUNS_DIR = ROOT / "runs_v07"
OLLAMA = "http://localhost:11434/api/chat"
MODEL = "qwen3:4b-instruct"

GOAL_TEXT = {
    "DIV_OVERFLOW": "Observe RV64 signed DIV with rs1=INT_MIN, rs2=-1, quotient INT_MIN, independently checked in Spike trace.",
    "DIV_BY_ZERO_NONZERO": "Observe signed DIV with nonzero dividend and divisor zero, quotient -1, independently checked.",
    "REM_OVERFLOW": "Observe RV64 signed REM with rs1=INT_MIN, rs2=-1, remainder zero, independently checked.",
    "REM_BY_ZERO_NEGATIVE": "Observe signed REM with negative dividend and divisor zero, remainder equals dividend, independently checked.",
}
GOALS = tuple(GOAL_TEXT)
PROBABILITIES = (0.0, 0.25, 0.5, 0.75, 1.0)
LHS_VALUES = ("int_min", "negative_12345", "positive_1234")
RHS_VALUES = ("minus_one", "zero", "three")
OPCODES = ("div", "rem")

SYSTEM = """You are a bounded tool-selection agent for a PUBLIC RISC-V ISS experiment.
A real RISCV-DV-generated baseline has been run on Spike. One ISS goal is MISS.
Select EXACTLY ONE offered tool call with valid arguments. Read the previous
attempt's real feedback and adapt your selection if useful.

DRVFuzz tool: calls the ORIGINAL DRVFuzz SDModel generation, GCC/binutils
compatibility adapter, and Spike trace checker. 'goal_id' is ONLY tracking
metadata; choosing it DOES NOT constrain the instructions or force a HIT.
'sdmodel_probability' is NOT an estimated chance of HIT. No seed matching is
available for DRVFuzz in this prototype. Be careful about stochastic results.

Legacy directed tool (when offered): an INDEPENDENT Python directed generator,
NOT DRVFuzz/SimFuzz/BMCFuzz and NOT a modification of RISCV-DV constraints.
Never claim DUT functional coverage or formal verification. Return a tool call,
not invented test results. Do not choose tools that were not offered.
"""


class FusionError(RuntimeError):
    pass


def utc_now() -> str:
    return datetime.now(timezone.utc).isoformat()


def append_history(item: dict[str, Any], path: Path | None = None) -> None:
    path = path or HISTORY
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("a", encoding="utf-8") as stream:
        stream.write(json.dumps(item, ensure_ascii=False) + "\n")


def latest_baseline(history_path: Path) -> dict[str, Any]:
    if not history_path.is_file():
        raise FusionError(f"Missing v0.5 history: {history_path}")
    latest: dict[str, Any] | None = None
    for i, line in enumerate(history_path.read_text(encoding="utf-8").splitlines(), 1):
        if not line.strip():
            continue
        try:
            row = json.loads(line)
        except json.JSONDecodeError as exc:
            raise FusionError(f"Invalid JSON at {history_path}:{i}") from exc
        result = row.get("result", {})
        if result.get("status") == "ISS_TRACE_ANALYZED" and isinstance(result.get("summary"), dict):
            latest = result
    if latest is None:
        raise FusionError("No successful ISS_TRACE_ANALYZED result in v0.5 history")
    goals = latest["summary"].get("goals", {})
    if not isinstance(goals, dict) or not set(GOALS).issubset(goals):
        raise FusionError("Latest v0.5 result lacks the four expected ISS goal entries")
    for goal in GOALS:
        if goals[goal].get("iss_condition") not in ("HIT", "MISS"):
            raise FusionError(f"Unexpected baseline status for {goal}: {goals[goal]}")
    return latest


def offered_tools(backend: str) -> list[dict[str, Any]]:
    drv = {"type": "function", "function": {
        "name": "run_drvfuzz_sdmodel",
        "description": "Run original DRVFuzz RV64 SDModel generator, then GNU as/ld, Spike, ISS trace checker. Goal is metadata, NOT a targeted constraint.",
        "parameters": {"type": "object", "properties": {
            "goal_id": {"type": "string", "enum": list(GOALS)},
            "sdmodel": {"type": "boolean"},
            "sdmodel_probability": {"type": "number", "enum": list(PROBABILITIES)},
        }, "required": ["goal_id", "sdmodel", "sdmodel_probability"]},
    }}
    directed = {"type": "function", "function": {
        "name": "run_legacy_directed_iss",
        "description": "Run the older separately hand-coded Python directed DIV/REM ISS generator. NOT DRVFuzz and not DUT verification.",
        "parameters": {"type": "object", "properties": {
            "goal_id": {"type": "string", "enum": list(GOALS)},
            "opcode": {"type": "string", "enum": list(OPCODES)},
            "lhs": {"type": "string", "enum": list(LHS_VALUES)},
            "rhs": {"type": "string", "enum": list(RHS_VALUES)},
        }, "required": ["goal_id", "opcode", "lhs", "rhs"]},
    }}
    if backend == "drvfuzz":
        return [drv]
    if backend == "directed":
        return [directed]
    if backend == "auto":
        return [drv, directed]
    raise FusionError(f"Unknown backend policy: {backend}")


def validate_plan(goal_id: str, tool_name: str, args: Any, backend: str) -> dict[str, Any]:
    available = {t["function"]["name"] for t in offered_tools(backend)}
    if tool_name not in available:
        raise FusionError(f"Tool '{tool_name}' not allowed for backend={backend}")
    if not isinstance(args, dict) or args.get("goal_id") != goal_id:
        raise FusionError(f"Agent's goal_id must exactly match {goal_id}")
    if tool_name == "run_drvfuzz_sdmodel":
        if type(args.get("sdmodel")) is not bool:
            raise FusionError("sdmodel must be boolean")
        prob = args.get("sdmodel_probability")
        if type(prob) not in (float, int) or float(prob) not in PROBABILITIES:
            raise FusionError(f"sdmodel_probability must be one of {PROBABILITIES}")
        if not args["sdmodel"] and float(prob) != 0.0:
            raise FusionError("With sdmodel=false, set sdmodel_probability=0")
        return {"tool": tool_name, "goal_id": goal_id, "sdmodel": args["sdmodel"],
                "sdmodel_probability": float(prob)}
    if args.get("opcode") not in OPCODES or args.get("lhs") not in LHS_VALUES or args.get("rhs") not in RHS_VALUES:
        raise FusionError("Invalid directed opcode/operand profile")
    return {"tool": tool_name, "goal_id": goal_id,
            "opcode": args["opcode"], "lhs": args["lhs"], "rhs": args["rhs"]}


def rule_plan(goal_id: str, previous: dict[str, Any] | None, backend: str) -> dict[str, Any]:
    # Explicit hand-authored rule BASELINE, not an unbiased oracle and not
    # evidence of an LLM being better than deterministic heuristics.
    attempt = (previous or {}).get("attempt", 0) + 1
    if backend == "auto" and attempt >= 2:
        chosen = "directed"
    else:
        chosen = "directed" if backend == "directed" else "drvfuzz"
    if chosen == "drvfuzz":
        prob = (0.5, 0.75, 1.0)[min(attempt - 1, 2)]
        return validate_plan(goal_id, "run_drvfuzz_sdmodel",
                             {"goal_id": goal_id, "sdmodel": True, "sdmodel_probability": prob}, backend)
    opcode = "div" if goal_id.startswith("DIV_") else "rem"
    if "OVERFLOW" in goal_id:
        lhs, rhs = "int_min", "minus_one"
    elif goal_id == "REM_BY_ZERO_NEGATIVE":
        lhs, rhs = "negative_12345", "zero"
    else:
        lhs, rhs = "positive_1234", "zero"
    return validate_plan(goal_id, "run_legacy_directed_iss",
                         {"goal_id": goal_id, "opcode": opcode, "lhs": lhs, "rhs": rhs}, backend)


def llm_plan(goal_id: str, previous: dict[str, Any] | None, model: str, backend: str,
             ollama_url: str = OLLAMA) -> dict[str, Any]:
    message = {"coverage_goal": {"goal_id": goal_id, "description": GOAL_TEXT[goal_id]},
               "prior_baseline_iss_condition": "MISS", "prior_attempt": previous,
               "allowed_backend_policy": backend}
    response = requests.post(ollama_url, json={
        "model": model, "messages": [
            {"role": "system", "content": SYSTEM},
            {"role": "user", "content": json.dumps(message)}],
        "tools": offered_tools(backend), "stream": False,
        "options": {"temperature": 0},
    }, timeout=240)
    response.raise_for_status()
    data = response.json()
    calls = data.get("message", {}).get("tool_calls") or []
    if len(calls) != 1:
        raise FusionError(f"Qwen must request exactly one tool; got {len(calls)}")
    action = calls[0].get("function", {})
    arguments = action.get("arguments") or {}
    if isinstance(arguments, str):
        arguments = json.loads(arguments)
    return validate_plan(goal_id, action.get("name", ""), arguments, backend)


def to_wsl_path(path: Path) -> str:
    """Translate a Windows absolute drive path for the WSL /mnt/<drive> mount."""
    value = str(path.resolve()).replace("\\", "/")
    if len(value) < 3 or value[1] != ":" or value[2] != "/" or not value[0].isalpha():
        raise FusionError(f"Expected Windows drive path such as C:/..., received: {value}")
    return f"/mnt/{value[0].lower()}{value[2:]}"


def call_wsl(distro: str, cmd: list[str], timeout: int) -> subprocess.CompletedProcess[str]:
    return subprocess.run(["wsl.exe", "-d", distro, "--", *cmd],
                          capture_output=True, text=True, encoding="utf-8",
                          errors="replace", timeout=timeout, check=False)


def run_drvfuzz(plan: dict[str, Any], distro: str, timeout: int,
                spike_timeout: int) -> dict[str, Any]:
    adapter = ROOT / "src/backends/data/fusiondv_drvfuzz_adapter.py"
    checker = ROOT / "src/oracles/fusiondv_trace_checker.py"
    if not adapter.is_file() or not checker.is_file():
        raise FusionError("Missing fusiondv_drvfuzz_adapter.py or fusiondv_trace_checker.py in project src/ tree")
    cmd = ["python3", to_wsl_path(adapter), "--checker", to_wsl_path(checker),
           "--goal", plan["goal_id"], "--sdmodel-probability",
           str(plan["sdmodel_probability"]), "--spike-timeout", str(spike_timeout)]
    if plan["sdmodel"]:
        cmd.append("--sdmodel")
    proc = call_wsl(distro, cmd, timeout)
    markers = [line.partition("RESULT_JSON=")[2].strip()
               for line in proc.stdout.splitlines() if line.startswith("RESULT_JSON=")]
    if len(markers) != 1 or not markers[0].startswith("/") or not markers[0].endswith(".json"):
        raise FusionError(f"DRVFuzz adapter did not return a valid RESULT_JSON path; rc={proc.returncode}, "
                          f"stdout_tail={proc.stdout[-700:]}, stderr_tail={proc.stderr[-700:]}")
    # The adapter writes a JSON artifact in Linux WSL, not to the Windows drive.
    # Read it via WSL instead of guessing or translating /home/ paths.
    read = call_wsl(distro, ["cat", markers[0]], min(timeout, 60))
    if read.returncode != 0:
        raise FusionError(f"Cannot read DRVFuzz result JSON: {read.stderr[-700:]}")
    try:
        result = json.loads(read.stdout)
    except json.JSONDecodeError as exc:
        raise FusionError("Adapter result JSON is invalid") from exc
    if proc.returncode != 0 or result.get("status") != "OK":
        raise FusionError(f"DRVFuzz adapter unsuccessful (rc={proc.returncode}): "
                          f"{result.get('error', proc.stderr[-500:])}; result={markers[0]}")
    if result.get("backend") != "DRVFuzz" or result.get("goal_focus_metadata_only") != plan["goal_id"]:
        raise FusionError("DRVFuzz result backend/goal integrity mismatch")
    if result.get("tohost_exit_signal") is not True:
        raise FusionError("Missing verified tohost=1 completion signal")
    if bool(result.get("sdmodel")) != plan["sdmodel"]:
        raise FusionError("DRVFuzz result SDModel mode does not match requested plan")
    if plan["sdmodel"] and result.get("sdmodel_probability") != plan["sdmodel_probability"]:
        raise FusionError("DRVFuzz SDModel probability mismatch")
    statuses = result.get("goals", {})
    if not isinstance(statuses, dict) or not set(GOALS).issubset(statuses):
        raise FusionError("DRVFuzz result lacks all four goal statuses")
    if any(statuses[g] not in ("HIT", "MISS") for g in GOALS):
        raise FusionError("Unknown ISS goal result in DRVFuzz adapter summary")
    metrics = result.get("metrics", {})
    if "isa_result_mismatches" not in metrics:
        raise FusionError("DRVFuzz result has no ISA mismatch count")
    if metrics["isa_result_mismatches"] != 0:
        raise FusionError(f"ISS checker detected {metrics['isa_result_mismatches']} ISA result mismatches; not crediting goal HIT")
    checker = result.get("raw_checker_feedback", {})
    checker_goals = checker.get("goals", {}) if isinstance(checker, dict) else {}
    if checker.get("status") != "TRACE_ANALYZED" or not set(GOALS).issubset(checker_goals):
        raise FusionError("Missing original trace-checker goal counts; cannot safely credit HIT")
    if checker.get("oracle_failure_count") != 0:
        raise FusionError("Original trace checker reported an ISA oracle failure")
    verified: dict[str, str] = {}
    counts: dict[str, dict[str, int]] = {}
    for g in GOALS:
        entry = checker_goals[g]
        if entry.get("iss_goal_condition") != statuses[g]:
            raise FusionError(f"Adapter/checker status discrepancy for {g}")
        events = entry.get("matching_retired_instructions")
        passes = entry.get("oracle_pass_count")
        if type(events) is not int or type(passes) is not int or not 0 <= passes <= events:
            raise FusionError(f"Malformed checker counts for {g}")
        # A condition can match operands without a visible result (e.g. rd=x0).
        # Keep that observation, but do NOT credit the goal as independently
        # ISA-oracle verified unless at least one matching result was checked.
        verified[g] = "UNVERIFIED" if statuses[g] == "HIT" and passes == 0 else statuses[g]
        counts[g] = {"matching_retired_instructions": events, "oracle_pass_count": passes}
    return {"backend": "DRVFuzz", "execution_mode": "SPIKE_ISS",
            "goal_id": plan["goal_id"], "status": verified[plan["goal_id"]],
            "all_goals": verified, "goal_counts": counts,
            "metrics": metrics, "tohost_exit_signal": True,
            "sdmodel": plan["sdmodel"], "sdmodel_probability": result.get("sdmodel_probability"),
            "run_dir": result.get("run_dir"), "result_json": markers[0],
            "trace": result.get("trace"), "elf": result.get("elf"),
            "generation_cli_exit_code": result.get("drvfuzz_cli_exit_code"),
            "compatibility_fallback_reason": result.get("compatibility_fallback_reason")}


def run_legacy_directed(plan: dict[str, Any], distro: str, run_id: str,
                        attempt: int, timeout: int) -> dict[str, Any]:
    worker = ROOT / "src/backends/data/fusiondv_directed_worker_v06.py"
    checker = ROOT / "src/oracles/fusiondv_trace_checker.py"
    if not worker.is_file() or not checker.is_file():
        raise FusionError("Missing legacy worker/checker in project src/ tree")
    payload = {key: plan[key] for key in ("goal_id", "opcode", "lhs", "rhs")}
    payload.update({"run_id": run_id, "attempt": attempt})
    command = ["wsl.exe", "-d", distro, "--", "python3", to_wsl_path(worker),
               "--checker", to_wsl_path(checker)]
    proc = subprocess.run(command, input=json.dumps(payload), capture_output=True,
                          text=True, encoding="utf-8", errors="replace", timeout=timeout, check=False)
    lines = [line.strip() for line in proc.stdout.splitlines() if line.strip()]
    if not lines:
        raise FusionError(f"Legacy worker emitted no result: {proc.stderr[-700:]}")
    try:
        result = json.loads(lines[-1])
    except json.JSONDecodeError as exc:
        raise FusionError(f"Legacy worker result not JSON: {lines[-1][-500:]}") from exc
    if proc.returncode != 0 or result.get("status") == "ERROR":
        raise FusionError(f"Legacy worker failed: {result.get('error', proc.stderr[-700:])}")
    if result.get("goal_id") != plan["goal_id"] or result.get("execution_mode") != "SPIKE_ISS":
        raise FusionError("Legacy worker integrity mismatch")
    if result.get("status") not in ("HIT", "MISS", "FAIL", "UNVERIFIED"):
        raise FusionError(f"Invalid legacy worker feedback status: {result.get('status')}")
    status = result["status"]
    return {"backend": "LEGACY_PYTHON_DIRECTED", "execution_mode": "SPIKE_ISS",
            "goal_id": plan["goal_id"], "status": status,
            # v0.6's directed worker reports only the focused goal.
            "all_goals": {plan["goal_id"]: status},
            "observed_events": result.get("observed_events"),
            "oracle_verified_events": result.get("oracle_verified_events"),
            "worker_feedback": result}


def merge_iss_hits(aggregate: dict[str, str], feedback: dict[str, Any]) -> None:
    # Goals are a union over DISTINCT Spike executions, not a single test's bins.
    # Accept only checker-confirmed HIT, NEVER an ERROR/FAIL/UNVERIFIED.
    for goal, status in feedback["all_goals"].items():
        if goal in aggregate and status == "HIT":
            aggregate[goal] = "HIT"


def main() -> int:
    parser = argparse.ArgumentParser(description="FusionDV v0.7: real DRVFuzz SDModel tool-calling experiment")
    parser.add_argument("--router", choices=["llm", "rule"], default="llm")
    parser.add_argument("--backend", choices=["drvfuzz", "directed", "auto"], default="drvfuzz",
                        help="Default is real DRVFuzz. 'directed' is legacy Python demo; 'auto' may select either")
    parser.add_argument("--model", default=MODEL)
    parser.add_argument("--ollama-url", default=OLLAMA)
    parser.add_argument("--distro", default="Ubuntu")
    parser.add_argument("--baseline-history", type=Path, default=BASELINE_HISTORY)
    parser.add_argument("--goal", choices=["all", *GOALS], default="all")
    parser.add_argument("--attempts", type=int, default=2)
    parser.add_argument("--spike-timeout", type=int, default=30)
    parser.add_argument("--wsl-timeout", type=int, default=300)
    parser.add_argument("--plan-only", action="store_true", help="Print agent plan without calling WSL")
    opts = parser.parse_args()
    if not 1 <= opts.attempts <= 5:
        parser.error("--attempts must be 1..5")
    if opts.spike_timeout < 1 or opts.wsl_timeout < opts.spike_timeout:
        parser.error("timeouts must be positive and wsl-timeout >= spike-timeout")

    run_id = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S") + "_" + secrets.token_hex(3)
    try:
        baseline = latest_baseline(opts.baseline_history)
    except FusionError as exc:
        parser.error(str(exc))
    baseline_goals = baseline["summary"]["goals"]
    aggregate = {g: baseline_goals[g]["iss_condition"] for g in GOALS}
    requested = [g for g in GOALS if aggregate[g] == "MISS" and
                 (opts.goal == "all" or opts.goal == g)]
    print("=== FUSIONDV v0.7 — AGENT + REAL DRVFuzz ISS BACKEND ===", flush=True)
    print(f"Run {run_id} | Router={opts.router} | Backend policy={opts.backend}", flush=True)
    print(f"Baseline run={baseline.get('run_id')} | ISS HIT={sum(v == 'HIT' for v in aggregate.values())}/4", flush=True)
    print("MISS goals selected:", ", ".join(requested) or "none", flush=True)
    print("NOTE: This measures ISS trace conditions across different tests, NOT DUT functional coverage.", flush=True)
    if opts.backend != "drvfuzz":
        print("NOTICE: legacy 'directed' is an independent Python hand-coded demo, NOT original DRVFuzz.", flush=True)

    errors = 0
    attempt_rows: list[dict[str, Any]] = []
    for goal in requested:
        if aggregate[goal] == "HIT":
            print(f"\n[{goal}] Already HIT from another generated testcase; skipping.", flush=True)
            continue
        previous: dict[str, Any] | None = None
        print(f"\n[{goal}] Baseline MISS", flush=True)
        for attempt in range(1, opts.attempts + 1):
            try:
                plan = (rule_plan(goal, previous, opts.backend) if opts.router == "rule"
                        else llm_plan(goal, previous, opts.model, opts.backend, opts.ollama_url))
                print(f"  Attempt {attempt} | Tool={plan['tool']} | Params={json.dumps({k:v for k,v in plan.items() if k not in ('tool', 'goal_id')})}", flush=True)
                if opts.plan_only:
                    print("  PLAN ONLY: WSL/Spike not called", flush=True)
                    break
                start = time.perf_counter()
                if plan["tool"] == "run_drvfuzz_sdmodel":
                    feedback = run_drvfuzz(plan, opts.distro, opts.wsl_timeout, opts.spike_timeout)
                else:
                    feedback = run_legacy_directed(plan, opts.distro, run_id, attempt, opts.wsl_timeout)
                elapsed = round(time.perf_counter() - start, 3)
                merge_iss_hits(aggregate, feedback)
                row = {"timestamp": utc_now(), "run_id": run_id, "type": "attempt",
                       "baseline_run": baseline.get("run_id"), "router": opts.router,
                       "backend_policy": opts.backend, "goal": goal, "attempt": attempt,
                       "plan": plan, "feedback": feedback, "elapsed_seconds": elapsed,
                       "aggregate_iss_goals_after": dict(aggregate)}
                append_history(row)
                attempt_rows.append(row)
                print(f"  -> Focus={feedback['status']} | all observed={feedback['all_goals']} | {elapsed}s", flush=True)
                if aggregate[goal] == "HIT":
                    break
                if feedback["status"] in ("FAIL", "UNVERIFIED"):
                    print("  -> Stopping after unverified/failed oracle result", flush=True)
                    break
                previous = {"attempt": attempt, "last_plan": plan,
                            "last_goal_result": feedback["status"],
                            "last_all_iss_goals": feedback["all_goals"],
                            "important_note": "DRVFuzz goal_id is metadata, NOT a generation constraint"}
            except (FusionError, requests.RequestException, subprocess.TimeoutExpired, OSError,
                    ValueError, KeyError, json.JSONDecodeError) as exc:
                errors += 1
                row = {"timestamp": utc_now(), "run_id": run_id, "type": "error",
                       "router": opts.router, "goal": goal, "attempt": attempt,
                       "error": f"{type(exc).__name__}: {exc}"}
                append_history(row)
                attempt_rows.append(row)
                print(f"  ERROR: {row['error']}", flush=True)
                break

    if opts.plan_only:
        print("\nPlan-only completed; no real coverage results were generated.")
        return 1 if errors else 0

    print("\n=== SUITE-LEVEL ISS GOAL UNION ===", flush=True)
    for goal, status in aggregate.items():
        print(f"{goal}: {status}", flush=True)
    total = sum(x == "HIT" for x in aggregate.values())
    print(f"Combined distinct Spike executions: {total}/{len(GOALS)} ISS conditions observed", flush=True)
    print("ISS-level goals only; zero DUT RTL coverage claims.", flush=True)
    RUNS_DIR.mkdir(parents=True, exist_ok=True)
    summary = {"run_id": run_id, "timestamp": utc_now(), "router": opts.router,
               "backend_policy": opts.backend, "baseline_history": str(opts.baseline_history),
               "baseline_run": baseline.get("run_id"), "baseline_goals":
               {g: baseline_goals[g]["iss_condition"] for g in GOALS},
               "requested_holes": requested, "union_iss_goals": aggregate,
               "hit_total": total, "selected_goals_remaining": [g for g in requested if aggregate[g] != "HIT"],
               "attempts_executed": sum(row["type"] == "attempt" for row in attempt_rows),
               "errors": errors, "attempts": attempt_rows,
               "measurement_scope": "ISS Spike trace; not DUT functional coverage"}
    summary_file = RUNS_DIR / f"fusiondv_v07_{run_id}.json"
    summary_file.write_text(json.dumps(summary, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    append_history({"timestamp": utc_now(), "run_id": run_id, "type": "final_summary",
                    "summary_path": str(summary_file), "union_iss_goals": aggregate,
                    "errors": errors, "unresolved": summary["selected_goals_remaining"]})
    print("Summary JSON:", summary_file, flush=True)
    print("History JSONL:", HISTORY, flush=True)
    if summary["selected_goals_remaining"]:
        print("Unresolved after budget:", ", ".join(summary["selected_goals_remaining"]), flush=True)
    # MISS is an experiment outcome, not a software failure. Only operational
    # failures produce a nonzero process exit status.
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
