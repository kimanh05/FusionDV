#!/usr/bin/env python3
"""Bounded live Agent rounds; feedback is reverified by each orchestrator invocation."""
import argparse,json,subprocess,sys,uuid
from pathlib import Path
import cva6_coverage_plan_v114 as p

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--budget',type=int,default=2)
    ap.add_argument('--execute',action='store_true')
    ap.add_argument('--mock-qwen',action='store_true')
    ap.add_argument('--mock-backend',choices=['DATA','SEQUENCE'],default='SEQUENCE')
    a=ap.parse_args()
    if not 1<=a.budget<=20: ap.error('budget 1..20')
    if a.execute and a.mock_qwen: ap.error('mock cannot execute')
    key='campaign_'+uuid.uuid4().hex[:12]
    out=p.ROOT/'experiments/cva6_closure'/key;out.mkdir()
    rows=[]
    for i in range(a.budget):
        cmd=[sys.executable,str(p.ROOT/'tools/cva6_orchestrator_v116.py'),
             '--round',f'round1cascade_{key}_{i+1}','--run-id',f'{key}_{i+1}',
             '--execute' if a.execute else '--dry-run','--mock-backend',a.mock_backend]
        if a.mock_qwen: cmd.append('--mock-qwen')
        with (out/f'round_{i+1}.log').open('x') as log:
            rc=subprocess.run(cmd,stdout=log,stderr=subprocess.STDOUT,timeout=1800).returncode
        result=p.ROOT/'experiments/cva6_closure/orchestrator_v116'/f'{key}_{i+1}'/'result.json'
        record=json.loads(result.read_text())
        rows.append(dict(round=i+1,returncode=rc,result=str(result),status=record['status']))
        (out/'result.json').write_text(json.dumps(dict(rounds=rows,coverage_merge='NOT_RUN'),indent=2))
        if rc or record['status'] not in ('ROUND_COMPLETED','DRY_RUN_PASS'): break
    print(out/'result.json')
    return 0 if len(rows)==a.budget and all(x['returncode']==0 for x in rows) else 2
if __name__=='__main__': raise SystemExit(main())
