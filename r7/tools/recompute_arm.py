#!/usr/bin/env python3
"""Recompute a finished campaign arm from its stored traces, without the agent and without trusting feedback.json.

For each round: check every evidence hash, recompute the gate and oracle classes from the DUT/Spike traces,
recompute the coverage delta from the R7 checkpoint, and compare with what the campaign recorded.
"""
import json
import sys
from pathlib import Path

R = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import cva6_campaign_wt as wt  # noqa: E402
from cva6_hole_analysis import baseline_r7  # noqa: E402


def main(arm):
    arm = Path(arm)
    summary = json.loads((arm / "summary.json").read_text())
    _, scope, obs, val = baseline_r7()
    if [len(obs), len(val)] != summary["baseline"] or len(scope) != summary["denominator"]:
        raise SystemExit("arm does not start from the current R7 checkpoint")
    rows = []
    for stored in summary["rounds"]:
        out = arm / f"round1wt_{stored['round']}"
        row = json.loads((out / "feedback.json").read_text())
        bad = [name for name, digest in row["evidence_sha256"].items() if wt.sha(out / name) != digest]
        bins = out / "native_bins.json"
        counts = json.loads(bins.read_text())["counts"] if bins.is_file() else {}
        verdict = dict(gate=row.get("gate"), classes=row.get("oracle"))
        recomputed = False
        if bins.is_file() and row.get("dut_completed"):
            verdict = wt.evaluate_round(out, row["tohost"], True,
                                        row.get("spike_status") == "EXITED" and row.get("spike_returncode") == 0,
                                        row.get("action"),
                                        (row.get("directed_replay") or {}).get("native_target_hit", True))
            recomputed = True
        new_obs, new_val, _ = wt.credit_bins(scope, obs, val, counts, verdict["gate"] == "PASS_SCOPED",
                                             verdict.get("classes") or {})
        rows.append(dict(round=row["round"], hashes_ok=not bad, gate_recomputed=recomputed,
                         gate=verdict["gate"], gate_matches=verdict["gate"] == row.get("gate"),
                         classes_match=verdict.get("classes") == row.get("oracle"),
                         delta_matches=[new_obs, new_val] == [row.get("observed_delta", []), row.get("validated_delta", [])],
                         validated=new_val, cumulative=[len(obs), len(val)]))
    final_ok = [len(obs), len(val)] == summary["final"]
    print(json.dumps(dict(arm=str(arm), final=[len(obs), len(val)], final_matches=final_ok, rounds=rows), indent=1))
    ok = final_ok and all(r["hashes_ok"] and r["gate_matches"] and r["classes_match"] and r["delta_matches"] for r in rows)
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
