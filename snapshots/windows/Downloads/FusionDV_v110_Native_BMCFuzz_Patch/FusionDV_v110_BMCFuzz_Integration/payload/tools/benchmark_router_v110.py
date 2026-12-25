#!/usr/bin/env python3
"""Three-way planner comparison ONLY; no backend execution. Six defined goal labels."""
from __future__ import annotations
import argparse,csv,json,random,statistics,sys,time
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT))
from src.core import fusiondv_agent_v110 as agent

def main(argv=None):
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--repeats',type=int,default=2)
    ap.add_argument('--policies',nargs='+',choices=['always_data','registry','llm'],default=['always_data','registry','llm'])
    ap.add_argument('--model',default='qwen3:4b-instruct')
    ap.add_argument('--ollama-url',default='http://localhost:11434/api/chat')
    ap.add_argument('--llm-timeout',type=int,default=90)
    a=ap.parse_args(argv)
    if not 1<=a.repeats<=100:ap.error('--repeats must be 1..100')
    out=ROOT/'experiments'/'router_v110'/(datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ_')+str(time.time_ns()%10000))
    out.mkdir(parents=True,exist_ok=False)
    policies=list(dict.fromkeys(a.policies))
    tasks=[(p,g,r) for g in agent.GOALS for p in policies for r in range(a.repeats)]
    random.Random(20261013).shuffle(tasks)
    rows=[]
    for i,(policy,goal,rep) in enumerate(tasks,1):
        begin=time.perf_counter(); selected='ERROR'; err=''; match=False
        try:
            plan=agent.choose(goal,policy,model=a.model,url=a.ollama_url,timeout=a.llm_timeout)
            selected=plan['strategy'];match=plan['capability_match']
        except Exception as exc:err=f'{type(exc).__name__}: {exc}'[:600]
        rows.append({'policy':policy,'goal_id':goal,'goal_family':agent.expected_strategy(goal),
                     'repeat':rep+1,'selected_strategy':selected,'match':match,
                     'planning_seconds':round(time.perf_counter()-begin,3),'error':err})
        print(f'[{i:03d}/{len(tasks)}] goal={goal} policy={policy} selected={selected} match={match}',flush=True)
    with (out/'decisions.csv').open('w',encoding='utf-8',newline='') as f:
        writer=csv.DictWriter(f,rows[0].keys());writer.writeheader();writer.writerows(rows)
    summary={}
    for p in policies:
        group=[r for r in rows if r['policy']==p]
        times=[r['planning_seconds'] for r in group if not r['error']]
        summary[p]={'correct':sum(r['match'] for r in group),'total':len(group),
                    'accuracy':round(sum(r['match'] for r in group)/len(group),3),
                    'errors':sum(bool(r['error']) for r in group),
                    'median_planning_seconds':statistics.median(times) if times else None,
                    'per_family':{f:{'correct':sum(x['match'] for x in group if x['goal_family']==f),
                                      'n':sum(x['goal_family']==f for x in group)}
                                  for f in ['DATA','SEQUENCE','STATE']}}
    result={'schema':'fusiondv.v110.planner_only.1','dataset_size_distinct_goals':len(agent.GOALS),
            'goal_families':{'DATA':4,'SEQUENCE':1,'STATE':1},
            'backend_executed':False,'dut_coverage_measured':False,
            'note':'Repetitions on six known labels; not unseen generalization; BMC not invoked.',
            'policies':summary}
    (out/'summary.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    lines=['# FusionDV v1.1 three-way router evaluation','','**Planner-only. No DUT coverage measured.**','','|Policy|Correct/Total|Accuracy|Median planning|Errors|','|---|---:|---:|---:|---:|']
    for p,v in summary.items():lines.append(f"|{p}|{v['correct']}/{v['total']}|{100*v['accuracy']:.1f}%|{v['median_planning_seconds']} s|{v['errors']}|")
    lines+=['','Only six distinct goal descriptions; weak test of reasoning and generalization.','This report must NOT be used as evidence BMCFuzz has been executed.','']
    (out/'report.md').write_text('\n'.join(lines),encoding='utf-8')
    print(f'REPORT={out/"report.md"}');print(f'CSV={out/"decisions.csv"}')
    return 1 if any(r['error'] for r in rows) else 0
if __name__=='__main__':raise SystemExit(main())
