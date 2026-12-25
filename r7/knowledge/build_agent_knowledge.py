#!/usr/bin/env python3
"""Build configs/wt_dut_knowledge.json, the compact DUT knowledge the planner sends to the agent.

Inputs are r7/knowledge/known_issues.json, r7/knowledge/dut_profile.json and configs/wt_scope_r7.json.
Every row keeps its status. Only VERIFIED rows may be stated as facts; the planner labels the rest.
Profile notes are short paraphrases of dut_profile.json; the topic name points to the full evidence.
"""
import hashlib
import json
import re
from pathlib import Path

R = Path(__file__).resolve().parents[2]
CONFIGS = R / "fusiondv-cva6-integration-v110/configs"
SOURCES = {
    "known_issues": R / "r7/knowledge/known_issues.json",
    "dut_profile": R / "r7/knowledge/dut_profile.json",
    "scope": CONFIGS / "wt_scope_r7.json",
}
OUT = CONFIGS / "wt_dut_knowledge.json"

# Short statements of dut_profile.json items whose status is not SAME. The status is copied from the source.
PROFILE_NOTES = {
    "Core configuration identity": "DUT cv64a6_imafdc_sv39 WT; docs describe VtCPU cv64a6_sc_imafdc_sv39_wb (not in tree)",
    "ISA: ZEXT.H (Zbb) and C.ZEXT.H (Zcb)": "RV64 zext.h (OP-32) and c.zext.h not decoded as ZEXTH; see KI-ZEXTH",
    "Custom CSR 0x7C2 (ACC_CONS)": "DUT-only CSR 0x7C2; behaviour with accelerator off not checked",
    "PMP entry count": "8 PMP entries (docs say 16); entries 8-15 read 0; Spike --pmpregions=8",
    "HPM event encodings": "22 event selectors in perf_counters.sv; no reference for counter values",
    "PLIC sources/targets (SoC level)": "Only apb_timer (0x1800_0000) drives PLIC sources [6:3]; UART/SPI/Ethernet tied 0",
    "Superscalar issue / commit ports": "Single issue, 2 commit ports; issue_2 is out of scope",
    "Data cache type": "WT D-cache; no dirty eviction or FENCE-triggered flush (WB only)",
    "HPDcache": "Compiled but not elaborated; ignore",
    "Cache geometry": "I$ 16KiB 4-way, D$ 32KiB 8-way; target geometry unknown",
    "CVXIF coprocessor": "CvxifEn=1; illegal words go to CVXIF, custom-1/2 may not trap; avoid them",
    "Memory map: main RAM": "DRAM 0x8000_0000 + 1GiB decoded, 256MiB storage; aliasing above not checked",
    "Memory map: cache-controlled 0x0800_0000": "No slave at 0x0800_0000 in the DUT TB (decode error)",
    "Memory map: UART": "DUT UART at 0x1000_0000 (mock); sampler/doc use 0x1002_0000, which is unmapped",
    "Memory map: PLIC": "Sampler PLIC_end_minus_1 0x0FFF_FFFF is outside the DUT PLIC decode",
    "Memory map: CLINT": "CLINT 0x0200_0000 len 0xC0000; doc control window 0x0201_0000 lands on CLINT",
    "Memory map: control/reset/clock/peripheral windows": "Only 0x0201_0000 decoded; reset/clock/peripheral windows unmapped",
    "Memory map: Debug region": "Debug region 0x0-0x1000; normal-mode protection not found",
    "Memory map: DUT-only peripherals": "Timer 0x1800_0000, SPI/Ethernet/GPIO windows; SPI and Ethernet disabled",
    "Data-side PMA and bus-error reporting": "Data path checks PMP only; decode errors likely do not trap (code read)",
    "Sampler's own memory map": "Sampler compiles the VtCPU doc map, not the DUT TB map (93 bins)",
    "Spike reference ISA string": "Spike lacks Zicond, Zcb, fence.t, custom CSRs: such ops break lockstep",
    "Crosswalk provenance": "COV/FL/TP links are partial hints; none verified for this DUT",
}

# Rules for every stimulus. Each comes from one VERIFIED known-issue row named by id.
RULES = {
    "SN-001": "Avoid MRET/SRET to S/U with MPRV=1, LR faults, LR on R-only PMP, non-canonical VA: run is voided",
    "KI-044": "Program vectored stvec with a 256B-aligned base",
    "OL-SPIKE-ISA": "Never emit Zcb or czero.* in campaign ELFs",
    "KI-DIVSQRT-RM": "FDIV/FSQRT: use RNE/RTZ only; RDN/RUP/RMM misround on this RTL",
    "KI-DIVSQRT-BOX": "Never feed un-NaN-boxed single operands to FSQRT.S",
    "SN-NANBOX": "FP32 operands must be NaN-boxed; unboxed values sample as qNaN",
    "KI-PMP-TOR": "Do not write pmpaddr[i] below a locked TOR entry while entry i is not TOR",
    "KI-MPP2": "Do not write mstatus.MPP=2",
    "OL-IRQ": "Interrupt tests must read mip while the source is pending",
}

# Planning text that changed after the R7 scope update. Each replaces the row's consequence text.
SCOPE_UPDATES = {
    "SE-IGN99": "85 of the 99 SV ignore_bins are now out of the denominator (wt_scope_r7.json); "
                "14 stay for review and are plannable",
    "KI-MPP2": "Do not write MPP=2 in credit runs; MPP_x_value_2 stays in scope as KNOWN_RTL_ISSUE",
    "SE-PENDING85": "R6-credited PENDING bins are not plannable targets (no hole evidence); a clean run that "
                    "hits them may re-validate them",
}
# Planning text backed by R7 campaign evidence gathered after known_issues.json was generated.
CAMPAIGN_UPDATES = {
    "KI-FCVT-NV": "FP->int W: any |x| >= 2^31 sets NV even when it rounds to INT_MIN (R7 DUT, "
                  "r7/runs/scope_r7/mismatch_r5); L uses the same RTL condition, not run. A failing case stops "
                  "the program, so later cases never run",
}
STATUS_MEANING = {
    "VERIFIED": "checked against RTL, build config or runs in R7",
    "DOCUMENTED_ONLY": "stated in a document or earlier report, not rechecked",
    "UNVERIFIED": "hypothesis, not checked",
    "SAME/DIFFERENT/DUT_ONLY/DOC_ONLY": "profile comparison of Viettel docs with the DUT tree",
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


GLOB = re.compile(r"cg_[\w.\[\]]+(\.\*)?")
# SN-FCVT-REACH lists short bin names under three labels, all UNVERIFIED. Each label becomes its own row.
FCVT_REACH = {
    "unreachable_by_math_UNVERIFIED": "UNVERIFIED: likely unreachable, float spacing makes the exact bound "
                                      "unrepresentable; spend at most one attempt",
    "unreachable_by_KI-FCVT-NV_UNVERIFIED": "UNVERIFIED: exact INT_MIN sets NV on this RTL (KI-FCVT-NV), so "
                                             "min_in_range is likely unreachable",
    "reachable_candidate_UNVERIFIED": "UNVERIFIED candidate: non-integer operand just above -2^31 that rounds "
                                      "to INT_MIN with NV=0, e.g. -2147483647.5 RNE",
}


def matcher(entry):
    """Return the bin-matching rule of a known-issue row. Free-text groups are not matched."""
    groups = entry.get("affected_bins_or_groups") or {}
    rule = {}
    if isinstance(groups.get("regex"), str) and groups["regex"].startswith(("cg_", "(?i)")):
        rule["regex"] = groups["regex"]
    ids = [i for i in groups.get("ids") or [] if i.startswith("cg_")]
    if ids:
        rule["ids"] = ids
    globs = [g if "." in g else g + ".*" for g in groups.get("groups") or [] if GLOB.fullmatch(g)]
    if globs:
        rule["globs"] = globs
    return rule


def fcvt_reach_rows(entry):
    groups = entry["affected_bins_or_groups"]
    rows = []
    for label, text in FCVT_REACH.items():
        names = [name.split(" ")[0].split(".")[-1] for name in groups[label]]
        regex = r"cg_[fd]_ext_conv\.cross_conv_opcode_boundary\.(" + "|".join(names) + ")"
        rows.append(dict(id=f"{entry['id']}:{label.rsplit('_', 1)[0]}", kind=entry["kind"], status="UNVERIFIED",
                         match=dict(regex=regex), planning=text))
    return rows


def main():
    issues = json.loads(SOURCES["known_issues"].read_text())["entries"]
    profile = json.loads(SOURCES["dut_profile"].read_text())["items"]
    by_id = {row["id"]: row for row in issues}
    for key in RULES:
        if by_id[key]["status"] != "VERIFIED":
            raise SystemExit(f"rule {key} is not VERIFIED")
    rows = []
    for item in profile:
        if item["status"] == "SAME":
            continue
        rows.append(dict(topic=item["topic"], status=item["status"], note=PROFILE_NOTES[item["topic"]]))
    if len(rows) != len(PROFILE_NOTES):
        raise SystemExit("profile notes differ from dut_profile.json")
    out_issues = []
    for row in issues:
        if row["id"] == "SN-FCVT-REACH":
            out_issues.extend(fcvt_reach_rows(row))
            continue
        rule = matcher(row)
        if not rule:
            continue
        out_issues.append(dict(id=row["id"], kind=row["kind"], status=row["status"], match=rule,
                               planning=CAMPAIGN_UPDATES.get(row["id"], SCOPE_UPDATES.get(
                                   row["id"], row["consequence_for_planning"]))))
    record = dict(
        version=1,
        sources={name: dict(path=str(path.relative_to(R)), sha256=sha(path)) for name, path in SOURCES.items()},
        status_meaning=STATUS_MEANING,
        dut="CVA6 PULP v1.0.0 cv64a6_imafdc_sv39, WT D-cache, 8 PMP, single issue, CVXIF on",
        reference="Spike rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei --pmpregions=8",
        rules=[dict(id=key, status="VERIFIED", rule=text) for key, text in RULES.items()],
        profile=rows,
        issues=out_issues,
        missing=["Original mentor Known Issues document (2026-10-23) not found; derived copies used"],
    )
    OUT.write_text(json.dumps(record, indent=1, ensure_ascii=False) + "\n")
    print(OUT, len(rows), "profile rows,", len(out_issues), "matchable issues,", len(RULES), "rules")


if __name__ == "__main__":
    main()
