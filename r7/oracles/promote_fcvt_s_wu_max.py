#!/usr/bin/env python3
"""Dedicated promotion oracle for cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range."""
import json, re, shutil, subprocess, sys
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import cva6_fp_ref as ref
import cva6_oracle as oracle

TARGET = "cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range"
OPCODE_BIN = "cg_f_ext_conv.cp_f_conv_opcode.FCVT_S_WU"
SIM = R / "r7/build/out-fix/Variane_native_signature"
SPIKE = R / "riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/spike"
OUT = R / "r7/oracles/fcvt_s_wu_max"
GCC = shutil.which("riscv64-unknown-elf-gcc")
LINK = "ENTRY(_start)\nSECTIONS {\n  . = 0x80000000;\n  .text : { *(.text.init) *(.text*) }\n  . = ALIGN(0x1000);\n  .tohost : { *(.tohost) }\n}\n"
RM_FIELD = {"RNE": "rne", "RTZ": "rtz", "RDN": "rdn", "RUP": "rup", "RMM": "rmm"}
UPPER = (0x00000000, 0xffffffff, 0x12345678)  # FCVT.S.WU reads rs1[31:0] only.


def vectors(low32):
    return [dict(rs1=(upper << 32) | low32, rm=rm, dynamic=dynamic)
            for upper in UPPER for rm in RM_FIELD for dynamic in (False, True)]


def assembly(cases):
    body = []
    for case in cases:
        bits, flags = ref.int_to_float(case["rs1"] & 0xffffffff, "S", case["rm"])
        case.update(expected_bits=bits, expected_flags=flags)
        if case["dynamic"]:
            body.append(f" li t0, {ref.RM[case['rm']]}\n csrw frm, t0")
            rm = "dyn"
        else:
            body.append(" csrw frm, zero")
            rm = RM_FIELD[case["rm"]]
        body.append(f""" csrw fflags, zero
 li a7, {case['rs1']:#x}
 fcvt.s.wu fa4, a7, {rm}
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, {0xffffffff00000000 | bits:#x}
 bne t1, t2, fail
 li t2, {flags:#x}
 bne t3, t2, fail""")
    return """.option norvc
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
"""


def native(path):
    bins = {}
    for line in path.read_text(errors="replace").splitlines():
        if line.startswith("C '"):
            key, count = line[3:].rsplit("' ", 1)
            fields = dict(part.split("\x02", 1) for part in key.split("\x01") if part)
            if fields.get("t") == "covergroup":
                bins[fields["h"]] = int(count)
    return bins


def run(name, cases):
    out = OUT / name
    shutil.rmtree(out, ignore_errors=True)
    (out / "logs/round1b").mkdir(parents=True)
    (out / "program.S").write_text(assembly(cases)); (out / "link.ld").write_text(LINK)
    elf = out / "program.elf"
    subprocess.run([GCC, "-march=rv64imafd_zicsr", "-mabi=lp64", "-nostdlib", "-nostartfiles", "-Wl,--no-relax",
                    "-Wl,--build-id=none", "-T", "link.ld", "program.S", "-o", "program.elf"], cwd=out, check=True)
    symbols = subprocess.run(["riscv64-unknown-elf-nm", str(elf)], capture_output=True, text=True, check=True).stdout
    tohost = int(re.search(r"^([0-9a-f]+)\s+\w\s+tohost$", symbols, re.M)[1], 16)
    with open(out / "dut.log", "w") as log:
        dut = subprocess.run([str(SIM), "--seed=20261028", "--max-cycles=60000", "+debug_disable=1", str(elf),
                              f"+tohost_addr={tohost:x}", "+time_out=60000", "+cov_log"], cwd=out, stdout=log, stderr=subprocess.STDOUT, timeout=120)
    with open(out / "spike.log", "w") as log:
        spike = subprocess.run([str(SPIKE), "-l", "--log-commits", "--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei",
                                "--pmpregions=8", str(elf)], cwd=out, stdout=log, stderr=subprocess.STDOUT, timeout=60)
    rtl_trace = oracle.parse_trace((out / "trace_rvfi_hart_00.dasm").read_text(errors="replace"), tohost)
    spike_trace = oracle.parse_trace((out / "spike.log").read_text(errors="replace"), tohost)
    commit_log = oracle.parse_commit_log((out / "cov_commit_hart_0.log").read_text(errors="replace"))
    classes = oracle.compare_trace_classes(rtl_trace, spike_trace)
    classes.update(oracle.compare_commit_log(commit_log, spike_trace))
    per_instr, stream = [], [r for r in commit_log if r["kind"] == "R" and r["mn"] == "I_FCVT_S_WU"]
    for case, row in zip(cases, stream):
        per_instr.append(dict(
            rs1_full=hex(row["opa"]), rm_eff=ref.RM_NAME.get(row["rm"]), result=hex(row["result"]), fflags=row["fflags"],
            operand_ok=row["opa"] == case["rs1"], rounding_ok=row["rm"] == ref.RM[case["rm"]],
            result_ok=row["result"] == (0xffffffff00000000 | case["expected_bits"]),
            flags_ok=row["fflags"] == case["expected_flags"],
            predicate_python=(row["opa"] & 0xffffffff) == 0xffffffff))
    hits = native(out / "logs/round1b/coverage_smoke.dat")
    return dict(tohost=[rtl_trace["end"], spike_trace["end"]], dut_rc=dut.returncode, spike_rc=spike.returncode,
                dut_success="*** SUCCESS ***" in (out / "dut.log").read_text(errors="replace"),
                commits=[len(rtl_trace["rows"]), len(spike_trace["rows"])],
                classes={k: dict(status=v["status"], compared=v["compared"], mismatches=v["mismatches"]) for k, v in classes.items()},
                instructions=len(stream), expected_instructions=len(cases),
                all_operand_ok=all(x["operand_ok"] for x in per_instr), all_rounding_ok=all(x["rounding_ok"] for x in per_instr),
                all_result_ok=all(x["result_ok"] for x in per_instr), all_flags_ok=all(x["flags_ok"] for x in per_instr),
                predicate_true=sum(x["predicate_python"] for x in per_instr),
                target_count=hits.get(TARGET, 0), opcode_count=hits.get(OPCODE_BIN, 0), sample=per_instr[:5])


def main():
    OUT.mkdir(exist_ok=True)
    positive = run("positive", vectors(0xffffffff))
    negatives = {f"negative_{low:08x}": run(f"negative_{low:08x}", vectors(low))
                 for low in (0xfffffffe, 0x7fffffff, 0x80000000, 0x00000001, 0x00000000)}
    required = ("COMMIT_FLOW", "FPR_RESULT", "GPR_RESULT", "FFLAGS")
    checks = dict(
        self_check_passed=positive["tohost"] == [1, 1] and positive["dut_success"],
        classes_pass=all(positive["classes"][c]["status"] == "PASS" for c in required),
        operand=positive["all_operand_ok"], rounding=positive["all_rounding_ok"],
        result=positive["all_result_ok"], fflags=positive["all_flags_ok"],
        predicate_exact=positive["target_count"] == positive["predicate_true"] == positive["instructions"] == 30,
        negative_controls_silent=all(n["target_count"] == 0 and n["instructions"] == 30 and n["tohost"] == [1, 1]
                                     and n["all_result_ok"] and n["all_flags_ok"] for n in negatives.values()))
    verdict = dict(target=TARGET, verdict="PROMOTABLE" if all(checks.values()) else "NOT_PROMOTABLE", checks=checks,
                   positive=positive, negatives=negatives)
    (OUT / "promotion.json").write_text(json.dumps(verdict, indent=1))
    print(json.dumps(dict(verdict=verdict["verdict"], checks=checks, classes=positive["classes"],
                          target_count=positive["target_count"], instructions=positive["instructions"],
                          negatives={k: (v["target_count"], v["opcode_count"], v["tohost"]) for k, v in negatives.items()}), indent=1))
    return 0 if verdict["verdict"] == "PROMOTABLE" else 3


if __name__ == "__main__":
    sys.exit(main())
