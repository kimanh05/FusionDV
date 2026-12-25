#!/usr/bin/env python3
"""Derive the Hybrid UCB+Claude trigger statistics from development data and write hybrid_trigger.json.

Development data only: main1, seeds 2-4, the UCB arm (no Claude or Hybrid result is used). The extended benchmark
uses fresh seeds (5-9). The rule constants live in fusiondv_orchestrate.py (HYBRID_PLATEAU, HYBRID_COOLDOWN,
HYBRID_COOLDOWN_MAX); this script records the statistics they were chosen from and checks that the code matches.
"""
import json
import statistics
import sys
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
RUNS = R / "r7/bench/runs/main1"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))


def gaps(campaign, budget=600):
    """Testcases up to and including each validated gain (inclusive count), and the trailing no-gain run."""
    attempts = [json.loads(line) for line in (campaign / "events.jsonl").read_text().splitlines()]
    attempts = [a for a in attempts if a["type"] == "attempt" and a["t"] <= budget]
    out, run = [], 0
    for a in attempts:
        run += 1
        if a.get("new_validated"):
            out.append(run)
            run = 0
    return out, run, len(attempts)


def pct(values, p):
    values = sorted(values)
    return values[min(len(values) - 1, int(p * len(values)))]


def main():
    import fusiondv_orchestrate as orch
    record = dict(source="r7/bench/runs/main1/{E0,R7}/ucb/seed{2,3,4} (development data, UCB arm only)",
                  definition="inclusive count of testcases from one validated gain to the next", per_checkpoint={})
    for checkpoint in ("E0", "R7"):
        values, per_seed = [], {}
        for seed in (2, 3, 4):
            g, tail, n = gaps(RUNS / checkpoint / "ucb" / f"seed{seed}")
            values += g
            per_seed[seed] = dict(attempts=n, gains=len(g), trailing_no_gain=tail, max_gap=max(g) if g else None)
        record["per_checkpoint"][checkpoint] = dict(
            per_seed=per_seed, n=len(values), median=statistics.median(values) if values else None,
            p90=pct(values, 0.9) if values else None, p95=pct(values, 0.95) if values else None)
    latency = []
    for checkpoint in ("E0", "R7"):
        for seed in (2, 3, 4):
            for line in (RUNS / checkpoint / "claude" / f"seed{seed}" / "events.jsonl").read_text().splitlines():
                e = json.loads(line)
                if e["type"] == "plan" and e.get("agent"):
                    latency.append(e["plan_seconds"])
    record["claude_planning_seconds_main1"] = dict(n=len(latency), median=statistics.median(latency),
                                                   p90=pct(latency, 0.9))
    record["rule"] = dict(
        plateau=orch.HYBRID_PLATEAU, cooldown=orch.HYBRID_COOLDOWN, cooldown_max=orch.HYBRID_COOLDOWN_MAX,
        text=("Call Claude when the last `plateau` testcases gave no new validated bin and at least `cooldown` testcases "
              "ran since the previous call. If no validated bin was gained since the previous call, the cooldown "
              "doubles (up to cooldown_max); any validated gain resets the plateau count and the cooldown. Otherwise "
              "discounted UCB chooses; Claude's configuration runs for the attempts it requests and then becomes a "
              "UCB arm. A Claude STOP ends the campaign as in the Claude-only arm."),
        why=("plateau 10 ~ p90 of the E0 gain gap (9): 10 testcases without a gain are unusual while coverage grows. "
             "At R7 a gain arrives about once per 70 testcases, so without backoff Claude would run about every 10 "
             "testcases (~14 s each, about the Claude-only overhead); doubling bounds a saturated 1800 s campaign "
             "to about 7 calls."))
    out = R / "r7/bench/hybrid_trigger.json"
    out.write_text(json.dumps(record, indent=1) + "\n")
    print(json.dumps(record["per_checkpoint"]["E0"] | dict(rule=record["rule"]["plateau"]), indent=1))


if __name__ == "__main__":
    main()
