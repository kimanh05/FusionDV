#!/usr/bin/env python3
"""Bridge native Verilator covergroup .dat files into FusionDV schema v1.

This does not validate architectural correctness or establish coverage closure.
Tested with native Verilator SystemC::Coverage-3 data from CVA6 (2275 bins).
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

C_RE = re.compile(r"^C '(.+)' ([0-9]+)$")
H_FIELD = "\x01h\x02"  # Native Verilator metadata delimiter (not the printable 'h').
T_FIELD = "\x01t\x02covergroup"


def read_covergroups(path: Path) -> dict[str, int]:
    if not path.is_file():
        raise ValueError(f"coverage file missing: {path}")
    with path.open('r', encoding='utf-8') as stream:
        header = stream.readline().rstrip('\r\n')
        if header != '# SystemC::Coverage-3':
            raise ValueError(f"Unexpected coverage header in {path}: {header!r}")
        bins: dict[str, int] = {}
        for lineno, line in enumerate(stream, 2):
            line = line.rstrip('\r\n')
            if not line:
                continue
            match = C_RE.fullmatch(line)
            if match is None:
                raise ValueError(f"Unrecognized coverage record {path}:{lineno}")
            meta, count = match.groups()
            if T_FIELD not in meta:
                raise ValueError(f"Unexpected non-covergroup record {path}:{lineno}")
            # Verilator's native metadata stores the human-readable bin name in
            # the 'h' field; separators are bytes 0x01 / 0x02, not ordinary text.
            if meta.count(H_FIELD) != 1:
                raise ValueError(f"Missing/ambiguous bin-name field at {path}:{lineno}")
            bid = meta.split(H_FIELD, 1)[1]
            if not bid.startswith('cg_') or '.' not in bid:
                raise ValueError(f"Invalid coverage bin ID at {path}:{lineno}: {bid!r}")
            if bid in bins:
                raise ValueError(f"Duplicate bin ID at {path}:{lineno}: {bid}")
            bins[bid] = int(count)
    if not bins:
        raise ValueError(f"No covergroup bins found in {path}")
    return bins


def fingerprint(bin_ids) -> str:
    payload = '\n'.join(sorted(bin_ids)).encode('utf-8')
    return 'cva6_cov_' + hashlib.sha256(payload).hexdigest()[:16]


def make_report(*, bins: dict[str, int], path: Path, run_id: str,
                config: str, model_id: str, result: str) -> dict:
    return {
        'schema_version': 1,
        'run_id': run_id,
        'dut': 'CVA6',
        'dut_config': config,
        'model_id': model_id,
        'origin': 'rtl',
        'aggregation': 'cumulative',
        'test_result': result,
        'evidence': {
            'coverage_file': str(path.resolve()),
            'simulator': 'Verilator 5.052 (native covergroup coverage)',
            'test_result_semantics': 'DUT simulator completion only, not ISA equivalence',
            'known_deviations': 'DEV_074_ECALL_TVAL observed; not waived',
        },
        'bins': [{'id': bid, 'hits': bins[bid], 'enabled': True}
                 for bid in sorted(bins)],
    }


def write_json(path: Path, data: dict) -> None:
    path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')


def build_groups(before: dict[str, int], after: dict[str, int]):
    groups = defaultdict(lambda: {'total': 0, 'before_hits': 0,
                                  'after_hits': 0, 'new_hits': 0,
                                  'missing_bin_samples': []})
    for bid in sorted(after):
        g = groups[bid.split('.', 1)[0]]
        a, b = before[bid], after[bid]
        g['total'] += 1
        g['before_hits'] += (a > 0)
        g['after_hits'] += (b > 0)
        g['new_hits'] += (a == 0 and b > 0)
        if b == 0 and len(g['missing_bin_samples']) < 6:
            g['missing_bin_samples'].append(bid)
    return dict(sorted(groups.items()))


def main() -> int:
    ap = argparse.ArgumentParser(description='Verilator covergroup coverage -> FusionDV v1 reports')
    ap.add_argument('--before', type=Path)
    ap.add_argument('--after', type=Path)
    ap.add_argument('--fusiondv-root', type=Path,
                    default=Path('/mnt/c/Users/kiman/FusionDV'))
    ap.add_argument('--out', type=Path)
    ap.add_argument('--dut-config', default='cv64a6_imafdc_sv39')
    ap.add_argument('--before-run-id', default='round1c_merged')
    ap.add_argument('--after-run-id', default='round1d_merged')
    ap.add_argument('--test-result', choices=['PASS', 'FAIL', 'UNKNOWN'], default='PASS',
                    help='PASS means DUT simulator terminated successfully; not ISA correctness')
    ap.add_argument('--expected-total', type=int, default=None)
    ap.add_argument('--expected-before', type=int, default=None)
    ap.add_argument('--expected-after', type=int, default=None)
    ap.add_argument('--inspect', type=Path, help='Inspect one .dat without FusionDV dependency')
    a = ap.parse_args()

    if a.inspect:
        bins = read_covergroups(a.inspect)
        print(f'File: {a.inspect}')
        print(f'Covergroups: {len(set(k.split(".", 1)[0] for k in bins))}')
        print(f'Bins: {sum(v > 0 for v in bins.values())}/{len(bins)}')
        print(f'Bin-universe ID: {fingerprint(bins)}')
        return 0

    if not (a.before and a.after and a.out):
        ap.error('--before, --after and --out are required unless --inspect is used')

    before = read_covergroups(a.before)
    after = read_covergroups(a.after)
    if before.keys() != after.keys():
        only_b = sorted(before.keys() - after.keys())[:5]
        only_a = sorted(after.keys() - before.keys())[:5]
        raise ValueError(f'Coverage bin universes differ! before-only={only_b}; after-only={only_a}')
    n = len(before)
    covered_before = sum(v > 0 for v in before.values())
    covered_after = sum(v > 0 for v in after.values())
    checks = [('total bins', n, a.expected_total),
              ('before hit bins', covered_before, a.expected_before),
              ('after hit bins', covered_after, a.expected_after)]
    for label, observed, expected in checks:
        if expected is not None and observed != expected:
            raise ValueError(f'{label} mismatch: observed {observed}, expected {expected}. '
                             'Do not feed the Agent until this is explained.')

    root = a.fusiondv_root.resolve()
    module_path = root / 'src/coverage/coverage_adapter.py'
    if not module_path.is_file():
        raise ValueError(f'Original FusionDV Coverage Adapter not found: {module_path}')
    sys.path.insert(0, str(root))
    from src.coverage.coverage_adapter import (  # type: ignore
        compare_reports, parse_report
    )

    mid = fingerprint(before)
    raw_before = make_report(bins=before, path=a.before, run_id=a.before_run_id,
                             config=a.dut_config, model_id=mid, result=a.test_result)
    raw_after = make_report(bins=after, path=a.after, run_id=a.after_run_id,
                            config=a.dut_config, model_id=mid, result=a.test_result)
    compare = compare_reports(parse_report(raw_before), parse_report(raw_after))
    if compare['lost_covered_bins']:
        raise ValueError('Coverage non-monotonic: unexpected lost bins. Aborting.')
    if compare['delta_bins'] != covered_after - covered_before:
        raise ValueError('Delta count inconsistent with native Verilator data')
    if len(compare['newly_covered_bins']) != compare['delta_bins']:
        raise ValueError('Newly covered bin list inconsistent with count')

    groups = build_groups(before, after)
    a.out.mkdir(parents=True, exist_ok=True)
    write_json(a.out / 'round1c_coverage.json', raw_before)
    write_json(a.out / 'round1d_coverage.json', raw_after)
    write_json(a.out / 'coverage_delta.json', compare)
    # This is coverage evidence for a planner, NOT an autonomous backend decision.
    planner_input = {
        'status': 'MEASURED_RTL_COVERAGE_NOT_CLOSURE',
        'run_id': a.after_run_id,
        'model_id': mid,
        'before': {'hit': covered_before, 'total': n},
        'after': {'hit': covered_after, 'total': n},
        'newly_hit': compare['delta_bins'],
        'still_missing': n - covered_after,
        'known_deviation': 'DEV_074_ECALL_TVAL',
        'backend_execution': 'NOT_RUN_BY_AGENT',
        'backend_policy': 'NOT_SELECTED',
        'groups': groups,
    }
    write_json(a.out / 'agent_coverage_input.json', planner_input)
    with (a.out / 'coverage_groups.csv').open('w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['group', 'before_hit', 'after_hit', 'new_hit', 'total', 'remaining'])
        for name, g in groups.items():
            w.writerow([name, g['before_hits'], g['after_hits'], g['new_hits'],
                        g['total'], g['total'] - g['after_hits']])

    print(f'ORIGINAL ADAPTER: {module_path}')
    print(f'BIN UNIVERSE: {mid}, {n} bins in {len(groups)} covergroups')
    print(f'BEFORE: {covered_before}/{n} ({covered_before/n:.2%})')
    print(f'AFTER:  {covered_after}/{n} ({covered_after/n:.2%})')
    print(f'DELTA: +{compare["delta_bins"]} newly covered bins')
    print(f'LOST: {len(compare["lost_covered_bins"])} bins')
    print(f'CLOSURE CLAIM: {compare["closure_claim"]}')
    print('LOW-COVERAGE TARGET GROUPS (not an automatic backend decision):')
    for name, g in sorted(groups.items(), key=lambda kv: (-kv[1]['total'] + kv[1]['after_hits'], kv[0]))[:8]:
        print(f'  {name:24} {g["after_hits"]:3}/{g["total"]:<3}   +{g["new_hits"]} new')
    print(f'OUTPUT: {a.out.resolve()}')
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (ValueError, OSError) as exc:
        print(f'ERROR: {exc}', file=sys.stderr)
        sys.exit(2)
