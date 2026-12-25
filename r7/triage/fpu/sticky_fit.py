#!/usr/bin/env python3
"""Test the hypothesis that div_sqrt_mvp rounds a quotient truncated to k fractional bits (no remainder in sticky).

For each fdiv instance of the RNE/RTZ result and missing-NX groups, model: r = ma/mb (significands with hidden bit,
r in (0.5, 2)); Q = floor(r * 2^k) / 2^k; normalize Q to [1, 2); round to p bits with guard/sticky taken from Q
only; NX = any dropped bit of Q is nonzero. Report the set of k that reproduces the DUT's result and NX, per format.
"""
import json, sys
from fractions import Fraction
from pathlib import Path
import ieee_ref as ir

rows = json.loads(Path(sys.argv[1]).read_text())
GROUPS = ("DIVSQRT_RNE_RESULT", "DIVSQRT_RNE_FLAGS:extra=-:missing=NX", "DIVSQRT_RTZ_FLAGS:extra=-:missing=NX")
def sig(bits, w):
    s, c, v = ir.classify(bits, w)
    if c != "norm":
        return None
    m = ir.FMT[w]["m"]
    return (bits & ((1 << m) - 1)) | (1 << m)

def model(ma, mb, k, w, rm):
    m = ir.FMT[w]["m"]
    r = Fraction(ma, mb)
    q = (r * 2 ** k).__floor__()          # k fractional bits of r
    frac_bits = k
    if q < (1 << k):                       # r < 1: normalize left, one fractional bit is lost
        frac_bits = k - 1
    drop = frac_bits - m                   # bits below the p-bit significand
    if drop < 2:
        return None
    keep, rest = q >> drop, q & ((1 << drop) - 1)
    half = 1 << (drop - 1)
    nx = rest != 0
    up = (rm == 0 and (rest > half or (rest == half and keep & 1)))
    return (keep + up) & ((1 << m) - 1), nx

fits = {}
for r in rows:
    if r.get("group") not in GROUPS or r["op"] != "fdiv":
        continue
    w = r["w"]
    a, b = ir.operands(w, r["operands"])
    ma, mb = sig(a, w), sig(b, w)
    if ma is None or mb is None:
        continue
    if ir.classify(int(r["ieee_result"], 16), w)[1] != "norm":
        # Result rounds to zero/subnormal: the underflow branch of norm_div_sqrt_mvp, a separate path
        fits.setdefault((w, "UNDERFLOW_RESULT (excluded from the fit)"), []).append({-1})
        continue
    dut_frac = int(r["dut_result"], 16) & ((1 << ir.FMT[w]["m"]) - 1)
    dut_nx = bool(r["dut_flags"] & ir.NX)
    ok = {k for k in range(ir.FMT[w]["m"] + 2, 70) if model(ma, mb, k, w, r["rm"]) == (dut_frac, dut_nx)}
    fits.setdefault((w, r["group"]), []).append(ok)
summary = {}
for (w, g), sets in fits.items():
    common = set.intersection(*sets)
    summary[f"fdiv.{'s' if w == 32 else 'd'} {g}"] = dict(instances=len(sets), common_k=sorted(common)[:12],
                                                           explained=sum(bool(s) for s in sets))
allw = {}
for (w, g), sets in fits.items():
    if not g.startswith("UNDERFLOW"):
        allw.setdefault(w, []).extend(sets)
for w, sets in allw.items():
    summary[f"fdiv.{'s' if w == 32 else 'd'} ALL GROUPS"] = dict(instances=len(sets), common_k=sorted(set.intersection(*sets))[:12])
print(json.dumps(summary, indent=1))
Path("sticky_fit.json").write_text(json.dumps(summary, indent=1) + "\n")
