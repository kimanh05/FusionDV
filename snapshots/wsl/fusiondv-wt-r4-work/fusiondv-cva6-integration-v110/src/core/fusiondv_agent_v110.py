#!/usr/bin/env python3
"""FusionDV v1.1: additive 3-backend routing (ISS DATA/SEQUENCE + RTL STATE).

No claims of BMC functional coverage without validated DUT artifacts.
Native BMCFuzz is opt-in; Qwen only chooses a strategy, never labels HIT.
"""
from __future__ import annotations
import argparse
from datetime import datetime,timezone
import importlib.util
import json
import os
from pathlib import Path
import secrets
import sys
import time
from types import SimpleNamespace
from urllib.request import Request,urlopen

ROOT=Path(__file__).resolve().parents[2]
if str(ROOT) not in sys.path: sys.path.insert(0,str(ROOT))
from src.backends.state.bmcfuzz_adapter_v110 import BMCConfig,probe,run_native
from src.core import fusiondv_agent_v100 as v100

STATE_GOALS={'RTL_TOGGLE_COVERAGE': 'RTL DUT signal toggle coverage. Requires a supported DUT, BMCFuzz environment and validated RTL coverage report.'}
GOALS={**v100.GOALS,**STATE_GOALS}
STRATEGIES=('DATA','SEQUENCE','STATE')
VERSION='1.1.0-research-prototype'
PROMPT='''You route coverage objectives among three real backends.
DATA: original DRVFuzz, for DIV/REM operand corner cases, Spike ISS checker.
SEQUENCE: Cascade CVA6 handoff via cva6_campaign_v117; exact RAW goal support is unverified.
STATE: original ISCAS BMCFuzz, for RTL signal toggle coverage on supported DUTs, needs native RTL/formal environment.
Do not conflate Spike ISS hits with DUT functional/toggle coverage.
Do not assert that native BMCFuzz is configured, available, or achieved coverage.
Reply ONLY JSON with keys: strategy (DATA|SEQUENCE|STATE), probability (0|0.25|0.5|0.75|1), profile (hazard|random|combined), reason (string).
'''

def expected_strategy(goal:str)->str:
    if goal in STATE_GOALS:return 'STATE'
    return v100.goal_strategy(goal)

def validate_plan(raw,goal:str)->dict:
    if goal not in GOALS:raise ValueError(f'Unknown goal {goal}')
    if not isinstance(raw,dict):raise ValueError('Planner must emit JSON object')
    strategy=raw.get('strategy')
    if strategy not in STRATEGIES:raise ValueError(f'Unsupported strategy: {strategy!r}')
    p=raw.get('probability',1.0)
    if type(p) not in (int,float) or p not in v100.PROBS:
        raise ValueError('Invalid SDModel probability')
    profile=raw.get('profile','hazard')
    if profile not in v100.PROFILES:raise ValueError('Invalid profile')
    reason=raw.get('reason','')
    if not isinstance(reason,str):raise ValueError('Invalid reason')
    return {'goal_id':goal,'strategy':strategy,
            'backend':{'DATA':'DRVFuzz','SEQUENCE':'Cascade','STATE':'BMCFuzz_ORIGINAL'}[strategy],
            'sdmodel_probability':float(p),'profile':profile,'reason':reason[:300],
            'capability_match':strategy==expected_strategy(goal)}

def choose(goal,policy,previous=None,*,model='qwen3:4b-instruct',url='http://localhost:11434/api/chat',timeout=90)->dict:
    if policy=='registry':
        return validate_plan({'strategy':expected_strategy(goal),'probability':1.0,'profile':'hazard','reason':'registry baseline'},goal)
    if policy=='always_data':
        return validate_plan({'strategy':'DATA','probability':1.0,'profile':'hazard','reason':'always DATA baseline'},goal)
    if policy!='llm':raise ValueError('Unknown policy')
    payload={'goal_id':goal,'description':GOALS[goal],'previous_feedback':previous,
             'backends':list(STRATEGIES),'native_bmcfuzz_ready':'UNKNOWN (must check preflight)'}
    req=Request(url,headers={'Content-Type':'application/json'},method='POST',
       data=json.dumps({'model':model,'stream':False,'format':'json',
           'options':{'temperature':0,'num_predict':240},
           'messages':[{'role':'system','content':PROMPT},
                       {'role':'user','content':json.dumps(payload)}]}).encode('utf-8'))
    with urlopen(req,timeout=timeout) as response:
        data=json.loads(response.read().decode('utf-8'))
    content=data.get('message',{}).get('content','')
    if not isinstance(content,str): raise ValueError('Ollama returned non-text content')
    return validate_plan(v100._decode_response(content),goal)

def execute_iss(goal,plan,args,run_id,attempt):
    if plan['strategy'] == 'SEQUENCE':
        raise ValueError('Use tools/cva6_campaign_v117.py for Cascade SEQUENCE; legacy RISCV-DV execution disabled')
    old_plan={**plan,'sdmodel':plan['strategy']=='DATA'}
    old=SimpleNamespace(model=args.model,ollama_url=args.ollama_url,distro=args.distro,
        wsl_timeout=args.wsl_timeout,spike_timeout=args.spike_timeout,
        seed=args.seed,instr_cnt=args.instr_cnt,hazard_ratio=args.hazard_ratio,
        loadstore_ratio=args.loadstore_ratio,gen_timeout=args.gen_timeout,
        gcc_timeout=args.gcc_timeout)
    return v100.execute_backend(goal,old_plan,old,run_id,attempt)

def build_parser():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--goal',choices=sorted(GOALS),required=True)
    ap.add_argument('--policy',choices=['registry','always_data','llm'],default='llm')
    ap.add_argument('--plan-only',action='store_true')
    ap.add_argument('--budget',type=int,default=1)
    ap.add_argument('--model',default='qwen3:4b-instruct')
    ap.add_argument('--ollama-url',default='http://localhost:11434/api/chat')
    ap.add_argument('--llm-timeout',type=int,default=90)
    ap.add_argument('--distro',default='Ubuntu')
    ap.add_argument('--seed',type=int,default=43)
    ap.add_argument('--instr-cnt',type=int,default=300)
    ap.add_argument('--hazard-ratio',type=int,default=4)
    ap.add_argument('--loadstore-ratio',type=int,default=4)
    ap.add_argument('--gen-timeout',type=int,default=240)
    ap.add_argument('--gcc-timeout',type=int,default=120)
    ap.add_argument('--spike-timeout',type=int,default=30)
    ap.add_argument('--wsl-timeout',type=int,default=300)
    ap.add_argument('--enable-native',action='store_true',help='Explicit opt-in to execute upstream BMCFuzz; mutates BMCFuzz/NOOP workspaces')
    ap.add_argument('--bmc-repo',default='/home/kiman/riscv-tools/BMCFuzz')
    ap.add_argument('--noop-home',default='')
    ap.add_argument('--cpu',choices=['rocket','boom','nutshell'],default='rocket')
    ap.add_argument('--cover-type',choices=['toggle','line'],default='toggle')
    ap.add_argument('--native-timeout',type=int,default=600)
    return ap

def main(argv=None)->int:
    ap=build_parser(); a=ap.parse_args(argv)
    if not 1<=a.budget<=20:ap.error('--budget must be 1..20')
    if not a.plan_only and os.name!='nt':ap.error('Backend execution requires Windows PowerShell and wsl.exe')
    run_id=datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ_')+secrets.token_hex(4)
    out=ROOT/'experiments'/'runs_v110'/run_id
    out.mkdir(parents=True,exist_ok=False)
    rows=[]; status='NOT_RUN'; prev=None
    overall=time.perf_counter()
    for index in range(1,a.budget+1):
        started=time.perf_counter()
        try:
            plan=choose(a.goal,a.policy,prev,model=a.model,url=a.ollama_url,timeout=a.llm_timeout)
            planner_sec=round(time.perf_counter()-started,3)
            row={'attempt':index,'plan':plan,'planning_seconds':planner_sec,
                 'backend_executed':False,'backend_seconds':0.0,'status':'NOT_RUN'}
            rows.append(row)
            print(f"PLAN {index}/{a.budget} policy={a.policy} strategy={plan['strategy']} match={plan['capability_match']} planner={planner_sec}s",flush=True)
            if not plan['capability_match']:
                status=row['status']='ROUTE_REJECTED';break
            if a.plan_only:
                status='NOT_RUN';break
            exec_started=time.perf_counter()
            if plan['strategy']=='STATE':
                cfg=BMCConfig(distro=a.distro,repo=a.bmc_repo,noop_home=a.noop_home,
                    cpu=a.cpu,cover_type=a.cover_type,timeout_seconds=a.native_timeout)
                data=run_native(cfg,allow_native=a.enable_native,log_dir=out/f'attempt_{index:02d}')
                row['feedback']=data
                row['backend_executed']=data['backend_executed']
                status=row['status']=data['status']
            else:
                response=execute_iss(a.goal,plan,a,run_id,index)
                status=row['status']=response['status']
                row['feedback']=response['feedback']
                row['backend_executed']=True
            row['backend_seconds']=round(time.perf_counter()-exec_started,3)
            print(f" -> {status} backend={row['backend_seconds']}s",flush=True)
            prev={'strategy':plan['strategy'],'status':status,'feedback':row.get('feedback',{})}
            if status!='MISS':break
        except Exception as exc:
            status='ERROR'
            if rows and rows[-1]['attempt']==index:
                rows[-1]['status']='ERROR';rows[-1]['error']=f'{type(exc).__name__}: {exc}'
            else:
                rows.append({'attempt':index,'status':'ERROR','error':f'{type(exc).__name__}: {exc}',
                             'backend_executed':False})
            print(f'ERROR: {type(exc).__name__}: {exc}',file=sys.stderr)
            break
    summary={'schema':'fusiondv.v110.three_backend.1','version':VERSION,'run_id':run_id,
       'goal_id':a.goal,'expected_strategy':expected_strategy(a.goal),'policy':a.policy,
       'status':status,'attempts':rows,'elapsed_seconds':round(time.perf_counter()-overall,3),
       'backend_executed':any(row.get('backend_executed') for row in rows),
       'dut_functional_coverage_measured':False,
       'native_bmcfuzz_integrated':True,'native_bmcfuzz_coverage_proven':False,
       'simfuzz_original_integrated':False,
       'note':'DATA/SEQUENCE are Spike ISS checks. STATE requires native BMCFuzz and validated RTL coverage report.'}
    result=out/'result.json'; result.write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(f'=== FusionDV v1.1 {status} goal={a.goal} ===')
    print(f'RESULT_JSON={result}')
    return 1 if status in ('ERROR','ROUTE_REJECTED','TIMEOUT','NOT_CONFIGURED') else 0
if __name__=='__main__':raise SystemExit(main())
