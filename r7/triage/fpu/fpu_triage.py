#!/usr/bin/env python3
"""FPU triage over stored benchmark traces: DUT vs Spike vs an independent IEEE 754 reference (ieee_ref.py).

Usage: python3 fpu_triage.py <campaign-glob> [...]   e.g. 'r7/bench/runs/main1/*/*/seed*'
For every testcase whose common oracle reports an FPR_RESULT or FFLAGS mismatch on an FP div/sqrt/convert
instruction, it takes the instruction's operands, rounding mode, result and flags from the DUT commit log
(cov_commit_hart_0.log: the operands the DUT actually used), Spike's result and fflags from spike.log, and computes
the IEEE result and flags for the same operands. Each instance gets a root-cause group from explicit evidence
(rounding mode, operand class, NaN boxing, overflow of the exact result, flag bits). Output: instances.json,
groups.json in r7/triage/fpu/.
"""
import collections
import gzip
import json
import re
import sys
from fractions import Fraction
from glob import glob
from pathlib import Path

HERE = Path(__file__).resolve().parent
R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
sys.path.insert(0, str(HERE))
import cva6_oracle as oracle  # noqa: E402
import ieee_ref as ir  # noqa: E402

OPS = {"I_FDIV_S": ("fdiv", 32), "I_FDIV_D": ("fdiv", 64), "I_FSQRT_S": ("fsqrt", 32), "I_FSQRT_D": ("fsqrt", 64),
       "I_FCVT_D_S": ("fcvt.d.s", 64), "I_FCVT_S_D": ("fcvt.s.d", 32)}
SPIKE = re.compile(r"^core\s+0:\s+3\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)(.*)$")
FLAG_NAMES = ((16, "NV"), (8, "DZ"), (4, "OF"), (2, "UF"), (1, "NX"))


def names(flags):
    return "|".join(n for b, n in FLAG_NAMES if flags & b) or "-"


def read(path):
    gz = Path(str(path) + ".gz")
    if gz.is_file():
        return gzip.open(gz, "rt", errors="replace").read()
    return Path(path).read_text(errors="replace") if Path(path).is_file() else ""


def spike_rows(text):
    """Spike commit records in order: (pc, insn, fflags_after or None, frm_after or None, fpr write or None)."""
    rows = []
    for line in text.splitlines():
        m = SPIKE.match(line)
        if not m:
            continue
        rest = m.group(3)
        ff = re.search(r"c1_fflags 0x([0-9a-f]+)", rest)
        fcsr = re.search(r"c3_fcsr 0x([0-9a-f]+)", rest)
        frm = re.search(r"c2_frm 0x([0-9a-f]+)", rest)
        fpr = re.search(r"\bf(\d+)\s+0x([0-9a-f]+)", rest)
        flags = int(ff.group(1), 16) if ff else (int(fcsr.group(1), 16) & 31 if fcsr else None)
        rm = int(frm.group(1), 16) if frm else (int(fcsr.group(1), 16) >> 5 & 7 if fcsr else None)
        rows.append((int(m.group(1), 16), int(m.group(2), 16), flags, rm, int(fpr.group(2), 16) if fpr else None))
    return rows


def ieee(op, w, a, b, rm):
    if op == "fdiv":
        return ir.fdiv(w, a, b, rm)
    if op == "fsqrt":
        return ir.fsqrt(w, a, rm)
    if op == "fcvt.d.s":
        return ir.fcvt_fp(64, 32, a, rm)
    return ir.fcvt_fp(32, 64, a, rm)


def in_width(op, w):
    return 32 if op == "fcvt.d.s" else 64 if op == "fcvt.s.d" else w


def exact_overflows(op, w, a, b):
    """True if the exact (unrounded) result is finite and its magnitude exceeds the format's MAX."""
    wi = in_width(op, w)
    ops = ir.operands(wi, (a, b))
    _, ca, va = ir.classify(ops[0], wi)
    if op == "fdiv":
        _, cb, vb = ir.classify(ops[1], wi)
        if ca not in ("norm", "sub") or cb not in ("norm", "sub"):
            return False
        x = va / vb
    elif op == "fcvt.s.d":
        if ca not in ("norm", "sub"):
            return False
        x = va
    else:
        return False
    _, _, vmax = ir.classify(ir.maxf(0, w), w)
    return x > vmax


def group(row):
    """Root-cause group from explicit evidence. Order matters: the most specific known cause first."""
    op, w, rm = row["op"], row["w"], row["rm"]
    wi = in_width(op, w)
    a_cls = row["a_class"]
    unboxed = wi == 32 and any((v >> 32) != 0xFFFFFFFF for v in row["operands"])
    dut_res_ok, dut_flags_ok = row["dut_result_ok"], row["dut_flags_ok"]
    extra, missing = row["dut_flags"] & ~row["ieee_flags"], row["ieee_flags"] & ~row["dut_flags"]
    if dut_res_ok and dut_flags_ok:
        return "DUT_MATCHES_IEEE"  # the mismatch is on Spike's side or the operands diverged earlier
    if op in ("fdiv", "fsqrt") and unboxed:
        return "KI-DIVSQRT-BOX"
    if op in ("fdiv", "fsqrt"):
        if row["exact_overflow"]:
            return "DIVSQRT_OVERFLOW_BRANCH"  # result forced to inf and NX cleared (norm_div_sqrt_mvp OF branch)
        if op == "fdiv" and a_cls == "zero" and row["b_class"] == "zero" and extra == ir.DZ and dut_res_ok:
            return "FDIV_0_DIV_0_DZ"
        if (a_cls == "inf" or (op == "fdiv" and row["b_class"] == "inf")) and extra & ir.OF and dut_res_ok:
            return "SI-DIVSQRT-FLAGS:INF_OPERAND_OF"
        if rm in (2, 3, 4) and not dut_res_ok:
            return "KI-DIVSQRT-RM"
        if rm in (2, 3, 4) and dut_res_ok and not dut_flags_ok:
            return "KI-DIVSQRT-RM:FLAGS_ONLY"
        if extra == ir.UF and dut_res_ok and not row["ieee_flags"] & ir.NX:
            return "SI-DIVSQRT-FLAGS:EXACT_SUBNORMAL_UF"
        if rm in (0, 1) and not dut_res_ok:
            return f"DIVSQRT_{ir.RM[rm].upper()}_RESULT"
        if rm in (0, 1) and dut_res_ok:
            return f"DIVSQRT_{ir.RM[rm].upper()}_FLAGS:extra={names(extra)}:missing={names(missing)}"
    if op == "fcvt.d.s":
        if a_cls == "inf" and extra == ir.NX and dut_res_ok:
            return "FCVT_D_S_INF_NX"
        return f"FCVT_D_S:extra={names(extra)}:missing={names(missing)}:result_ok={dut_res_ok}"
    if op == "fcvt.s.d":
        return f"FCVT_S_D:extra={names(extra)}:missing={names(missing)}:result_ok={dut_res_ok}"
    return "OTHER"


def instances(adir):
    attempt = json.loads((adir / "attempt.json").read_text())
    failing = {c: (v.get("first_mismatch") or {}) for c, v in (attempt.get("oracle") or {}).items()
               if v.get("status") == oracle.FAIL and c in (oracle.FPR_RESULT, oracle.FFLAGS)}
    if not failing:
        return []
    commit = [r for r in oracle.committed_stream(oracle.parse_commit_log(read(adir / "cov_commit_hart_0.log")))
              if r["kind"] == "R"]
    spike = spike_rows(read(adir / "spike.log"))
    out = []
    for cls, fm in failing.items():
        if not fm.get("pc"):
            continue
        pc = int(fm["pc"], 16)
        idx = fm.get("index") if isinstance(fm.get("index"), int) else 0
        candidates = [(abs(i - idx), i, r) for i, r in enumerate(commit) if r["pc"] == pc]
        if not candidates:
            continue
        _, i, row = min(candidates)
        if row["mn"] not in OPS:
            continue
        op, w = OPS[row["mn"]]
        occurrence = sum(1 for r in commit[:i] if r["pc"] == pc)
        spike_at = [k for k, s in enumerate(spike) if s[0] == pc]
        if occurrence >= len(spike_at):
            continue
        k = spike_at[occurrence]
        before = next((s[2] for s in reversed(spike[:k]) if s[2] is not None), 0)
        frm = next((s[3] for s in reversed(spike[:k]) if s[3] is not None), 0)
        rm = row["rm"]
        static = row["raw"] >> 12 & 7
        if static != 7:
            rm = static
        elif rm == 7:
            rm = frm
        if rm not in ir.RM:
            continue
        a, b = row["opa"], row["opb"]
        ieee_res, ieee_flags = ieee(op, w, a, b, rm)
        dut_res = row["result"] if w == 64 else row["result"] & 0xFFFFFFFF
        spike_res = spike[k][4]
        spike_res = None if spike_res is None else (spike_res if w == 64 else spike_res & 0xFFFFFFFF)
        wi = in_width(op, w)
        ops = ir.operands(wi, (a, b))
        rec = dict(dir=str(adir.relative_to(R)), cls=cls, pc=hex(pc), op=op, w=w, rm=rm, rm_name=ir.RM[rm],
                   operands=[a] if op != "fdiv" else [a, b], a_class=ir.classify(ops[0], wi)[1],
                   b_class=ir.classify(ops[1], wi)[1] if op == "fdiv" else None,
                   dut_result=hex(dut_res), dut_flags=row["fflags"], spike_result=None if spike_res is None else hex(spike_res),
                   spike_flags_before=before, spike_flags_after=spike[k][2],
                   ieee_result=hex(ieee_res), ieee_flags=ieee_flags,
                   dut_result_ok=dut_res == ieee_res, dut_flags_ok=row["fflags"] == ieee_flags,
                   spike_result_ok=spike_res == ieee_res if spike_res is not None else None,
                   spike_flags_ok=(spike[k][2] == (before | ieee_flags)) if spike[k][2] is not None else None,
                   exact_overflow=exact_overflows(op, w, a, b), backend=attempt.get("backend"))
        if op == "fdiv" and not rec["dut_result_ok"] and rm in (0, 1):
            rec["ulp_error"] = int(dut_res) - int(ieee_res)
        rec["group"] = group(rec)
        rec["names"] = dict(dut=names(rec["dut_flags"]), ieee=names(ieee_flags),
                            spike_op=names((spike[k][2] or 0) & ~before) if spike[k][2] is not None else None)
        out.append(rec)
    return out


def main():
    dirs = []
    for pattern in sys.argv[1:]:
        for c in sorted(glob(str(R / pattern))):
            c = Path(c)
            dirs += sorted(p.parent for p in c.glob("round_*/attempt_*/attempt.json"))
            dirs += sorted(p.parent for p in c.glob("validation/run_*/attempt.json"))
    rows = []
    for d in dirs:
        try:
            rows += instances(d)
        except Exception as exc:  # noqa: BLE001 - one unreadable attempt must not stop the triage
            rows.append(dict(dir=str(d.relative_to(R)), error=f"{type(exc).__name__}: {exc}"[:200], group="ERROR"))
    groups = collections.defaultdict(lambda: dict(instances=0, campaigns=set(), backends=collections.Counter(),
                                                  rm=collections.Counter(), ops=collections.Counter(), examples=[],
                                                  spike_matches_ieee=0, spike_known=0))
    for r in rows:
        g = groups[r["group"]]
        g["instances"] += 1
        if "error" in r:
            continue
        g["campaigns"].add(r["dir"].split("/round_")[0].split("/validation/")[0])
        g["backends"][r.get("backend")] += 1
        g["rm"][r["rm_name"]] += 1
        g["ops"][f"{r['op']}.{'s' if in_width(r['op'], r['w']) == 32 and r['op'] in ('fdiv', 'fsqrt') else 'd' if r['op'] in ('fdiv', 'fsqrt') else ''}".rstrip(".")] += 1
        if r["spike_result_ok"] is not None:
            g["spike_known"] += 1
            g["spike_matches_ieee"] += bool(r["spike_result_ok"] and r["spike_flags_ok"] is not False)
        if len(g["examples"]) < 3:
            g["examples"].append({k: r[k] for k in ("dir", "pc", "op", "w", "rm_name", "operands", "dut_result", "names",
                                                    "spike_result", "ieee_result", "ieee_flags", "dut_flags")})
    out = {k: dict(v, campaigns=len(v["campaigns"]), backends=dict(v["backends"]), rm=dict(v["rm"]), ops=dict(v["ops"]))
           for k, v in sorted(groups.items(), key=lambda kv: -kv[1]["instances"])}
    tag = "_".join(Path(p).parts[3] if len(Path(p).parts) > 3 else Path(p).name for p in sys.argv[1:2])
    (HERE / f"instances_{tag}.json").write_text(json.dumps(rows, indent=1, default=str))
    (HERE / f"groups_{tag}.json").write_text(json.dumps(out, indent=1, default=str))
    for k, v in out.items():
        print(f"{v['instances']:5d}  {k:60s} campaigns={v['campaigns']:3d} rm={v['rm']} ops={v['ops']} "
              f"spike==ieee {v['spike_matches_ieee']}/{v['spike_known']}")


if __name__ == "__main__":
    main()
