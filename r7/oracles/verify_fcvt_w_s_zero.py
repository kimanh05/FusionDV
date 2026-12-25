#!/usr/bin/env python3
"""Dedicated evidence for FCVT_W_S_x_zero after the NaN-boxing fix.

Positive cases convert a properly boxed +0 and -0. Negative cases replay the unboxed
operands behind the false credit: the R7 sampler must stay silent, the R6 sampler must not.
"""
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import cva6_fp_ref as ref
import cva6_oracle as oracle

TARGET = "cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_zero"
R7 = R / "riscv-tools/cva6-pulp-v1.0.0/work-ver-wt-r7/Variane_native_signature"
R6 = R / "riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/Variane_native_signature"
SPIKE = R / "riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/spike"
OUT = R / "r7/oracles/fcvt_w_s_zero"
LINK = "ENTRY(_start)\nSECTIONS {\n  . = 0x80000000;\n  .text : { *(.text.init) *(.text*) }\n  . = ALIGN(0x1000);\n  .tohost : { *(.tohost) }\n}\n"
RM = ("rne", "rtz", "rdn", "rup", "rmm")


def assembly(cases):
    body = []
    for case in cases:
        raw, boxed, rm = case["raw"], case["boxed"], case["rm"]
        bits = raw if boxed else ref.unbox(raw)
        result, flags = ref.float_to_int(bits, "S", "W", rm.upper())
        case.update(expected_result=result, expected_flags=flags)
        move = "fmv.w.x" if boxed else "fmv.d.x"
        body.append(f""" csrw fflags, zero
 li a7, {raw:#x}
 {move} fa5, a7
 fcvt.w.s a0, fa5, {rm}
 csrr t3, fflags
 li t2, {result:#x}
 bne a0, t2, fail
 li t2, {flags:#x}
 bne t3, t2, fail""")
    return (""".option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
""" + "\n".join(body) + """
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
""")


def native(path):
    bins = {}
    for line in path.read_text(errors="replace").splitlines():
        if line.startswith("C '"):
            key, count = line[3:].rsplit("' ", 1)
            fields = dict(part.split("\x02", 1) for part in key.split("\x01") if part)
            if fields.get("t") == "covergroup":
                bins[fields["h"]] = int(count)
    return bins


def dut(simulator, elf, tohost, directory, extra=()):
    shutil.rmtree(directory, ignore_errors=True)
    (directory / "logs/round1b").mkdir(parents=True)
    with open(directory / "dut.log", "w") as log:
        subprocess.run([str(simulator), "--seed=20261028", "--max-cycles=60000", "+debug_disable=1", str(elf),
                        f"+tohost_addr={tohost:x}", "+time_out=60000", *extra], cwd=directory, stdout=log,
                       stderr=subprocess.STDOUT, timeout=120)
    return native(directory / "logs/round1b/coverage_smoke.dat")


def evaluate(name, cases):
    out = OUT / name
    shutil.rmtree(out, ignore_errors=True)
    out.mkdir(parents=True)
    (out / "program.S").write_text(assembly(cases))
    (out / "link.ld").write_text(LINK)
    subprocess.run(["riscv64-unknown-elf-gcc", "-march=rv64imafd_zicsr", "-mabi=lp64", "-nostdlib", "-nostartfiles",
                    "-Wl,--no-relax", "-Wl,--build-id=none", "-T", "link.ld", "program.S", "-o", "program.elf"],
                   cwd=out, check=True)
    symbols = subprocess.run(["riscv64-unknown-elf-nm", "program.elf"], cwd=out, capture_output=True, text=True).stdout
    tohost = int(re.search(r"^([0-9a-f]+)\s+\w\s+tohost$", symbols, re.M)[1], 16)
    r7_hits = dut(R7, out / "program.elf", tohost, out / "r7", ("+cov_log",))
    r6_hits = dut(R6, out / "program.elf", tohost, out / "r6")
    with open(out / "r7/spike.log", "w") as log:
        subprocess.run([str(SPIKE), "-l", "--log-commits", "--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei",
                        "--pmpregions=8", str(out / "program.elf")], cwd=out, stdout=log, stderr=subprocess.STDOUT, timeout=60)
    result = oracle.evaluate((out / "r7/trace_rvfi_hart_00.dasm").read_text(errors="replace"),
                             (out / "r7/spike.log").read_text(errors="replace"),
                             (out / "r7/cov_commit_hart_0.log").read_text(errors="replace"), tohost)
    rows = [r for r in oracle.parse_commit_log((out / "r7/cov_commit_hart_0.log").read_text()) if r["kind"] == "R"
            and r["mn"] == "I_FCVT_W_S"]
    per_instr_ok = len(rows) == len(cases) and all(
        r["result"] == c["expected_result"] and r["fflags"] == c["expected_flags"] for r, c in zip(rows, cases))
    return dict(instructions=len(rows), first_tohost=result["first_tohost"], per_instr_ok=per_instr_ok,
                classes={k: v["status"] for k, v in result["classes"].items()},
                r7_count=r7_hits.get(TARGET, 0), r6_count=r6_hits.get(TARGET, 0))


def main():
    positive = evaluate("positive", [dict(raw=raw, boxed=True, rm=rm) for raw in (0, 0x80000000) for rm in RM])
    negative = evaluate("negative_unboxed", [dict(raw=raw, boxed=False, rm=rm)
                                             for raw in (0, 0x40b0000000000000, 0x80000000) for rm in RM])
    checks = dict(
        positive_self_check=positive["first_tohost"] == [1, 1], positive_per_instr=positive["per_instr_ok"],
        positive_classes=all(positive["classes"][c] == "PASS" for c in ("COMMIT_FLOW", "GPR_RESULT", "FFLAGS")),
        positive_count=positive["r7_count"] == positive["instructions"] == 10,
        negative_self_check=negative["first_tohost"] == [1, 1], negative_per_instr=negative["per_instr_ok"],
        r7_silent_on_unboxed=negative["r7_count"] == 0, r6_false_hit_reproduced=negative["r6_count"] > 0)
    verdict = dict(target=TARGET, verdict="NEW_EVIDENCE_VALID" if all(checks.values()) else "NOT_VALID", checks=checks,
                   positive=positive, negative=negative)
    (OUT / "verdict.json").write_text(json.dumps(verdict, indent=1))
    print(json.dumps(verdict, indent=1))
    return 0 if verdict["verdict"] == "NEW_EVIDENCE_VALID" else 3


if __name__ == "__main__":
    sys.exit(main())
