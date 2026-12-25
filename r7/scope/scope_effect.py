#!/usr/bin/env python3
"""Record the effect of configs/wt_scope_r7.json on the R7 counts. R6 numbers are recomputed, not edited."""
import collections
import json
import sys
from pathlib import Path

R = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import cva6_hole_analysis as analysis  # noqa: E402


def pct(part, whole):
    return round(100 * part / whole, 2)


def main():
    _, scope6, obs6, val6 = analysis.baseline_r6()
    record = json.loads(analysis.R7_CHECKPOINT.read_text())
    proven_before = set(record["kept"]) | set(record["promoted"])
    pending = set(record["pending"])
    scope_rec = json.loads(analysis.R7_SCOPE.read_text())
    excluded = set(scope_rec["excluded"])
    _, scope, obs, proven = analysis.baseline_r7()
    with_pending = (proven_before | pending) - excluded
    rows = dict(
        r6_released=dict(denominator=len(scope6), observed=len(obs6), validated=len(val6),
                         observed_pct=pct(len(obs6), len(scope6)), validated_pct=pct(len(val6), len(scope6))),
        r7_before_scope=dict(denominator=len(scope6), observed=len(obs6), proven=len(proven_before),
                             with_pending=len(proven_before | pending),
                             observed_pct=pct(len(obs6), len(scope6)), proven_pct=pct(len(proven_before), len(scope6)),
                             with_pending_pct=pct(len(proven_before | pending), len(scope6)),
                             r6_validated_pct=pct(len(val6), len(scope6))),
        r7_after_scope=dict(denominator=len(scope), observed=len(obs), proven=len(proven),
                            with_pending=len(with_pending),
                            observed_pct=pct(len(obs), len(scope)), proven_pct=pct(len(proven), len(scope)),
                            with_pending_pct=pct(len(with_pending), len(scope)),
                            r6_validated_same_denominator_pct=pct(len(val6 - excluded), len(scope))),
        excluded=len(excluded),
        excluded_by_category=dict(collections.Counter(row["category"] for row in scope_rec["excluded"].values())),
        excluded_observed=sorted(excluded & obs6), excluded_validated=sorted(excluded & val6),
        excluded_pending=sorted(excluded & pending), excluded_proven=sorted(excluded & proven_before),
        kept_for_review=dict(sorted((name, dict(category=row["category"], reason=row["reason"],
                                                observed=name in obs6, validated=name in val6))
                                    for name, row in scope_rec["kept_for_review"].items())),
    )
    out = R / "r7/scope/scope_effect.json"
    out.write_text(json.dumps(rows, indent=1, ensure_ascii=False) + "\n")
    print(json.dumps({k: v for k, v in rows.items() if k != "kept_for_review"}, indent=1))
    for name, row in rows["kept_for_review"].items():
        print(row["category"], name, "observed" if row["observed"] else "", "validated" if row["validated"] else "")


if __name__ == "__main__":
    main()
