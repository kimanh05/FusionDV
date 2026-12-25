#!/usr/bin/env python3
"""FusionDV v0.9.1, phase 1: REAL RISCV-DV/PyFlow sequence backend + Spike feedback.

Supports:
  prepare     - writes a dedicated RISCV-DV testlist (uses ORIGINAL PyFlow streams)
  generate    - invokes RISCV-DV `run.py --steps gen`; DOES NOT imply ISS HIT
  check-trace - detects consecutive retired LW -> ADD RAW with a trace-level
                arithmetic self-consistency check in a Spike --log-commits trace

Run in Ubuntu WSL2. No DUT, no RTL coverage, no SimFuzz implementation.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import time
from dataclasses import dataclass, field
from pathlib import Path

TEST_NAME = "fusiondv_sequence_hazard_test"
MASK64 = (1 << 64) - 1
# Standard integer register names/aliases from RISC-V ABI.
ABI = ["zero", "ra", "sp", "gp", "tp", "t0", "t1", "t2", "s0", "s1", "a0", "a1",
       "a2", "a3", "a4", "a5", "a6", "a7", "s2", "s3", "s4", "s5", "s6", "s7",
       "s8", "s9", "s10", "s11", "t3", "t4", "t5", "t6"]
REGS = {f"x{i}": i for i in range(32)}
REGS.update({name: i for i, name in enumerate(ABI)})
REGS["fp"] = 8

INST = re.compile(r"^core\s+(\d+):\s+0x([0-9a-fA-F]+)\s+\(0x[0-9a-fA-F]+\)\s+([a-z][a-z0-9._]*)\s*(.*)$")
COMMIT = re.compile(r"^core\s+(\d+):\s+3\s+0x([0-9a-fA-F]+)\s+\(0x[0-9a-fA-F]+\)(?:\s+(.*))?$")
WRITE = re.compile(r"(?:^|\s)x(\d{1,2})\s+0x([0-9a-fA-F]+)(?=\s|$)")


@dataclass
class Inst:
    hart: int
    pc: int
    op: str
    operands: str
    committed: bool = False
    writes: list[tuple[int, int]] = field(default_factory=list)
    before: dict[int, int] = field(default_factory=dict)


def regno(token: str) -> int | None:
    return REGS.get(token.strip().lower())


def parse_commit_log(trace: Path) -> dict[int, list[Inst]]:
    instructions: list[Inst] = []
    pending: dict[int, Inst] = {}
    with trace.open(encoding="utf-8", errors="replace") as f:
        for line in f:
            m = INST.match(line)
            if m:
                hart, pc = int(m.group(1)), int(m.group(2), 16)
                entry = Inst(hart=hart, pc=pc, op=m.group(3), operands=m.group(4).strip())
                instructions.append(entry)
                pending[hart] = entry
                continue
            c = COMMIT.match(line)
            if c:
                hart, pc = int(c.group(1)), int(c.group(2), 16)
                entry = pending.get(hart)
                if entry is None or entry.pc != pc:
                    continue
                entry.committed = True
                for w in WRITE.finditer(c.group(3) or ""):
                    idx = int(w.group(1))
                    if 0 <= idx <= 31:
                        entry.writes.append((idx, int(w.group(2), 16) & MASK64))
    result: dict[int, list[Inst]] = {}
    for entry in instructions:
        result.setdefault(entry.hart, []).append(entry)
    # A register value is known only if we saw a preceding commit write;
    # initial registers are not assumed to be zero except x0.
    for hart, entries in result.items():
        register_values = {0: 0}
        for entry in entries:
            entry.before = register_values.copy()
            if entry.committed:
                for idx, val in entry.writes:
                    if idx != 0:
                        register_values[idx] = val
    return result


def first_register(operands: str) -> int | None:
    parts = [x.strip() for x in operands.split(",")]
    return regno(parts[0]) if parts else None


def analyze(trace: Path) -> dict:
    per_hart = parse_commit_log(trace)
    observed = []
    checked = []
    invalid = []
    lw_count = 0
    add_count = 0
    for hart, instructions in per_hart.items():
        for i, lw in enumerate(instructions):
            if lw.op != "lw" or not lw.committed:
                continue
            lw_count += 1
            if i + 1 >= len(instructions):
                continue
            add = instructions[i + 1]
            if add.op != "add" or not add.committed or add.pc != lw.pc + 4:
                continue
            add_count += 1
            load_rd = first_register(lw.operands)
            a = [p.strip().lower() for p in add.operands.split(",")]
            if load_rd in (None, 0) or len(a) != 3:
                continue
            rd, rs1, rs2 = (regno(v) for v in a)
            if rd is None or rs1 is None or rs2 is None:
                continue
            if load_rd not in (rs1, rs2):
                continue
            load_values = [val for idx, val in lw.writes if idx == load_rd]
            record = {"hart": hart, "lw_pc": f"0x{lw.pc:016x}",
                      "add_pc": f"0x{add.pc:016x}", "lw": f"lw {lw.operands}",
                      "add": f"add {add.operands}", "load_rd": f"x{load_rd}"}
            observed.append(record)
            # Structural HIT alone is insufficient. Require the LW register
            # commit and a trace-local arithmetic consistency check on ADD.
            if not load_values:
                record["oracle_note"] = "No visible LW rd writeback"
                continue
            values = lw.before.copy()
            values[load_rd] = load_values[-1]
            if rs1 not in values or rs2 not in values:
                record["oracle_note"] = "Other ADD input was never observed in register commits"
                continue
            expected = (values[rs1] + values[rs2]) & MASK64
            add_values = [val for idx, val in add.writes if idx == rd]
            if rd == 0:
                record["oracle_note"] = "ADD destination x0 has no architectural writeback"
                continue
            if not add_values:
                record["oracle_note"] = "No visible ADD destination writeback"
                continue
            record["expected_add"] = f"0x{expected:016x}"
            record["observed_add"] = f"0x{add_values[-1]:016x}"
            if add_values[-1] == expected:
                checked.append(record)
            else:
                invalid.append(record)
    status = ("FAIL" if invalid else "HIT" if checked else
              "OBSERVED_UNVERIFIED" if observed else "MISS")
    return {"goal_id": "LW_ADD_ADJACENT_RAW", "status": status,
            "execution_mode": "SPIKE_ISS_TRACE_ONLY", "dut_coverage_measured": False,
            "validation_scope": "Register-data self-consistency within Spike commit trace, NOT independent DUT oracle",
            "total_executed_instructions": sum(len(entries) for entries in per_hart.values()),
            "retired_lw": lw_count, "retired_add_after_lw": add_count,
            "observed_raw_pairs": len(observed), "trace_consistent_pairs": len(checked),
            "inconsistent_pairs": len(invalid), "examples": observed[:15],
            "trace_file": str(trace.resolve())}


def prepare(output: Path, *, instr_cnt: int, hazard_ratio: int,
            loadstore_ratio: int, profile: str = "hazard") -> None:
    # Use ONLY streams registered in upstream PyFlow factory.
    # The old profile included unsupported riscv_hazard_instr_stream.
    if not 200 <= instr_cnt <= 10000:
        raise ValueError("instr_cnt must be in [200, 10000]")
    for value in (hazard_ratio, loadstore_ratio):
        if not 1 <= value <= 200:
            raise ValueError("stream ratios must be in [1, 200] out of 1000")
    if profile == "hazard":
        streams = [("riscv_load_store_hazard_instr_stream", hazard_ratio)]
    elif profile == "random":
        streams = [("riscv_load_store_rand_instr_stream", loadstore_ratio)]
    elif profile == "combined":
        streams = [("riscv_load_store_hazard_instr_stream", hazard_ratio),
                   ("riscv_load_store_rand_instr_stream", loadstore_ratio)]
    else:
        raise ValueError("profile must be hazard, random, or combined")
    for name, ratio in streams:
        count = instr_cnt * ratio // 1000
        if count < 1:
            raise ValueError(f"{name}: ratio too small, would insert zero streams")
    opts = [f"    +instr_cnt={instr_cnt}", "    +num_of_sub_program=0"]
    opts += [f"    +directed_instr_{i}={name},{ratio}" for i, (name, ratio) in enumerate(streams)]
    opts += ["    +no_fence=1", "    +boot_mode=m", "    +no_csr_instr=1"]
    text = (f"- test: {TEST_NAME}\n"
            "  description: >\n"
            "    FusionDV sequence smoke test using original RISCV-DV PyFlow streams.\n"
            "  iterations: 1\n"
            "  gen_test: riscv_instr_base_test\n"
            "  rtl_test: core_base_test\n"
            "  gen_opts: >\n" + "\n".join(opts) + "\n")
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(text, encoding="utf-8")
    print(f"CREATED: {output.resolve()}")
    print(f"Profile: {profile}; instr_cnt={instr_cnt}; streams={streams}")
    print("NOTE: Generation only; cannot guarantee LW->ADD RAW HIT.")


def generate(args) -> int:
    repo = args.repo.expanduser().resolve()
    config = args.testlist.expanduser().resolve()
    output = args.output.expanduser().resolve()
    # Do not resolve the venv/bin/python symlink to /usr/bin/python3.12.
    executable = args.pyflow_python.expanduser().absolute()
    for p in (repo / "run.py", config, executable):
        if not p.is_file():
            raise FileNotFoundError(p)
    # Fail fast if any configured directed stream is not in installed PyFlow factory.
    factory_py = repo / "pygen/pygen_src/riscv_utils.py"
    if factory_py.is_file():
        factory_text = factory_py.read_text(encoding="utf-8", errors="replace")
        for name in re.findall(r"\+directed_instr_\d+=([A-Za-z_][A-Za-z_0-9]*),\d+", config.read_text()):
            if not re.search(r'["\']' + re.escape(name) + r'["\']\s*:', factory_text):
                raise ValueError(f"Directed stream {name} is absent from {factory_py}")
    if output.exists() and any(output.iterdir()):
        raise ValueError(f"Output directory not empty: {output}")
    command = [str(executable), str(repo / "run.py"), "--simulator", "pyflow",
               "--target", "rv64imc", "--testlist", str(config),
               "--test", TEST_NAME, "--iterations", "1", "--steps", "gen",
               "--seed", str(args.seed), "--output", str(output),
               "--gen_timeout", str(args.timeout)]
    print("Running ORIGINAL RISCV-DV PyFlow generator...")
    print(" ".join(command), flush=True)
    start = time.monotonic()
    try:
        import os
        env = os.environ.copy()
        env["VIRTUAL_ENV"] = str(executable.parent.parent)
        env["PATH"] = str(executable.parent) + os.pathsep + env.get("PATH", "")
        proc = subprocess.run(command, cwd=repo, timeout=args.timeout + 120, check=False, env=env)
    except subprocess.TimeoutExpired:
        print("GENERATION_TIMEOUT", file=sys.stderr)
        return 124
    print(f"Generator exit code: {proc.returncode}")
    files = sorted(output.rglob("*.S")) if output.is_dir() else []
    print(f"Generated Assembly files: {len(files)}; elapsed {time.monotonic()-start:.1f}s")
    for f in files[:8]:
        print(f"  {f} ({f.stat().st_size} bytes)")
    print("GENERATION_ONLY; no Spike execution, no goal HIT, no DUT coverage.")
    return 0 if proc.returncode == 0 and files else (proc.returncode or 2)


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="FusionDV v0.9 real RISCV-DV PyFlow SEQUENCE preparation and Spike trace checking")
    sub = parser.add_subparsers(dest="command", required=True)
    prep = sub.add_parser("prepare", help="Write independent YAML configuration without changing RISCV-DV source")
    prep.add_argument("--output", type=Path, default=Path.home() / "fusiondv-iss-v09/sequence_testlist.yaml")
    prep.add_argument("--instr-cnt", type=int, default=300)
    prep.add_argument("--hazard-ratio", type=int, default=4)
    prep.add_argument("--loadstore-ratio", type=int, default=4)
    prep.add_argument("--profile", choices=["hazard", "random", "combined"], default="hazard")
    gen = sub.add_parser("generate", help="Run real PyFlow generator (generation only)")
    gen.add_argument("--repo", type=Path, default=Path.home() / "riscv-tools/riscv-dv")
    gen.add_argument("--testlist", type=Path, default=Path.home() / "fusiondv-iss-v09/sequence_testlist.yaml")
    gen.add_argument("--pyflow-python", type=Path, default=Path.home() / "riscv-tools/dvvenv/bin/python")
    gen.add_argument("--output", type=Path, default=Path.home() / "fusiondv-iss-v09/sequence_smoke_v091_seed42")
    gen.add_argument("--seed", type=int, default=42)
    gen.add_argument("--timeout", type=int, default=240)
    trace = sub.add_parser("check-trace", help="Analyze committed LW->ADD RAW on existing Spike trace")
    trace.add_argument("--trace", required=True, type=Path)
    trace.add_argument("--output", type=Path)
    opts = parser.parse_args(argv)
    try:
        if opts.command == "prepare":
            prepare(opts.output, instr_cnt=opts.instr_cnt,
                    hazard_ratio=opts.hazard_ratio, loadstore_ratio=opts.loadstore_ratio,
                    profile=opts.profile)
            return 0
        if opts.command == "generate":
            return generate(opts)
        if opts.command == "check-trace":
            if not opts.trace.is_file():
                raise FileNotFoundError(opts.trace)
            result = analyze(opts.trace)
            payload = json.dumps(result, ensure_ascii=False, indent=2)
            print(payload)
            if opts.output:
                opts.output.parent.mkdir(parents=True, exist_ok=True)
                opts.output.write_text(payload + "\n", encoding="utf-8")
            return 2 if result["status"] == "FAIL" else 0
    except (OSError, ValueError) as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1
    return 1


if __name__ == "__main__":
    sys.exit(main())
