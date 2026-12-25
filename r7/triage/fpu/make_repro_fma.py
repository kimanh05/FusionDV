#!/usr/bin/env python3
"""Minimal reproducers for RC-FMA-UF-MINNORMAL (fma_check.py): one fused multiply-add per program, operands from a real
benchmark testcase (fma_instances_<tag>.json), run through the FusionDV common runner (cva6_campaign_wt.replay: pinned
DUT + pinned Spike + per-class oracle) and compared with the independent IEEE reference.
Same program shape as make_repro.py. Output: r7/triage/fpu/repro/<name>/ and repro_fma_results.json. Not a coverage arm.
Usage: python3 make_repro_fma.py [tag]   (default tag: ext1)
"""
import json
import sys
from pathlib import Path
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import fma_check as fc  # noqa: E402
import fpu_triage as ft  # noqa: E402
import ieee_ref as ir  # noqa: E402
import make_repro as mr  # noqa: E402  (LINK, build)

GROUP = "RC-FMA-UF-MINNORMAL"
CASES = [("G1_fnmadd_s_rdn_uf_missing", lambda r: r["op"] == "fnmadd" and r["w"] == 32 and r["rm_name"] == "rdn"),
         ("G2_fmadd_d_rup_uf_missing", lambda r: r["op"] == "fmadd" and r["w"] == 64 and r["rm_name"] == "rup")]


def program(row):
    w, ops = row["w"], [int(x, 16) for x in row["operands"]]
    boxed = [(0xFFFFFFFF00000000 | v) if w == 32 else v for v in ops]
    lines = [".section .text", ".globl _start", "_start:", "  li t0, 0x6000", "  csrs mstatus, t0", "  csrwi fcsr, 0"]
    for reg, v in zip(("f1", "f2", "f4"), boxed):
        lines += [f"  li t0, {v:#x}", f"  fmv.d.x {reg}, t0"]
    sfx = "s" if w == 32 else "d"
    lines += ["  csrwi fflags, 0", f"  {row['op']}.{sfx} f3, f1, f2, f4, {row['rm_name']}", "  csrr a0, fflags",
              "  fmv.x.d a1, f3", "  la t2, result", "  sd a0, 0(t2)", "  sd a1, 8(t2)",
              "  la t0, tohost", "  li t1, 1", "  sd t1, 0(t0)", "1: j 1b",
              ".section .tohost,\"aw\",@progbits", ".align 6", ".globl tohost", "tohost: .dword 0", ".align 6",
              ".globl fromhost", "fromhost: .dword 0", ".section .data", ".align 3", "result: .dword 0, 0"]
    return "\n".join(lines) + "\n"


def main():
    import cva6_campaign_wt as wt
    import fusiondv_orchestrate as orch
    tag = sys.argv[1] if len(sys.argv) > 1 else "ext1"
    keys, _, _, _, _ = orch.load_checkpoint("R7")
    rows = [r for r in json.loads((HERE / f"fma_instances_{tag}.json").read_text()) if r.get("group", "").startswith(GROUP)]
    out = []
    for name, pick in CASES:
        row = next((r for r in rows if pick(r)), None)
        if row is None:
            out.append(dict(name=name, group=GROUP, status="NO_INSTANCE"))
            continue
        d = HERE / "repro" / name
        if d.exists():
            import shutil
            shutil.rmtree(d)  # derived reproducer output only
        d.mkdir(parents=True)
        mr.program = program  # make_repro.build writes repro.S via its module-level program()
        tohost = mr.build(d, row)
        run = d / "run"
        run.mkdir()
        result, _, _ = wt.replay(run, d / "repro.elf", tohost, SimpleNamespace(max_cycles=200000, timeout=60), keys, "DATA")
        commit = [r for r in ft.oracle.committed_stream(ft.oracle.parse_commit_log(ft.read(run / "cov_commit_hart_0.log")))
                  if r["kind"] == "R" and r["mn"] in fc.FMA]
        spike = [s for s in ft.spike_rows(ft.read(run / "spike.log")) if commit and s[0] == commit[0]["pc"]]
        dut = commit[0] if commit else None
        w = row["w"]
        mask = (1 << w) - 1
        vals = [fc.value(int(x, 16), w) for x in row["operands"]]
        x = fc.exact(row["op"], *vals)
        ieee_res, ieee_flags = ir.round_fraction(1 if x < 0 else 0, abs(x), w, row["rm"])
        rec = dict(name=name, group=GROUP, source=row["dir"], source_pc=row["pc"], op=row["op"], w=w, rm=row["rm_name"],
                   operands=row["operands"], gate=result.get("gate"),
                   oracle={k: v.get("status") for k, v in (result.get("oracle") or {}).items() if v.get("status") == "FAIL"},
                   dut_result=hex(dut["result"] & mask) if dut else None, dut_flags=ft.names(dut["fflags"]) if dut else None,
                   spike_result=hex(spike[0][4] & mask) if spike and spike[0][4] is not None else None,
                   spike_flags=ft.names(spike[0][2] or 0) if spike else None,
                   ieee_result=hex(ieee_res), ieee_flags=ft.names(ieee_flags))
        rec["dut_matches_ieee"] = (rec["dut_result"], rec["dut_flags"]) == (rec["ieee_result"], rec["ieee_flags"])
        rec["spike_matches_ieee"] = (rec["spike_result"], rec["spike_flags"]) == (rec["ieee_result"], rec["ieee_flags"])
        rec["reproduced"] = (not rec["dut_matches_ieee"]) and rec["spike_matches_ieee"] and bool(rec["oracle"])
        (d / "result.json").write_text(json.dumps(rec, indent=1) + "\n")
        out.append(rec)
        print(f"{name:30s} reproduced={rec['reproduced']} oracle={rec['oracle']} dut={rec['dut_result']} {rec['dut_flags']} "
              f"spike={rec['spike_result']} {rec['spike_flags']} ieee={rec['ieee_result']} {rec['ieee_flags']}")
    (HERE / "repro_fma_results.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
