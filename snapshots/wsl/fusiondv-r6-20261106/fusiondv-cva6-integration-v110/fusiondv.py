#!/usr/bin/env python3
"""FusionDV stable CLI launcher. Works from Windows/WSL without moving datasets."""
from __future__ import annotations
import argparse
import importlib.util
from pathlib import Path
import runpy
import sys

PROJECT_ROOT = Path(__file__).resolve().parent
SUBCOMMANDS = {
    "verify-v11": "tools/verify_three_backends_v110.py",
    "bench-router-v11": "tools/benchmark_router_v110.py",
    "bmc": "tools/bmcfuzz_cli_v110.py",
    "agent-v11": "src/core/fusiondv_agent_v110.py",
    "bench-iss": "tools/benchmark_iss_v100.py",
    "bench-router": "tools/benchmark_router_v100.py",
    "agent-v1": "src/core/fusiondv_agent_v100.py",
    "execute": "src/core/fusiondv_run_v093.py",
    "benchmark": "benchmarks/fusiondv_benchmark_v08.py",
    "agent": "src/agent/fusiondv_agent_v07.py",
    "sequence": "src/backends/sequence/fusiondv_sequence_v091.py",
    "trace": "src/oracles/fusiondv_trace_checker.py",
}

def doctor() -> int:
    print("=== FusionDV PROJECT CHECK ===")
    failed = 0
    for key, rel in SUBCOMMANDS.items():
        path = PROJECT_ROOT / rel
        exists = path.is_file()
        print(f"{'OK' if exists else 'MISSING':7} {key:10} {rel}")
        failed += not exists
    essentials = [
        ("baseline", "run_history_pipeline_v05.jsonl"),
        ("adapter", "src/backends/data/fusiondv_drvfuzz_adapter.py"),
        ("worker", "src/backends/data/fusiondv_directed_worker_v06.py"),
        ("old ISS runs", "benchmarks_v08"),
    ]
    for name, rel in essentials:
        exists = (PROJECT_ROOT / rel).exists()
        print(f"{'OK' if exists else 'MISSING':7} {name:10} {rel}")
        failed += not exists
    print("NOTE: File presence only. No DRVFuzz, Spike, Ollama or DUT run was performed.")
    return 1 if failed else 0

def route(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(prog="fusiondv.py route", description="Deterministic goal-to-backend classification; NOT LLM routing and does not execute a backend")
    parser.add_argument("--goal", required=True)
    a = parser.parse_args(argv)
    data = {"DIV_OVERFLOW", "DIV_BY_ZERO_NONZERO", "REM_OVERFLOW", "REM_BY_ZERO_NEGATIVE"}
    if a.goal in data:
        print(f"goal={a.goal}; strategy=DATA; backend=DRVFuzz; execution=NOT_RUN")
    elif a.goal == "LW_ADD_ADJACENT_RAW":
        print(f"goal={a.goal}; strategy=SEQUENCE; backend=RISCV-DV PyFlow hazard (experimental); execution=NOT_RUN")
    else:
        print(f"Unknown goal: {a.goal}. No backend executed.", file=sys.stderr)
        return 2
    print("This is a deterministic registry lookup, not a multi-strategy Agent benchmark.")
    return 0

def main(argv: list[str] | None = None) -> int:
    args = list(sys.argv[1:] if argv is None else argv)
    if not args or args[0] in ("-h", "--help"):
        print("FusionDV CLI (ISS prototype; no DUT functional coverage)")
        print("Usage: python fusiondv.py <execute|benchmark|agent|sequence|trace|route|doctor> [options]")
        print("Examples:")
        print("  python fusiondv.py doctor")
        print("  python fusiondv.py benchmark --trials 1 --budget 2 --policies fixed_on --fixed-prob 1.0")
        print("  python fusiondv.py benchmark --trials 1 --budget 2 --policies llm")
        print("  python fusiondv.py route --goal LW_ADD_ADJACENT_RAW")
        print("  python3 /mnt/c/Users/kiman/FusionDV/fusiondv.py sequence --help")
        return 0
    command, rest = args[0], args[1:]
    if command == "doctor":
        return doctor()
    if command == "route":
        return route(rest)
    if command not in SUBCOMMANDS:
        print(f"Unknown command {command}. Use --help.", file=sys.stderr)
        return 2
    script = PROJECT_ROOT / SUBCOMMANDS[command]
    if not script.is_file():
        print(f"Missing source file: {script}", file=sys.stderr)
        return 1
    sys.argv = [str(script), *rest]
    try:
        runpy.run_path(str(script), run_name="__main__")
    except SystemExit as exc:
        if isinstance(exc.code, int):
            return exc.code
        return 0 if exc.code is None else 1
    return 0

if __name__ == "__main__":
    sys.exit(main())
