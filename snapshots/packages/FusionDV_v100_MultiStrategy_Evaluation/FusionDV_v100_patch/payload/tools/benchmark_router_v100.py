#!/usr/bin/env python3
"""Matched-workload planner benchmark (NO execution, NO DUT coverage).

Every policy sees the exact same set of five existing ISS goals and identical
first-attempt description. Counts only valid route/tool selection and latency.
This is a small taxonomy smoke benchmark, NOT evidence that LLM coverage closure
is better than deterministic policy. See README_V100.md.
"""
from __future__ import annotations

import argparse
import csv
from datetime import datetime, timezone
import json
import math
from pathlib import Path
import random
import statistics
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from src.core import fusiondv_agent_v100 as ag


def wilson(hit: int, n: int, z: float = 1.96) -> tuple[float, float]:
    if n == 0:
        return (0., 0.)
    p = hit / n
    den = 1. + z*z/n
    center = (p + z*z/(2*n))/den
    radius = z*math.sqrt(p*(1-p)/n + z*z/(4*n*n))/den
    return (max(0.,center-radius), min(1.,center+radius))


def percentile(samples: list[float], fraction: float) -> float | None:
    if not samples:
        return None
    a = sorted(samples)
    k = (len(a)-1)*fraction
    lo, hi = int(k), min(len(a)-1,int(k)+1)
    return round(a[lo]*(hi-k)+a[hi]*(k-lo),3)


def summarize(rows: list[dict], policies: list[str]) -> dict:
    result={}
    for policy in policies:
        r=[x for x in rows if x['policy']==policy]
        valid=[x for x in r if x['valid_plan']]
        matched=[x for x in r if x['capability_match']]
        latency=[x['planning_seconds'] for x in r if x['valid_plan']]
        expected={"DATA":0,"SEQUENCE":0}
        hits={"DATA":0,"SEQUENCE":0}
        for row in r:
            e=row['expected_strategy']; expected[e]+=1
            if row['capability_match']:hits[e]+=1
        result[policy]={"samples":len(r), "valid_plans":len(valid),
                        "valid_plan_rate":round(len(valid)/len(r),4) if r else None,
                        "correct_routes":len(matched),
                        "route_accuracy":round(len(matched)/len(r),4) if r else None,
                        "route_accuracy_wilson95":tuple(round(x,4) for x in wilson(len(matched),len(r))),
                        "per_strategy":{k:{"correct":hits[k],"total":v} for k,v in expected.items()},
                        "median_planner_seconds":percentile(latency,.5),
                        "p95_planner_seconds":percentile(latency,.95),
                        "planner_error_count":sum(bool(x['error']) for x in r),
                        "selected_strategy_counts":{s:sum(x['strategy']==s for x in r) for s in ['DATA','SEQUENCE','ERROR']}}
    return result


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--repeats',type=int,default=3)
    p.add_argument('--policies',nargs='+',choices=['always_data','registry','rule','llm'],default=['always_data','registry','llm'])
    p.add_argument('--model',default='qwen3:4b-instruct')
    p.add_argument('--ollama-url',default='http://localhost:11434/api/chat')
    p.add_argument('--llm-timeout',type=int,default=90)
    p.add_argument('--out',type=Path)
    a=p.parse_args()
    if not 1<=a.repeats<=100:
        p.error('--repeats must be in 1..100')
    policies=list(dict.fromkeys(a.policies))
    stamp=datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ')
    out=a.out or ROOT/'experiments'/'router_v100'/stamp
    if out.exists() and any(out.iterdir()):
        p.error(f'Output directory must be empty or new: {out}')
    out.mkdir(parents=True,exist_ok=True)
    items=[(goal,policy,rep) for rep in range(1,a.repeats+1) for goal in ag.GOALS for policy in policies]
    random.Random(20261013).shuffle(items)
    rows=[]
    for idx,(goal,policy,rep) in enumerate(items,1):
        begin=time.perf_counter()
        strategy='ERROR'; valid=False; match=False; err=''; prob=''; profile=''
        try:
            plan=ag.choose(goal,policy,1,None,model=a.model,url=a.ollama_url,timeout=a.llm_timeout)
            strategy=plan['strategy']; valid=True; match=plan['capability_match']
            prob=plan['sdmodel_probability']; profile=plan['profile']
        except Exception as exc:
            err=f'{type(exc).__name__}: {exc}'[:500]
        sec=round(time.perf_counter()-begin,3)
        row={'goal_id':goal,'family':ag.goal_strategy(goal),'expected_strategy':ag.goal_strategy(goal),
             'policy':policy,'repeat':rep,'strategy':strategy,
             'valid_plan':valid,'capability_match':match,'probability':prob,
             'profile':profile,'planning_seconds':sec,'error':err}
        rows.append(row)
        print(f'[{idx:03d}/{len(items)}] goal={goal} policy={policy:<11} selected={strategy:<8} matched={match} planning={sec:.2f}s',flush=True)
        if err:print(f'  ERROR: {err}',file=sys.stderr)
    with (out/'decisions.csv').open('w',newline='',encoding='utf-8') as f:
        writer=csv.DictWriter(f,fieldnames=list(rows[0].keys())); writer.writeheader(); writer.writerows(rows)
    summary={'schema':'fusiondv.v100.router_eval.1','version':ag.VERSION,
             'experiment':'PLANNER_ONLY','dataset':'Five existing ISS goal definitions',
             'goal_ids':sorted(ag.GOALS),'policies':policies,'repeats':a.repeats,
             'time':'UTC','model':a.model,'ollama_url':a.ollama_url,
             'backend_executed':False,'dut_coverage_measured':False,
             'notes':['One SEQUENCE vs four DATA goals; report per-family scores, not only overall.',
                      'Expected routing is deterministic and simple; higher accuracy is NOT verification effectiveness.',
                      'No hardware simulation. Errors count against accuracy.'],
             'policies_summary':summarize(rows,policies)}
    (out/'summary.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
    lines=['# FusionDV v1.0 — Router-only baseline evaluation','',
           '**Not DUT functional coverage. No backend was executed.**','',
           f'Goals: {len(ag.GOALS)} (4 DATA, 1 SEQUENCE), repeats: {a.repeats}.', '',
           '| Policy | Correct routes | Strict accuracy | 95% Wilson (descriptive) | Median planner | Errors |',
           '|---|---:|---:|---|---:|---:|']
    for name,vals in summary['policies_summary'].items():
        low,high=vals['route_accuracy_wilson95']
        lines.append(f"| {name} | {vals['correct_routes']}/{vals['samples']} | {100*vals['route_accuracy']:.1f}% | {low:.2f}–{high:.2f} | {vals['median_planner_seconds']}s | {vals['planner_error_count']} |")
    lines += ['', '## Interpretation',
              'Matching the expected strategy on this five-goal task does not demonstrate intelligent coverage closure.',
              'Rule/registry can achieve 100% on this small taxonomy. The point is validating the real Qwen route output and its latency.',
              'Compare actual coverage HIT and elapsed time separately in `benchmark_iss_v100.py`; do not combine their rates.',
              'The five goal definitions are fixed, so repeats do not constitute independent unseen examples.', '']
    (out/'report.md').write_text('\n'.join(lines),encoding='utf-8')
    print(f'REPORT={out/"report.md"}');print(f'CSV={out/"decisions.csv"}')
    return 0 if all(not r['error'] for r in rows) else 1


if __name__=='__main__':
    sys.exit(main())
