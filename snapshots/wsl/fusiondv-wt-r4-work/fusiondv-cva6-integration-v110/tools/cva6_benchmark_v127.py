#!/usr/bin/env python3
"""FusionDV CVA6 v127: native isolated-coverage cold/warm experiments.

E1 DATA, E2 SEQUENCE, E3 deterministic alternate, E4 Qwen live.
Does not import historical HIT bins into decisions or cumulative metrics.
Note: the existing v121 DUT worker is retained for compatibility. Its
internal, legacy metadata/provenance should be audited separately.
"""

import argparse
import csv
import fcntl
import hashlib
import json
import os
import signal
import subprocess
import sys
import time
from collections import defaultdict
from pathlib import Path

import cva6_coverage_plan_v114 as p
import cva6_generators_v116 as g
import cva6_cascade_backend_v117 as cascade
import cva6_orchestrator_v116 as orch
import cva6_qwen_benchmark_v126 as qwen

ARMS = {'E1': g.DATA, 'E2': g.SEQUENCE}
BENCHMARK_SCHEMA = 'fusiondv.benchmark.v127'
# Retain this schema ONLY for the already deployed generator/worker handshake.
WORKER_PLAN_SCHEMA = 'fusiondv.benchmark.v121'


def sha(path):
    return p.sha(Path(path))


def save(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_suffix(path.suffix + '.tmp')
    temp.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n')
    temp.replace(path)


def source_pins():
    files = [f for d in ('tools', 'src', 'configs')
             for f in (p.ROOT / d).rglob('*')
             if f.is_file() and '__pycache__' not in str(f)
             and f.suffix in ('.py', '.json', '.sv', '.in')]
    cva6 = p.DEFAULT_CVA6
    files.extend([cva6 / 'work-ver-cov/Variane_testharness',
                  cva6 / 'tests/round1e/cva6_verilator_bridge.py'])
    files.extend((cva6 / 'src/cov').rglob('*.sv'))
    for action in (g.DATA, g.SEQUENCE):
        registry, details = g.preflight(action)
        files.append(registry)
        files.extend(Path(path) for path in details.get('pins', {}))
        files.extend(Path(details[key]) for key in ('binary', 'config', 'spike')
                     if key in details)
    return {str(path): sha(path) for path in sorted(set(files))}


def read_coverage(bridge, dat_path, universe=None):
    dat_path = Path(dat_path)
    if not dat_path.is_file():
        raise FileNotFoundError(f'Native coverage file not found: {dat_path}')
    counts = bridge.read_covergroups(dat_path)
    if not isinstance(counts, dict) or not counts:
        raise ValueError(f'Invalid or empty native coverage: {dat_path}')
    if universe is not None and set(counts) != universe:
        missing = len(universe - set(counts))
        extra = len(set(counts) - universe)
        raise ValueError(f'Coverage bin IDs changed ({missing} missing, {extra} extra): {dat_path}')
    hits = {str(bin_id) for bin_id, count in counts.items() if int(count) > 0}
    return set(counts), hits


def missing_groups(universe, cumulative):
    groups = defaultdict(list)
    for bin_id in sorted(universe - cumulative):
        groups[bin_id.split('.', 1)[0]].append(bin_id)
    return groups


def missing_sample(universe, cumulative, limit=30):
    groups = missing_groups(universe, cumulative)
    names = sorted(groups, key=lambda name: (-len(groups[name]), name))
    sample = []
    i = 0
    while len(sample) < limit:
        found = False
        for name in names:
            if i < len(groups[name]):
                sample.append(groups[name][i])
                found = True
                if len(sample) == limit:
                    return sample
        if not found:
            break
        i += 1
    return sample


def group_summary(universe, cumulative):
    groups = missing_groups(universe, cumulative)
    names = sorted(groups, key=lambda name: (-len(groups[name]), name))
    return {name: len(groups[name]) for name in names[:16]}


def validate_plan(plan, round_name):
    if plan.get('schema') != WORKER_PLAN_SCHEMA or plan.get('round') != round_name:
        raise ValueError('Worker plan binding mismatch')
    if plan['decision']['action_id'] not in (g.DATA, g.SEQUENCE):
        raise ValueError('Unsupported generator action')
    if plan['planner'] not in ('DETERMINISTIC_BENCHMARK', 'LIVE_QWEN_BENCHMARK'):
        raise ValueError('Invalid benchmark planner')
    for path, expected in plan['provenance'].items():
        if sha(path) != expected:
            raise ValueError(f'Provenance drift: {path}')


def generate(action, out, plan_path, round_name, seed, timeout):
    cmd, cwd, env = g.command(action, out, seed if action == g.SEQUENCE else None)
    with (out / 'generate.log').open('x') as log:
        proc = subprocess.Popen(cmd, cwd=cwd, env=env,
                                stdout=log, stderr=subprocess.STDOUT,
                                start_new_session=True)
        try:
            rc = proc.wait(timeout=timeout)
        except BaseException:
            os.killpg(proc.pid, signal.SIGKILL)
            proc.wait()
            raise
    if rc:
        raise RuntimeError(f'Generator returned {rc}')
    if action == g.SEQUENCE:
        cascade.finish(out, seed)
    files = [out / 'generated' / name
             for name in ('program.S', 'program.elf', 'testcase.json')]
    validation = g.elf_check(files[1], action)
    save(out / 'elf_validation.json', validation)
    registry, _ = g.preflight(action)
    save(out / 'result.json', dict(
        status='GENERATOR_COMPLETED', action=action, round=round_name,
        command=cmd, cwd=str(cwd), plan_path=str(plan_path),
        plan_sha256=sha(plan_path), registry=str(registry),
        profile_sha256=sha(registry),
        artifacts={str(path): sha(path) for path in files},
        elf_validation_sha256=sha(out / 'elf_validation.json'),
        seed=seed if action == g.SEQUENCE else None,
        data_seed_policy='UNSUPPORTED_INTERNAL_ENTROPY_ARCHIVE_ELF',
        coverage_merge='NOT_RUN'))


def check_dut_and_read(bridge, result_file, universe):
    result_file = Path(result_file)
    result = json.loads(result_file.read_text())
    if result.get('dut_completion') != 'DUT_COMPLETED' or result.get('status') != 'DUT_COMPLETED':
        raise ValueError(f'DUT did not complete: {result.get("status")}')
    if result.get('coverage_merge') not in ('NOT_RUN', None):
        raise ValueError('Unexpected coverage merge')
    dat = result_file.parent / 'coverage_isolated.dat'
    _, test_hits = read_coverage(bridge, dat, universe)
    if result.get('coverage_sha256'):
        # Adapter schemas have varied; native_sha256 is pinned per measurement.
        pass
    return test_hits, dat, result


def campaign_groups(rows):
    groups = defaultdict(list)
    for row in rows:
        groups[(row['arm'], row['trial'])].append(row)
    return groups


def summarize(root, manifest, rows):
    save(root / 'results.json', dict(
        manifest=manifest, rows=rows, coverage_merge='NOT_RUN',
        status='PRELIMINARY', architectural_equivalence='NOT_CHECKED'))
    fields = ['arm', 'trial', 'attempt', 'action', 'generated', 'valid',
              'dut_completed', 'new_hit_test', 'unique_new', 'standalone_hit',
              'cumulative_hit', 'gain_over_initial', 'elapsed_seconds',
              'round_seconds', 'llm_seconds', 'generation_seconds', 'dut_seconds',
              'error']
    with (root / 'results.csv').open('w', newline='') as file:
        writer = csv.DictWriter(file, fieldnames=fields, extrasaction='ignore')
        writer.writeheader()
        writer.writerows(rows)

    initial = set(manifest['initial_hit_bin_ids'])
    total = len(manifest['universe'])
    parts = [f'# FusionDV CVA6 v127 — {manifest["mode"].upper()} native coverage', '',
             f'Initial HIT: {len(initial)}/{total}. No Round1G HIT imported.',
             'E0 not run by this script. For warm mode, E0 provenance is external and must be audited.',
             'Results are preliminary functional HITs; ISA equivalence is NOT_CHECKED.',
             'E4 uses live Qwen with the measured current campaign HIT/MISS, not legacy HITs.',
             '',
             '|Arm|Trial|Attempts|DUT completed|Standalone HIT|Cumulative HIT|Gain vs initial|Seconds|',
             '|---|---:|---:|---:|---:|---:|---:|---:|']
    hit_sets = {}
    for (arm, trial), subset in sorted(campaign_groups(rows).items()):
        standalone = set().union(*(set(r.get('test_hit_bins', [])) for r in subset))
        cumulative = standalone | initial
        hit_sets[f'{arm}:{trial}'] = standalone
        parts.append('|' + '|'.join(map(str, [
            arm, trial, len(subset), sum(r['dut_completed'] for r in subset),
            len(standalone), len(cumulative), len(standalone - initial),
            round(subset[-1]['elapsed_seconds'], 2)])) + '|')
    parts.append('')
    parts.append('DATA generator has no exposed CLI seed; replay requires archived ELF files.')
    parts.append('Worker v121 still used; inspect legacy adapter metadata before claiming full provenance isolation.')
    (root / 'REPORT_VI.md').write_text('\n'.join(parts) + '\n')
    save(root / 'overlap.json', {a: {b: len(x & y) for b, y in hit_sets.items()}
                                 for a, x in hit_sets.items()})

    # Tiny dependency-free SVG step diagrams, starting at measured initial count.
    palette = ['#2563eb', '#16a34a', '#f97316', '#9333ea']
    for key, axis_label in [('elapsed_seconds', 'Wall time (seconds)'),
                            ('attempt', 'Attempted tests')]:
        xmax = max([r[key] for r in rows] + [1])
        svg = ['<svg xmlns="http://www.w3.org/2000/svg" width="960" height="520">',
               '<rect width="100%" height="100%" fill="white"/>',
               f'<text x="60" y="25">CVA6 v127 {manifest["mode"]} / {total} native bins</text>',
               '<path d="M60 50V440H900" fill="none" stroke="black"/>']
        for index, ((arm, trial), subset) in enumerate(sorted(campaign_groups(rows).items())):
            points = [(60, 440 - (len(initial) / total) * 370)]
            for row in subset:
                x = 60 + row[key] / xmax * 840
                y = 440 - row['cumulative_hit'] / total * 370
                points.extend([(x, points[-1][1]), (x, y)])
            color = palette[index % len(palette)]
            svg.append('<polyline fill="none" stroke="' + color +
                       '" points="' + ' '.join(f'{x:.2f},{y:.2f}' for x, y in points) + '"/>')
            svg.append(f'<text x="{60 + index * 210}" y="485" fill="{color}">{arm} trial {trial}</text>')
        svg.append(f'<text x="310" y="510">{axis_label}; max={xmax:.1f}; coverage 0-100%</text>')
        svg.append('</svg>')
        (root / f'coverage_vs_{key}.svg').write_text(''.join(svg))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('--mode', choices=('cold', 'warm'), default='cold')
    parser.add_argument('--universe-dat', type=Path, required=True,
                        help='One isolated CVA6 native coverage .dat; uses BIN IDs ONLY, never its HIT counts')
    parser.add_argument('--e0-dat', type=Path,
                        help='Warm only: independently produced E0 RISC-V DV coverage merged native .dat')
    parser.add_argument('--arms', nargs='+', choices=('E1', 'E2', 'E3', 'E4'),
                        default=['E1', 'E2', 'E3', 'E4'])
    parser.add_argument('--tests', type=int, default=30)
    parser.add_argument('--seconds', type=int, default=14400)
    parser.add_argument('--trials', type=int, default=1)
    parser.add_argument('--seed', type=int, default=12572)
    parser.add_argument('--timeout', type=int, default=180)
    parser.add_argument('--resume', action='store_true')
    args = parser.parse_args()
    if not (1 <= args.tests <= 10000 and 1 <= args.seconds <= 86400
            and 1 <= args.trials <= 20 and 1 <= args.timeout <= 180):
        parser.error('Invalid bounds')
    if args.mode == 'warm' and args.e0_dat is None:
        parser.error('--mode warm requires --e0-dat from an independent E0 run')
    if args.mode == 'cold' and args.e0_dat is not None:
        parser.error('Do not pass --e0-dat in cold mode')
    if args.e0_dat and 'round1g' in str(args.e0_dat).lower():
        parser.error('Historical Round1G is not an independent E0 baseline')

    root = args.out.resolve()
    root.mkdir(parents=True, exist_ok=True)
    with (root / '.lock').open('a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        global_lock_path = p.ROOT / 'experiments/cva6_closure/.benchmark_v121.lock'
        global_lock_path.parent.mkdir(parents=True, exist_ok=True)
        with global_lock_path.open('a') as global_lock:
            fcntl.flock(global_lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            bridge = orch.bridge_at(p.DEFAULT_CVA6)
            universe_path = args.universe_dat.resolve()
            universe, _discarded_historical_hits = read_coverage(bridge, universe_path)
            if len(universe) != 2275:
                raise ValueError(f'Expected 2275 cover bins for this CVA6 model, got {len(universe)}')
            initial = set()
            if args.mode == 'warm':
                _, initial = read_coverage(bridge, args.e0_dat.resolve(), universe)
                if not initial:
                    raise ValueError('E0 native coverage contains no HIT bins')
            source = source_pins()
            input_hashes = {str(universe_path): sha(universe_path)}
            if args.e0_dat:
                input_hashes[str(args.e0_dat.resolve())] = sha(args.e0_dat.resolve())
            config = {k: (str(v.resolve()) if isinstance(v, Path) else v)
                      for k, v in vars(args).items() if k not in ('out', 'resume')}
            mf_path = root / 'manifest.json'
            if mf_path.exists():
                if not args.resume:
                    raise ValueError('Existing experiment: pass --resume or a new --out')
                manifest = json.loads(mf_path.read_text())
                if manifest.get('schema') != BENCHMARK_SCHEMA or manifest['config'] != config \
                   or manifest['source_pins'] != source or manifest['input_hashes'] != input_hashes:
                    raise ValueError('Resume configuration/source/input drift')
                if set(manifest['universe']) != universe or set(manifest['initial_hit_bin_ids']) != initial:
                    raise ValueError('Resume coverage provenance drift')
            else:
                manifest = dict(schema=BENCHMARK_SCHEMA, mode=args.mode, config=config,
                                source_pins=source, input_hashes=input_hashes,
                                universe=sorted(universe), initial_hit_bin_ids=sorted(initial),
                                e0='EXTERNAL_NOT_VALIDATED' if args.mode == 'warm' else 'NOT_USED',
                                E5='NOT_IMPLEMENTED',
                                legacy_worker='cva6_benchmark_worker_v121.py; audit required')
                save(mf_path, manifest)
            rows = json.loads((root / 'results.json').read_text())['rows'] if (root / 'results.json').exists() else []
            # Verify every resumed DUT entry from native .dat. No historical union.
            for row in rows:
                if row.get('dut_completed'):
                    observed, dat, _ = check_dut_and_read(bridge, row['dut_result'], universe)
                    if set(row['test_hit_bins']) != observed or row['native_sha256'] != sha(dat):
                        raise ValueError(f'Checkpoint/native mismatch: {row["arm"]}, test {row["attempt"]}')
            for trial in range(args.trials):
                for arm in args.arms:
                    previous = [r for r in rows if r['arm'] == arm and r['trial'] == trial]
                    # Rebuild both standalone and baseline-inclusive states from test files.
                    standalone = set().union(*(set(r.get('test_hit_bins', [])) for r in previous))
                    cumulative = initial | standalone
                    elapsed = previous[-1]['elapsed_seconds'] if previous else 0
                    start = time.monotonic() - elapsed
                    for i in range(len(previous), args.tests):
                        if time.monotonic() - start >= args.seconds:
                            break
                        out = root / f'{arm}_trial{trial}' / f'test{i:05d}'
                        if out.exists():
                            # Never silently replay a partly reserved attempt.
                            row = dict(arm=arm, trial=trial, attempt=i+1,
                                       action=None, generated=0, valid=0, dut_completed=0,
                                       new_hit_test=0, test_hit_bins=[], new_bins=[],
                                       unique_new=0, standalone_hit=len(standalone),
                                       cumulative_hit=len(cumulative), gain_over_initial=len(cumulative-initial),
                                       llm_seconds=0, generation_seconds=0, dut_seconds=0,
                                       error='INTERRUPTED_RESERVATION_NOT_REPLAYED',
                                       round_seconds=0, elapsed_seconds=time.monotonic()-start)
                            save(out / 'interrupted_checkpoint.json', row)
                            rows.append(row)
                            previous.append(row)
                            summarize(root, manifest, rows)
                            continue
                        out.mkdir(parents=True)
                        gen = out / 'generator'
                        gen.mkdir()
                        t = time.monotonic()
                        row = dict(arm=arm, trial=trial, attempt=i+1, action=None,
                                   generated=0, valid=0, dut_completed=0,
                                   new_hit_test=0, test_hit_bins=[], new_bins=[],
                                   unique_new=0, llm_seconds=0, generation_seconds=0,
                                   dut_seconds=0, error=None)
                        round_name = f'round1bench_{arm.lower()}_{trial}_{i}_{sha(mf_path)[:8]}'
                        try:
                            action = ARMS.get(arm) or ([g.DATA, g.SEQUENCE][i % 2]
                                                       if arm == 'E3' else None)
                            if arm == 'E4':
                                qstart = time.monotonic()
                                context = dict(
                                    candidates=[dict(id=x, profile=g.PROFILES[x],
                                                     capability='BOUNDED_GENERATION; EXACT_BIN_TARGETING_UNPROVEN',
                                                     example_bin_ids=[]) for x in (g.DATA, g.SEQUENCE)],
                                    coverage_mode=args.mode,
                                    initial_hit=len(initial), current_hit=len(cumulative),
                                    total=len(universe), arm_unique_new=len(cumulative-initial),
                                    missing_group_counts=group_summary(universe, cumulative),
                                    missing_bin_ids=missing_sample(universe, cumulative),
                                    recent_outcomes=[{k: r.get(k) for k in ('action','unique_new','round_seconds')}
                                                     for r in previous if r.get('error') is None
                                                     and r.get('action') in (g.DATA, g.SEQUENCE)][-8:],
                                    rules='Choose DATA or SEQUENCE using ONLY measured current-arm coverage. '
                                          'Return action_id,reason. Generate one testcase. '
                                          'No exact-bin targeting promise.')
                                raw = qwen.live_choose(context, out, 'qwen', 180, num_predict=300)
                                action = raw.get('action_id')
                                row['llm_seconds'] = time.monotonic()-qstart
                                if action not in (g.DATA, g.SEQUENCE):
                                    raise ValueError('AGENT_INVALID_ACTION; no fallback')
                                if not isinstance(raw.get('reason'), str) or not raw['reason'].strip():
                                    raise ValueError('AGENT_INVALID_REASON; no fallback')
                            row['action'] = action
                            plan = dict(schema=WORKER_PLAN_SCHEMA, round=round_name,
                                        decision=dict(action_id=action),
                                        planner=('LIVE_QWEN_BENCHMARK' if arm == 'E4'
                                                 else 'DETERMINISTIC_BENCHMARK'),
                                        provenance={**source, **input_hashes},
                                        benchmark_version='v127', coverage_mode=args.mode,
                                        arm=arm, trial=trial, attempt=i+1,
                                        resume_binding=dict(round=round_name))
                            save(out / 'plan.json', plan)
                            validate_plan(plan, round_name)
                            gen_start = time.monotonic()
                            generate(action, gen, out / 'plan.json', round_name,
                                     1 + (args.seed + trial*100000 + i) % 2147483646,
                                     args.timeout)
                            row['generation_seconds'] = time.monotonic()-gen_start
                            row['generated'] = 1
                            g.validate_manifest(gen, plan)
                            row['valid'] = 1
                            dut_start = time.monotonic()
                            cmd = [sys.executable, str(p.ROOT / 'tools/cva6_benchmark_worker_v121.py'),
                                   '--runner', str(gen), '--round', round_name,
                                   '--execute', '--timeout', str(args.timeout)]
                            rc, state = orch.runner.run_bounded(cmd, p.ROOT,
                                                               out / 'worker.log', args.timeout + 45)
                            row['dut_seconds'] = time.monotonic()-dut_start
                            log_lines = (out / 'worker.log').read_text().splitlines()
                            summary = json.loads(log_lines[-1])
                            result_path = Path(summary['result'])
                            dut_result_path = (result_path if result_path.name == 'result.json'
                                               else result_path.parent / 'result.json')
                            row['dut_result'] = str(dut_result_path)
                            if rc or state != 'EXITED':
                                raise ValueError(f'DUT worker failed: {summary}')
                            test_hits, dat, dut_data = check_dut_and_read(bridge, dut_result_path, universe)
                            validate_plan(plan, round_name)
                            new = test_hits - cumulative
                            standalone.update(test_hits)
                            cumulative.update(test_hits)
                            row.update(test_hit_bins=sorted(test_hits), new_bins=sorted(new),
                                       unique_new=len(new), new_hit_test=int(bool(new)),
                                       dut_completed=1, native_sha256=sha(dat),
                                       deviation_review=dut_data.get('deviation_review'),
                                       architectural_equivalence=dut_data.get('architectural_equivalence'))
                            save(out / 'feedback_v127.json', dict(
                                schema='fusiondv.coverage.feedback.v127', mode=args.mode,
                                isolated_native_sha256=sha(dat),
                                test_hit_bins=sorted(test_hits), newly_discovered_bins=sorted(new),
                                current_hit=len(cumulative),
                                gain_over_initial=len(cumulative - initial),
                                architectural_equivalence=dut_data.get('architectural_equivalence', 'NOT_CHECKED')))
                        except Exception as exc:
                            row['error'] = str(exc)
                            if (out / 'qwen_metrics.json').is_file():
                                row['llm_seconds'] = json.loads((out / 'qwen_metrics.json').read_text()).get('wall_seconds', 0)
                        row.update(standalone_hit=len(standalone),
                                   cumulative_hit=len(cumulative),
                                   gain_over_initial=len(cumulative-initial),
                                   round_seconds=time.monotonic()-t,
                                   elapsed_seconds=time.monotonic()-start)
                        save(out / 'measurement.json', row)
                        rows.append(row)
                        previous.append(row)
                        summarize(root, manifest, rows)
                        print(json.dumps({k: row[k] for k in
                                          ('arm', 'trial', 'attempt', 'cumulative_hit',
                                           'standalone_hit', 'unique_new', 'round_seconds', 'error')}),
                              flush=True)
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
