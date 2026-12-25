#!/usr/bin/env python3
"""Preflight and opt-in native integration with upstream ISCAS BMCFuzz."""
from __future__ import annotations
import argparse
from datetime import datetime,timezone
import json
from pathlib import Path
import secrets
import sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT))
from src.backends.state.bmcfuzz_adapter_v110 import BMCConfig,probe,run_native,UPSTREAM

def main(argv=None):
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('action',choices=['plan','doctor','run'])
    ap.add_argument('--distro',default='Ubuntu')
    ap.add_argument('--repo',default='/home/kiman/riscv-tools/BMCFuzz')
    ap.add_argument('--noop-home',default='')
    ap.add_argument('--cpu',choices=['rocket','boom','nutshell'],default='rocket')
    ap.add_argument('--cover-type',choices=['toggle','line'],default='toggle')
    ap.add_argument('--timeout',type=int,default=600)
    ap.add_argument('--enable-native',action='store_true')
    args=ap.parse_args(argv)
    cfg=BMCConfig(distro=args.distro,repo=args.repo,noop_home=args.noop_home,
                  cpu=args.cpu,cover_type=args.cover_type,timeout_seconds=args.timeout)
    if args.action=='plan':
        result={'status':'NOT_RUN','backend':'BMCFuzz_ORIGINAL','repo':UPSTREAM,
                'upstream_cli':f'python3 BMCFuzz.py --fuzz --cpu {cfg.cpu} --cover-type {cfg.cover_type}',
                'distro':cfg.distro,'repo_path':cfg.repo,'noop_path':cfg.noop_home,
                'native_execution_requires_opt_in':True,'requires_supported_RTL_DUT':True,
                'dut_functional_coverage_measured':False}
        print(json.dumps(result,indent=2));return 0
    if args.action=='doctor':
        result=probe(cfg)
        print(json.dumps(result,indent=2))
        return 0 if result['ready'] else 2
    out=ROOT/'experiments'/'runs_bmcfuzz_v110'/(datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ_')+secrets.token_hex(3))
    result=run_native(cfg,allow_native=args.enable_native,log_dir=out)
    out.mkdir(parents=True,exist_ok=True)
    path=out/'result.json'
    path.write_text(json.dumps({'config':cfg.__dict__,'result':result},indent=2)+'\n',encoding='utf-8')
    print(json.dumps(result,indent=2));print(f'RESULT_JSON={path}')
    return 0 if result['status'] in ('NOT_RUN','COMPLETED_UNVERIFIED') else 1
if __name__=='__main__':raise SystemExit(main())
