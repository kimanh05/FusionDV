#!/usr/bin/env python3
"""FusionDV v0.6: real RISCV-DV ISS feedback -> agent tool parameters -> directed ISS handoff.

NOT an upstream RISCV-DV constraint repair and NOT a DUT RTL coverage closure system.
"""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import secrets
import subprocess
import sys

import requests

ROOT = Path(__file__).resolve().parent
BASELINE_HISTORY = ROOT / "run_history_pipeline_v05.jsonl"
HISTORY = ROOT / "run_history_adaptive_v06.jsonl"
MODEL = "qwen3:4b-instruct"
OLLAMA = "http://localhost:11434/api/chat"
GOAL_TEXT = {
    "DIV_OVERFLOW": "Observe retired RV64 signed DIV with rs1=INT_MIN (-2^63), rs2=-1, and ISA-correct quotient INT_MIN.",
    "DIV_BY_ZERO_NONZERO": "Observe retired signed DIV where dividend is nonzero and divisor is 0, with ISA-correct result -1.",
    "REM_OVERFLOW": "Observe retired RV64 signed REM with rs1=INT_MIN (-2^63), rs2=-1, and ISA-correct remainder zero.",
    "REM_BY_ZERO_NEGATIVE": "Observe retired signed REM where dividend is negative and divisor is 0, with ISA-correct result unchanged dividend.",
}
LHS_VALUES = ("int_min", "negative_12345", "positive_1234")
RHS_VALUES = ("minus_one", "zero", "three")
OPCODES = ("div", "rem")

SYSTEM = """You are the tool-planning agent in a PUBLIC RISC-V ISS experiment.
A previous genuine RISCV-DV-generated program was run through GCC, Spike and a trace checker.
One goal was absent (MISS). Choose ONE executable DATA tool with valid operand parameters.
For signed DIV/REM overflow, the input is INT_MIN / -1; RISC-V defines the results.
Your action generates a NEW separate directed program. It does not edit RISCV-DV constraints.
Use the exact allowed parameter enum values. Request exactly one tool call.
Do not invent execution results, assert DUT coverage, or claim BMC/SimFuzz/DRVFuzz integration.
"""


def tools():
    return [{"type": "function", "function": {
        "name": "data_sensitive_tool",
        "description": "Generate a directed signed DIV/REM program with selected operands, compile with real GCC and execute on real Spike ISS.",
        "parameters": {"type": "object", "properties": {
            "goal_id": {"type": "string"},
            "opcode": {"type": "string", "enum": list(OPCODES)},
            "lhs": {"type": "string", "enum": list(LHS_VALUES)},
            "rhs": {"type": "string", "enum": list(RHS_VALUES)},
        }, "required": ["goal_id", "opcode", "lhs", "rhs"]}
    } }]


def get_latest_baseline(history: Path) -> dict:
    if not history.is_file():
        raise FileNotFoundError(f"Missing v0.5 history: {history}")
    latest = None
    for line in history.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        row = json.loads(line)
        data = row.get("result", {})
        if data.get("status") == "ISS_TRACE_ANALYZED" and "summary" in data:
            latest = data
    if latest is None:
        raise RuntimeError("No successful v0.5 ISS_TRACE_ANALYZED result in history")
    required = set(GOAL_TEXT)
    observed = set(latest["summary"]["goals"])
    if not required.issubset(observed):
        raise ValueError("v0.5 summary does not contain all expected ISS goals")
    return latest


def missing_goals(baseline: dict) -> list[str]:
    return [goal for goal, entry in baseline["summary"]["goals"].items()
            if goal in GOAL_TEXT and entry["iss_condition"] == "MISS"]


def validate_plan(goal_id: str, name: str, args: dict) -> dict:
    if name != "data_sensitive_tool":
        raise ValueError(f"Unsupported tool: {name}")
    if not isinstance(args, dict) or args.get("goal_id") != goal_id:
        raise ValueError("Invalid tool goal_id")
    if args.get("opcode") not in OPCODES or args.get("lhs") not in LHS_VALUES or args.get("rhs") not in RHS_VALUES:
        raise ValueError("Agent chose unsupported opcode or operand profile")
    return {key: args[key] for key in ("goal_id", "opcode", "lhs", "rhs")}


def llm_plan(goal_id: str, previous: dict | None, model: str) -> dict:
    prompt = {"coverage_goal": {"goal_id": goal_id, "description": GOAL_TEXT[goal_id]},
              "prior_RISCV_DV_Spike_result": "MISS", "previous_directed_attempt": previous}
    response = requests.post(OLLAMA, json={"model": model,
          "messages": [{"role": "system", "content": SYSTEM},
                       {"role": "user", "content": json.dumps(prompt)}],
          "tools": tools(), "stream": False, "options": {"temperature": 0}}, timeout=240)
    response.raise_for_status()
    calls = response.json()["message"].get("tool_calls") or []
    if len(calls) != 1:
        raise ValueError(f"Agent must request exactly 1 tool; got {len(calls)}")
    action = calls[0]["function"]
    args = action.get("arguments") or {}
    if isinstance(args, str):
        args = json.loads(args)
    return validate_plan(goal_id, action["name"], args)


def rule_plan(goal_id: str) -> dict:
    # Debug smoke-test rule only; uses hand-authored domain knowledge.
    # Never count this as evidence for LLM superiority.
    if goal_id.startswith("DIV_"):
        opcode = "div"
    else:
        opcode = "rem"
    if "OVERFLOW" in goal_id:
        lhs, rhs = "int_min", "minus_one"
    elif goal_id == "REM_BY_ZERO_NEGATIVE":
        lhs, rhs = "negative_12345", "zero"
    else:
        lhs, rhs = "positive_1234", "zero"
    return validate_plan(goal_id, "data_sensitive_tool",
                         {"goal_id": goal_id, "opcode": opcode, "lhs": lhs, "rhs": rhs})


def wsl_path(path: Path) -> str:
    s = str(path.resolve()).replace("\\", "/")
    if len(s) < 3 or s[1] != ":" or s[2] != "/":
        raise ValueError(f"Expected Windows drive path, received: {s}")
    return f"/mnt/{s[0].lower()}{s[2:]}"


def execute_worker(goal_id: str, plan: dict, run_id: str, attempt: int, distro: str) -> dict:
    worker = ROOT / "fusiondv_directed_worker_v06.py"
    checker = ROOT / "fusiondv_trace_checker.py"
    if not worker.is_file() or not checker.is_file():
        raise FileNotFoundError("Missing fusiondv_directed_worker_v06.py or fusiondv_trace_checker.py")
    request = {**plan, "run_id": run_id, "attempt": attempt}
    command = ["wsl.exe", "-d", distro, "--", "python3", wsl_path(worker),
               "--checker", wsl_path(checker)]
    proc = subprocess.run(command, input=json.dumps(request), capture_output=True,
                          text=True, encoding="utf-8", errors="replace", timeout=100)
    output = [line.strip() for line in proc.stdout.splitlines() if line.strip()]
    if not output:
        raise RuntimeError(f"WSL worker returned no JSON; rc={proc.returncode}: {proc.stderr[-800:]}")
    result = json.loads(output[-1])
    if proc.returncode != 0 or result.get("status") == "ERROR":
        raise RuntimeError(f"Directed worker failed: {result.get('error', proc.stderr[-600:])}")
    if result.get("goal_id") != goal_id or result.get("execution_mode") != "SPIKE_ISS":
        raise RuntimeError("Directed worker integrity check failed")
    if result.get("status") not in ("HIT", "MISS", "FAIL", "UNVERIFIED"):
        raise RuntimeError(f"Invalid feedback status: {result.get('status')}")
    return result


def save(item: dict) -> None:
    with HISTORY.open("a", encoding="utf-8") as handle:
        handle.write(json.dumps(item, ensure_ascii=False) + "\n")


def main():
    parser = argparse.ArgumentParser(description="FusionDV v0.6: ISS MISS -> Agent -> directed ISS handoff")
    parser.add_argument("--router", choices=["llm", "rule"], default="llm")
    parser.add_argument("--model", default=MODEL)
    parser.add_argument("--baseline-history", type=Path, default=BASELINE_HISTORY)
    parser.add_argument("--distro", default="Ubuntu")
    parser.add_argument("--attempts", type=int, default=2)
    parser.add_argument("--goal", choices=["all", *GOAL_TEXT], default="all")
    args = parser.parse_args()
    if not 1 <= args.attempts <= 4:
        parser.error("--attempts must be 1..4")
    run_id = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S") + "_" + secrets.token_hex(3)
    baseline = get_latest_baseline(args.baseline_history)
    holes = missing_goals(baseline)
    if args.goal != "all":
        holes = [g for g in holes if g == args.goal]
    print("=== FUSIONDV v0.6 — REAL ISS GOAL-REPAIR HANDOFF ===")
    print(f"Run: {run_id} | Router={args.router} | Baseline run={baseline.get('run_id')}")
    print("Baseline ISS goals:", baseline["summary"]["iss_goal_hits"], "HIT /", baseline["summary"]["iss_goal_misses"], "MISS")
    print("Detected holes:", ", ".join(holes) or "none")
    print("Backend: independent Python directed Assembly -> GCC -> Spike -> same ISS trace checker")
    print("No DUT RTL, DUT functional coverage, or RISCV-DV constraint modification.")
    results = {}
    failed = False
    for goal in holes:
        print(f"\n[{goal}] MISS in upstream RISCV-DV-generated testcase", flush=True)
        prev = None
        outcome = "MISS"
        for attempt in range(1, args.attempts + 1):
            try:
                plan = rule_plan(goal) if args.router == "rule" else llm_plan(goal, prev, args.model)
                print(f"  Attempt {attempt}: {plan['opcode']} lhs={plan['lhs']} rhs={plan['rhs']} [{args.router}]", flush=True)
                feedback = execute_worker(goal, plan, run_id, attempt, args.distro)
                outcome = feedback["status"]
                print(f"  -> {outcome} | observed={feedback['observed_events']} | "
                      f"oracle_verified={feedback['oracle_verified_events']}", flush=True)
                save({"timestamp": datetime.now(timezone.utc).isoformat(), "run_id": run_id,
                      "baseline_run": baseline.get("run_id"), "router": args.router,
                      "goal": goal, "attempt": attempt, "plan": plan, "feedback": feedback})
                if outcome == "HIT" or outcome in ("FAIL", "UNVERIFIED"):
                    break
                prev = {"status": outcome, "previous_tool_arguments": plan,
                        "observed_events": feedback["observed_events"],
                        "reason": "The goal condition was absent from the genuine Spike trace"}
            except Exception as exc:
                outcome = "ERROR"
                failed = True
                print(f"  ERROR: {type(exc).__name__}: {exc}", flush=True)
                save({"timestamp": datetime.now(timezone.utc).isoformat(), "run_id": run_id,
                      "goal": goal, "attempt": attempt, "status": "ERROR", "error": str(exc)})
                break
        results[goal] = outcome
        if outcome != "HIT":
            failed = True
    union_status = {goal: ("HIT" if entry["iss_condition"] == "HIT" else results.get(goal, "MISS"))
        for goal, entry in baseline["summary"]["goals"].items() if goal in GOAL_TEXT}
    print("\n=== SUITE-LEVEL ISS GOAL AGGREGATION ===")
    for goal, status in union_status.items():
        print(f"{goal}: {status}")
    hit_total = sum(s == "HIT" for s in union_status.values())
    print(f"Combined ISS goals observed across baseline + supplementary testcases: {hit_total}/{len(union_status)}")
    print("History:", HISTORY)
    print("NOTE: Across multiple separately executed ISS testcases; not coverage measured by a DUT simulator.")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
