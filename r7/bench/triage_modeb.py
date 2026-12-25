#!/usr/bin/env python3
"""Bug triage for Mode B (DRVFuzz native) campaigns.

Usage: python3 triage_modeb.py <phase> [...]      (campaign dirs runs/<phase>/<ckpt>/drvfuzz_native*/seed<k>)

Two independent views, never added together:
1. Common-validator triage: the native DUT runs that went through the FusionDV common validator (validation/run_*)
   are triaged with exactly the triage_bench.py rules (first divergence per run, evidence-based attribution).
   Written to triage.json in the triage_bench schema, so analyze_bench.py compares it with Mode A arms.
2. Native findings: every difference DRVFuzz's own checker reported (exception-difference and write-difference
   removal reports, initialization failures), with DRVFuzz's own tag. Each finding is checked against the common
   validator's verdict on the CVA6 ELF of the same DRVFuzz iteration:
   - CONFIG_OR_REFERENCE: CVA6 raises illegal-instruction on a Zfa instruction that DRVFuzz's Spike accepts (DRVFuzz
     puts Zfa in the Spike/CVA6 intersection ISA; CVA6 WT has no Zfa; the common runner's Spike has no Zfa either);
     DRVFuzz's "CSR DIFFERENCE" tag (implementation-defined CSR values).
     Reading the `time` CSR: DRVFuzz's Spike has Zicntr, CVA6 WT has no `time` CSR and traps (allowed).
   - TRACE_ARTIFACT: DRVFuzz's own tag "CVA6 FPU-to-Integer Trace Mislogging".
   - CONFIRMED: the common validator fails on the same mnemonic in that run; the root cause is the bucket/key the
     triage_bench rules give that failure (e.g. VERIFIED_KI KI-DIVSQRT-RM).
   - NOT_CONFIRMED: the common validator does not fail on that mnemonic in that run.
"""
import collections
import gzip
import json
import re
import sys
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "r7/bench"))
import triage_bench as tb  # noqa: E402

ZFA = re.compile(r"^(fli|fminm|fmaxm|fround|froundnx|fcvtmod|fmvh|fmvp|fleq|fltq)\.")
HEADER = re.compile(r"^## Test Instruction #(\d+)[, (]+global index (\d+)\)?")
ROW = re.compile(r"^\|\s*(Spike|CVA6)\s*\|\s*`([^`]*)`\s*\|(.*)$")


def parse_report(path):
    """Findings in one DRVFuzz removal report: instruction, per-implementation cells, tag, classification."""
    kind = "EXCEPTION" if "exception_removal" in path.name else "WRITE" if "write_removal" in path.name else "INITIAL"
    findings, cur = [], None
    for line in path.read_text(errors="replace").splitlines():
        m = HEADER.match(line)
        if m:
            cur = dict(kind=kind, test_index=int(m.group(1)), global_index=int(m.group(2)), tag=None,
                       classification=None, source=None, rows={})
            findings.append(cur)
            continue
        if cur is None:
            continue
        if line.startswith("- Tag:"):
            cur["tag"] = line.split(":", 1)[1].strip()
        elif line.startswith("- Classification:"):
            cur["classification"] = line.split(":", 1)[1].strip()
        elif line.startswith("- Difference source:"):
            cur["source"] = line.split(":", 1)[1].strip()
        r = ROW.match(line)
        if r:
            cur["rows"][r.group(1)] = dict(instruction=r.group(2), cells=[c.strip() for c in r.group(3).split("|")[:-1]])
    if kind == "INITIAL" and not findings:
        findings.append(dict(kind=kind, test_index=None, global_index=None, tag=None, classification=None,
                             source=None, rows={}, text=path.read_text(errors="replace")[:400]))
    return findings


def mnemonic(instruction):
    return instruction.split()[0] if instruction else "?"


def rounding(instruction):
    m = re.search(r",\s*(rne|rtz|rdn|rup|rmm|dyn)\b", instruction or "")
    return m.group(1) if m else None


def common_triage(cdir):
    """triage_bench rules on the validated native runs; returns (summary, events, events_by_run_dir)."""
    events, by_run = [], collections.defaultdict(list)
    for path in sorted(cdir.glob("validation/run_*/attempt.json")):
        attempt = json.loads(path.read_text())
        attempt.setdefault("status", "MEASURED")
        for e in tb.triage_attempt(path.parent, attempt):
            row = dict(e, t=attempt["t"], attempt=attempt["index"], backend="DRVFUZZ", role=attempt.get("role"),
                       dir=str(path.parent.relative_to(cdir)))
            events.append(row)
            by_run[str(Path(attempt.get("drvfuzz_run_dir") or "").resolve())].append(row)
    firsts = {}
    for e in events:
        if e["bucket"] in ("VERIFIED_KI", "SUSPECTED_KI", "RTL_CANDIDATE"):
            k = (e["bucket"], e["key"])
            if k not in firsts or e["t"] < firsts[k]["t"]:
                firsts[k] = e
    summary = dict(
        verified_ki={k[1]: firsts[k]["t"] for k in firsts if k[0] == "VERIFIED_KI"},
        suspected_ki={k[1]: firsts[k]["t"] for k in firsts if k[0] == "SUSPECTED_KI"},
        rtl_candidates={k[1]: dict(t=firsts[k]["t"], dir=firsts[k]["dir"], why=firsts[k]["why"])
                        for k in firsts if k[0] == "RTL_CANDIDATE"},
        template_known_issues=sorted({e["key"] for e in events if e["bucket"] == "TEMPLATE" and (e["key"] or "").startswith("KI-")}),
        buckets=dict(collections.Counter(e["bucket"] for e in events)))
    return summary, events, by_run


def event_mnemonic(e):
    parts = (e.get("key") or "").split(":")
    for p in parts[1:]:
        if re.match(r"^[a-z][a-z0-9.]*$", p):
            return p
    m = re.search(r"\b([a-z]+\.[a-z.]+)\b", e.get("why") or "")
    return m.group(1) if m else None


def isolated_attribution(cdir, cva6_dir, mn):
    """Triage-bench attribution of a failing oracle class on mnemonic `mn` in one validated run, judged on its own.
    The per-run first-divergence rule marks it DERIVED when an earlier mismatch exists; that rule is for counting
    and says nothing about whether this mismatch is real, so a native finding is confirmed against it alone."""
    for path in cdir.glob("validation/run_*/attempt.json"):
        attempt = json.loads(path.read_text())
        if str(Path(attempt.get("drvfuzz_run_dir") or "").resolve()) != cva6_dir:
            continue
        attempt.setdefault("status", "MEASURED")
        decode, _, _, ref_rows = tb.evidence(path.parent, attempt)
        for cls, v in (attempt.get("oracle") or {}).items():
            if v.get("status") != "FAIL" or cls == "COMMIT_FLOW":
                continue
            fm = v.get("first_mismatch") or {}
            pc = int(fm["pc"], 16) if fm.get("pc") else (ref_rows[fm["index"]]["pc"] if isinstance(fm.get("index"), int)
                                                          and 0 <= fm["index"] < len(ref_rows) else None)
            if pc is None or decode.get(pc, ("?",))[0] != mn:
                continue
            iso = dict(attempt, oracle={cls: v}, deviation_ids=[])
            rows = [e for e in tb.triage_attempt(path.parent, iso) if e["bucket"] != "DERIVED"]
            if rows:
                return rows[0], f"isolated {cls} at {pc:#x}"
    return None, None


def native_findings(cdir, by_run, start):
    out = []
    for run_dir in sorted((cdir / "native").glob("spike_cva6_rv64/*")):
        if not run_dir.is_dir():
            continue
        stamp = run_dir.name.split("_")
        t_run = float(stamp[0]) + float(stamp[1]) / 1e9 - start if stamp[0].isdigit() else None
        for report in sorted(run_dir.glob("**/report_0*_*.md")):
            if not re.search(r"(exception_removal|write_removal|initial_failure)\.md$", report.name):
                continue
            if "write_history_min" in str(report) or "write_replay" in str(report):
                continue  # reduction artefacts of a finding already reported by its removal report
            cva6_dir = str((report.parent / "CVA6").resolve())
            common = [e for e in by_run.get(cva6_dir, []) if e["bucket"] not in ("DERIVED",)]
            for f in parse_report(report):
                spike = f["rows"].get("Spike", {})
                cva6 = f["rows"].get("CVA6", {})
                mn = mnemonic(spike.get("instruction") or cva6.get("instruction"))
                f.update(run=run_dir.name, report=str(report.relative_to(cdir)), t=t_run, mnemonic=mn,
                         rm=rounding(spike.get("instruction")), cva6_dir=cva6_dir)
                tag = f.get("tag") or ""
                if f["kind"] == "EXCEPTION" and ZFA.match(mn) and (cva6.get("cells") or [""])[-1] == "0x2":
                    f.update(verdict="CONFIG_OR_REFERENCE", root="ZFA_IN_DRVFUZZ_SPIKE_ISA_NOT_IN_CVA6")
                elif (f["kind"] == "EXCEPTION" and mn.startswith("csrr") and re.search(r",\s*timeh?\s*,", spike.get("instruction") or "")
                      and (cva6.get("cells") or [""])[-1] == "0x2"):
                    # DRVFuzz appends _Zicntr to Spike's ISA (src/impls/spike/execute.rs:182-183); CVA6 WT has no
                    # `time` CSR and traps, which the privileged spec allows (M-mode emulation).
                    f.update(verdict="CONFIG_OR_REFERENCE", root="ZICNTR_TIME_CSR_IN_DRVFUZZ_SPIKE_NOT_IN_CVA6")
                elif "Trace Mislogging" in tag:
                    f.update(verdict="TRACE_ARTIFACT", root="DRVFUZZ_TAG_CVA6_FPU_TO_INT_TRACE")
                elif "CSR DIFFERENCE" in tag:
                    f.update(verdict="CONFIG_OR_REFERENCE", root="DRVFUZZ_TAG_CSR_DIFFERENCE")
                else:
                    match = [e for e in common if event_mnemonic(e) == mn]
                    if not by_run.get(cva6_dir) and cva6_dir not in by_run:
                        f.update(verdict="NOT_VALIDATED", root=None)
                    elif match:
                        best = sorted(match, key=lambda e: ["VERIFIED_KI", "SUSPECTED_KI", "RTL_CANDIDATE"].index(e["bucket"])
                                      if e["bucket"] in ("VERIFIED_KI", "SUSPECTED_KI", "RTL_CANDIDATE") else 9)[0]
                        f.update(verdict="CONFIRMED", root=f"{best['bucket']}:{best['key']}", common_why=best["why"],
                                 confirmation="first divergence of the run")
                    else:
                        iso, how = isolated_attribution(cdir, cva6_dir, mn)
                        if iso is not None:
                            f.update(verdict="CONFIRMED", root=f"{iso['bucket']}:{iso['key']}", common_why=iso["why"],
                                     confirmation=how)
                        else:
                            f.update(verdict="NOT_CONFIRMED", root=None,
                                     common_events=[f"{e['bucket']}:{e['key']}" for e in common][:6],
                                     note="the common oracle keeps the first mismatch per class only")
                f.pop("rows", None)
                f["spike"], f["cva6"] = spike, cva6
                out.append(f)
    return out


def triage_campaign(cdir):
    config = json.loads((cdir / "campaign_config.json").read_text())
    summary, events, by_run = common_triage(cdir)
    findings = native_findings(cdir, by_run, config["started"])
    (cdir / "triage.json").write_text(json.dumps(dict(summary=summary, events=events), indent=1))
    roots = collections.defaultdict(lambda: dict(count=0, first_t=None, tags=collections.Counter()))
    for f in findings:
        key = (f["verdict"], f.get("root") or f"{f['kind']}:{f['mnemonic']}")
        r = roots[key]
        r["count"] += 1
        r["tags"][f.get("tag") or "-"] += 1
        if f["t"] is not None and (r["first_t"] is None or f["t"] < r["first_t"]):
            r["first_t"] = round(f["t"], 3)
    native = dict(findings=len(findings), by_verdict=dict(collections.Counter(f["verdict"] for f in findings)),
                  roots=[dict(verdict=k[0], root=k[1], count=v["count"], first_t=v["first_t"], tags=dict(v["tags"]))
                         for k, v in sorted(roots.items())],
                  drvfuzz_tags=dict(collections.Counter(f.get("tag") or "-" for f in findings)))
    (cdir / "native_findings.json").write_text(json.dumps(dict(summary=native, findings=findings), indent=1, default=str))
    return summary, native


def main():
    for phase in sys.argv[1:]:
        for cdir in sorted((R / "r7/bench/runs" / phase).glob("*/drvfuzz_native*/seed*")) if not Path(phase).is_dir() \
                else [Path(phase)]:
            if not (cdir / "validation_summary.json").is_file():
                continue
            s, n = triage_campaign(cdir)
            print(cdir, "common: verified", sorted(s["verified_ki"]), "suspected", sorted(s["suspected_ki"]),
                  "candidates", len(s["rtl_candidates"]), "| native:", n["by_verdict"])


if __name__ == "__main__":
    main()
