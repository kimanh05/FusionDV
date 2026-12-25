#!/usr/bin/env python3
"""Offline bug triage for benchmark campaigns: one rule for every arm, applied to stored traces.

Counting rule (per attempt):
1. Monitor events: every DEV_* id the RTL deviation monitor printed is one event, mapped to its known issue.
2. Oracle events: only the first divergence counts. If COMMIT_FLOW failed, the flow divergence is the root and
   every later class mismatch and every trap-class mismatch is DERIVED. Otherwise the lowest-index data/CSR
   mismatch is the root (classes failing on the same instruction merge; later ones are DERIVED), and TRAP,
   TRAP_TVAL and INTERRUPT are judged as separate events.
3. Attribution needs explicit evidence (rounding mode, operand boxing/value, cause pair, CSR field, encoding).
   Buckets: VERIFIED_KI(id), SUSPECTED_KI(id), RTL_CANDIDATE(key), CONFIG_OR_REFERENCE, TEMPLATE (pc outside the
   backend-generated program body: wrapper prologue/handler/final block), HARNESS, DERIVED, UNDETERMINED.
Unique bugs are reported as three separate numbers that are never added: verified KI ids, suspected KI ids and
RTL candidate keys (candidates need manual triage before they count as bugs). TEMPLATE, CONFIG_OR_REFERENCE,
HARNESS, DERIVED and UNDETERMINED never count.
"""
import collections
import gzip
import json
import re
import subprocess
import sys
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import cva6_oracle as oracle  # noqa: E402

KI = {e["id"]: e for e in json.loads((R / "r7/knowledge/known_issues.json").read_text())["entries"]}
DEV_KI = {"DEV_042": "KI-042", "DEV_044": "KI-044", "DEV_060": "KI-060", "DEV_065": "KI-065", "DEV_071": "KI-071",
          "DEV_074": "KI-074", "DEV_083": "KI-083"}
HARNESS_DEV = ("DEV_082", "DEV_084")  # debug_cov is not instantiated; these cannot fire on this DUT
DATA = (oracle.GPR_RESULT, oracle.FPR_RESULT, oracle.STORE_MEM, oracle.LOAD_MEM, oracle.CSR_STATE, oracle.FFLAGS)
TRAPS = (oracle.TRAP, oracle.TRAP_TVAL, oracle.INTERRUPT)
FP_CSRS = {1, 2, 3}
SPIKE_LINE = re.compile(r"^core\s+0:\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)\s+(\S+)")
IRQ_LINE = re.compile(r"exception interrupt #(\d+), epc 0x([0-9a-f]+)")


def ki_bucket(ki_id):
    entry = KI.get(ki_id)
    if entry is None:
        raise KeyError(f"known issue {ki_id} missing from known_issues.json")
    if entry["kind"] == "KNOWN_RTL_ISSUE" and entry["status"] == "VERIFIED":
        return "VERIFIED_KI"
    return "SUSPECTED_KI"


def read(path):
    gz = Path(str(path) + ".gz")
    if gz.is_file():
        return gzip.open(gz, "rt", errors="replace").read()
    return Path(path).read_text(errors="replace") if Path(path).is_file() else ""


def body_range(adir, backend):
    """Program body produced by the backend's algorithm. Outside it: FusionDV/port wrapper code."""
    elf = adir / "generator/generated/program.elf"
    if backend == "DRVFUZZ":
        nm = subprocess.run(["riscv64-unknown-elf-nm", str(elf)], capture_output=True, text=True, check=True).stdout
        sym = {m.group(2): int(m.group(1), 16) for m in re.finditer(r"^([0-9a-f]+)\s+\w\s+(\S+)$", nm, re.M)}
        return sym["user_code"], sym["exit"]
    if backend == "CASCADE":
        meta = json.loads((adir / "generator/generated/testcase.json").read_text())["metadata"]
        return 0x80000000, int(meta["final_block"], 16)
    return 0x80000000, 1 << 64


def evidence(adir, attempt):
    spike = read(adir / "spike.log")
    decode = {}
    for line in spike.splitlines():
        m = SPIKE_LINE.match(line)
        if m:
            decode.setdefault(int(m.group(1), 16), (m.group(3), int(m.group(2), 16)))
    irqs = {int(m.group(2), 16): int(m.group(1)) for m in IRQ_LINE.finditer(spike)}
    commit = [r for r in oracle.committed_stream(oracle.parse_commit_log(read(adir / "cov_commit_hart_0.log")))
              if r["kind"] == "R"]
    ref_rows = []
    if spike and attempt.get("tohost") is not None:
        try:
            ref_rows = oracle.parse_trace(spike, attempt["tohost"])["rows"]
        except Exception:  # noqa: BLE001 - a truncated reference only weakens attribution
            ref_rows = []
    return decode, irqs, commit, ref_rows


def row_at(commit, pc, index):
    rows = [(abs(i - (index or 0)), r) for i, r in enumerate(commit) if r["pc"] == pc]
    return min(rows, key=lambda x: x[0])[1] if rows else None


def unboxed(value):
    return (value >> 32) != 0xFFFFFFFF


def classify_data(cls, fm, pc, decode, commit, failing_same_or_before):
    mnemonic, encoding = decode.get(pc, ("?", None))
    if cls == oracle.CSR_STATE:
        csr, dut, ref = int(fm["csr"], 16), int(fm["dut"], 16), int(fm["ref"], 16)
        if csr == 0x300:
            if (dut >> 11) & 3 == 2 and (ref >> 11) & 3 != 2:
                return "VERIFIED_KI", "KI-MPP2", "mstatus.MPP=2 kept by DUT, legalized by Spike"
            if ((dut ^ ref) >> 13) & 3:
                return "CONFIG_OR_REFERENCE", "CSR_STATE:mstatus.FS", "FS dirty tracking is implementation-defined"
        if csr == 0x301:
            return "CONFIG_OR_REFERENCE", "CSR_STATE:misa", "ISA string/config difference"
        if 0x3A0 <= csr <= 0x3BF:
            if dut ^ ref == 1:
                return "CONFIG_OR_REFERENCE", "CSR_STATE:pmp_granularity", "PMP granularity read-back"
            return "RTL_CANDIDATE", f"CSR_STATE:{csr:#x}", "PMP CSR value (check KI-PMP-TOR lock state)"
        return "RTL_CANDIDATE", f"CSR_STATE:{csr:#x}", "CSR value differs"
    row = row_at(commit, pc, fm.get("index"))
    mn = row["mn"] if row else ""
    if mnemonic.startswith("csrr") and encoding is not None and (encoding >> 20) in FP_CSRS:
        if failing_same_or_before:
            return "DERIVED", None, "reads flags already wrong"
        return "RTL_CANDIDATE", f"FFLAGS_READ:{encoding >> 20:#x}", "FP CSR read differs with no earlier FP mismatch"
    if row and re.match(r"I_F(DIV|SQRT)_([SD])$", mn):
        single = mn.endswith("_S")
        if single and (unboxed(row["opa"]) or (mn.startswith("I_FDIV") and unboxed(row["opb"]))):
            return "VERIFIED_KI", "KI-DIVSQRT-BOX", "single-precision div/sqrt with an un-NaN-boxed operand"
        if row["rm"] in (2, 3, 4):
            return "VERIFIED_KI", "KI-DIVSQRT-RM", f"div/sqrt with rm={row['rm']} (RDN/RUP/RMM)"
        if row["rm"] == 7:
            return "UNDETERMINED", f"{cls}:{mnemonic}:dyn", "dynamic rounding; frm not reconstructed"
        if cls == oracle.FFLAGS:
            extra = fm.get("dut_op_flags", 0) & ~(fm.get("ref_after", 0) & ~fm.get("ref_before", 0))
            if extra & 0x6:
                return "SUSPECTED_KI", "SI-DIVSQRT-FLAGS", f"extra DUT flags {extra:#x} (OF/UF) on div/sqrt"
        return "RTL_CANDIDATE", f"{cls}:{mnemonic}:rm{row['rm']}", "div/sqrt mismatch with RNE/RTZ"
    if cls == oracle.FFLAGS and row and re.match(r"I_FCVT_(W|L)_([SD])$", mn):
        dst, src = re.match(r"I_FCVT_(W|L)_([SD])$", mn).groups()
        dut_nv = fm.get("dut_op_flags", 0) & 0x10
        ref_nv = (fm.get("ref_after", 0) & ~fm.get("ref_before", 0)) & 0x10
        bits = row["opa"] & 0xFFFFFFFF if src == "S" else row["opa"]
        width, ebits, bias = (32, 8, 127) if src == "S" else (64, 11, 1023)
        negative = bits >> (width - 1) & 1
        exponent = ((bits >> (width - 1 - ebits)) & ((1 << ebits) - 1)) - bias
        if dut_nv and not ref_nv and negative and exponent == (31 if dst == "W" else 63):
            return "VERIFIED_KI", "KI-FCVT-NV", "NV on a negative operand with exponent 31/63"
        return "RTL_CANDIDATE", f"FFLAGS:{mnemonic}", "conversion flags differ"
    return "RTL_CANDIDATE", f"{cls}:{mnemonic}", "data mismatch"


def classify_trap(cls, fm, decode, irqs):
    if "dut_traps" in fm or "dut_irqs" in fm:
        return "UNDETERMINED", f"{cls}:count", "trap count differs"
    if cls == oracle.TRAP_TVAL:
        epc = int(fm["epc"], 16)
        if epc in irqs:
            return "RTL_CANDIDATE", f"TRAP_TVAL:irq{irqs[epc]}", "interrupt left tval non-zero"
        _, encoding = decode.get(epc, ("?", None))
        dut, ref = int(fm["dut"], 16), int(fm["ref"], 16)
        if encoding is not None and dut in (encoding, encoding & 0xFFFF) and ref in (0, epc):
            return "VERIFIED_KI", "KI-074", "xtval holds the instruction encoding"
        return "RTL_CANDIDATE", f"TRAP_TVAL:cause{fm.get('cause')}", "tval differs"
    if cls == oracle.TRAP:
        (dc, depc), (rc, _) = fm["dut"], fm["ref"]
        mnemonic, _ = decode.get(int(depc, 16), ("?", None))
        if mnemonic.startswith("lr.") and dc in (6, 7, 15) and rc == {6: 4, 7: 5, 15: 13}[dc]:
            return "VERIFIED_KI", "KI-071", "LR fault reported with a store cause"
        if dc in (1, 5, 7) and rc in (12, 13, 15):
            return "VERIFIED_KI", "KI-065", "access fault instead of page fault"
        return "RTL_CANDIDATE", f"TRAP:dut{dc}_ref{rc}:{mnemonic}", "trap cause/epc differs"
    return "RTL_CANDIDATE", f"INTERRUPT:{fm.get('dut')}", "interrupt differs"


def triage_attempt(adir, attempt):
    backend = attempt["backend"]
    out = []
    def add(bucket, key, why, cls=None):
        out.append(dict(bucket=bucket, key=key, why=why, cls=cls))
    if attempt["status"] == "FAILED":
        add("HARNESS", f"{attempt.get('error', '').split(':')[0]}_FAIL:{backend}", attempt.get("error", "")[:160])
        return out
    for dev in sorted(set(attempt.get("deviation_ids") or [])):
        prefix = "_".join(dev.split("_")[:2])
        if prefix in HARNESS_DEV:
            add("HARNESS", f"DEVIATION:{dev}", "debug deviation cannot fire on this DUT")
        elif prefix in DEV_KI:
            add(ki_bucket(DEV_KI[prefix]), DEV_KI[prefix], f"monitor {dev}")
        else:
            add("RTL_CANDIDATE", f"DEVIATION:{dev}", "unmapped monitor deviation")
    if attempt["status"] == "DUT_FAILED":
        add("HARNESS", "DUT_NOT_COMPLETED", "DUT did not reach tohost within the cycle/time limit; Spike not run")
        return out
    classes = attempt.get("oracle") or {}
    if (classes.get(oracle.COMMIT_FLOW) or {}).get("status") is None and not classes:
        return out
    decode, irqs, commit, ref_rows = evidence(adir, attempt)
    try:
        low, high = body_range(adir, backend)
    except Exception:  # noqa: BLE001
        low, high = 0x80000000, 1 << 64
    failing = {c: (v.get("first_mismatch") or {}) for c, v in classes.items() if v.get("status") == oracle.FAIL}
    flow = failing.pop(oracle.COMMIT_FLOW, None)
    def pc_of(cls, fm):
        if fm.get("pc"):
            return int(fm["pc"], 16)
        idx = fm.get("index")
        if isinstance(idx, int) and 0 <= idx < len(ref_rows):
            return ref_rows[idx]["pc"]
        return None
    flow_idx = None
    if flow is not None:
        flow_idx = flow.get("index", 0) if isinstance(flow.get("index"), int) else 0
        prev = ref_rows[flow_idx - 1]["pc"] if 0 < flow_idx <= len(ref_rows) else None
        mnemonic, _ = decode.get(prev, ("?", None)) if prev is not None else ("?", None)
        if prev is not None and not (low <= prev < high):
            add("TEMPLATE", f"COMMIT_FLOW:{mnemonic}", "divergence in wrapper code", oracle.COMMIT_FLOW)
        else:
            add("UNDETERMINED", f"COMMIT_FLOW:{mnemonic}", "control-flow divergence after this instruction", oracle.COMMIT_FLOW)
    data = []
    for cls, fm in failing.items():
        if cls in TRAPS:
            if flow is not None:
                add("DERIVED", f"{cls}", "after a commit-flow divergence", cls)
            else:
                bucket, key, why = classify_trap(cls, fm, decode, irqs)
                add(bucket, key, why, cls)
            continue
        if "alignment" in fm:
            add("DERIVED", f"{cls}:alignment", "stream alignment lost", cls)
            continue
        idx = fm.get("index") if isinstance(fm.get("index"), int) else None
        if flow_idx is not None and (idx is None or idx >= flow_idx):
            add("DERIVED", f"{cls}", "at or after the commit-flow divergence", cls)
            continue
        pc = pc_of(cls, fm)
        if pc is not None and not (low <= pc < high):
            # Wrapper code (port prologue/handler, FusionDV final block): recorded, but never a root, so it
            # cannot hide a mismatch in the backend-generated body.
            _, key, why = classify_data(cls, fm, pc, decode, commit, False)
            add("TEMPLATE", key, f"pc {pc:#x} outside the generated body ({why})", cls)
            continue
        data.append((idx if idx is not None else 1 << 30, cls, fm))
    if data:
        data.sort(key=lambda x: (x[0], DATA.index(x[1]) if x[1] in DATA else 99))
        root_idx = data[0][0]
        for n, (idx, cls, fm) in enumerate(data):
            if idx > root_idx or (idx == root_idx and n > 0):
                add("DERIVED", f"{cls}", "after or on the same instruction as the root mismatch", cls)
                continue
            pc = pc_of(cls, fm)
            bucket, key, why = classify_data(cls, fm, pc, decode, commit, False)
            add(bucket, key, why, cls)
    return out


def triage_campaign(cdir):
    events = []
    for path in sorted(cdir.glob("round_*/attempt_*/attempt.json")):
        attempt = json.loads(path.read_text())
        for e in triage_attempt(path.parent, attempt):
            events.append(dict(e, t=attempt["t"], attempt=attempt["index"], backend=attempt["backend"],
                               dir=str(path.parent.relative_to(cdir))))
    firsts = {}
    for e in events:
        if e["bucket"] in ("VERIFIED_KI", "SUSPECTED_KI", "RTL_CANDIDATE"):
            k = (e["bucket"], e["key"])
            if k not in firsts or e["t"] < firsts[k]["t"]:
                firsts[k] = e
    template_ki = sorted({e["key"] for e in events if e["bucket"] == "TEMPLATE" and e["key"] and e["key"].startswith("KI-")})
    summary = dict(
        verified_ki={k[1]: firsts[k]["t"] for k in firsts if k[0] == "VERIFIED_KI"},
        suspected_ki={k[1]: firsts[k]["t"] for k in firsts if k[0] == "SUSPECTED_KI"},
        rtl_candidates={k[1]: dict(t=firsts[k]["t"], dir=firsts[k]["dir"], why=firsts[k]["why"])
                        for k in firsts if k[0] == "RTL_CANDIDATE"},
        template_known_issues=template_ki,
        buckets=dict(collections.Counter(e["bucket"] for e in events)))
    (cdir / "triage.json").write_text(json.dumps(dict(summary=summary, events=events), indent=1))
    return summary


def main():
    for phase in sys.argv[1:]:
        for cdir in sorted((R / "r7/bench/runs" / phase).glob("*/*/seed*")):
            if (cdir / "summary.json").is_file():
                if json.loads((cdir / "summary.json").read_text()).get("mode") == "NATIVE_END_TO_END":
                    continue  # Mode B campaigns are triaged by triage_modeb.py (same rules, validation/run_* dirs)
                s = triage_campaign(cdir)
                print(cdir.relative_to(R / "r7/bench/runs"), "verified", sorted(s["verified_ki"]), "suspected",
                      sorted(s["suspected_ki"]), "candidates", len(s["rtl_candidates"]), "template", s["template_known_issues"])


if __name__ == "__main__":
    main()
