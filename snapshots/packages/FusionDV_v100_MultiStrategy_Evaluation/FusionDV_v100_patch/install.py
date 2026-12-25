#!/usr/bin/env python3
"""Additive, safe installer for v1.0. Never modifies v0.8/v0.9.3 experiment data.

Copy patch folder into FusionDV and use --plan before --apply.
"""
from __future__ import annotations
import argparse
from datetime import datetime
import hashlib
from pathlib import Path
import shutil
import subprocess
import sys

PACKAGE=Path(__file__).resolve().parent
ROOT=PACKAGE.parent
FILES=[
 'src/core/fusiondv_agent_v100.py',
 'tools/benchmark_router_v100.py',
 'tools/benchmark_iss_v100.py',
 'tests/test_v100.py',
]
ENTRIES={
 'agent-v1':'src/core/fusiondv_agent_v100.py',
 'bench-router':'tools/benchmark_router_v100.py',
 'bench-iss':'tools/benchmark_iss_v100.py',
}

def sha(path:Path)->str:return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    p=argparse.ArgumentParser(description=__doc__)
    q=p.add_mutually_exclusive_group(required=True)
    q.add_argument('--plan',action='store_true');q.add_argument('--apply',action='store_true')
    opts=p.parse_args()
    launcher=ROOT/'fusiondv.py'
    prerequisites=[launcher,ROOT/'src/core/fusiondv_run_v093.py',ROOT/'src/agent/fusiondv_agent_v07.py',
                   ROOT/'tools/sequence_pipeline_v093.py']
    for path in prerequisites:
        if not path.is_file():p.error(f'Missing prerequisite: {path} — v0.9.3 must be installed first')
    old=launcher.read_text(encoding='utf-8')
    if 'SUBCOMMANDS = {' not in old or '"execute": "src/core/fusiondv_run_v093.py"' not in old:
        p.error('Unexpected launcher content; do not replace it automatically')
    planned=[]
    for relative in FILES:
        src=PACKAGE/'payload'/relative; dst=ROOT/relative
        if not src.is_file():p.error(f'Incomplete patch: {src}')
        if dst.exists():
            if not dst.is_file() or sha(src)!=sha(dst):p.error(f'BLOCKED: destination exists with changed content: {dst}')
            print(f'KEEP: {relative}')
        else:
            planned.append((src,dst));print(f'ADD: {relative}')
    for command, path in ENTRIES.items():
        lookup=f'    "{command}": "{path}",'
        if lookup not in old:
            print(f'REGISTER COMMAND: {command}'); planned.append((None,launcher))
    if opts.plan:
        print('PLAN ONLY. No files changed.');return 0
    if not planned:
        print('Already installed.');return 0
    backup=ROOT.parent/('FusionDV_v100_backup_'+datetime.now().strftime('%Y%m%d_%H%M%S'))
    backup.mkdir(parents=True,exist_ok=False)
    shutil.copy2(launcher,backup/'fusiondv.py')
    created=[]
    try:
        for src,dst in planned:
            if src is None:continue
            dst.parent.mkdir(parents=True,exist_ok=True)
            shutil.copy2(src,dst)
            created.append(dst)
        updated=old
        for command,path in ENTRIES.items():
            insertion=f'    "{command}": "{path}",\n'
            if insertion not in updated:
                updated=updated.replace('SUBCOMMANDS = {\n','SUBCOMMANDS = {\n'+insertion,1)
        launcher.write_text(updated,encoding='utf-8')
        checks=[['agent-v1','--goal','DIV_OVERFLOW','--policy','registry','--plan-only'],
                ['bench-router','--help'],['bench-iss','--help']]
        for rest in checks:
            p1=subprocess.run([sys.executable,str(launcher),*rest],cwd=ROOT,capture_output=True,text=True,timeout=30)
            if p1.returncode!=0:
                raise RuntimeError(f'Postinstall command {rest[0]} failed: {p1.stderr[-500:]}')
    except Exception:
        shutil.copy2(backup/'fusiondv.py',launcher)
        for path in created:path.unlink(missing_ok=True)
        print('INSTALL FAILED: rolled back new files and launcher',file=sys.stderr)
        raise
    print(f'INSTALL OK. Launcher backup: {backup}')
    print('NEXT: python -m unittest discover -s tests -p test_v100.py -v')
    return 0

if __name__=='__main__':raise SystemExit(main())
