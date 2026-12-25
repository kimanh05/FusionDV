#!/usr/bin/env python3
"""FusionDV Windows adapter bridge v0.4.

The existing directed ISS backend is delegated to the already-tested v0.3.
The new RISCV-DV backend runs upstream RISCV-DV pyflow in Ubuntu WSL.
A GENERATION result is NOT an ISS coverage HIT.
"""
import argparse
import json
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

BASE = Path(__file__).resolve().parent
HISTORY = BASE / "run_history_v04.jsonl"


def wslpath(path):
    value = str(path.resolve()).replace("\\", "/")
    if len(value) < 3 or value[1] != ":":
        raise ValueError("This bridge expects a Windows path under a mounted drive")
    return f"/mnt/{value[0].lower()}{value[2:]}"


def call_worker(args):
    worker = BASE / "fusiondv_riscvdv_pyflow.py"
    if not worker.is_file():
        raise FileNotFoundError(f"Place the worker beside the bridge: {worker}")
    command = ["wsl.exe", "-d", args.distro, "--", args.wsl_python, wslpath(worker)]
    command += ["--check" if args.check else "--run-iss" if args.run_iss else "--generate"]
    command += ["--timeout", str(args.timeout), "--repo", args.repo, "--seed", str(args.seed),
                "--test", args.test, "--target", args.target]
    result = subprocess.run(command, capture_output=True, text=True,
                            encoding="utf-8", errors="replace", timeout=args.timeout + 30)
    lines = [s.strip() for s in result.stdout.splitlines() if s.strip()]
    if not lines:
        raise RuntimeError(f"No JSON from worker. exit={result.returncode} stderr={result.stderr[-1200:]}")
    try:
        data = json.loads(lines[-1])
    except json.JSONDecodeError as exc:
        raise RuntimeError("WSL worker did not return JSON: " + result.stdout[-1200:]) from exc
    data["wsl_exit_code"] = result.returncode
    return data


def main():
    parser = argparse.ArgumentParser(description="FusionDV v0.4 - standardized backend bridge")
    parser.add_argument("--backend", choices=["riscv-dv", "directed"], default="riscv-dv")
    action = parser.add_mutually_exclusive_group()
    action.add_argument("--check", action="store_true")
    action.add_argument("--generate", action="store_true")
    action.add_argument("--run-iss", action="store_true")
    parser.add_argument("--goal", default="G001", help="G001...G008 for --agent-route or directed")
    parser.add_argument("--agent-route", action="store_true",
                        help="Ask the existing Agent to select DATA/SEQUENCE; map only to generic RISCV-DV tests")
    parser.add_argument("--model", default="qwen3:4b-instruct")
    parser.add_argument("--router", choices=["llm", "rule"], default="llm")
    parser.add_argument("--distro", default="Ubuntu")
    parser.add_argument("--repo", default="/home/kiman/riscv-tools/riscv-dv",
                        help="RISCV-DV git checkout location inside Ubuntu")
    parser.add_argument("--wsl-python", default="python3",
                        help="Python executable inside WSL, e.g. ~/riscv-tools/dvvenv/bin/python")
    parser.add_argument("--seed", type=int, default=42)
    parser.add_argument("--target", default="rv64imc")
    parser.add_argument("--test", default="riscv_arithmetic_basic_test")
    parser.add_argument("--timeout", type=int, default=360)
    args = parser.parse_args()
    if args.backend == "directed":
        if args.agent_route:
            parser.error("--agent-route is only for --backend riscv-dv")
        if args.check or args.generate or args.run_iss:
            parser.error("--check/--generate/--run-iss require --backend riscv-dv")
        old = BASE / "fusiondv_iss_harness.py"
        if not old.is_file():
            parser.error("v0.3 harness missing beside v0.4 bridge")
        command = [sys.executable, str(old), "--goal", args.goal,
                   "--router", args.router, "--seed", str(args.seed),
                   "--distro", args.distro]
        print("Backend: DIRECTED_SPIKE (existing v0.3); goal checked on actual ISS trace", flush=True)
        return subprocess.call(command)
    agent_info = None
    if args.agent_route:
        if args.check:
            parser.error("--agent-route cannot be combined with --check")
        if args.test != "riscv_arithmetic_basic_test":
            parser.error("--test cannot be combined with --agent-route; Agent selects test")
        try:
            import fusiondv_iss_harness as v03
            goals = json.loads((BASE / "fusiondv_iss_goals.json").read_text(encoding="utf-8"))["goals"]
            goal = next((x for x in goals if x["goal_id"] == args.goal), None)
            if goal is None:
                parser.error("Unknown goal ID for --agent-route")
            if args.router == "llm":
                tool, mode = v03.pick_tool(goal, None, args.model, "llm")
                strategy = v03.TOOL_STRATEGIES[tool]
            else:
                # Keyword-only rule, NEVER read reference_strategy.
                content = goal["description"].lower()
                strategy = "SEQUENCE" if any(x in content for x in (
                    "followed", "immediately", "dependenc", "raw", "instruction ordering"
                )) else "DATA"
                tool = "sequence_generation_tool" if strategy == "SEQUENCE" else "data_sensitive_tool"
                mode = "targeted"
            # This mapping selects a generic upstream test; it does NOT
            # assert that exact goal operands/sequences were generated.
            args.test = "riscv_arithmetic_basic_test" if strategy == "DATA" else "riscv_rand_instr_test"
            agent_info = {"goal_id": args.goal, "router": args.router, "strategy": strategy,
                          "tool": tool, "requested_mode": mode,
                          "selected_upstream_test": args.test,
                          "coverage_goal_hit_verified": False}
            print("Agent selected:", tool, "-> RISCV-DV test:", args.test, flush=True)
        except Exception as exc:
            parser.exit(1, "Agent routing failed: " + str(exc) + "\n")
    try:
        response = call_worker(args)
    except Exception as exc:
        response = {"status": "ERROR", "backend": "RISCV_DV_PYFLOW", "error": str(exc)}
    if agent_info is not None:
        response["agent_route"] = agent_info
    record = {"timestamp": datetime.now(timezone.utc).isoformat(),
              "bridge": "fusiondv_v04", "response": response}
    with HISTORY.open("a", encoding="utf-8") as fp:
        fp.write(json.dumps(record, ensure_ascii=False) + "\n")
    print("=== FUSIONDV v0.4 — RISCV-DV Adapter ===")
    print(json.dumps(response, indent=2, ensure_ascii=False))
    print("History:", HISTORY)
    print("Note: GENERATED is not HIT. No DUT, coverage closure, or real handoff tested.")
    return 0 if response.get("status") not in ("ERROR", "MISSING_PREREQUISITES") else 1


if __name__ == "__main__":
    sys.exit(main())
