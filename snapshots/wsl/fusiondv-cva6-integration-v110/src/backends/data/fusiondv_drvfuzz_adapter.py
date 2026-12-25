#!/usr/bin/env python3
"""FusionDV DRVFuzz DATA-backend adapter (Ubuntu/WSL2).

Runs unmodified DRVFuzz's generator and its built-in SDModel (when enabled).
Works around a verified older-binutils -march incompatibility by assembling
DRVFuzz's *original preprocessed Assembly* under a compatible RV64 ISA string.
Executes on Spike and invokes the existing FusionDV ISS trace checker.

This is NOT DUT functional coverage or a replacement for DRVFuzz's fuzzing.
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import subprocess
import sys
import uuid
from pathlib import Path

DEFAULT_REPO = Path.home() / "riscv-tools/DRVFuzz/DRVFuzz"
DEFAULT_CHECKER = Path(__file__).resolve().parents[2] / "oracles/fusiondv_trace_checker.py"
DEFAULT_SPIKE = Path.home() / "riscv-tools/install/bin/spike"
# This ISA spelling assembled the original BOOM-v3 generated program in WSL.
COMPAT_MARCH = "rv64imafdc_zicsr_zifencei_zba_zbb_zbs_zfa"
GOALS = (
    "DIV_OVERFLOW",
    "DIV_BY_ZERO_NONZERO",
    "REM_OVERFLOW",
    "REM_BY_ZERO_NEGATIVE",
)


class PipelineError(RuntimeError):
    pass


def step(name: str, argv: list[str], log_path: Path, timeout: int = 900) -> int:
    print(f"[{name}] Running...", flush=True)
    with log_path.open("w", encoding="utf-8") as stream:
        stream.write("COMMAND: " + " ".join(argv) + "\n\n")
        stream.flush()
        try:
            completed = subprocess.run(
                argv, stdout=stream, stderr=subprocess.STDOUT,
                timeout=timeout, check=False,
            )
        except subprocess.TimeoutExpired as exc:
            raise PipelineError(f"{name}: timeout after {timeout}s; see {log_path}") from exc
    print(f"[{name}] Exit code: {completed.returncode}", flush=True)
    return completed.returncode


def require_ok(name: str, argv: list[str], log_path: Path, timeout: int = 900) -> None:
    code = step(name, argv, log_path, timeout)
    if code != 0:
        tail = "\n".join(log_path.read_text(errors="replace").splitlines()[-12:])
        raise PipelineError(f"{name}: exit {code}; log={log_path}\n{tail}")


def tohost_written(trace: Path, elf: Path) -> tuple[bool, str | None]:
    nm = subprocess.run(
        ["riscv64-unknown-elf-nm", str(elf)],
        capture_output=True, text=True, check=True,
    ).stdout
    match = re.search(r"(?m)^([0-9a-fA-F]+)\s+\w\s+tohost$", nm)
    if not match:
        raise PipelineError("ELF does not contain a 'tohost' symbol")
    addr = f"0x{int(match.group(1), 16):016x}"
    pattern = re.compile(r"\bmem\s+" + re.escape(addr) + r"\s+0x0*1\b", re.IGNORECASE)
    with trace.open(encoding="utf-8", errors="replace") as f:
        for line in f:
            if pattern.search(line):
                return True, addr
    return False, addr


def read_summary(log_path: Path) -> tuple[dict[str, str], dict[str, int | dict]]:
    s = log_path.read_text(encoding="utf-8", errors="replace")
    statuses: dict[str, str] = {}
    for goal in GOALS:
        m = re.search(rf"(?m)^{re.escape(goal)}:\s+(HIT|MISS)\b", s)
        statuses[goal] = m.group(1) if m else "UNKNOWN"
    metrics: dict[str, int | dict] = {}
    for label, key in [
        ("Instruction log entries", "instruction_log_entries"),
        ("Independent ISA results checked", "isa_results_checked"),
        ("ISA result mismatches", "isa_result_mismatches"),
        ("Unknown operand events", "unknown_operand_events"),
    ]:
        m = re.search(rf"(?m)^{re.escape(label)}:\s*(\d+)", s)
        if m:
            metrics[key] = int(m.group(1))
    return statuses, metrics


def main() -> int:
    parser = argparse.ArgumentParser(description="Run DRVFuzz SDModel -> ELF -> Spike -> ISS feedback")
    parser.add_argument("--repo", type=Path, default=DEFAULT_REPO)
    parser.add_argument("--checker", type=Path, default=DEFAULT_CHECKER)
    parser.add_argument("--spike", type=Path, default=DEFAULT_SPIKE)
    parser.add_argument("--sdmodel", action="store_true", help="Enable DRVFuzz's original SDModel")
    parser.add_argument("--sdmodel-probability", type=float, default=0.5)
    parser.add_argument("--goal", choices=GOALS, default="DIV_OVERFLOW",
                        help="Goal to report; does NOT force DRVFuzz to target it")
    parser.add_argument("--run-dir", type=Path, default=None)
    parser.add_argument("--spike-timeout", type=int, default=30)
    args = parser.parse_args()

    if not (0 <= args.sdmodel_probability <= 1):
        parser.error("--sdmodel-probability must be between 0 and 1")
    if args.spike_timeout < 1:
        parser.error("--spike-timeout must be >= 1")

    run_id = dt.datetime.now().strftime("%Y%m%d_%H%M%S") + "_" + uuid.uuid4().hex[:6]
    run_dir = (args.run_dir or Path.home() / "fusiondv-drvfuzz" / "adapter-runs" / run_id).resolve()
    if run_dir.exists() and any(run_dir.iterdir()):
        parser.error(f"--run-dir is not empty: {run_dir}")
    run_dir.mkdir(parents=True, exist_ok=True)
    repo = args.repo.expanduser().resolve()

    result: dict = {
        "backend": "DRVFuzz", "strategy": "DATA",
        "generation_profile": "boom-v3", "execution_backend": "Spike",
        "sdmodel": args.sdmodel,
        "sdmodel_probability": args.sdmodel_probability if args.sdmodel else None,
        "goal_focus_metadata_only": args.goal,
        "run_dir": str(run_dir),
        "feedback_type": "ISS-level trace checking; no DUT coverage measured",
        "compat_assembly_march": COMPAT_MARCH,
        "status": "ERROR",
    }
    try:
        binary = repo / "target/release/DRVFuzz"
        config = repo / "configs/rv64.toml"
        for expected in (binary, config, args.spike, args.checker):
            if not expected.is_file():
                raise PipelineError(f"Required file not found: {expected}")

        generate = [str(binary), "generate", "--config", str(config),
                    "--riscv-impl", "boom-v3", "--isa", "rv64",
                    "--run-dir", str(run_dir)]
        if args.sdmodel:
            generate.extend(["--sdmodel", "--sdmodel-probability",
                             str(args.sdmodel_probability)])
        gen_log = run_dir / "01_drvfuzz_generate.log"
        gen_code = step("DRVFuzz generation", generate, gen_log)
        result["drvfuzz_cli_exit_code"] = gen_code

        original_asm = run_dir / "program.s"
        if not original_asm.is_file():
            raise PipelineError(f"DRVFuzz did not produce {original_asm}; see {gen_log}")
        if gen_code != 0:
            # DRVFuzz's generation is complete in this specific known failure:
            # GCC preprocessed .S -> .s, but its original -march fails in GNU as.
            log_text = gen_log.read_text(encoding="utf-8", errors="replace")
            known_compat_failure = (
                'stage: "assembling"' in log_text
                and ("unknown prefixed ISA extension" in log_text
                     or "cannot find default versions" in log_text)
            )
            if not known_compat_failure:
                raise PipelineError(f"DRVFuzz returned {gen_code} for an unrecognized reason; see {gen_log}")
            result["compatibility_fallback_reason"] = "known -march assembler incompatibility"
            print("[compat] Using DRVFuzz's original preprocessed program.s with verified ISA spelling")
        else:
            result["compatibility_fallback_reason"] = "adapter uses a toolchain-compatible ISA spelling"

        obj = run_dir / "program_compat.o"
        elf = run_dir / "program_compat.elf"
        require_ok("GNU assembler", ["riscv64-unknown-elf-as", f"-march={COMPAT_MARCH}",
                                     "-mabi=lp64d", "-g", str(original_asm),
                                     "-o", str(obj)], run_dir / "02_assemble.log")
        require_ok("GNU linker", ["riscv64-unknown-elf-ld", "-m", "elf64lriscv",
                                  "--no-relax", "-T", str(run_dir / "program.ld"),
                                  str(obj), "-o", str(elf)], run_dir / "03_link.log")

        trace = run_dir / "program_compat.spike.trace"
        require_ok("Spike execution", [str(args.spike), f"--isa={COMPAT_MARCH}",
                                       "-l", "--log-commits", f"--log={trace}",
                                       str(elf)], run_dir / "04_spike.log", args.spike_timeout)
        if not trace.is_file():
            raise PipelineError("Spike returned success but generated no trace")
        signaled_exit, tohost_addr = tohost_written(trace, elf)
        result["tohost_address"] = tohost_addr
        result["tohost_exit_signal"] = signaled_exit
        if not signaled_exit:
            raise PipelineError("Trace lacks expected tohost=1 completion signal")

        feedback = run_dir / "trace_feedback_drvfuzz.json"
        log_check = run_dir / "05_trace_checker.log"
        require_ok("ISS trace checker", [sys.executable, str(args.checker),
                                          "--trace", str(trace),
                                          "--output", str(feedback), "--summary"], log_check)
        statuses, metrics = read_summary(log_check)
        result.update({
            "status": "OK", "goals": statuses, "metrics": metrics,
            "target_goal_status": statuses[args.goal],
            "trace": str(trace), "elf": str(elf),
            "feedback_json": str(feedback),
        })
        if feedback.is_file():
            try:
                result["raw_checker_feedback"] = json.loads(feedback.read_text(encoding="utf-8"))
            except json.JSONDecodeError:
                result["raw_checker_feedback_note"] = "feedback file is not valid JSON"
        print("=== ISS GOALS ===")
        for goal, status in statuses.items():
            print(f"  {goal}: {status}")
        print("NOTE: ISS-level only; NO DUT functional coverage measured.")
    except (OSError, PipelineError, subprocess.CalledProcessError) as exc:
        result["error"] = str(exc)
        print(f"ERROR: {exc}", file=sys.stderr)
    finally:
        summary = run_dir / "fusiondv_result.json"
        summary.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"RESULT_JSON={summary}")
    return 0 if result["status"] == "OK" else 1


if __name__ == "__main__":
    sys.exit(main())
