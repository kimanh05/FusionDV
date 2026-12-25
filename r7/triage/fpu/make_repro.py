#!/usr/bin/env python3
"""Minimal reproducers for the FPU root-cause groups: one FP instruction per program, operands taken from a real
benchmark testcase (instances_main1.json). Each program runs through the FusionDV common runner
(cva6_campaign_wt.replay: pinned DUT + pinned Spike + per-class oracle); the DUT's result/flags come from its commit
log, Spike's from spike.log, and both are compared with the independent IEEE reference (ieee_ref.py).
Output: r7/triage/fpu/repro/<name>/ and repro_results.json. Not a coverage arm: nothing here is credited.
"""
import json
import subprocess
import sys
from pathlib import Path
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
sys.path.insert(0, str(HERE))
import fpu_triage as ft  # noqa: E402
import ieee_ref as ir  # noqa: E402

LINK = """OUTPUT_ARCH("riscv")
ENTRY(_start)
SECTIONS {
  . = 0x80000000;
  .text : { *(.text) }
  . = ALIGN(0x1000);
  .tohost : { *(.tohost) }
  . = ALIGN(0x1000);
  .data : { *(.data) }
}
"""

# (name, group, pick) - pick chooses the example instance from instances_main1.json
CASES = [
    ("A1_fdiv_s_rne_1ulp", "DIVSQRT_RNE_RESULT", lambda r: r["op"] == "fdiv" and r["w"] == 32),
    ("A2_fdiv_d_rtz_nx_missing", "DIVSQRT_RTZ_FLAGS:extra=-:missing=NX",
     lambda r: r["w"] == 64 and ir.classify(int(r["ieee_result"], 16), 64)[1] == "norm"),
    ("A3_fdiv_s_rne_nx_missing", "DIVSQRT_RNE_FLAGS:extra=-:missing=NX", lambda r: r["w"] == 32),
    ("B1_fdiv_s_rtz_overflow_inf", "DIVSQRT_OVERFLOW_BRANCH", lambda r: r["w"] == 32 and r["rm"] == 1),
    ("B2_fdiv_d_rne_overflow_nx", "DIVSQRT_OVERFLOW_BRANCH", lambda r: r["w"] == 64 and r["rm"] == 0),
    ("C_fdiv_0_div_0_dz", "FDIV_0_DIV_0_DZ", lambda r: r["w"] == 32),
    ("D_fdiv_x_div_inf_of", "SI-DIVSQRT-FLAGS:INF_OPERAND_OF", lambda r: r["op"] == "fdiv"),
    ("E_fdiv_d_underflow_nx_missing", "DIVSQRT_RTZ_FLAGS:extra=-:missing=NX",
     lambda r: r["w"] == 64 and ir.classify(int(r["ieee_result"], 16), 64)[1] == "zero"),
    ("F1_fcvt_d_s_inf_nx", "FCVT_D_S_INF_NX", lambda r: True),
    ("F2_fcvt_s_d_inf_rdn_max", "FCVT_S_D:extra=NX:missing=-:result_ok=False", lambda r: r["rm"] == 2),
    ("K1_fdiv_d_rdn_ki_rm", "KI-DIVSQRT-RM", lambda r: r["op"] == "fdiv" and r["w"] == 64 and r["rm"] == 2),
    ("K2_fsqrt_s_unboxed_ki_box", "KI-DIVSQRT-BOX", lambda r: r["op"] == "fsqrt"),
]
MNEMONIC = {("fdiv", 32): "fdiv.s f3, f1, f2", ("fdiv", 64): "fdiv.d f3, f1, f2", ("fsqrt", 32): "fsqrt.s f3, f1",
            ("fsqrt", 64): "fsqrt.d f3, f1", ("fcvt.d.s", 64): "fcvt.d.s f3, f1", ("fcvt.s.d", 32): "fcvt.s.d f3, f1"}


def program(row):
    ops = row["operands"]
    lines = [".section .text", ".globl _start", "_start:", "  li t0, 0x6000", "  csrs mstatus, t0", "  csrwi fcsr, 0",
             f"  li t0, {ops[0]:#x}", "  fmv.d.x f1, t0"]
    if len(ops) > 1:
        lines += [f"  li t0, {ops[1]:#x}", "  fmv.d.x f2, t0"]
    lines += ["  csrwi fflags, 0", (f"  {MNEMONIC[(row['op'], row['w'])]}" if row['op'] == 'fcvt.d.s' and row['rm'] == 0  # exact: no rm operand; frm=0
                 else f"  {MNEMONIC[(row['op'], row['w'])]}, {row['rm_name']}"), "  csrr a0, fflags",
              "  fmv.x.d a1, f3", "  la t2, result", "  sd a0, 0(t2)", "  sd a1, 8(t2)",
              "  la t0, tohost", "  li t1, 1", "  sd t1, 0(t0)", "1: j 1b",
              ".section .tohost,\"aw\",@progbits", ".align 6", ".globl tohost", "tohost: .dword 0", ".align 6",
              ".globl fromhost", "fromhost: .dword 0", ".section .data", ".align 3", "result: .dword 0, 0"]
    return "\n".join(lines) + "\n"


def build(d, row):
    (d / "repro.S").write_text(program(row))
    (d / "link.ld").write_text(LINK)
    subprocess.run(["riscv64-unknown-elf-gcc", "-march=rv64gc", "-mabi=lp64d", "-nostdlib", "-nostartfiles",
                    "-T", str(d / "link.ld"), str(d / "repro.S"), "-o", str(d / "repro.elf")], check=True)
    nm = subprocess.run(["riscv64-unknown-elf-nm", str(d / "repro.elf")], capture_output=True, text=True, check=True).stdout
    return int(next(l.split()[0] for l in nm.splitlines() if l.endswith(" tohost")), 16)


def main():
    import cva6_campaign_wt as wt
    import fusiondv_orchestrate as orch
    keys, _, _, _, _ = orch.load_checkpoint("R7")
    rows = json.loads((HERE / "instances_main1.json").read_text())
    out = []
    for name, grp, pick in CASES:
        row = next((r for r in rows if r.get("group") == grp and pick(r)), None)
        if row is None:
            out.append(dict(name=name, group=grp, status="NO_INSTANCE"))
            continue
        d = HERE / "repro" / name
        if d.exists():
            import shutil
            shutil.rmtree(d)  # derived reproducer output only
        d.mkdir(parents=True)
        tohost = build(d, row)
        run = d / "run"
        run.mkdir()
        result, _, _ = wt.replay(run, d / "repro.elf", tohost, SimpleNamespace(max_cycles=200000, timeout=60), keys, "DATA")
        commit = [r for r in ft.oracle.committed_stream(ft.oracle.parse_commit_log(ft.read(run / "cov_commit_hart_0.log")))
                  if r["kind"] == "R" and r["mn"] in ft.OPS]
        spike = [s for s in ft.spike_rows(ft.read(run / "spike.log")) if commit and s[0] == commit[0]["pc"]]
        dut = commit[0] if commit else None
        w = row["w"]
        ieee_res, ieee_flags = ft.ieee(row["op"], w, *(row["operands"] + [0])[:2], row["rm"])
        mask = (1 << w) - 1
        rec = dict(name=name, group=grp, source=row["dir"], source_pc=row["pc"], op=row["op"], w=w, rm=row["rm_name"],
                   operands=[hex(v) for v in row["operands"]], gate=result.get("gate"),
                   oracle={k: v.get("status") for k, v in (result.get("oracle") or {}).items() if v.get("status") == "FAIL"},
                   dut_result=hex(dut["result"] & mask) if dut else None, dut_flags=ft.names(dut["fflags"]) if dut else None,
                   spike_result=hex(spike[0][4] & mask) if spike and spike[0][4] is not None else None,
                   # fflags was cleared just before the instruction; no c1_fflags write in spike.log means it stayed 0
                   spike_flags=ft.names(spike[0][2] or 0) if spike else None,
                   ieee_result=hex(ieee_res), ieee_flags=ft.names(ieee_flags))
        rec["dut_matches_ieee"] = (rec["dut_result"], rec["dut_flags"]) == (rec["ieee_result"], rec["ieee_flags"])
        rec["spike_matches_ieee"] = (rec["spike_result"], rec["spike_flags"]) == (rec["ieee_result"], rec["ieee_flags"])
        rec["reproduced"] = (not rec["dut_matches_ieee"]) and rec["spike_matches_ieee"] and bool(rec["oracle"])
        (d / "result.json").write_text(json.dumps(rec, indent=1) + "\n")
        out.append(rec)
        print(f"{name:32s} reproduced={rec['reproduced']} oracle={rec['oracle']} dut={rec['dut_result']} {rec['dut_flags']} "
              f"spike={rec['spike_result']} {rec['spike_flags']} ieee={rec['ieee_result']} {rec['ieee_flags']}")
    (HERE / "repro_results.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
