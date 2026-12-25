#!/usr/bin/env python3
"""Generate E1 directed ASM; optionally compile, run Spike/Verilator and analyze RTL coverage.

No RISC-V DV / PyFlow / Questa / Xcelium / UVM dependencies.
This program never edits or merges the E0 baseline.
"""
from __future__ import annotations

import argparse
import csv
import datetime as dt
import hashlib
import importlib.util
import json
import os
import re
import shutil
import signal
import subprocess
import sys
import time
from collections import Counter
from pathlib import Path

from e1_directed.generator import generate


def parse_args():
    root = Path.home()
    cva6 = root / 'riscv-tools/cva6-pulp-v1.0.0'
    e0 = root / 'fusiondv-cva6-integration-v110/experiments/e0_fresh_20261028'
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--families', default='csr,memory',
                   help='Comma-separated: csr,memory,illegal,atomic,branch,fl_trap,fl_holes,fl_vm (default: csr,memory)')
    p.add_argument('--count', type=int, default=6,
                   help='Testcases per family (default: 6)')
    p.add_argument('--start-index', type=int, default=0, help='First scenario index, for targeted reruns')
    p.add_argument('--seed', type=int, default=20261029)
    p.add_argument('--execute', action='store_true',
                   help='Actually build/run tests. Without this, generate ASM only.')
    p.add_argument('--cva6', type=Path, default=cva6)
    p.add_argument('--e0', type=Path, default=e0)
    p.add_argument('--output-root', type=Path,
                   help='Defaults to <E0 parent>/e1_python_directed')
    p.add_argument('--rtl-timeout', type=int, default=90)
    p.add_argument('--spike-timeout', type=int, default=30)
    p.add_argument('--max-cycles', type=int, default=200000)
    return p.parse_args()


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def run_logged(cmd: list[str], cwd: Path, log: Path, env: dict, timeout: int) -> int:
    with log.open('w') as f:
        proc = subprocess.Popen(cmd, cwd=str(cwd), env=env, stdout=f,
                                stderr=subprocess.STDOUT, start_new_session=True)
        try:
            return proc.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            try:
                os.killpg(proc.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
            proc.wait()
            return 124


def coverage_reader(bridge_path: Path):
    spec = importlib.util.spec_from_file_location('e1_cva6_coverage_reader', bridge_path)
    if spec is None or spec.loader is None:
        raise RuntimeError(f'Cannot load coverage parser: {bridge_path}')
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod.read_covergroups


def tohost_addr(elf: Path) -> int | None:
    p = subprocess.run(['riscv64-unknown-elf-nm', str(elf)],
                       capture_output=True, text=True)
    if p.returncode:
        return None
    match = re.search(r'^([0-9a-fA-F]+)\s+\w\s+tohost$', p.stdout, re.M)
    return int(match.group(1), 16) if match else None


def analyze_coverage(folder: Path, read, baseline: dict) -> dict:
    files = sorted(folder.rglob('*.dat'))
    hit_any = set()
    accepted = []
    errors = []
    for file in files:
        try:
            data = read(file)
            if set(data) != set(baseline):
                errors.append(f'{file}: incompatible bin universe ({len(data)})')
                continue
            accepted.append(str(file))
            hit_any.update(k for k, v in data.items() if v > 0)
        except Exception as exc:
            errors.append(f'{file}: {type(exc).__name__}: {exc}')
    newly_hit = sorted((str(k) for k in hit_any if baseline[k] == 0))
    return {
        'coverage_files': accepted,
        'coverage_errors': errors,
        'rtl_hit_bins_in_run': len(hit_any),
        'potential_new_bins': len(newly_hit),
        'new_bin_names': newly_hit,
    }


def main() -> int:
    a = parse_args()
    if a.count <= 0:
        raise SystemExit('ERROR: --count must be positive')
    if a.start_index < 0:
        raise SystemExit('ERROR: --start-index must be nonnegative')
    families = [x.strip() for x in a.families.split(',') if x.strip()]
    if len(families) != len(set(families)):
        raise SystemExit('ERROR: duplicate family name')

    if set(families) & {'fl_trap','fl_holes'} and a.count > 2:
        raise SystemExit('fl_trap has two targeted scenarios; use --count 1 or 2')
    mapping_file = Path(__file__).resolve().parent / ('fl_vm_mapping.json' if 'fl_vm' in families else ('fl_holes_mapping.json' if 'fl_holes' in families else 'fl_mapping.json'))
    mapping = None
    if set(families) & {'fl_trap','fl_holes','fl_vm'}:
        mapping = json.loads(mapping_file.read_text())
        for source in mapping['sources']:
            if sha256(Path(source['path'])) != source['sha256']:
                raise SystemExit('FL/Testplan/Matrix changed; review mapping before generating tests')
    cases = generate(families, a.count, a.seed, a.start_index)
    output_root = a.output_root or a.e0.parent / 'e1_python_directed'
    output_root = output_root.expanduser().resolve()
    output_root.mkdir(parents=True, exist_ok=True)
    stamp = dt.datetime.now(dt.timezone(dt.timedelta(hours=7))).strftime('%Y%m%dT%H%M%S_%f')
    out = output_root / f'E1_{stamp}_seed{a.seed}'
    if out.exists():
        raise SystemExit(f'ERROR: Run output already exists: {out}')
    out.mkdir()

    linker = Path(__file__).resolve().parent / 'e1_directed/linker.ld'
    manifest = {
        'campaign': 'E1 License-Free Python Directed Generator',
        'seed': a.seed,
        'families': families,
        'cases_per_family': a.count,
        'start_index': a.start_index,
        'executed': bool(a.execute),
        'e0_baseline_path': str(a.e0 / 'E0_arch_atomic_replay_v1/e0_observed_plus_validated_arch.dat'),
        'spike_comparison': 'Exit code / self-check only; NO instruction-by-instruction trace diff',
        'e0_modified': False,
        'verification_level': 'RTL tohost and Spike exit; no instruction-trace diff',
    }
    (out / 'manifest.json').write_text(json.dumps(manifest, indent=2))
    shutil.copy2(linker, out / 'test.ld')
    results = []
    if mapping is not None:
        shutil.copy2(mapping_file, out / 'fl_mapping.json')
        manifest['fl_mapping_sha256'] = sha256(mapping_file)
        manifest['generator_sha256'] = sha256(Path(__file__).parent / ('e1_directed/fl_vm.py' if 'fl_vm' in families else ('e1_directed/fl_holes.py' if 'fl_holes' in families else 'e1_directed/fl_directed.py')))

    print('E1 OUTPUT:', out, flush=True)
    for case in cases:
        job = out / case.name
        job.mkdir()
        asm = job / f'{case.name}.S'
        asm.write_text(case.asm)
        row = {
            'test': case.name, 'family': case.family, 'parameters': case.params,
            'asm_sha256': sha256(asm), 'status': 'GENERATED_NOT_EXECUTED',
            'rtl_self_check': 'NOT_RUN', 'spike_self_check': 'NOT_RUN',
            'trace_diff': 'NOT_RUN', 'coverage_merged': False,
            'potential_new_bins': 0, 'deviations': [],
        }
        results.append(row)

    if not a.execute:
        (out / 'summary.json').write_text(json.dumps({
            'manifest': manifest, 'results': results,
            'note': 'Only ASM generated: no new coverage claimed',
        }, indent=2))
        print('GENERATED ASM:', len(results))
        print('Run with --execute to compile, run and measure coverage.')
        return 0

    cva6 = a.cva6.expanduser().resolve()
    baseline_file = Path(manifest['e0_baseline_path'])
    bridge = cva6 / 'tests/round1e/cva6_verilator_bridge.py'
    rtl_binary = cva6 / 'work-ver-cov/Variane_testharness'
    spike = cva6.parent / 'cva6-pulp-v2/tools/spike/bin/spike'
    needed = [baseline_file, bridge, rtl_binary, spike, linker]
    missing = [str(p) for p in needed if not p.is_file()]
    if missing:
        raise SystemExit('ERROR: Missing prerequisites:\n' + '\n'.join(missing) +
                         f'\nASM files are still saved in {out}')
    for binary in ('riscv64-unknown-elf-gcc', 'riscv64-unknown-elf-nm'):
        if not shutil.which(binary):
            raise SystemExit(f'ERROR: {binary} not in PATH')

    read = coverage_reader(bridge)
    baseline = read(baseline_file)
    if len(baseline) != 2275:
        raise SystemExit(f'ERROR: unexpected coverage schema: {len(baseline)} bins')
    base_hit = sum(v > 0 for v in baseline.values())
    if base_hit != 856:
        raise SystemExit(f'ERROR: E0 must remain 856/2275, found {base_hit}/2275')
    manifest['e0_baseline_sha256'] = sha256(baseline_file)
    (out / 'manifest.json').write_text(json.dumps(manifest, indent=2))
    print(f'BASELINE (immutable): {base_hit}/{len(baseline)}', flush=True)

    env = os.environ.copy()
    spike_lib = spike.parent.parent / 'lib'
    env['LD_LIBRARY_PATH'] = str(spike_lib) + ':' + env.get('LD_LIBRARY_PATH', '')
    env['OMP_NUM_THREADS'] = '1'
    env['OPENBLAS_NUM_THREADS'] = '1'
    prior_candidate = set()
    prior_reports = []
    # Snapshot all existing E1 reports before execution, never mutate them.
    historical_root = a.e0.expanduser().resolve().parent / 'e1_python_directed'
    for report in sorted(historical_root.glob('E1_*/summary.json')):
        if report.parent == out:
            continue
        previous = json.loads(report.read_text())
        names = set(previous.get('candidate_new_bin_names', []))
        if not names <= baseline.keys() or any(baseline[k] > 0 for k in names):
            raise SystemExit(f'Incompatible prior candidate bins: {report}')
        if names and (previous.get('merged') is not False or
                      previous.get('e0_baseline_hash_unchanged') is not True):
            raise SystemExit(f'Prior E1 provenance not verified: {report}')
        prior_candidate.update(names)
        prior_reports.append({'path': str(report), 'sha256': sha256(report), 'candidate_bins': len(names)})
    manifest['prior_e1_reports'] = prior_reports
    manifest['prior_e1_unique_candidates'] = len(prior_candidate)
    manifest['rtl_binary_sha256'] = sha256(rtl_binary)
    manifest['bridge_sha256'] = sha256(bridge)
    provenance = out / 'provenance'
    provenance.mkdir(exist_ok=True)
    snapshot_files = [Path(__file__), Path(__file__).parent / 'e1_directed/generator.py',
                      Path(__file__).parent / 'e1_directed/fl_directed.py',
                      Path(__file__).parent / 'e1_directed/fl_holes.py',
                      Path(__file__).parent / 'e1_directed/fl_vm.py', linker]
    snapshot_files += sorted((cva6 / 'src/cov').glob('*.sv'))
    snapshot_files += [cva6 / 'core/include/cv64a6_imafdc_sv39_config_pkg.sv',
                       cva6 / 'core/include/riscv_pkg.sv', cva6 / 'core/csr_regfile.sv']
    manifest['source_snapshots'] = []
    for source in snapshot_files:
        target = provenance / source.name
        shutil.copy2(source, target)
        manifest['source_snapshots'].append({'path': str(source), 'snapshot': str(target), 'sha256': sha256(target)})

    (out / 'manifest.json').write_text(json.dumps(manifest, indent=2))
    union_candidate = set()
    union_observed = set()

    for row in results:
        name = row['test']
        job = out / name
        asm = job / f'{name}.S'
        elf = job / f'{name}.elf'
        cmd = ['riscv64-unknown-elf-gcc', '-march=rv64gc', '-mabi=lp64d',
               '-mcmodel=medany', '-nostdlib', '-nostartfiles', '-static',
               '-Wl,--build-id=none', f'-Wl,-T,{out / "test.ld"}',
               '-o', str(elf), str(asm)]
        row['gcc_command'] = cmd
        t0 = time.monotonic()
        try:
            rc = run_logged(cmd, job, job / 'compile.log', env, 40)
            row['gcc_rc'] = rc
            if rc != 0:
                row['status'] = 'BUILD_TIMEOUT' if rc == 124 else 'BUILD_FAIL'
                print(f'{name}: {row["status"]}', flush=True)
                continue
            addr = tohost_addr(elf)
            row['elf_sha256'] = sha256(elf)
            row['tohost_addr'] = hex(addr) if addr is not None else None
            if addr != 0x80004000:
                row['status'] = 'BAD_TOHOST_ADDRESS'
                print(f'{name}: BAD_TOHOST_ADDRESS ({addr})', flush=True)
                continue

            # Run Spike and Verilator independently. Both must finish their embedded
            # tohost self-check; successful exit is NOT an RVFI/ISS trace comparison.
            spike_cmd = [str(spike), '--isa=rv64gc', str(elf)]
            row['spike_command'] = spike_cmd
            s_rc = run_logged(spike_cmd, job, job / 'spike.log', env, a.spike_timeout)
            row['spike_rc'] = s_rc
            row['spike_self_check'] = 'PASS_EXIT0' if s_rc == 0 else (
                'TIMEOUT' if s_rc == 124 else 'FAIL')

            rtl = job / 'rtl'
            (rtl / 'logs/round1b').mkdir(parents=True)
            rtl_cmd = [str(rtl_binary), f'--max-cycles={a.max_cycles}',
                       str(elf), '+tohost_addr=80004000']
            row['rtl_command'] = rtl_cmd
            rtl_rc = run_logged(rtl_cmd, rtl, job / 'rtl.log', env, a.rtl_timeout)
            rtl_text = (job / 'rtl.log').read_text(errors='replace')
            rtl_ok = rtl_rc == 0 and '*** SUCCESS *** (tohost = 0)' in rtl_text
            row['rtl_rc'] = rtl_rc
            row['rtl_self_check'] = 'PASS' if rtl_ok else (
                'TIMEOUT' if rtl_rc == 124 else 'FAIL')
            row['deviations'] = sorted(set(re.findall(r'DEV_\d+[A-Z0-9_]*', rtl_text)))
            cov = analyze_coverage(rtl, read, baseline)
            row.update(cov)
            row['incremental_bin_names_vs_prior_e1'] = sorted(set(cov['new_bin_names']) - prior_candidate)
            observed = set(cov['new_bin_names'])
            union_observed.update(observed)
            coverage_ok = bool(cov['coverage_files']) and not cov['coverage_errors']
            row['coverage_valid'] = coverage_ok
            clean = rtl_ok and s_rc == 0 and not row['deviations'] and coverage_ok
            row['eligible_dual_selfcheck_candidate'] = clean
            if clean:
                union_candidate.update(observed)
                row['status'] = 'DUAL_SELFCHECK_OK_TRACE_DIFF_NOT_RUN'
            elif not coverage_ok:
                row['status'] = 'COVERAGE_INVALID_OR_MISSING'
            elif rtl_ok and s_rc == 0 and row['deviations']:
                row['status'] = 'DEVIATION_REVIEW_REQUIRED'
            elif not rtl_ok:
                row['status'] = 'RTL_FAILED'
            else:
                row['status'] = 'SPIKE_FAILED'
            print(f'{name}: {row["status"]} | new={len(observed)} '
                  f'| dev={len(row["deviations"])}', flush=True)
        except Exception as exc:
            row['status'] = 'INFRA_ERROR'
            row['error'] = f'{type(exc).__name__}: {exc}'
            print(f'{name}: INFRA_ERROR {row["error"]}', flush=True)
        finally:
            row['elapsed_seconds'] = round(time.monotonic() - t0, 3)

    result = {
        'manifest': manifest,
        'prior_e1_unique_candidates': len(prior_candidate),
        'incremental_candidate_bins': sorted(union_candidate - prior_candidate),
        'incremental_candidate_count': len(union_candidate - prior_candidate),
        'cumulative_candidate_new_bin_names': sorted(prior_candidate | union_candidate),
        'cumulative_potential_total': base_hit + len(prior_candidate | union_candidate),
        'prior_e1_hashes_unchanged': all(sha256(Path(p['path'])) == p['sha256'] for p in prior_reports),
        'fl_sources_hash_unchanged': mapping is None or all(sha256(Path(src['path'])) == src['sha256'] for src in mapping['sources']),
        'baseline_hit': base_hit,
        'baseline_total': len(baseline),
        'unique_observed_new_bins_all_runs': len(union_observed),
        'unique_candidate_new_bins_dual_selfcheck_no_deviation': len(union_candidate),
        'candidate_total_if_accepted': base_hit + len(union_candidate),
        'merged': False,
        'trace_diff_performed': False,
        'candidate_new_bin_names': sorted(union_candidate),
        'e0_baseline_sha256_after': sha256(baseline_file),
        'e0_baseline_hash_unchanged': sha256(baseline_file) == manifest['e0_baseline_sha256'],
        'status_counts': dict(Counter(row['status'] for row in results)),
        'results': results,
    }
    (out / 'summary.json').write_text(json.dumps(result, indent=2, ensure_ascii=False))
    with (out / 'inventory.csv').open('w', newline='') as f:
        fieldnames = ('test', 'family', 'status', 'rtl_self_check',
                      'spike_self_check', 'trace_diff', 'potential_new_bins',
                      'elapsed_seconds', 'coverage_merged')
        w = csv.DictWriter(f, fieldnames=fieldnames)
        w.writeheader()
        w.writerows({k: row.get(k, '') for k in fieldnames} for row in results)

    if mapping is not None and 'fl_trap' in families:
        from fl_report import create_report
        create_report(out / 'summary.json', baseline)

    print('\n=== E1 SUMMARY ===')
    for status, n in result['status_counts'].items():
        print(f'{status}: {n}')
    print('NEW BINS OBSERVED:', len(union_observed))
    print('DUAL-SELFCHECK CLEAN CANDIDATES:', len(union_candidate))
    print('E1 CANDIDATE TOTAL (not merged):',
          f'{base_hit + len(union_candidate)}/{len(baseline)}')
    print('E0 UNCHANGED:', f'{base_hit}/{len(baseline)}')
    print('INCREMENTAL CLEAN BINS vs ALL prior E1:', len(union_candidate - prior_candidate))
    print('CUMULATIVE POTENTIAL (not merged):', base_hit + len(prior_candidate | union_candidate), '/', len(baseline))
    print('REPORT:', out / 'summary.json')
    if not result['fl_sources_hash_unchanged']:
        raise SystemExit('ERROR: FL source hash changed during execution')
    if not result['prior_e1_hashes_unchanged']:
        raise SystemExit('ERROR: Prior E1 report hash changed')
    if not result['e0_baseline_hash_unchanged']:
        print('ERROR: E0 baseline hash changed', file=sys.stderr)
        return 2
    return 0 if all(row['status'] == 'DUAL_SELFCHECK_OK_TRACE_DIFF_NOT_RUN'
                    for row in results) else 1


if __name__ == '__main__':
    sys.exit(main())
