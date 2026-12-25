"""Reconstruct post-R2 WT and cross-reference directed tests by exact native key."""
import argparse
import csv
import hashlib
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

import cva6_campaign_wt as wt
from cva6_wt_capabilities import data_candidate, sequence_candidate

FAMILY = {
    "cg_atomic": "hybrid", "cg_atomic_permission": "hybrid",
    "cg_compressed": "data", "cg_csr": "state",
    "cg_d_ext_conv": "data", "cg_exception": "state",
    "cg_extra_isa": "data", "cg_f_ext_conv": "data",
    "cg_fence_t": "outside_work_scope", "cg_fp_ctrl": "state",
    "cg_interrupt": "state", "cg_memory_map": "hybrid",
    "cg_perf": "state", "cg_pmp": "state", "cg_privilege": "state",
    "cg_sv39": "state", "cg_trap_context": "state", "cg_trap_vector": "state",
}
HISTORY_ROOT = Path("/home/kiman/fusiondv-cva6-integration-v110/reports")
DATA_GROUPS = {"cg_m_ext", "cg_alu", "cg_rv64i", "cg_compressed", "cg_extra_isa",
               "cg_d_ext_conv", "cg_f_ext_conv", "cg_rv64i_mem"}


def classify(bin_id):
    group, point, _ = bin_id.split(".", 2)
    if group == "cg_compressed" and point == "cp_c_ctrl_opcode":
        return "hybrid"
    if group == "cg_fp_ctrl" and point == "cp_ftran_pattern":
        return "hybrid"
    if group == "cg_csr" and "cache" in point:
        return "outside_work_scope"
    if group in {"cg_exception", "cg_pmp"} and (
            "fault" in point or "priority" in point):
        return "hybrid"
    return FAMILY[group]


def native_metadata(key):
    return dict(field.split("\x02", 1) for field in key.split("\x01") if field)


def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def write_tsv(path, rows):
    with path.open("x", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]), delimiter="\t")
        writer.writeheader()
        writer.writerows(rows)


def r2_checkpoint(r2):
    keys, scope, obs, val = wt.checkpoint(False)
    summary = json.loads((r2 / "summary.json").read_text())
    assert summary["baseline"] == [1664, 1612] and summary["denominator"] == 2020
    credits = {}
    for index, row in enumerate(summary["rounds"], 1):
        folder = r2 / f"round1wt_{index}"
        assert row["round"] == index and row == json.loads((folder / "feedback.json").read_text())
        path = folder / "native_bins.json"
        assert sha(path) == row["evidence_sha256"]["native_bins.json"]
        hits = set(json.loads(path.read_text())["observed"])
        delta = wt.apply_feedback(scope, obs, val, hits, row["gate"] == "PASS_SCOPED")
        assert list(delta) == [row["observed_delta"], row["validated_delta"]]
        credits.update({b: index for b in delta[1]})
    assert [len(obs), len(val)] == summary["final"] == [1664, 1619]
    return keys, scope, obs, val, credits


def rebase_history(recorded, reports):
    path = Path(recorded)
    return reports / path.relative_to(HISTORY_ROOT) if path.is_relative_to(HISTORY_ROOT) else path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("r2_campaign", type=Path)
    parser.add_argument("reports", type=Path)
    parser.add_argument("e0", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--prior-audit", type=Path, required=True)
    args = parser.parse_args()
    keys, scope, obs, val, r2_credits = r2_checkpoint(args.r2_campaign)
    e0_sha = sha(args.e0)
    assert e0_sha == "0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836"
    e0 = wt.native(args.e0.read_bytes())
    e0_exact = {b for b in scope & e0.keys() if keys[b] == e0[b][0] and e0[b][1]}
    claims, trials, inputs = defaultdict(list), defaultdict(list), {}
    manifests = sorted({p for glob in ("directed*/results.json", "reaudit_directed_final*/results.json",
                                      "wt_followup*/results.json") for p in args.reports.glob(glob)})
    for manifest in manifests:
        inputs[str(manifest)] = sha(manifest)
        for test in json.loads(manifest.read_text()):
            declared = set(test.get("new_validated", []))
            oracle = test.get("oracle") or {}
            contracts = test.get("target_contracts") or {}
            stage = manifest.parent
            if stage.name.startswith("wt_followup"):
                credit = stage / "new_hits.tsv"
                if credit.is_file():
                    inputs[str(credit)] = sha(credit)
                    declared = {row["bin"] for row in wt.table(credit.read_bytes())
                                if row["test"] == test["name"] and row["validated_delta"] == "1"}
            recorded = test.get("coverage_output")
            if not recorded:
                continue
            evidence = rebase_history(recorded, args.reports)
            if not evidence.is_file():
                continue
            raw = wt.native(evidence.read_bytes())
            matches = {b for b in declared & val & raw.keys() if raw[b][0] == keys[b] and raw[b][1]}
            if matches:
                assert sha(rebase_history(test["elf"], args.reports)) == test["elf_sha256"]
                inputs[str(evidence)] = sha(evidence)
                for b in matches:
                    claims[b].append(dict(test=test["name"], manifest=str(manifest),
                                          elf_sha256=test["elf_sha256"], raw_sha256=inputs[str(evidence)],
                                          oracle=test.get("validation_scope"), count=raw[b][1]))
            requested = set(test.get("requested_bins") or []) | set(contracts)
            for b in requested & scope:
                trials[b].append(dict(test=test["name"], stage=stage.name,
                                      validation=test.get("validation"),
                                      hit=bool(b in raw and raw[b][0] == keys[b] and raw[b][1])))
    prior = {row["bin"]: row for row in wt.table(args.prior_audit.read_bytes())}
    inputs[str(args.prior_audit)] = sha(args.prior_audit)
    rows = []
    sampler_digests = {}
    for b in sorted(scope - val):
        meta = native_metadata(keys[b])
        disposition = "OBSERVED_ORACLE_OPEN" if b in obs else "NO_EXACT_HIT"
        if b == "cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow":
            disposition = "KNOWN_DEV_060"
        elif b.startswith("cg_pmp.cp_fault_combination."):
            disposition = "FAULT_SETUP_HOOK_REQUIRED"
        elif b.startswith("cg_extra_isa.") and "ZEXT" in b.upper():
            disposition = "KNOWN_ZEXT_H_DECODE_DEVIATION"
        elif classify(b) == "outside_work_scope":
            disposition = "OUTSIDE_CURRENT_WORK_SCOPE_RETAINED"
        source = wt.CVA6 / "src/cov" / Path(meta["f"]).name
        line = int(meta["l"])
        source_lines = source.read_text().splitlines()
        if source not in sampler_digests:
            sampler_digests[source] = sha(source)
        previous = prior.get(b, {})
        if previous:
            assert previous["frozen_decision"] == "include"
        prior_hash = previous.get("source_sha256", "")
        matched_source = prior_hash == sampler_digests[source]
        if previous and matched_source and disposition in ("NO_EXACT_HIT", "OBSERVED_ORACLE_OPEN"):
            disposition = previous["category"].upper()
        if b.startswith(("cg_d_ext_conv.cross_conv_opcode_boundary.",
                         "cg_f_ext_conv.cross_conv_opcode_boundary.")) and not data_candidate(b):
            disposition = "SAMPLER_MASK_CANNOT_EMIT"
        supported = [label for eligible, label in (
            (data_candidate(b), "DATA_EXPLORATORY"),
            (sequence_candidate(b), "CASCADE_EXPLORATORY"),
            (b in wt.state.PROPERTIES and getattr(wt.state.PROPERTIES[b], "auto_eligible", True),
             "BMC_REGISTERED"),
        ) if eligible]

        rows.append(dict(bin=b, group=b.rsplit(".", 1)[0], sensitivity=classify(b),
                         observed=int(b in obs), disposition=disposition,
                         wt_fp_data_candidate=int(data_candidate(b)),
                      r2_data_candidate=int(b.startswith(("cg_m_ext.", "cg_alu."))),
                         r2_registered_state=int(b in wt.state.PROPERTIES),
                         exact_e0_hit=int(b in e0_exact), source=meta["f"], line=line,
                         declaration=source_lines[line - 1].strip(),
                         sampler_sha256=sampler_digests[source], supported_routes=",".join(supported),
                         prior_sampler_sha256=prior_hash, prior_sampler_matches=int(matched_source),
                         prior_evidence=previous.get("evidence", ""), rationale=previous.get("rationale", ""),
                         prior_runtime_result=previous.get("runtime_result", ""),
                         prior_runtime_evidence=previous.get("runtime_evidence", ""),
                         native_key_sha256=hashlib.sha256(keys[b].encode()).hexdigest(),
                         directed_trials=json.dumps(trials[b], ensure_ascii=False)))
    data = sorted(b for b in scope if b.split(".")[0] in DATA_GROUPS)
    data_rows = [dict(bin=b, observed=int(b in obs), validated=int(b in val),
                      wt_fp_data_candidate=int(data_candidate(b)),
                      r2_data_candidate=int(b.startswith(("cg_m_ext.", "cg_alu."))),
                      exact_e0_hit=int(b in e0_exact), r2_round=r2_credits.get(b, ""),
                      directed_exact_credit=json.dumps(claims[b], ensure_ascii=False))
                 for b in data]
    args.output.mkdir()
    write_tsv(args.output / "missing_validated.tsv", rows)
    write_tsv(args.output / "data_family_provenance.tsv", data_rows)
    write_tsv(args.output / "directed_exact_credit.tsv",
              [dict(bin=b, exact_e0_hit=int(b in e0_exact), **proof)
               for b, proofs in sorted(claims.items()) for proof in proofs])
    report = dict(observed=len(obs), validated=len(val), applicable=len(scope),
                  missing_class=dict(Counter(row["sensitivity"] for row in rows)),
                  missing_group=dict(Counter(row["group"] for row in rows)),
                  disposition=dict(Counter(row["disposition"] for row in rows)),
                  prior_source_evidence=sum(bool(row["prior_evidence"]) for row in rows),
                  matching_prior_sampler=sum(row["prior_sampler_matches"] for row in rows),
                  route_counts=dict(Counter(route for row in rows
                                         for route in row["supported_routes"].split(",") if route)),
                  unmapped=sum(not row["supported_routes"] for row in rows),
                  r2_prefix_exact_e0_hits=sum(row["r2_data_candidate"] and row["exact_e0_hit"]
                                             for row in data_rows),
                  missing_observed=sum(row["observed"] for row in rows),
                  data_family_bins=len(data), data_family_directed_exact_credit=sum(bool(claims[b]) for b in data),
                  r2_data_prefix_total=sum(row["r2_data_candidate"] for row in data_rows),
                  r2_data_prefix_missing=sum(row["r2_data_candidate"] and not row["validated"] for row in data_rows),
                  r2_data_prefix_directed_exact_credit=sum(row["r2_data_candidate"] and
                      row["directed_exact_credit"] != "[]" for row in data_rows),
                  exact_e0_covered=len(e0_exact), frozen_e0_sha256=e0_sha,
                  blind_c70_sha256=sha(wt.RELEASE / "evidence/blind_c70_inputs.zip"),
                  directed_inputs=inputs, r2_credits=r2_credits)
    assert report["blind_c70_sha256"] == wt.C70_SHA
    wt.save(args.output / "summary.json", report)
    print(json.dumps({k: v for k, v in report.items() if k != "directed_inputs"}, indent=2))


if __name__ == "__main__":
    main()
