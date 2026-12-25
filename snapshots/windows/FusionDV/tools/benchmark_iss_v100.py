#!/usr/bin/env python3
"""Real ISS benchmark: fixed configs, recorded subprocess outcomes.

DATA p=.5 and p=1 use original DRVFuzz (RNG is NOT paired, seed is metadata).
SEQUENCE profiles reuse RISCV-DV PyFlow and use the SAME seed across profiles.
Every case runs EXACTLY ONE new testcase (budget=1) and reports HIT/MISS/ERROR.
No DUT functional coverage, no SimFuzz, no claim of statistical superiority.
"""
from __future__ import annotations

import argparse
import csv
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import statistics
import subprocess
import sys
import time

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from benchmark_router_v100 import wilson, percentile

CONFIGS={
  'data_p05':('DIV_OVERFLOW',['--fixed-prob','0.5']),
  'data_p10':('DIV_OVERFLOW',['--fixed-prob','1.0']),
  'sequence_hazard':('LW_ADD_ADJACENT_RAW',['--profile','hazard']),
  'sequence_random':('LW_ADD_ADJACENT_RAW',['--profile','random']),
  'sequence_combined':('LW_ADD_ADJACENT_RAW',['--profile','combined']),
}


def extract_result(stdout: str) -> str:
    paths=[line.split('RESULT_JSON=',1)[1].strip() for line in stdout.splitlines() if line.startswith('RESULT_JSON=')]
    if len(paths)!=1:raise RuntimeError(f'Expected one RESULT_JSON marker; got {len(paths)}')
    return paths[0]


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--seeds',default='43,44,45',help='Comma-separated integers or inclusive range 43:52; SEQUENCE matched seeds only')
    p.add_argument('--configs',nargs='+',choices=list(CONFIGS),default=list(CONFIGS))
    p.add_argument('--out',type=Path)
    p.add_argument('--gen-timeout',type=int,default=240)
    p.add_argument('--spike-timeout',type=int,default=30)
    p.add_argument('--distro',default='Ubuntu')
    p.add_argument('--max-total-seconds',type=int,default=3600,help='Stop creating attempts at this wall-clock cap')
    a=p.parse_args()
    try:
        if ':' in a.seeds and ',' not in a.seeds:
            first,last=(int(t.strip()) for t in a.seeds.split(':'))
            seeds=list(range(first,last+1))
        else:
            seeds=[int(x.strip()) for x in a.seeds.split(',') if x.strip()]
    except (ValueError,TypeError):p.error('--seeds must be comma-separated integers or inclusive start:end')
    if not seeds or len(set(seeds))!=len(seeds) or len(seeds)>100:p.error('need 1..100 distinct seeds')
    stamp=datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ')
    out=a.out or ROOT/'experiments'/'iss_bench_v100'/stamp
    if out.exists() and any(out.iterdir()):p.error('output directory must be empty/new')
    out.mkdir(parents=True,exist_ok=True)
    settings={'schema':'fusiondv.v100.iss_benchmark.1','seeds':seeds,'configs':a.configs,
              'budget':1,'gen_timeout':a.gen_timeout,'spike_timeout':a.spike_timeout,
              'distro':a.distro,'python':sys.executable,
              'v093_sha256':hashlib.sha256((ROOT/'src/core/fusiondv_run_v093.py').read_bytes()).hexdigest(),
              'v100_sha256':hashlib.sha256((ROOT/'src/core/fusiondv_agent_v100.py').read_bytes()).hexdigest(),
              'randomness':'SEQUENCE: same seed for each profile; DATA DRVFuzz: unpaired RNG, seed NOT controlling DRVFuzz',
              'measurement_scope':'Spike ISS-only; no DUT RTL coverage'}
    (out/'config.json').write_text(json.dumps(settings,indent=2)+'\n',encoding='utf-8')
    rows=[]; started=time.monotonic()
    for seed in seeds:
      for config in a.configs:
        if time.monotonic()-started>a.max_total_seconds:
            print('TIME CAP REACHED; reporting completed samples only');break
        goal,extra=CONFIGS[config]
        cmd=[sys.executable,str(ROOT/'fusiondv.py'),'execute','--goal',goal,
             '--policy','fixed','--budget','1','--seed',str(seed),
             '--gen-timeout',str(a.gen_timeout),'--spike-timeout',str(a.spike_timeout),
             '--distro',a.distro,*extra]
        print(f'RUN seed={seed} config={config} goal={goal}',flush=True)
        t0=time.monotonic();err='';status='ERROR';json_path='';actual_attempts=0
        try:
            timeout=a.gen_timeout+600 if config.startswith('sequence') else 600
            proc=subprocess.run(cmd,cwd=ROOT,capture_output=True,text=True,encoding='utf-8',errors='replace',timeout=timeout)
            stdout=proc.stdout;stderr=proc.stderr
            try:
                json_path=extract_result(stdout)
                evidence=json.loads(Path(json_path).read_text(encoding='utf-8'))
                if evidence.get('goal_id')!=goal or evidence.get('execution_scope')!='ISS_ONLY' or evidence.get('dut_functional_coverage_measured') is not False:
                    raise RuntimeError('Invalid or incompatible evidence scope')
                status=evidence['status']; actual_attempts=int(evidence.get('attempts_used',0))
                if status not in ('HIT','MISS','ERROR','UNVERIFIED','FAIL','OBSERVED_UNVERIFIED'):
                    raise RuntimeError(f'Unknown status {status}')
                if proc.returncode != 0 and status not in ('ERROR','FAIL'):
                    raise RuntimeError(f'Process returned {proc.returncode} with status={status}')
            except (OSError,ValueError,KeyError,RuntimeError) as exc:
                status='ERROR';err=f'{type(exc).__name__}: {exc}; STDOUT={stdout[-500:]} STDERR={stderr[-500:]}'
        except (subprocess.TimeoutExpired,OSError) as exc:
            err=f'{type(exc).__name__}: {exc}'
        seconds=round(time.monotonic()-t0,3)
        row={'config':config,'goal_id':goal,'seed':seed,'status':status,'seconds':seconds,
             'attempts':actual_attempts,'result_json':json_path,'error':err[:1500]}
        rows.append(row)
        print(f'  -> {status}, {seconds}s, result={json_path}',flush=True)
      else:
        continue
      break
    with (out/'trials.csv').open('w',newline='',encoding='utf-8') as f:
        writer=csv.DictWriter(f,fieldnames=list(rows[0].keys()) if rows else ['config','goal_id','seed','status','seconds','attempts','result_json','error'])
        writer.writeheader();writer.writerows(rows)
    res={}
    for name in a.configs:
        x=[r for r in rows if r['config']==name]
        valid=[r for r in x if r['status'] in ('HIT','MISS')]
        hit=sum(r['status']=='HIT' for r in valid)
        lo,hi=wilson(hit,len(valid))
        res[name]={'n_total':len(x),'n_valid_hit_or_miss':len(valid),'hits':hit,'misses':len(valid)-hit,
                   'other_status_or_errors':len(x)-len(valid),
                   'hit_rate_given_valid':round(hit/len(valid),4) if valid else None,
                   'wilson95_descriptive':(round(lo,4),round(hi,4)) if valid else None,
                   'median_wall_seconds':percentile([r['seconds'] for r in x],.5),
                   'mean_wall_seconds':round(statistics.mean(r['seconds'] for r in x),3) if x else None}
    payload={'schema':'fusiondv.v100.iss_benchmark.result.1','scope':'ISS_ONLY','results':res,
             'disclaimers':['DATA DRVFuzz does not honor seed routing: stochastic draws are unpaired.',
                            'SEQUENCE uses matched seeds but generators may vary across versions/environments.',
                            'MISS is not a code error; ERROR is a code/tool failure.',
                            'Goal tracking is not hardware coverage; no DUT functional coverage measured.']}
    (out/'summary.json').write_text(json.dumps(payload,indent=2)+'\n',encoding='utf-8')
    lines=['# FusionDV v1.0 — REAL ISS backend experiment','','**These are new, real executions of the v0.9.3 backends. Not DUT functional coverage.**','',
           '| Configuration | HIT / valid | HIT rate | 95% Wilson* | Errors/other | Median wall |',
           '|---|---:|---:|---|---:|---:|']
    for name,v in res.items():
        frac=f"{v['hits']}/{v['n_valid_hit_or_miss']}"
        pct=f"{100*v['hit_rate_given_valid']:.1f}%" if v['hit_rate_given_valid'] is not None else 'NA'
        conf=str(v['wilson95_descriptive']) if v['wilson95_descriptive'] else 'NA'
        lines.append(f"| {name} | {frac} | {pct} | {conf} | {v['other_status_or_errors']} | {v['median_wall_seconds']}s |")
    lines += ['','*Intervals are descriptive only and may not have textbook frequentist interpretation with chosen fixed seeds.',
              'DATA p=0.5 and p=1.0 are separate random draws (unpaired); cannot attribute a small difference to policy.',
              'Do not claim these scores reflect AI routing superiority. See the independent planner-only benchmark.',
              'If no SEQUENCE HIT is observed, report it as MISS and investigate generated/retired instructions.','']
    (out/'report.md').write_text('\n'.join(lines),encoding='utf-8')
    print(f'REPORT={out/"report.md"}');print(f'CSV={out/"trials.csv"}')
    return 0

if __name__=='__main__':sys.exit(main())
