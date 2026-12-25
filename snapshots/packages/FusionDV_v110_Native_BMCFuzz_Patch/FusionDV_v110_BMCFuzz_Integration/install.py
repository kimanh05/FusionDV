#!/usr/bin/env python3
"""Additive FusionDV v1.1 install. --plan first. Backups launcher; no upstream edits."""
from __future__ import annotations
import argparse,hashlib,shutil,subprocess,sys
from datetime import datetime
from pathlib import Path
THIS=Path(__file__).resolve().parent
ROOT=THIS.parent
FILES=['src/backends/state/bmcfuzz_adapter_v110.py',
       'src/core/fusiondv_agent_v110.py',
       'tools/bmcfuzz_cli_v110.py',
       'tools/benchmark_router_v110.py',
       'tests/test_v110.py',
       'tools/verify_three_backends_v110.py']
CMDS={'agent-v11':'src/core/fusiondv_agent_v110.py',
      'bmc':'tools/bmcfuzz_cli_v110.py',
      'bench-router-v11':'tools/benchmark_router_v110.py',
      'verify-v11':'tools/verify_three_backends_v110.py'}

def hash_bytes(path):return hashlib.sha256(path.read_bytes()).digest()

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    group=parser.add_mutually_exclusive_group(required=True)
    group.add_argument('--plan',action='store_true')
    group.add_argument('--apply',action='store_true')
    args=parser.parse_args()
    prerequisites=['fusiondv.py','src/core/fusiondv_agent_v100.py','src/core/fusiondv_run_v093.py',
                   'src/agent/fusiondv_agent_v07.py','tools/sequence_pipeline_v093.py']
    for rel in prerequisites:
        if not (ROOT/rel).is_file():parser.error('Missing existing prerequisite '+rel+'; install v1.0 first')
    launcher=ROOT/'fusiondv.py'; original=launcher.read_text(encoding='utf-8')
    if 'SUBCOMMANDS = {' not in original:
        parser.error('Unknown launcher format; no modifications allowed')
    additions=[]
    for rel in FILES:
        src=THIS/'payload'/rel; dst=ROOT/rel
        if not src.is_file():parser.error('Patch missing '+rel)
        if dst.exists() and (not dst.is_file() or hash_bytes(src)!=hash_bytes(dst)):
            parser.error('BLOCKED: existing file differs, will not overwrite: '+rel)
        if dst.exists(): print('KEEP:',rel)
        else:
            print('ADD:',rel);additions.append((src,dst))
    new=original
    for name,path in CMDS.items():
        entry=f'    "{name}": "{path}",\n'
        if entry not in new:
            print('REGISTER COMMAND:',name)
            new=new.replace('SUBCOMMANDS = {\n','SUBCOMMANDS = {\n'+entry,1)
    if args.plan:
        print('PLAN ONLY; no changes made.');return 0
    if not additions and new==original:
        print('Already installed.');return 0
    backup=ROOT.parent/('FusionDV_v110_backup_'+datetime.now().strftime('%Y%m%d_%H%M%S'))
    backup.mkdir(parents=True,exist_ok=False)
    shutil.copy2(launcher,backup/'fusiondv.py')
    created=[]
    try:
        for src,dst in additions:
            dst.parent.mkdir(parents=True,exist_ok=True)
            shutil.copy2(src,dst);created.append(dst)
        launcher.write_text(new,encoding='utf-8')
        for command in [('agent-v11','--goal','RTL_TOGGLE_COVERAGE','--policy','registry','--plan-only'),
                        ('bmc','plan'),('bench-router-v11','--help'),('verify-v11','--help')]:
            proc=subprocess.run([sys.executable,str(launcher),*command],cwd=ROOT,text=True,capture_output=True,timeout=30)
            if proc.returncode:raise RuntimeError(command[0]+': '+proc.stderr[-1000:])
    except Exception:
        shutil.copy2(backup/'fusiondv.py',launcher)
        for p in created:p.unlink(missing_ok=True)
        print('ROLLED BACK due to installation failure',file=sys.stderr)
        raise
    print('INSTALL OK. Backup:',backup)
    print('NEXT: python -m unittest discover -s tests -p test_v110.py -v')
    return 0
if __name__=='__main__':raise SystemExit(main())
