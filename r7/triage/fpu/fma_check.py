#!/usr/bin/env python3
"""FMA-unit FFLAGS/FPR triage (fmadd/fmsub/fnmadd/fnmsub/fmul, S and D) against the independent IEEE reference.

Usage: python3 fma_check.py <campaign-glob> [...]     e.g. 'r7/bench/runs/ext1/*/*/seed5'
Same instance selection as fpu_triage.py (first FPR_RESULT/FFLAGS mismatch of the common oracle), but for the
instructions executed by CVA6's FMA unit (fpnew_fma_multi), which fpu_triage.py does not cover.
Operands come from the DUT commit log (opa = rs1, opb = rs2, imm = rs3 for fused ops); the exact result is computed with
Fractions and rounded by ieee_ref.round_fraction (tininess after rounding, as RISC-V requires).
Output: fma_instances_<tag>.json, fma_groups_<tag>.json in r7/triage/fpu/.
"""
import collections
import json
import sys
from fractions import Fraction
from glob import glob
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import fpu_triage as ft  # noqa: E402  (read, spike_rows, names, oracle, R)
import ieee_ref as ir  # noqa: E402

FMA = {f"I_{op}_{s}": (op.lower(), 32 if s == "S" else 64)
       for op in ("FMADD", "FMSUB", "FNMADD", "FNMSUB", "FMUL") for s in ("S", "D")}


def value(bits, w):
    """Exact Fraction of a finite operand, or None for NaN/inf."""
    cls = ir.classify(bits, w)[1]
    if cls in ("qnan", "snan", "inf", "nan"):
        return None
    e_bits, m = ir.FMT[w]["e"], ir.FMT[w]["m"]
    bias = (1 << (e_bits - 1)) - 1
    sign = -1 if bits >> (w - 1) & 1 else 1
    exp = bits >> m & ((1 << e_bits) - 1)
    frac = bits & ((1 << m) - 1)
    if exp == 0:
        return sign * Fraction(frac) * Fraction(2) ** (1 - bias - m)
    return sign * Fraction(frac + (1 << m)) * Fraction(2) ** (exp - bias - m)


def exact(op, a, b, c):
    p = a * b
    return {"fmadd": p + c, "fmsub": p - c, "fnmadd": -p - c, "fnmsub": -p + c, "fmul": p}[op]


def instance(adir):
    attempt = json.loads((adir / "attempt.json").read_text())
    failing = {k: (v.get("first_mismatch") or {}) for k, v in (attempt.get("oracle") or {}).items()
               if v.get("status") == ft.oracle.FAIL and k in (ft.oracle.FPR_RESULT, ft.oracle.FFLAGS)}
    if not failing:
        return []
    commit = [r for r in ft.oracle.committed_stream(ft.oracle.parse_commit_log(ft.read(adir / "cov_commit_hart_0.log")))
              if r["kind"] == "R"]
    spike = ft.spike_rows(ft.read(adir / "spike.log"))
    out = []
    for cls, fm in failing.items():
        if not fm.get("pc"):
            continue
        pc = int(fm["pc"], 16)
        idx = fm.get("index") if isinstance(fm.get("index"), int) else 0
        cand = [(abs(i - idx), i, r) for i, r in enumerate(commit) if r["pc"] == pc]
        if not cand:
            continue
        _, i, row = min(cand)
        if row["mn"] not in FMA:
            continue
        op, w = FMA[row["mn"]]
        occurrence = sum(1 for r in commit[:i] if r["pc"] == pc)
        at = [k for k, s in enumerate(spike) if s[0] == pc]
        if occurrence >= len(at):
            continue
        k = at[occurrence]
        before = next((s[2] for s in reversed(spike[:k]) if s[2] is not None), 0)
        frm = next((s[3] for s in reversed(spike[:k]) if s[3] is not None), 0)
        rm = row["raw"] >> 12 & 7
        if rm == 7:
            rm = frm
        if rm not in ir.RM:
            continue
        raws = [row["opa"], row["opb"], row["imm"] if op != "fmul" else 0]
        ops = ir.operands(w, raws)
        vals = [value(x, w) for x in ops]
        rec = dict(dir=str(adir.relative_to(ft.R)), cls=cls, pc=hex(pc), op=op, w=w, rm=rm, rm_name=ir.RM[rm],
                   operands=[hex(x) for x in ops[:2 if op == "fmul" else 3]], backend=attempt.get("backend"),
                   dut_result=hex(row["result"] if w == 64 else row["result"] & 0xFFFFFFFF), dut_flags=row["fflags"],
                   spike_result=None if spike[k][4] is None else hex(spike[k][4] if w == 64 else spike[k][4] & 0xFFFFFFFF),
                   spike_flags_before=before, spike_flags_after=spike[k][2])
        if any(v is None for v in vals):
            rec.update(group="SPECIAL_OPERAND_NOT_MODELLED")
            out.append(rec)
            continue
        x = exact(op, *vals)
        if x == 0:
            ieee_bits, ieee_flags = None, 0
        else:
            ieee_bits, ieee_flags = ir.round_fraction(1 if x < 0 else 0, abs(x), w, rm)
        dut_res = int(rec["dut_result"], 16)
        min_normal = 1 << ir.FMT[w]["m"]
        rec.update(ieee_result=None if ieee_bits is None else hex(ieee_bits), ieee_flags=ieee_flags,
                   dut_result_ok=ieee_bits is None or dut_res == ieee_bits, dut_flags_ok=row["fflags"] == ieee_flags,
                   spike_result_ok=None if rec["spike_result"] is None or ieee_bits is None else int(rec["spike_result"], 16) == ieee_bits,
                   spike_flags_ok=None if spike[k][2] is None else (spike[k][2] & ieee_flags) == ieee_flags
                   and (spike[k][2] & ~before & ~ieee_flags) == 0,
                   result_is_min_normal=(dut_res & ((1 << (w - 1)) - 1)) == min_normal,
                   names=dict(dut=ft.names(row["fflags"]), ieee=ft.names(ieee_flags)))
        if rec["dut_result_ok"] and not rec["dut_flags_ok"] and ieee_flags & ir.UF and not row["fflags"] & ir.UF \
                and row["fflags"] == ieee_flags & ~ir.UF and rec["result_is_min_normal"]:
            rec["group"] = "RC-FMA-UF-MINNORMAL: tiny exact result rounds to +-min normal, UF missing (IEEE/RISC-V: tininess after rounding)"
        elif rec["dut_result_ok"] and rec["dut_flags_ok"]:
            rec["group"] = "DUT_MATCHES_IEEE (mismatch is Spike or derived from an earlier divergence)"
        else:
            rec["group"] = "OTHER: " + ("result " if not rec["dut_result_ok"] else "") + \
                           f"flags dut={rec['names']['dut']} ieee={rec['names']['ieee']}"
        out.append(rec)
    return out


def main():
    dirs = []
    for pattern in sys.argv[1:]:
        for c in sorted(glob(str(ft.R / pattern))):
            c = Path(c)
            dirs += sorted(p.parent for p in c.glob("round_*/attempt_*/attempt.json"))
            dirs += sorted(p.parent for p in c.glob("validation/run_*/attempt.json"))
    rows = []
    for d in dirs:
        try:
            rows += instance(d)
        except Exception as exc:  # noqa: BLE001
            rows.append(dict(dir=str(d.relative_to(ft.R)), group="ERROR", error=f"{type(exc).__name__}: {exc}"[:200]))
    groups = collections.defaultdict(lambda: dict(instances=0, campaigns=set(), ops=collections.Counter(),
                                                  rm=collections.Counter(), spike_ok=0, spike_known=0, examples=[]))
    for r in rows:
        g = groups[r["group"]]
        g["instances"] += 1
        g["campaigns"].add(r["dir"].split("/round_")[0].split("/validation/")[0])
        if "op" in r:
            g["ops"][f"{r['op']}.{'s' if r['w'] == 32 else 'd'}"] += 1
            g["rm"][r["rm_name"]] += 1
        if r.get("spike_flags_ok") is not None:
            g["spike_known"] += 1
            g["spike_ok"] += bool(r["spike_flags_ok"] and r.get("spike_result_ok") is not False)
        if len(g["examples"]) < 3:
            g["examples"].append(r)
    out = {k: dict(v, campaigns=len(v["campaigns"]), ops=dict(v["ops"]), rm=dict(v["rm"]))
           for k, v in sorted(groups.items(), key=lambda kv: -kv[1]["instances"])}
    tag = "_".join(Path(p).parts[3] if len(Path(p).parts) > 3 else Path(p).name for p in sys.argv[1:2])
    (HERE / f"fma_instances_{tag}.json").write_text(json.dumps(rows, indent=1, default=str))
    (HERE / f"fma_groups_{tag}.json").write_text(json.dumps(out, indent=1, default=str))
    for k, v in out.items():
        print(f"{v['instances']:4d}  {k}\n      campaigns={v['campaigns']} ops={v['ops']} rm={v['rm']} "
              f"spike==IEEE {v['spike_ok']}/{v['spike_known']}")


if __name__ == "__main__":
    main()
