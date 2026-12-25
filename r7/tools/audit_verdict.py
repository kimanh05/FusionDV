#!/usr/bin/env python3
"""Decide KEEP, REVOKE or PENDING for each credited bin from the R7 per-class replay evidence."""
import collections, csv, glob, json, os, re, sys
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import cva6_oracle as oracle

def load_runs(root):
    return [json.loads(Path(path).read_text()) for path in sorted(glob.glob(str(root / "*/summary.json")))]


def run_blockers(run):
    return oracle.run_blockers(run.get("dut_success"), run.get("spike_rc") == 0, run.get("classes"), run["deviation"])


def main():
    prov = json.loads((R / "r7/provenance/credit_provenance.json").read_text())
    classes = json.loads((R / "fusiondv-cva6-integration-v110/configs/wt_oracle_classes.json").read_text())["bins"]
    baseline = json.loads((R / "fusiondv-cva6-integration-v110/configs/wt_boot_baseline.json").read_text())
    runs = load_runs(R / "r7/audit")
    validated = set(prov["bins"])
    results, new_eligible = {}, {}
    usable = [r for r in runs if not run_blockers(r)]
    hit_index, usable_index = collections.defaultdict(list), collections.defaultdict(list)
    for run in runs:
        for name in run.get("hits") or {}:
            hit_index[name].append(run)
    for run in usable:
        for name in run["hits"]:
            usable_index[name].append(run)
    for bin_id in classes:
        needed = oracle.required_classes(bin_id, classes)
        supporters, best = [], None
        for run in usable_index.get(bin_id, []):
            missing = oracle.unmet(bin_id, classes, run["classes"], run["hits"][bin_id], baseline)
            if not missing:
                supporters.append(run["ids"][0])
            elif best is None or len(missing) < len(best):
                best = missing
        all_hits = len(hit_index.get(bin_id, []))
        if supporters:
            verdict, reason = "KEEP", None
        elif all_hits == 0:
            verdict, reason = "NO_HIT", None
        elif not usable_index.get(bin_id):
            verdict, reason = "PENDING", "ONLY_IN_VOID_RUNS"
        else:
            verdict, reason = "PENDING", "+".join(sorted(best))
        row = dict(verdict=verdict, reason=reason, required=sorted(needed), supporters=len(supporters),
                   example=supporters[:3], hits=all_hits)
        if bin_id in validated:
            row["old"] = {k: prov["bins"][bin_id].get(k) for k in ("stage", "origin_layer", "manual", "first_credit_kinds")}
            results[bin_id] = row
        elif verdict == "KEEP":
            new_eligible[bin_id] = row
    for bin_id in validated - results.keys():
        results[bin_id] = dict(verdict="UNCLASSIFIED", reason="not in applicable oracle table", required=[], supporters=0, example=[], hits=0)
    out = R / "r7/audit_result"; out.mkdir(exist_ok=True)
    (out / "ledger.json").write_text(json.dumps(dict(results=results, new_eligible=new_eligible), indent=0))
    with open(out / "ledger.tsv", "w", newline="") as handle:
        w = csv.writer(handle, delimiter="\t"); w.writerow(["bin", "verdict", "reason", "required", "supporters", "hits", "stage", "layer", "manual"])
        for key, row in sorted(results.items()):
            old = row.get("old", {})
            w.writerow([key, row["verdict"], row["reason"], ",".join(row["required"]), row["supporters"], row["hits"],
                        old.get("stage"), old.get("origin_layer"), old.get("manual")])
    count = collections.Counter(r["verdict"] for r in results.values())
    print(dict(runs=len(runs), usable=len(usable), blockers=collections.Counter(b for r in runs for b in run_blockers(r)).most_common()))
    print(count)
    print("reasons", collections.Counter(r["reason"] for r in results.values() if r["verdict"] == "PENDING").most_common(30))
    print("no hit:", [k for k, r in results.items() if r["verdict"] == "NO_HIT"])
    print("new eligible:", sorted(new_eligible))
    print("by group", collections.Counter((k.split(".")[0], r["verdict"]) for k, r in results.items() if r["verdict"] != "KEEP").most_common(40))
    return 0


if __name__ == "__main__":
    sys.exit(main())
