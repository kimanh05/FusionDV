#!/usr/bin/env python3
"""WSL: parametric directed test generator + real RISC-V GCC/Spike + v0.4 ISS checker."""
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

GOALS = {"DIV_OVERFLOW", "DIV_BY_ZERO_NONZERO", "REM_OVERFLOW", "REM_BY_ZERO_NEGATIVE"}
OPCODES = {"div", "rem"}
LHS = {"int_min": -(1 << 63), "negative_12345": -12345, "positive_1234": 1234}
RHS = {"minus_one": -1, "zero": 0, "three": 3}
ROOT = Path.home() / "fusiondv-iss-v06" / "runs"
SPIKE = Path.home() / "riscv-tools" / "install" / "bin" / "spike"

LINKER = """ENTRY(_start)
PHDRS { text PT_LOAD FLAGS(5); data PT_LOAD FLAGS(6); }
SECTIONS {
  . = 0x80000000;
  .text : { *(.text) *(.text.*) } :text
  .rodata : { *(.rodata) *(.rodata.*) } :text
  . = ALIGN(4096);
  .data : { *(.data) *(.data.*) } :data
  .tohost : { *(.tohost) } :data
  .bss (NOLOAD) : { *(.bss) *(.bss.*) *(COMMON) } :data
}
"""


def validate_request(req: dict) -> None:
    if not isinstance(req, dict) or req.get("goal_id") not in GOALS:
        raise ValueError("Unknown goal_id")
    if req.get("opcode") not in OPCODES or req.get("lhs") not in LHS or req.get("rhs") not in RHS:
        raise ValueError("Unsupported opcode or operand profile")
    if not re.fullmatch(r"[0-9]{8}T[0-9]{6}_[a-f0-9]{6}", str(req.get("run_id", ""))):
        raise ValueError("Invalid run_id")
    if type(req.get("attempt")) is not int or not 1 <= req["attempt"] <= 4:
        raise ValueError("Invalid attempt")


def asm_text(opcode: str, lhs: int, rhs: int) -> str:
    # Values are validated through the allowlist before interpolation.
    return f""".section .text
.globl _start
.option norvc
.option norelax
_start:
    li t0, {lhs}
    li t1, {rhs}
    {opcode} t2, t0, t1
    li a0, 1
    la t3, tohost
    sd a0, 0(t3)
1:
    j 1b
.section .tohost, "aw", @progbits
.p2align 6
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""


def run_checked(argv: list[str], timeout: int) -> None:
    try:
        p = subprocess.run(argv, text=True, capture_output=True, timeout=timeout, check=False)
    except subprocess.TimeoutExpired as exc:
        raise RuntimeError(f"Timeout after {timeout} seconds: {argv[0]}") from exc
    if p.returncode:
        raise RuntimeError(f"Command failed rc={p.returncode} {argv[0]} stderr={p.stderr[-1200:]}")


def load_checker(path: Path):
    if not path.is_file():
        raise FileNotFoundError(f"Missing checker: {path}")
    spec = importlib.util.spec_from_file_location("fdv_checker_v04", path)
    if spec is None or spec.loader is None:
        raise RuntimeError("Checker import failed")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def process(req: dict, checker_path: Path) -> dict:
    validate_request(req)
    gcc = shutil.which("riscv64-unknown-elf-gcc")
    if not gcc or not SPIKE.is_file():
        raise FileNotFoundError("Missing RISC-V GCC or Spike")
    directory = ROOT / req["run_id"] / req["goal_id"] / f"attempt_{req['attempt']:02d}"
    directory.mkdir(parents=True, exist_ok=False)
    assembly = directory / "program.S"
    linker = directory / "linker.ld"
    elf = directory / "program.elf"
    trace = directory / "spike.trace"
    feedback_file = directory / "feedback.json"
    assembly.write_text(asm_text(req["opcode"], LHS[req["lhs"]], RHS[req["rhs"]]), encoding="utf-8")
    linker.write_text(LINKER, encoding="utf-8")
    run_checked([gcc, "-march=rv64imac", "-mabi=lp64", "-mcmodel=medany",
                 "-nostdlib", "-nostartfiles", "-Wl,-T," + str(linker),
                 "-Wl,--no-relax", "-o", str(elf), str(assembly)], timeout=30)
    run_checked([str(SPIKE), "--isa=rv64imac", "-l", "--log-commits", f"--log={trace}", str(elf)], timeout=30)
    if not trace.is_file() or trace.stat().st_size == 0:
        raise RuntimeError("Spike produced no nonempty trace")
    checker_result = load_checker(checker_path).analyze(trace)
    if checker_result.get("status") != "TRACE_ANALYZED":
        raise RuntimeError("Trace checker could not analyze output")
    one = checker_result["goals"][req["goal_id"]]
    observed = one["matching_retired_instructions"]
    verified = one["oracle_pass_count"]
    errors = checker_result["oracle_failure_count"]
    # Never claim HIT when observed result has an ISA mismatch or cannot be verified.
    if errors:
        status = "FAIL"
    elif observed == 0:
        status = "MISS"
    elif verified == 0:
        status = "UNVERIFIED"
    else:
        status = "HIT"
    answer = {"status": status, "goal_id": req["goal_id"], "plan": {
                 "opcode": req["opcode"], "lhs": req["lhs"], "rhs": req["rhs"]},
              "execution_mode": "SPIKE_ISS", "testcase_source": "PYTHON_DIRECTED_GENERATOR",
              "observed_events": observed, "oracle_verified_events": verified,
              "oracle_mismatches": errors, "assembly": str(assembly), "elf": str(elf),
              "trace": str(trace), "checker_feedback": str(feedback_file),
              "dut_rtl_executed": False, "dut_coverage_measured": False}
    feedback_file.write_text(json.dumps({"summary": answer, "checker": checker_result}, indent=2) + "\n", encoding="utf-8")
    return answer


def main():
    ap = argparse.ArgumentParser(description="FusionDV v0.6 separate directed ISS worker")
    ap.add_argument("--checker", type=Path, required=True)
    args = ap.parse_args()
    try:
        req = json.load(sys.stdin)
        print(json.dumps(process(req, args.checker), ensure_ascii=False))
        return 0
    except Exception as exc:
        print(json.dumps({"status": "ERROR", "error": f"{type(exc).__name__}: {exc}"}))
        return 1


if __name__ == "__main__":
    sys.exit(main())
