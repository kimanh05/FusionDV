#!/usr/bin/env python3
"""Native BMCFuzz adapter. Never equates process exit=0 with goal HIT.

Upstream: https://github.com/iscas-versys/BMCFuzz
Upstream CLI: python3 BMCFuzz.py --fuzz --cpu rocket --cover-type toggle
Runs through existing Windows -> Ubuntu WSL boundary, without modifying upstream.
"""
from __future__ import annotations
from dataclasses import dataclass, asdict
import os
from pathlib import Path
import re
import shlex
import subprocess
import time

UPSTREAM = 'https://github.com/iscas-versys/BMCFuzz'
CPUS = ('rocket', 'boom', 'nutshell')
COVER_TYPES = ('toggle', 'line')

@dataclass(frozen=True)
class BMCConfig:
    distro: str = 'Ubuntu'
    repo: str = '/home/kiman/riscv-tools/BMCFuzz'
    noop_home: str = ''
    cpu: str = 'rocket'
    cover_type: str = 'toggle'
    timeout_seconds: int = 600


def validate(cfg: BMCConfig) -> None:
    if cfg.cpu not in CPUS:
        raise ValueError('Upstream supports only rocket, boom, nutshell (CVA6 NOT supported without porting)')
    if cfg.cover_type not in COVER_TYPES:
        raise ValueError('Coverage type must be toggle or line')
    if not 30 <= cfg.timeout_seconds <= 86400:
        raise ValueError('Timeout must be 30..86400 seconds')
    if not re.fullmatch(r'[A-Za-z0-9_.-]+', cfg.distro):
        raise ValueError('Invalid WSL distro name')
    for field in ('repo','noop_home'):
        value=getattr(cfg,field)
        if value and (not value.startswith('/') or '\n' in value or '\r' in value):
            raise ValueError(f'{field} must be absolute Linux path')


def _wsl(script: str, cfg: BMCConfig, timeout_seconds: int):
    # All variable input to Bash is shlex-quoted by caller.
    return subprocess.run(['wsl.exe','-d',cfg.distro,'--','bash','-lc',script],
                          capture_output=True, text=True, errors='replace',timeout=timeout_seconds,check=False)


def probe(cfg: BMCConfig, *, invoke=_wsl) -> dict:
    validate(cfg)
    if not cfg.noop_home:
        return {'ready':False,'status':'NOT_CONFIGURED','missing':['--noop-home'],
                'note':'NOOP_HOME is mandatory for native BMCFuzz; no command executed'}
    script = "\n".join([
        'set -u',
        'repo='+shlex.quote(cfg.repo),
        'noop='+shlex.quote(cfg.noop_home),
        'cpu='+shlex.quote(cfg.cpu),
        'cover='+shlex.quote(cfg.cover_type),
        'missing=()',
        'test -f "$repo/BMCFuzz.py" || missing+=(BMCFuzz.py)',
        'test -f "$repo/Formal/Scheduler.py" || missing+=(Formal/Scheduler.py)',
        'test -f "$repo/SetInitValues/rtl_src/$cpu/SimTop_${cover}.sv" || missing+=(SimTop_${cover}.sv)',
        'test -f "$noop/env.sh" || missing+=(NOOP_HOME/env.sh)',
        'test -d "$repo/LibAFL" || missing+=(LibAFL)',
        'command -v python3 >/dev/null || missing+=(python3)',
        'command -v cargo >/dev/null || missing+=(cargo)',
        'command -v git >/dev/null || missing+=(git)',
        'command -v timeout >/dev/null || missing+=(timeout)',
        'if ((${#missing[@]})); then printf "MISSING:%s\\n" "${missing[@]}"; exit 8; fi',
        'git -C "$repo" rev-parse HEAD 2>/dev/null | sed "s/^/GIT_COMMIT:/" || true',
        'echo READY:upstream-layout-present',
    ])
    try:
        p=invoke(script,cfg,30)
    except FileNotFoundError:
        return {'ready':False,'status':'NOT_CONFIGURED','missing':['wsl.exe'],
                'note':'Run from Windows PowerShell where wsl.exe is available'}
    except subprocess.TimeoutExpired:
        return {'ready':False,'status':'ERROR','missing':['probe_timeout']}
    miss=[line.partition(':')[2] for line in p.stdout.splitlines() if line.startswith('MISSING:')]
    ready=(p.returncode==0 and 'READY:upstream-layout-present' in p.stdout)
    commits=[line.partition(':')[2].strip() for line in p.stdout.splitlines() if line.startswith('GIT_COMMIT:')]
    return {'ready':ready,'status':'READY' if ready else 'NOT_CONFIGURED',
            'missing':miss,'upstream_commit':commits[0] if len(commits)==1 else None,'probe_rc':p.returncode,
            'probe_stdout_tail':p.stdout[-1000:],'probe_stderr_tail':p.stderr[-1000:],
            'note':'Presence checks only. NOT proof toolchain compiles, DUT simulates, or formal engine works.'}


def run_native(cfg: BMCConfig, *, allow_native: bool, log_dir: Path,
               invoke=_wsl, perform_probe=True) -> dict:
    validate(cfg)
    if not allow_native:
        return {'status':'NOT_RUN','backend':'BMCFuzz_ORIGINAL','backend_executed':False,
                'reason':'Native launch requires explicit --enable-native; upstream mutates its workspace.',
                'dut_functional_coverage_measured':False}
    diagnostics=probe(cfg,invoke=invoke) if perform_probe else {'ready':True}
    if not diagnostics['ready']:
        return {'status':'NOT_CONFIGURED','backend':'BMCFuzz_ORIGINAL','backend_executed':False,
                'diagnostics':diagnostics,'dut_functional_coverage_measured':False}
    log_dir.mkdir(parents=True,exist_ok=True)
    # Upstream BMCFuzz performs real DUT/formal/fuzz operations and modifies
    # its configured workspace. Hard timeout applies inside Ubuntu as well.
    script='\n'.join([
        'set -e',
        'export BMCFUZZ_HOME='+shlex.quote(cfg.repo),
        'export NOOP_HOME='+shlex.quote(cfg.noop_home),
        'cd "$BMCFUZZ_HOME"',
        'source "$NOOP_HOME/env.sh"',
        'timeout -k 5s '+str(cfg.timeout_seconds)+'s python3 BMCFuzz.py --fuzz --cpu '+
           shlex.quote(cfg.cpu)+' --cover-type '+shlex.quote(cfg.cover_type),
    ])
    start=time.perf_counter()
    try:
        p=invoke(script,cfg,cfg.timeout_seconds+30)
        elapsed=round(time.perf_counter()-start,3)
        (log_dir/'bmcfuzz.stdout.log').write_text(p.stdout,encoding='utf-8')
        (log_dir/'bmcfuzz.stderr.log').write_text(p.stderr,encoding='utf-8')
        status='COMPLETED_UNVERIFIED' if p.returncode==0 else 'TIMEOUT' if p.returncode in (124,137) else 'ERROR'
        return {'status':status,'backend':'BMCFuzz_ORIGINAL','backend_executed':True,
                'returncode':p.returncode,'backend_seconds':elapsed,
                'stdout_log':str(log_dir/'bmcfuzz.stdout.log'),
                'stderr_log':str(log_dir/'bmcfuzz.stderr.log'),
                'dut_functional_coverage_measured':False,
                'note':'Exit code alone proves no RTL coverage objective. Parse upstream coverage evidence separately; no automatic HIT.'}
    except (subprocess.TimeoutExpired,FileNotFoundError) as exc:
        return {'status':'TIMEOUT' if isinstance(exc,subprocess.TimeoutExpired) else 'ERROR',
                'backend':'BMCFuzz_ORIGINAL','backend_executed':True,
                'error':f'{type(exc).__name__}: {exc}',
                'backend_seconds':round(time.perf_counter()-start,3),
                'dut_functional_coverage_measured':False}
