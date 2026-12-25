#!/usr/bin/env python3
"""Windows bridge: automate RISCV-DV Assembly -> GCC -> Spike -> trace feedback.

Run from the existing Windows FusionDV virtual environment. Requires Ubuntu WSL2.
"""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import subprocess
import sys

BASE = Path(__file__).resolve().parent
HISTORY = BASE / "run_history_pipeline_v05.jsonl"


def wsl_path(path: Path) -> str:
    s = str(path.resolve()).replace("\\", "/")
    if len(s) < 3 or s[1] != ":" or s[2] != "/":
        raise ValueError(f"Expected path on Windows drive, got {s}")
    return f"/mnt/{s[0].lower()}{s[2:]}"


def main():
    parser = argparse.ArgumentParser(description="FusionDV v0.5 real RISCV-DV/GCC/Spike pipeline")
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--reuse-run", help="Reuse generated run ID (fast; no RISCV-DV regeneration)")
    mode.add_argument("--fresh", action="store_true", help="Run upstream RISCV-DV generator first (slow)")
    parser.add_argument("--seed", type=int, default=42)
    parser.add_argument("--test", choices=["riscv_arithmetic_basic_test", "riscv_rand_instr_test"],
                        default="riscv_arithmetic_basic_test")
    parser.add_argument("--wsl-python", default="/home/kiman/riscv-tools/dvvenv/bin/python")
    parser.add_argument("--distro", default="Ubuntu")
    parser.add_argument("--timeout", type=int, default=120)
    parser.add_argument("--generator-timeout", type=int, default=600)
    args = parser.parse_args()

    worker = BASE / "fusiondv_pipeline_worker.py"
    checker = BASE / "fusiondv_trace_checker.py"
    generator = BASE / "fusiondv_riscvdv_pyflow.py"
    for path in (worker, checker):
        if not path.is_file():
            parser.error(f"Required file not found: {path}")
    if args.fresh and not generator.is_file():
        parser.error(f"Required file for --fresh not found: {generator}")

    cmd = ["wsl.exe", "-d", args.distro, "--", args.wsl_python,
           wsl_path(worker), "--checker", wsl_path(checker),
           "--timeout", str(args.timeout),
           "--generator-timeout", str(args.generator_timeout)]
    if args.reuse_run:
        cmd += ["--reuse-run", args.reuse_run]
    else:
        cmd += ["--fresh", "--seed", str(args.seed),
                "--test", args.test, "--generator", wsl_path(generator)]

    print("=== FUSIONDV v0.5 — REAL RISCV-DV > GCC > SPIKE > TRACE ===", flush=True)
    print("Mode:", "REUSE (no generation)" if args.reuse_run else "FRESH GENERATION", flush=True)
    timeout = args.timeout * 2 + args.generator_timeout + 100 if args.fresh else args.timeout * 2 + 100
    try:
        proc = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8",
                              errors="replace", timeout=timeout, check=False)
        lines = [x.strip() for x in proc.stdout.splitlines() if x.strip()]
        if not lines:
            raise RuntimeError(f"No output from WSL (rc {proc.returncode}): {proc.stderr[-1000:]}")
        data = json.loads(lines[-1])
        data["wsl_exit_code"] = proc.returncode
    except Exception as exc:
        data = {"status": "ERROR", "error": f"{type(exc).__name__}: {exc}"}

    record = {"timestamp": datetime.now(timezone.utc).isoformat(), "mode": "fresh" if args.fresh else "reuse",
              "result": data}
    with HISTORY.open("a", encoding="utf-8") as handle:
        handle.write(json.dumps(record, ensure_ascii=False) + "\n")

    print("Status:", data.get("status"))
    if "summary" in data:
        summary = data["summary"]
        print("\n--- ISS TRACE GOALS ---")
        for key, goal in summary["goals"].items():
            print(f"{key}: {goal['iss_condition']} | events={goal['matching_retired_events']} | "
                  f"oracle_verified={goal['oracle_verified_events']} | "
                  f"not_verified={goal['not_verified_events']}")
        print(f"ISA checks={summary['oracle_checks']}; mismatches={summary['oracle_mismatches']}")
        print(f"Assembly: {data['assembly']}")
        print(f"Trace: {data['trace']}")
        print(f"Feedback JSON: {data['feedback_file']}")
        print(f"Goal hits={summary['iss_goal_hits']}/4; misses={summary['iss_goal_misses']}/4")
    else:
        print(json.dumps(data, indent=2, ensure_ascii=False))
    print("Windows history:", HISTORY)
    print("LIMITATION: ISS trace checking ONLY. No RTL DUT or DUT coverage, no autonomous Agent adaptation.")
    return 0 if data.get("status") in ("ISS_TRACE_ANALYZED", "ISS_TRACE_ORACLE_MISMATCHES") else 1


if __name__ == "__main__":
    sys.exit(main())
