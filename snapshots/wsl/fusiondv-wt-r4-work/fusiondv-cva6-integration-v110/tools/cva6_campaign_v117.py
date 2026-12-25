#!/usr/bin/env python3
"""Bounded live Agent rounds; feedback is reverified by each orchestrator invocation."""
import argparse,json,subprocess,sys,uuid
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_execution_runner_v114 as runner

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--budget',type=int,default=2)
    ap.add_argument('--execute',action='store_true')
    ap.add_argument('--mock-qwen',action='store_true')
    ap.add_argument('--mock-backend',choices=['DATA','SEQUENCE','STATE'],default='SEQUENCE')
    ap.add_argument('--goal',choices=['AUTO','DATA','SEQUENCE','STATE'],default='AUTO')
    ap.add_argument('--timeout',type=int,default=120)
    ap.add_argument('--llm-timeout',type=int,default=120)
    ap.add_argument('--round-timeout',type=int,default=900)
    ap.add_argument('--num-predict',type=int,default=300)
    a=ap.parse_args()
    if not 1<=a.budget<=20: ap.error('budget 1..20')
    if not 1<=a.timeout<=180 or not 30<=a.llm_timeout<=900 or not 60<=a.round_timeout<=1800: ap.error('invalid time bounds')
    if not 80<=a.num_predict<=300: ap.error('num-predict 80..300')
    if a.execute and a.mock_qwen: ap.error('mock cannot execute')
    key='campaign_'+uuid.uuid4().hex[:12]
    out=p.ROOT/'experiments/cva6_closure'/key;out.mkdir(parents=True)
    rows=[]
    for i in range(a.budget):
        cmd=[sys.executable,str(p.ROOT/'tools/cva6_orchestrator_v116.py'),
             '--round',f'round1cascade_{key}_{i+1}','--run-id',f'{key}_{i+1}',
             '--execute' if a.execute else '--dry-run','--mock-backend',a.mock_backend,
             '--goal',a.goal if i==0 else 'AUTO','--timeout',str(a.timeout),'--llm-timeout',str(a.llm_timeout),'--num-predict',str(a.num_predict)]
        if a.mock_qwen: cmd.append('--mock-qwen')
        rc,state=runner.run_bounded(cmd,p.ROOT,out/f'round_{i+1}.log',a.round_timeout)
        result=p.ROOT/'experiments/cva6_closure/orchestrator_v116'/f'{key}_{i+1}'/'result.json'
        record=json.loads(result.read_text()) if result.is_file() else dict(status='MISSING_RESULT')
        # A failed advisory proposal cannot be executed. Each new invocation
        # replans from reverified DUT feedback and freshly pinned evidence.
        if state!='EXITED': record=dict(status='ROUND_TIMEOUT')
        feedback_path=result.parent/'feedback.json'
        fb=json.loads(feedback_path.read_text()) if feedback_path.is_file() else {}
        before_path=result.parent/'pending_coverage_before.json';after_path=result.parent/'pending_coverage_after.json'
        before=json.loads(before_path.read_text()) if before_path.is_file() else {}
        after=json.loads(after_path.read_text()) if after_path.is_file() else {}
        novel=sorted(set(after.get('distinct_candidate_bins',[]))-set(before.get('distinct_candidate_bins',[])))
        rows.append(dict(goal=a.goal if i==0 else 'AUTO',selected=fb.get('selected') or (json.loads(Path(record['plan']).read_text())['decision']['action_id'] if record.get('plan') else None),candidate_new_over_baseline=fb.get('candidate_new_count'),candidate_new_unique_count=len(novel) if after else None,candidate_new_unique_bins=novel,cumulative_candidate_hit=506+len(after['distinct_candidate_bins']) if after else None,round=i+1,returncode=rc,result=str(result),status=record['status'],next_plan_status=record.get('next_plan_status'),process_state=state))
        (out/'result.json').write_text(json.dumps(dict(rounds=rows,coverage_merge='NOT_RUN'),indent=2))
        if rc or record['status'] not in ('ROUND_COMPLETED','DRY_RUN_PASS'): break
    print(out/'result.json')
    return 0 if len(rows)==a.budget and all(x['returncode']==0 and x['status'] in ('ROUND_COMPLETED','DRY_RUN_PASS') for x in rows) else 2
if __name__=='__main__': raise SystemExit(main())
