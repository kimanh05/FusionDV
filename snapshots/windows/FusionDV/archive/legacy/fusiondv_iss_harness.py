"""Windows FusionDV v0.3: Qwen/Ollama Router -> WSL -> real Spike trace.

All goals are directed ISS smoke tests with public test vectors, not DUT coverage.
"""
import argparse
import json
import secrets
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

import requests

BASE = Path(__file__).resolve().parent
GOALS_FILE = BASE / "fusiondv_iss_goals.json"
HISTORY_FILE = BASE / "run_history_iss_v03.jsonl"
MODEL_DEFAULT = "qwen3:4b-instruct"
OLLAMA_URL = "http://localhost:11434/api/chat"
TOOL_STRATEGIES = {"data_sensitive_tool": "DATA", "sequence_generation_tool": "SEQUENCE"}

SYSTEM = """You are the FusionDV verification strategy router for PUBLIC RISC-V ISS experiments.
For each uncovered goal request exactly ONE of the supplied verification tools.
DATA = operand boundaries and arithmetic corner cases.
SEQUENCE = ordered instructions and RAW register dependencies.
The tool parameter 'mode' determines the generated stimulus:
  targeted = specifically aims to reach the described goal,
  explore = general stimulus not explicitly targeting the goal.
Prefer 'targeted'. If the previous real ISS trace says coverage MISS,
choose 'targeted' on the next attempt. A MISS is not proof of a design bug.
Do not fabricate tool results or claim DUT functional coverage.
The Python Harness executes tools and validates every requested call.
"""


def tools_definition():
    return [
        {"type": "function", "function": {
            "name": name,
            "description": desc,
            "parameters": {"type": "object", "properties": {
                "goal_id": {"type": "string"},
                "mode": {"type": "string", "enum": ["targeted", "explore"]}
            }, "required": ["goal_id", "mode"]}
        }}
        for name, desc in [
            ("data_sensitive_tool", "Generate and test arithmetic operand corner cases on Spike."),
            ("sequence_generation_tool", "Generate and test instruction dependency sequences on Spike.")
        ]
    ]


def pick_tool(goal, previous_feedback, model, router):
    if router == "rule":
        strategy = goal["reference_strategy"]
        tool = next(name for name, s in TOOL_STRATEGIES.items() if s == strategy)
        return tool, "targeted"

    # Keep reference_strategy hidden from the LLM.
    public_goal = {k: v for k, v in goal.items() if k != "reference_strategy"}
    context = {"goal": public_goal, "previous_execution_feedback": previous_feedback}
    response = requests.post(OLLAMA_URL, json={
        "model": model, "stream": False, "tools": tools_definition(),
        "options": {"temperature": 0},
        "messages": [{"role": "system", "content": SYSTEM},
                     {"role": "user", "content": json.dumps(context)}]
    }, timeout=240)
    response.raise_for_status()
    calls = response.json()["message"].get("tool_calls") or []
    if len(calls) != 1:
        raise RuntimeError(f"Expected exactly one tool call, got {len(calls)}")
    function = calls[0]["function"]
    name = function["name"]
    arguments = function.get("arguments") or {}
    if isinstance(arguments, str):
        arguments = json.loads(arguments)
    if name not in TOOL_STRATEGIES:
        raise ValueError("Unrecognized tool " + name)
    if not isinstance(arguments, dict) or arguments.get("goal_id") != goal["goal_id"]:
        raise ValueError("Agent sent invalid goal_id")
    mode = arguments.get("mode")
    if mode not in ("targeted", "explore"):
        raise ValueError("Agent must choose mode='targeted' or 'explore'")
    return name, mode


def windows_path_to_wsl(path):
    value = str(path.resolve()).replace("\\", "/")
    if len(value) < 3 or value[1] != ":":
        raise RuntimeError(f"Expected a Windows drive path, got: {value}")
    return f"/mnt/{value[0].lower()}{value[2:]}"


def call_wsl_worker(request, distribution):
    worker = windows_path_to_wsl(BASE / "fusiondv_iss_worker.py")
    p = subprocess.run(
        ["wsl.exe", "-d", distribution, "--", "python3", worker],
        input=json.dumps(request), capture_output=True, text=True,
        encoding="utf-8", errors="replace", timeout=120,
    )
    # Worker emits exactly one line of JSON; WSL may emit separate diagnostics.
    lines = [x.strip() for x in p.stdout.splitlines() if x.strip()]
    if not lines:
        raise RuntimeError(f"WSL worker returned no JSON. rc={p.returncode}; stderr={p.stderr[-1000:]}")
    try:
        result = json.loads(lines[-1])
    except json.JSONDecodeError as error:
        raise RuntimeError(f"Invalid WSL output: {p.stdout[-2000:]}; stderr={p.stderr[-1000:]}") from error
    if p.returncode != 0 or result.get("status") == "ERROR":
        raise RuntimeError(f"Worker execution error: {result.get('error', p.stderr)}")
    if result.get("execution_mode") != "SPIKE_ISS" or result.get("goal_id") != request["goal_id"]:
        raise RuntimeError("Worker feedback integrity check failed")
    if result.get("status") not in ("HIT", "MISS", "FAIL"):
        raise RuntimeError("Unexpected status from Worker")
    return result


def record(item):
    with HISTORY_FILE.open("a", encoding="utf-8") as f:
        f.write(json.dumps(item, ensure_ascii=False) + "\n")


def run_one(goal, options, run_id):
    print(f"\n[{goal['goal_id']}] {goal['kind']} — {goal['description']}")
    previous_feedback = None
    for attempt in range(1, options.attempts + 1):
        name, agent_mode = pick_tool(goal, previous_feedback, options.model, options.router)
        strategy = TOOL_STRATEGIES[name]
        # Do NOT quietly reroute an unsupported strategy to a different adapter.
        if strategy != goal["reference_strategy"]:
            raise RuntimeError(f"Agent selected {strategy}; no appropriate adapter for {goal['kind']}")
        # Optional controlled negative-control probe: explicit, not claimed as an Agent decision.
        mode = "explore" if options.probe_first and attempt == 1 else agent_mode
        source = "CONTROLLED_NEGATIVE_PROBE" if options.probe_first and attempt == 1 else "AGENT" if options.router == "llm" else "RULE"
        print(f"  Attempt {attempt}: {name} | Agent mode={agent_mode} | Executed mode={mode} [{source}]")
        feedback = call_wsl_worker({
            "run_id": run_id, "attempt": attempt, "goal_id": goal["goal_id"],
            "kind": goal["kind"], "mode": mode, "seed": options.seed,
        }, options.distro)
        print("  ->", feedback["status"], "| goal condition:", feedback["coverage_hit"], "| ISA oracle:", feedback["oracle_pass"])
        record({"timestamp": datetime.now(timezone.utc).isoformat(), "run_id": run_id,
                "goal_id": goal["goal_id"], "attempt": attempt, "router": options.router,
                "model": options.model if options.router == "llm" else None,
                "tool": name, "strategy": strategy, "agent_mode": agent_mode,
                "executed_mode": mode, "mode_source": source, "seed": options.seed,
                "feedback": feedback})
        if feedback["status"] == "HIT":
            return "HIT"
        if feedback["status"] == "FAIL":
            return "FAIL"
        # The Agent sees results based on actual Spike trace, with no synthetic probabilities.
        previous_feedback = {"status": feedback["status"], "coverage_hit": feedback["coverage_hit"],
                             "oracle_pass": feedback["oracle_pass"], "executed_mode": mode,
                             "reason": "Goal condition was not observed in the Spike execution trace"}
    return "MISS"


def main():
    ap = argparse.ArgumentParser(description="FusionDV v0.3 real Spike ISS multi-goal harness")
    ap.add_argument("--goal", default="all", help="G001...G008 or all")
    ap.add_argument("--router", choices=["llm", "rule"], default="llm")
    ap.add_argument("--model", default=MODEL_DEFAULT)
    ap.add_argument("--distro", default="Ubuntu")
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--attempts", type=int, default=2)
    ap.add_argument("--probe-first", action="store_true", help="Deliberately exercise real MISS->HIT path")
    opts = ap.parse_args()
    if not 1 <= opts.attempts <= 5:
        ap.error("--attempts must be 1..5")
    if not 0 <= opts.seed <= 10000000:
        ap.error("--seed must be within 0..10000000")
    dataset = json.loads(GOALS_FILE.read_text(encoding="utf-8"))["goals"]
    goals = dataset if opts.goal == "all" else [g for g in dataset if g["goal_id"] == opts.goal]
    if not goals:
        ap.error("Unknown goal ID")
    run_id = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S") + "_" + secrets.token_hex(3)
    print("=== FUSIONDV v0.3 — REAL SPIKE ISS ===")
    print(f"Run: {run_id} | Router={opts.router} | Goals={len(goals)} | Seed={opts.seed}")
    print("NO DUT. NO RTL functional-coverage closure. No RISCV-DV generator yet.")
    if opts.probe_first:
        print("NEGATIVE CONTROL enabled: attempt 1 intentionally explores non-target stimuli")
    summary = {"HIT": 0, "MISS": 0, "FAIL": 0, "ERROR": 0}
    for goal in goals:
        try:
            result = run_one(goal, opts, run_id)
            summary[result] += 1
        except Exception as error:
            summary["ERROR"] += 1
            print(f"  ERROR: {type(error).__name__}: {error}")
            record({"timestamp": datetime.now(timezone.utc).isoformat(), "run_id": run_id,
                    "goal_id": goal["goal_id"], "status": "ERROR", "error": str(error)})
    print("\n=== SUMMARY ===")
    print(json.dumps(summary, indent=2))
    print("History:", HISTORY_FILE)
    print("Assembly/ELF/traces: /home/<user>/fusiondv-iss-v03/runs/" + run_id)
    print("HIT refers only to user-defined ISS trace goals, not DUT coverage.")
    if summary["ERROR"] or summary["FAIL"]:
        sys.exit(1)


if __name__ == "__main__":
    main()
