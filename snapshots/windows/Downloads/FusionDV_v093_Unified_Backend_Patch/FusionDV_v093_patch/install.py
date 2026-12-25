#!/usr/bin/env python3
"""Safe additive install for FusionDV v0.9.3; keeps old benchmark untouched."""
from __future__ import annotations
import argparse
from datetime import datetime
import hashlib
from pathlib import Path
import shutil
import subprocess
import sys

BUNDLE = Path(__file__).resolve().parent
ROOT = BUNDLE.parent
FILES = [
    'src/core/fusiondv_run_v093.py',
    'tools/sequence_pipeline_v093.py',
    'tests/test_v093.py',
]
INSERT = '    "execute": "src/core/fusiondv_run_v093.py",\n'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def check_launcher(text: str) -> bool:
    if '"execute": "src/core/fusiondv_run_v093.py"' in text:
        return True
    return 'SUBCOMMANDS = {' in text and '"benchmark": "benchmarks/fusiondv_benchmark_v08.py"' in text


def main():
    p = argparse.ArgumentParser()
    group = p.add_mutually_exclusive_group(required=True)
    group.add_argument('--plan', action='store_true')
    group.add_argument('--apply', action='store_true')
    a = p.parse_args()
    launcher = ROOT / 'fusiondv.py'
    required = [launcher, ROOT / 'src/agent/fusiondv_agent_v07.py',
                ROOT / 'src/backends/sequence/fusiondv_sequence_v091.py']
    for req in required:
        if not req.is_file():
            p.error(f'Missing prerequisite: {req}; first install the v0.9 refactor')
    old = launcher.read_text(encoding='utf-8')
    if not check_launcher(old):
        p.error('Unexpected launcher layout; refusing to patch fusiondv.py')
    pending = []
    for rel in FILES:
        source = BUNDLE / 'payload' / rel
        dest = ROOT / rel
        if not source.is_file():
            p.error(f'Incomplete bundle: {source}')
        if dest.exists():
            if not dest.is_file() or digest(source) != digest(dest):
                p.error(f'BLOCKED: {dest} already exists with different content')
            print(f'KEEP same-content: {rel}')
        else:
            pending.append((source, dest))
            print(f'ADD: {rel}')
    patch_needed = '"execute": "src/core/fusiondv_run_v093.py"' not in old
    if patch_needed:
        print('PATCH: fusiondv.py (one command registration)')
    else:
        print('KEEP: fusiondv.py already has execute command')
    if a.plan:
        print('PLAN ONLY; no project files changed')
        return 0
    if not pending and not patch_needed:
        print('Already installed.')
        return 0
    backup = ROOT.parent / ('FusionDV_v093_backup_' + datetime.now().strftime('%Y%m%d_%H%M%S'))
    backup.mkdir(parents=True, exist_ok=False)
    shutil.copy2(launcher, backup / 'fusiondv.py')
    created = []
    try:
        for source, dest in pending:
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source, dest)
            created.append(dest)
        if patch_needed:
            changed = old.replace('SUBCOMMANDS = {\n', 'SUBCOMMANDS = {\n' + INSERT, 1)
            if changed == old:
                raise ValueError('Launcher insertion anchor not found')
            changed = changed.replace('<benchmark|agent|sequence|trace|route|doctor>', '<execute|benchmark|agent|sequence|trace|route|doctor>')
            launcher.write_text(changed, encoding='utf-8')
        command = [sys.executable, str(launcher), 'execute', '--goal', 'DIV_OVERFLOW', '--dry-run']
        test = subprocess.run(command, cwd=ROOT, capture_output=True, text=True, timeout=30)
        if test.returncode != 0 or '"execution": "NOT_RUN"' not in test.stdout:
            raise RuntimeError(f'Post-install dry-run failed: {test.stdout[-600:]} {test.stderr[-600:]}')
    except Exception:
        shutil.copy2(backup / 'fusiondv.py', launcher)
        for path in created:
            path.unlink(missing_ok=True)
        print(f'ROLLED BACK; backup: {backup}', file=sys.stderr)
        raise
    print(f'INSTALLATION COMPLETE. Backup: {backup}')
    print('Next: python fusiondv.py execute --goal DIV_OVERFLOW --dry-run')
    print('Next: python fusiondv.py execute --goal DIV_OVERFLOW --budget 1')
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
