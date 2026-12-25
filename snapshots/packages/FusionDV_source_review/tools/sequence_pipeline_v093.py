#!/usr/bin/env python3
"""FusionDV v0.9.3 SEQUENCE pipeline; calls ORIGINAL RISCV-DV/GCC/Spike.

Goal is LW -> ADD adjacent RAW on the Spike architectural trace. This is NOT
SimFuzz, a DUT RTL simulation, or functional coverage. HIT/MISS are ISS-only.

The v0.9.1 adapter is imported from the refactored src/backends/sequence directory.
"""
from __future__ import annotations
import argparse
import collections
import importlib.util
import json
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path
from types import SimpleNamespace

TEST_NAME = 'fusiondv_sequence_hazard_test'
RAW_INST = re.compile(r'^core\s+\d+:\s+0x[0-9a-f]+\s+\(0x[0-9a-f]+\)\s+([a-z][a-z0-9._]*)\s*(.*)$', re.I)
RAW_COMMIT = re.compile(r'^core\s+\d+:\s+[0-9]+\s+0x[0-9a-f]+\s+\(0x[0-9a-f]+\)', re.I)
RAW_LOAD = {'lw', 'ld', 'lwu', 'c.lw', 'c.ld', 'c.lwsp', 'c.ldsp', 'lb', 'lh', 'lbu', 'lhu'}


def get_adapter(path: Path):
    if not path.is_file():
        raise FileNotFoundError(f'Missing v0.9.1 adapter: {path}. Install the refactored source tree.')
    name = 'fusiondv_sequence_v091_adapter'
    spec = importlib.util.spec_from_file_location(name, path)
    if spec is None or spec.loader is None:
        raise ValueError(f'Cannot load adapter: {path}')
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def executable(name: str) -> str:
    candidate = Path(name).expanduser()
    if candidate.is_file():
        return str(candidate)
    exe = shutil.which(name)
    if exe:
        return exe
    raise FileNotFoundError(f'Executable not found: {name}')


def run_external(argv: list[str], *, logfile: Path, timeout: int) -> None:
    logfile.parent.mkdir(parents=True, exist_ok=True)
    print('$ ' + ' '.join(argv), flush=True)
    start = time.monotonic()
    with logfile.open('w', encoding='utf-8', errors='replace') as f:
        try:
            p = subprocess.run(argv, stdout=f, stderr=subprocess.STDOUT, timeout=timeout, check=False)
        except subprocess.TimeoutExpired:
            raise RuntimeError(f'TIMEOUT after {timeout}s; see {logfile}') from None
    print(f'  exit={p.returncode}; elapsed={time.monotonic() - start:.1f}s; log={logfile}')
    if p.returncode != 0:
        tail = logfile.read_text(encoding='utf-8', errors='replace').splitlines()[-12:]
        raise RuntimeError(f'Command failed (exit={p.returncode}):\n' + '\n'.join(tail))


def diagnostic(trace: Path) -> dict:
    counts: collections.Counter[str] = collections.Counter()
    examples: list[str] = []
    trap_count = 0
    commits = 0
    decoded = 0
    with trace.open(encoding='utf-8', errors='replace') as f:
        for line in f:
            m = RAW_INST.match(line)
            if m:
                decoded += 1
                op = m.group(1).lower()
                if op in RAW_LOAD:
                    counts[op] += 1
                    if len(examples) < 15:
                        examples.append(line.strip())
            if RAW_COMMIT.match(line):
                commits += 1
            if re.search(r'\btrap_[a-z_]+', line):
                trap_count += 1
    return {'decoded_instruction_lines': decoded,
            'commit_record_lines': commits,
            'trap_log_lines': trap_count,
            'decoded_load_opcodes': dict(sorted(counts.items())),
            'decoded_load_examples': examples,
            'note': ('Decoded instruction lines may include faulting instructions. '
                     'Do not equate these counts with retired/committed instructions.')}


def find_asm(base: Path) -> Path:
    files = sorted(base.rglob(TEST_NAME + '_0.S'))
    if len(files) != 1:
        raise RuntimeError(f'Expected exactly one generated Assembly in {base}; found {len(files)}')
    return files[0]


def process_assembly(a, mod, asm: Path, feedback_dir: Path, *, force: bool = False):
    feedback_dir.mkdir(parents=True, exist_ok=True)
    elf = asm.with_suffix('.elf')
    trace = asm.with_suffix('.spike.trace')
    gcc = executable(a.gcc)
    spike = executable(a.spike)
    repo = a.repo.expanduser().resolve()
    if not (repo / 'user_extension').is_dir() or not (repo / 'scripts/link.ld').is_file():
        raise FileNotFoundError(f'Missing official RISCV-DV compile inputs in {repo}')
    if force or not elf.is_file():
        cmd = [gcc, '-static', '-mcmodel=medany', '-fvisibility=hidden',
               '-nostdlib', '-nostartfiles', '-march=rv64imc_zicsr_zifencei',
               '-mabi=lp64', '-Wl,--no-relax', '-I', str(repo / 'user_extension'),
               '-T', str(repo / 'scripts/link.ld'), str(asm), '-o', str(elf)]
        run_external(cmd, logfile=feedback_dir / 'gcc.log', timeout=a.gcc_timeout)
    else:
        print(f'REUSE existing ELF: {elf}')
    if force or not trace.is_file():
        cmd = [spike, '--isa=rv64imc_zicsr_zifencei', '-l', '--log-commits',
               f'--log={trace}', str(elf)]
        run_external(cmd, logfile=feedback_dir / 'spike.console.log', timeout=a.spike_timeout)
    else:
        print(f'REUSE existing Spike trace: {trace}')
    result = mod.analyze(trace)
    result['diagnostics_v093'] = diagnostic(trace)
    result['pipeline_v093'] = {
        'assembly': str(asm), 'elf': str(elf), 'trace': str(trace),
        'backend': 'ORIGINAL_RISCV_DV_PYFLOW', 'oracle': 'SPIKE_ISS_ONLY',
        'simfuzz_integrated': False, 'dut_functional_coverage_measured': False,
    }
    output = feedback_dir / 'sequence_feedback_v093.json'
    output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(f'GOAL {result["goal_id"]}: {result["status"]}')
    print(f'  retired_lw={result["retired_lw"]}; raw_pairs={result["observed_raw_pairs"]}; verified={result["trace_consistent_pairs"]}')
    print(f'  decoded_load_opcodes={result["diagnostics_v093"]["decoded_load_opcodes"]}')
    print(f'FEEDBACK {output}')
    print(f'FEEDBACK_JSON={output.resolve()}')
    if result['status'] == 'FAIL':
        return 4
    return 0  # MISS is a valid observed result, not a subprocess failure.


def main() -> int:
    p = argparse.ArgumentParser(description=__doc__)
    s = p.add_subparsers(dest='command', required=True)
    for mode in ('run', 'resume', 'inspect'):
        parser = s.add_parser(mode)
        parser.add_argument('--run-id', default=None, help='Safe run folder ID under ~/fusiondv-iss-v093/runs (run mode)')
        parser.add_argument('--adapter', type=Path,
            default=Path(__file__).resolve().parents[1] / 'src/backends/sequence/fusiondv_sequence_v091.py')
        parser.add_argument('--repo', type=Path, default=Path.home() / 'riscv-tools/riscv-dv')
        if mode in ('run', 'resume'):
            parser.add_argument('--out', type=Path,
                                help='New run directory (run) or existing PyFlow output (resume)')
            parser.add_argument('--gcc', default='riscv64-unknown-elf-gcc')
            parser.add_argument('--spike', default=str(Path.home() / 'riscv-tools/install/bin/spike'))
            parser.add_argument('--gcc-timeout', type=int, default=120)
            parser.add_argument('--spike-timeout', type=int, default=30)
            parser.add_argument('--force', action='store_true', help='Re-run GCC + Spike, overwriting existing ELF/trace')
        if mode == 'run':
            parser.add_argument('--seed', type=int, default=43)
            parser.add_argument('--instr-cnt', type=int, default=300)
            parser.add_argument('--profile', choices=['hazard', 'random', 'combined'], default='hazard')
            parser.add_argument('--hazard-ratio', type=int, default=4)
            parser.add_argument('--loadstore-ratio', type=int, default=4)
            parser.add_argument('--pyflow-python', type=Path, default=Path.home() / 'riscv-tools/dvvenv/bin/python')
            parser.add_argument('--gen-timeout', type=int, default=240)
        if mode == 'inspect':
            parser.add_argument('--trace', required=True, type=Path)
            parser.add_argument('--feedback', type=Path)
    a = p.parse_args()
    try:
        mod = get_adapter(a.adapter.expanduser().resolve())
        if a.command == 'inspect':
            tr = a.trace.expanduser().resolve()
            if not tr.is_file():
                raise FileNotFoundError(tr)
            result = mod.analyze(tr)
            result['diagnostics_v093'] = diagnostic(tr)
            payload = json.dumps(result, indent=2, ensure_ascii=False)
            print(payload)
            if a.feedback:
                a.feedback.parent.mkdir(parents=True, exist_ok=True)
                a.feedback.write_text(payload + '\n', encoding='utf-8')
            return 4 if result['status'] == 'FAIL' else 0
        if a.command == 'run' and a.out is None:
            if not a.run_id or not re.fullmatch(r'[A-Za-z0-9_-]{1,90}', a.run_id):
                raise ValueError('run requires --out or safe --run-id')
            a.out = Path.home() / 'fusiondv-iss-v093/runs' / a.run_id
        if a.out is None:
            raise ValueError('resume requires --out')
        out = a.out.expanduser().resolve()
        if a.command == 'run':
            if out.exists() and any(out.iterdir()):
                raise ValueError(f'Refusing to overwrite existing nonempty directory: {out}')
            out.mkdir(parents=True, exist_ok=True)
            config = out / 'config' / 'sequence_testlist.yaml'
            mod.prepare(config, instr_cnt=a.instr_cnt, hazard_ratio=a.hazard_ratio,
                        loadstore_ratio=a.loadstore_ratio, profile=a.profile)
            ret = mod.generate(SimpleNamespace(
                repo=a.repo, testlist=config, output=out / 'pyflow',
                pyflow_python=a.pyflow_python, seed=a.seed, timeout=a.gen_timeout))
            if ret:
                raise RuntimeError(f'RISCV-DV generation failed with exit code {ret}')
            asm = find_asm(out / 'pyflow')
            return process_assembly(a, mod, asm, out / 'feedback')
        if not out.is_dir():
            raise FileNotFoundError(out)
        asm = find_asm(out)
        return process_assembly(a, mod, asm, out / 'fusiondv_v093', force=a.force)
    except (OSError, RuntimeError, ValueError, subprocess.SubprocessError) as exc:
        print(f'PIPELINE_ERROR: {exc}', file=sys.stderr)
        return 1

if __name__ == '__main__':
    raise SystemExit(main())
