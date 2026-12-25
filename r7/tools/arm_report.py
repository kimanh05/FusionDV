#!/usr/bin/env python3
"""Per-round report of campaign arms: target, plan status, gate, credit, model calls and cost."""
import glob
import json
import sys
from pathlib import Path

for arm in sys.argv[1:]:
    s = json.loads((Path(arm) / "summary.json").read_text())
    print("==", Path(arm).name, {k: s.get(k) for k in ("scope", "provider", "model", "baseline", "final", "stop", "seconds",
                                                    "validated_delta_total", "observed_delta_total")})
    print("   performance", s.get("performance"))
    inference = cost = calls = rejected = 0
    for row in s["rounds"]:
        directory = Path(arm) / f"round1wt_{row['round']}"
        metrics = [json.loads(Path(f).read_text()) for f in sorted(glob.glob(str(directory / "decision_*_metrics.json")))
                   if "bridge" not in f]
        inference += sum(m.get("seconds", 0) for m in metrics)
        cost += sum(m.get("cost_usd_list_price") or 0 for m in metrics)
        calls += len(metrics)
        rejected += sum(m.get("status") == "REJECTED" for m in metrics)
        plan = row.get("agent_plan") or {}
        print(f"  r{row['round']} {row.get('status')} {(plan.get('target_id') or '').split('.')[-1]} {plan.get('status')} "
              f"gate={row.get('gate')} {row.get('gate_blockers')} val={[x.split('.')[-1] for x in row.get('validated_delta') or []]} "
              f"withheld={ {k.split('.')[-1]: v for k, v in (row.get('withheld') or {}).items()} } calls={len(metrics)} "
              f"s={row.get('seconds')} {(row.get('error') or '')[:90]}")
        for m in metrics:
            if m.get("status") == "REJECTED":
                print("     rejected:", (m.get("reason") or m.get("error_type") or "")[:150])
    print(f"  inference={inference:.1f}s calls={calls} rejected={rejected} cost_list_usd={cost:.3f}")
