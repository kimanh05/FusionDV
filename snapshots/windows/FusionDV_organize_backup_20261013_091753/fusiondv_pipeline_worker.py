#!/usr/bin/env python3
"""WSL worker: real RISCV-DV output -> RISC-V GCC -> Spike -> trace checker.

This measures user-defined ISS trace conditions, NOT DUT RTL coverage.
Does not claim adaptive LLM selection or targeted upstream generation.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import importlib.util
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import uuid

RUN_ID_PATTERN = re.compile(r"^[0-9]{8}T[0-9]{6}_[a-fA-F0-9]{8}$")
DEFAULT_RUNS_ROOT = Path.home() / "fusiondv-iss-v04" / "riscvdv-runs"
DEFAULT_REPO = Path.home() / "riscv-tools" / "riscv-dv"
DEFAULT_SPIKE = Path.home() / "riscv-tools" / "install" / "bin" / "spike"
GOAL_NAMES = (
    "DIV_OVERFLOW", "DIV_BY_ZERO_NONZERO",
    "REM_OVERFLOW", "REM_BY_ZERO_NEGATIVE",
)


def run_checked(command: list[str], *, timeout: int, cwd: Path | None = None):
    try:
        proc = subprocess.run(command, cwd=cwd, text=True, capture_output=True,
                              errors="replace", timeout=timeout, check=False)
    except subprocess.TimeoutExpired as exc:
        raise RuntimeError(f"Timeout ({timeout}s): {command[0]}") from exc
    if proc.returncode != 0:
        raise RuntimeError(
            f"Command failed (rc={proc.returncode}): {command[0]}\n"
            f"stderr: {proc.stderr[-1600:]}\nstdout: {proc.stdout[-600:]}"
        )
    return proc


def resolve_run_dir(runs_root: Path, run_id: str) -> Path:
    if not RUN_ID_PATTERN.fullmatch(run_id):
        raise ValueError("Invalid RISCV-DV run ID")
    path = runs_root / run_id
    if not path.is_dir():
        raise FileNotFoundError(f"RISCV-DV run directory not found: {path}")
    return path


def generate_fresh(generator: Path, repo: Path, runs_root: Path, seed: int,
                   test: str, target: str, generator_timeout: int) -> tuple[Path, dict]:
    if not generator.is_file():
        raise FileNotFoundError(f"Missing upstream generator adapter: {generator}")
    cmd = [sys.executable, str(generator), "--generate", "--repo", str(repo),
           "--workspace", str(runs_root), "--seed", str(seed),
           "--test", test, "--target", target, "--timeout", str(generator_timeout)]
    result = run_checked(cmd, timeout=generator_timeout + 30)
    try:
        response = json.loads(result.stdout.strip().splitlines()[-1])
    except (IndexError, ValueError) as exc:
        raise RuntimeError("Generator did not return JSON: " + result.stdout[-800:]) from exc
    if response.get("status") != "GENERATED" or not response.get("assemblies"):
        raise RuntimeError("Upstream RISCV-DV did not generate Assembly: " + json.dumps(response)[-1200:])
    directory = Path(response["output_dir"])
    if not directory.is_dir() or not directory.is_relative_to(runs_root.resolve()):
        raise RuntimeError("Generator output outside expected workspace")
    return directory, response


def pick_assembly(run_dir: Path) -> Path:
    candidates = sorted(p for p in (run_dir / "asm_test").glob("*.S") if p.stat().st_size)
    if len(candidates) != 1:
        raise RuntimeError(f"Expected exactly one nonempty .S in asm_test, got {len(candidates)}")
    return candidates[0]


def load_checker(checker: Path):
    if not checker.is_file():
        raise FileNotFoundError(f"Missing trace checker: {checker}")
    spec = importlib.util.spec_from_file_location("fusiondv_v04_checker", checker)
    if spec is None or spec.loader is None:
        raise RuntimeError("Could not import trace checker")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    if not hasattr(module, "analyze"):
        raise RuntimeError("Checker does not export analyze(path)")
    return module


def summarize(checker_result: dict) -> dict:
    goals = {}
    for name in GOAL_NAMES:
        goal = checker_result["goals"][name]
        events = goal["matching_retired_instructions"]
        verified = goal["oracle_pass_count"]
        if verified > events:
            raise ValueError("Invalid checker output: verified > observed")
        goals[name] = {
            "iss_condition": goal["iss_goal_condition"],
            "matching_retired_events": events,
            "oracle_verified_events": verified,
            "not_verified_events": events - verified,
        }
    return {
        "goals": goals,
        "iss_goal_hits": sum(x["iss_condition"] == "HIT" for x in goals.values()),
        "iss_goal_misses": sum(x["iss_condition"] == "MISS" for x in goals.values()),
        "oracle_checks": checker_result["oracle_checked_instructions"],
        "oracle_mismatches": checker_result["oracle_failure_count"],
        "unknown_operands": checker_result["unknown_operand_events"],
        "instruction_log_entries": checker_result["instruction_log_lines"],
        "retired_div_rem": checker_result["retired_div_rem_counts"],
    }


def execute(run_dir: Path, asm: Path, repo: Path, spike: Path,
            checker: Path, timeout: int, generation: dict | None):
    gcc = shutil.which("riscv64-unknown-elf-gcc")
    if not gcc:
        raise RuntimeError("riscv64-unknown-elf-gcc not in PATH")
    if not spike.is_file():
        raise FileNotFoundError(f"Spike binary not found: {spike}")
    if not (repo / "scripts" / "link.ld").is_file():
        raise FileNotFoundError("Missing RISCV-DV linker script")
    for include in ("user_define.h", "user_init.s"):
        if not (repo / "user_extension" / include).is_file():
            raise FileNotFoundError(f"Missing RISCV-DV user_extension/{include}")

    stamp = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S")
    job = run_dir / "fusiondv_pipeline_v05" / (stamp + "_" + uuid.uuid4().hex[:6])
    job.mkdir(parents=True, exist_ok=False)
    elf = job / "program.elf"
    trace = job / "spike_commit.trace"

    compile_command = [
        gcc, "-static", "-mcmodel=medany", "-fvisibility=hidden",
        "-nostdlib", "-nostartfiles", "-march=rv64imc_zicsr_zifencei",
        "-mabi=lp64", "-I", str(repo / "user_extension"),
        "-T", str(repo / "scripts" / "link.ld"),
        "-Wl,--no-relax", str(asm), "-o", str(elf),
    ]
    compilation = run_checked(compile_command, timeout=timeout)
    (job / "gcc.log").write_text(compilation.stdout + compilation.stderr, encoding="utf-8")
    if not elf.is_file() or elf.stat().st_size == 0:
        raise RuntimeError("GCC returned success but produced no ELF")

    spike_command = [str(spike), "--isa=rv64imc_zicsr_zifencei", "-l",
                     "--log-commits", f"--log={trace}", str(elf)]
    sim = run_checked(spike_command, timeout=timeout)
    (job / "spike_stdout_stderr.log").write_text(sim.stdout + sim.stderr, encoding="utf-8")
    if not trace.is_file() or trace.stat().st_size == 0:
        raise RuntimeError("Spike returned success without a nonempty commit trace")

    raw = load_checker(checker).analyze(trace)
    if raw["status"] != "TRACE_ANALYZED":
        raise RuntimeError("Trace checker did not finish")
    (job / "trace_feedback_full.json").write_text(
        json.dumps(raw, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    summary = summarize(raw)
    response = {
        "status": "ISS_TRACE_ANALYZED" if summary["oracle_mismatches"] == 0
                  else "ISS_TRACE_ORACLE_MISMATCHES",
        "backend": "RISCV_DV_PYFLOW_TO_GCC_SPIKE",
        "execution_mode": "SPIKE_ISS",
        "run_id": run_dir.name,
        "testcase_source": "RISCV_DV_GENERATED_ASSEMBLY",
        "generator_executed_this_call": generation is not None,
        "upstream_generation": generation,
        "assembly": str(asm),
        "elf": str(elf),
        "trace": str(trace),
        "feedback_file": str(job / "trace_feedback_full.json"),
        "job_dir": str(job),
        "summary": summary,
        "dut_rtl_executed": False,
        "dut_coverage_measured": False,
        "adaptive_agent_demonstrated": False,
        "note": "ISS trace goals only; not DUT coverage, not an adaptive LLM experiment.",
    }
    (job / "pipeline_result.json").write_text(
        json.dumps(response, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    return response


def main():
    parser = argparse.ArgumentParser(description="FusionDV real RISCV-DV > GCC > Spike > trace integration")
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument("--reuse-run", help="RISCV-DV v0.4 generated run ID, no regeneration")
    modes.add_argument("--fresh", action="store_true", help="Generate new RISCV-DV Assembly (slow)")
    parser.add_argument("--runs-root", type=Path, default=DEFAULT_RUNS_ROOT)
    parser.add_argument("--repo", type=Path, default=DEFAULT_REPO)
    parser.add_argument("--checker", type=Path, required=True)
    parser.add_argument("--generator", type=Path)
    parser.add_argument("--spike", type=Path, default=DEFAULT_SPIKE)
    parser.add_argument("--seed", type=int, default=42)
    parser.add_argument("--test", choices=["riscv_arithmetic_basic_test", "riscv_rand_instr_test"],
                        default="riscv_arithmetic_basic_test")
    parser.add_argument("--target", choices=["rv64imc"], default="rv64imc")
    parser.add_argument("--timeout", type=int, default=120, help="Timeout for GCC and Spike separately")
    parser.add_argument("--generator-timeout", type=int, default=600)
    args = parser.parse_args()
    try:
        root = args.runs_root.expanduser().resolve()
        repo = args.repo.expanduser().resolve()
        if args.fresh:
            if not args.generator:
                raise ValueError("--generator path required with --fresh")
            run_dir, generated = generate_fresh(
                args.generator, repo, root, args.seed, args.test,
                args.target, args.generator_timeout
            )
        else:
            run_dir, generated = resolve_run_dir(root, args.reuse_run), None
        asm = pick_assembly(run_dir)
        response = execute(run_dir, asm, repo, args.spike.expanduser(),
                           args.checker, args.timeout, generated)
        print(json.dumps(response, ensure_ascii=False))
        return 0
    except Exception as exc:
        print(json.dumps({"status": "ERROR", "execution_mode": "SPIKE_ISS",
                          "error": f"{type(exc).__name__}: {exc}"}, ensure_ascii=False))
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
