#!/usr/bin/env python3
"""WSL RISCV-DV (pyflow) generator adapter; never fakes generated artifacts.

This script only asserts generation if the upstream RISCV-DV program writes
fresh assembly into an isolated job directory. DUT coverage is never inferred.
"""
from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import os
import re
import shutil
import subprocess
import sys
import uuid
from datetime import datetime, timezone
from pathlib import Path


DEFAULT_REPO = Path.home() / "riscv-tools" / "riscv-dv"
DEFAULT_WORKSPACE = Path.home() / "fusiondv-iss-v04" / "riscvdv-runs"
ALLOWED_TARGETS = ("rv64imc", "rv32imc", "rv32i", "rv64gc")
ALLOWED_TESTS = ("riscv_arithmetic_basic_test", "riscv_rand_instr_test")


def has_module(name):
    try:
        return importlib.util.find_spec(name) is not None
    except (ImportError, ValueError):
        return False


def resolve_repo(repo):
    return Path(repo).expanduser().resolve()


def check_environment(repo):
    repo = resolve_repo(repo)
    checks = {
        "riscvdv_repo": (repo / "run.py").is_file(),
        "riscvdv_pyflow_config": (repo / "yaml" / "simulator.yaml").is_file(),
        "riscvdv_pygen": (repo / "pygen" / "pygen_src").is_dir(),
        "PyYAML_module": has_module("yaml"),
        "bitstring_module": has_module("bitstring"),
        "pyvsc_vsc_module": has_module("vsc"),
        "riscv_gcc": shutil.which("riscv64-unknown-elf-gcc") is not None,
        "riscv_objcopy": shutil.which("riscv64-unknown-elf-objcopy") is not None,
        "spike_iss": (Path.home() / "riscv-tools" / "install" / "bin" / "spike").is_file(),
    }
    return {
        "status": "READY_FOR_GENERATION" if all(checks[k] for k in (
            "riscvdv_repo", "riscvdv_pyflow_config", "riscvdv_pygen",
            "PyYAML_module", "bitstring_module", "pyvsc_vsc_module"
        )) else "MISSING_PREREQUISITES",
        "operation": "preflight",
        "backend": "RISCV_DV_PYFLOW",
        "repository": str(repo),
        "python": sys.executable,
        "python_version": sys.version.split()[0],
        "checks": checks,
        "note": "Preflight is not proof that pyflow works on this Python/repository version.",
    }


def make_command(repo, output_dir, seed, test, target, run_iss=False):
    if test not in ALLOWED_TESTS:
        raise ValueError(f"Unsupported test name: {test}")
    if target not in ALLOWED_TARGETS:
        raise ValueError(f"Unsupported target: {target}")
    if not 0 <= seed <= 2**31 - 1:
        raise ValueError("Seed out of bounds")
    return [
        sys.executable, str(repo / "run.py"),
        "--target", target,
        "--simulator", "pyflow",
        "--test", test,
        "--iterations", "1",
        "--seed", str(seed),
        "--steps", "gen,gcc_compile,iss_sim" if run_iss else "gen",
        "--output", str(output_dir),
    ]


def fresh_assemblies(output_dir):
    """Only files in the newly allocated job directory are eligible."""
    return sorted(
        p for p in output_dir.rglob("*")
        if p.is_file() and p.suffix in (".S", ".s")
        and p.stat().st_size > 0
    )


def run_pyflow(repo, workspace, seed, test, target, run_iss=False, timeout=360):
    repo = resolve_repo(repo)
    workspace = Path(workspace).expanduser().resolve()
    checks = check_environment(repo)
    missing = [k for k in (
        "riscvdv_repo", "riscvdv_pyflow_config", "riscvdv_pygen",
        "PyYAML_module", "bitstring_module", "pyvsc_vsc_module")
        if not checks["checks"][k]]
    if run_iss:
        missing += [k for k in ("riscv_gcc", "riscv_objcopy", "spike_iss")
                    if not checks["checks"][k]]
    if missing:
        return {"status": "MISSING_PREREQUISITES", "operation": "run_iss" if run_iss else "generate",
                "backend": "RISCV_DV_PYFLOW", "missing": missing,
                "repository": str(repo), "note": "No generator was invoked."}

    run_id = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S") + "_" + uuid.uuid4().hex[:8]
    output_dir = workspace / run_id
    # Must be a fresh directory: cannot mistake yesterday's .S for new generation.
    output_dir.mkdir(parents=True, exist_ok=False)
    command = make_command(repo, output_dir, seed, test, target, run_iss)
    environ = os.environ.copy()
    # RISCV-DV's simulator.yaml invokes `python3` rather than sys.executable.
    # Keep upstream pyflow in the same virtualenv as the adapter, if used.
    environ["PATH"] = str(Path(sys.executable).parent) + os.pathsep + environ.get("PATH", "")
    gcc = shutil.which("riscv64-unknown-elf-gcc")
    objcopy = shutil.which("riscv64-unknown-elf-objcopy")
    spike = Path.home() / "riscv-tools" / "install" / "bin" / "spike"
    if gcc:
        environ["RISCV_GCC"] = gcc
    if objcopy:
        environ["RISCV_OBJCOPY"] = objcopy
    if spike.is_file():
        environ["SPIKE_PATH"] = str(spike.parent)
    started = datetime.now(timezone.utc)
    try:
        completed = subprocess.run(
            command, cwd=repo, env=environ, capture_output=True,
            text=True, errors="replace", timeout=timeout, check=False,
        )
    except subprocess.TimeoutExpired as exc:
        return {"status": "ERROR", "backend": "RISCV_DV_PYFLOW", "run_id": run_id,
                "error": f"Generator timed out after {timeout}s",
                "output_dir": str(output_dir)}
    duration = (datetime.now(timezone.utc) - started).total_seconds()
    logfile = output_dir / "fusiondv_driver.log"
    logfile.write_text(
        "COMMAND: " + json.dumps(command) + "\n\nSTDOUT:\n"
        + completed.stdout + "\nSTDERR:\n" + completed.stderr,
        encoding="utf-8"
    )
    assemblies = fresh_assemblies(output_dir)
    examples = [
        {"path": str(p), "bytes": p.stat().st_size,
         "sha256": hashlib.sha256(p.read_bytes()).hexdigest()}
        for p in assemblies[:8]
    ]
    result = {
        "operation": "run_iss" if run_iss else "generate",
        "backend": "RISCV_DV_PYFLOW", "generator_source": "chipsalliance/riscv-dv",
        "run_id": run_id, "seed": seed, "target": target, "test": test,
        "returncode": completed.returncode, "duration_seconds": round(duration, 3),
        "assembly_count": len(assemblies), "assemblies": examples,
        "output_dir": str(output_dir), "driver_log": str(logfile),
        "execution_mode": "RISCV_DV_GENERATION" if not run_iss else "RISCV_DV_ISS_ATTEMPT",
        "dut_coverage_measured": False,
    }
    if completed.returncode != 0:
        result["status"] = "ERROR"
        result["error"] = "RISCV-DV run.py exited unsuccessfully; see driver_log"
    elif not assemblies:
        result["status"] = "ERROR"
        result["error"] = "RISCV-DV returned 0 but no new nonempty .S was found; no generation success claimed"
    elif run_iss:
        # Run.py return code alone is NOT proof of trace availability.
        # Collect actual emitted Spike trace logs to substantiate ISS execution.
        spike_logs = [str(p) for p in output_dir.rglob("*.log")
                      if p.is_file() and ("spike" in str(p).lower()) and p.stat().st_size > 0]
        result["spike_logs"] = spike_logs[:10]
        result["status"] = "ISS_LOGS_FOUND" if spike_logs else "GENERATED_ISS_UNVERIFIED"
        result["note"] = "No coverage HIT inferred. Inspect Spike log and actual instruction trace."
    else:
        result["status"] = "GENERATED"
    (output_dir / "fusiondv_result.json").write_text(
        json.dumps(result, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    return result


def main(argv=None):
    parser = argparse.ArgumentParser(description="Real upstream RISCV-DV pyflow adapter for WSL")
    op = parser.add_mutually_exclusive_group(required=True)
    op.add_argument("--check", action="store_true", help="Show prerequisites, do not generate")
    op.add_argument("--generate", action="store_true", help="Call RISCV-DV real Python generator")
    op.add_argument("--run-iss", action="store_true", help="Try RISCV-DV gen + gcc + Spike")
    parser.add_argument("--repo", default=str(DEFAULT_REPO))
    parser.add_argument("--workspace", default=str(DEFAULT_WORKSPACE))
    parser.add_argument("--seed", type=int, default=42)
    parser.add_argument("--test", choices=ALLOWED_TESTS, default="riscv_arithmetic_basic_test")
    parser.add_argument("--target", choices=ALLOWED_TARGETS, default="rv64imc")
    parser.add_argument("--timeout", type=int, default=360)
    args = parser.parse_args(argv)
    try:
        if args.check:
            result = check_environment(args.repo)
        else:
            result = run_pyflow(args.repo, args.workspace, args.seed,
                                args.test, args.target, run_iss=args.run_iss,
                                timeout=args.timeout)
    except Exception as exc:
        result = {"status": "ERROR", "backend": "RISCV_DV_PYFLOW",
                  "error": f"{type(exc).__name__}: {exc}"}
    # Single-line JSON, suited for Windows WSL bridge.
    print(json.dumps(result, ensure_ascii=False))
    return 0 if result["status"] in ("GENERATED", "ISS_LOGS_FOUND",
                                      "GENERATED_ISS_UNVERIFIED", "READY_FOR_GENERATION",
                                      "MISSING_PREREQUISITES") else 1


if __name__ == "__main__":
    sys.exit(main())
