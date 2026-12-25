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


class CoverageBins(dict):
    """Integer-count mapping compatible with legacy callers; retains native metadata."""
    def __init__(self, *args, metadata=None, **kwargs):
        super().__init__(*args, **kwargs)
        self.metadata = metadata or {}


def model_fingerprint(bins) -> str:
    # Counts and source line numbers are not model semantics. Ignore status is.
    meta = getattr(bins, 'metadata', {})
    payload = [(bid, meta.get(bid, {}).get('bin_type', 'normal')) for bid in sorted(bins)]
    return 'cva6_model_' + hashlib.sha256(json.dumps(payload).encode()).hexdigest()


def assert_same_model(before, after):
    if before.keys() != after.keys() or model_fingerprint(before) != model_fingerprint(after):
        raise ValueError('Coverage models differ (bin universe or native bin_type); refusing merge/comparison')


def merge_covergroups(inputs):
    if not inputs:
        raise ValueError('No coverage inputs')
    merged = CoverageBins(inputs[0], metadata=getattr(inputs[0], 'metadata', {}))
    for bins in inputs[1:]:
        assert_same_model(merged, bins)
        for bid, hits in bins.items():
            merged[bid] += hits
    return merged


def scope_rows(bins, exclusions=None):
    exclusions = exclusions or {}
    unknown = set(exclusions) - bins.keys()
    if unknown:
        raise ValueError(f'Unknown exclusion IDs: {sorted(unknown)}')
    if any(not isinstance(reason, str) or not reason.strip() for reason in exclusions.values()):
        raise ValueError('Each explicit exclusion needs a reason')
    metadata = getattr(bins, 'metadata', {})
    rows = []
    for bid in sorted(bins):
        kind = metadata.get(bid, {}).get('bin_type', 'normal')
        reason = 'VERILATOR_IGNORE' if kind == 'ignore' else exclusions.get(bid)
        rows.append(dict(id=bid, hits=bins[bid], enabled=reason is None,
                         native_bin_type=kind, scope_reason=reason))
    return rows


def accounting(rows):
    active = [r for r in rows if r['enabled']]
    return dict(raw_total=len(rows), raw_hit=sum(r['hits'] > 0 for r in rows),
                applicable_total=len(active), applicable_hit=sum(r['hits'] > 0 for r in active),
                excluded_total=len(rows)-len(active))


def read_covergroups(path: Path) -> dict[str, int]:
    if not path.is_file():
        raise ValueError(f"coverage file missing: {path}")
    with path.open('r', encoding='utf-8') as stream:
        header = stream.readline().rstrip('\r\n')
        if header != '# SystemC::Coverage-3':
            raise ValueError(f"Unexpected coverage header in {path}: {header!r}")
        bins = CoverageBins()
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
            fields = {}
            for segment in meta.split('\x01')[1:]:
                if '\x02' not in segment:
                    raise ValueError(f'Malformed metadata at {path}:{lineno}')
                key, value = segment.split('\x02', 1)
                if key in fields:
                    raise ValueError(f'Duplicate metadata key at {path}:{lineno}: {key}')
                fields[key] = value
            if fields.get('t') != 'covergroup':
                raise ValueError(f'Unexpected coverage type at {path}:{lineno}')
            bid = fields['h']
            if not bid.startswith('cg_') or '.' not in bid:
                raise ValueError(f"Invalid coverage bin ID at {path}:{lineno}: {bid!r}")
            if bid in bins:
                raise ValueError(f"Duplicate bin ID at {path}:{lineno}: {bid}")
            bins[bid] = int(count)
            bins.metadata[bid] = fields
    if not bins:
        raise ValueError(f"No covergroup bins found in {path}")
    return bins


def fingerprint(bin_ids) -> str:
    payload = '\n'.join(sorted(bin_ids)).encode('utf-8')
    return 'cva6_cov_' + hashlib.sha256(payload).hexdigest()[:16]


def make_report(*, bins: dict[str, int], path: Path, run_id: str,
                config: str, model_id: str, result: str, exclusions=None) -> dict:
    return {
        'schema_version': 1,
        'native_model_fingerprint': model_fingerprint(bins),
        'accounting': accounting(scope_rows(bins, exclusions)),
        'run_id': run_id,
        'dut': 'CVA6',
        'dut_config': config,
        'model_id': model_id + '_' + hashlib.sha256(json.dumps([(r['id'], r['native_bin_type'], r['enabled'], r['scope_reason']) for r in scope_rows(bins, exclusions)]).encode()).hexdigest()[:16],
        'bin_universe_id': fingerprint(bins),
        'origin': 'rtl',
        'aggregation': 'cumulative',
        'test_result': result,
        'evidence': {
            'coverage_file': str(path.resolve()),
            'coverage_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
            'scope_policy': json.dumps(exclusions or {}, sort_keys=True),
            'simulator': 'Verilator 5.052 (native covergroup coverage)',
            'test_result_semantics': 'DUT simulator completion only, not ISA equivalence',
            'known_deviations': 'DEV_074_ECALL_TVAL observed; not waived',
        },
        'bins': scope_rows(bins, exclusions),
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
    ap.add_argument('--exclusions', type=Path, help='Reviewed exact-bin-ID to reason JSON; never inferred from MISS')
    a = ap.parse_args()
    exclusions = json.loads(a.exclusions.read_text()) if a.exclusions else None
    if exclusions is not None and not isinstance(exclusions, dict):
        raise ValueError('Exclusions must map exact bin IDs to reasons')

    if a.inspect:
        bins = read_covergroups(a.inspect)
        print(f'File: {a.inspect}')
        print(f'Covergroups: {len(set(k.split(".", 1)[0] for k in bins))}')
        print(f'Bins: {sum(v > 0 for v in bins.values())}/{len(bins)}')
        print(f'Bin-universe ID: {fingerprint(bins)}')
        print(f'Native model: {model_fingerprint(bins)}')
        print(json.dumps(accounting(scope_rows(bins)), sort_keys=True))
        return 0

    if not (a.before and a.after and a.out):
        ap.error('--before, --after and --out are required unless --inspect is used')

    before = read_covergroups(a.before)
    after = read_covergroups(a.after)
    if before.keys() != after.keys():
        only_b = sorted(before.keys() - after.keys())[:5]
        only_a = sorted(after.keys() - before.keys())[:5]
        raise ValueError(f'Coverage bin universes differ! before-only={only_b}; after-only={only_a}')
    assert_same_model(before, after)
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
                             config=a.dut_config, model_id=mid, result=a.test_result, exclusions=exclusions)
    raw_after = make_report(bins=after, path=a.after, run_id=a.after_run_id,
                            config=a.dut_config, model_id=mid, result=a.test_result, exclusions=exclusions)
    compare = compare_reports(parse_report(raw_before), parse_report(raw_after))
    if compare['lost_covered_bins']:
        raise ValueError('Coverage non-monotonic: unexpected lost bins. Aborting.')
    if compare['delta_bins'] != raw_after['accounting']['applicable_hit'] - raw_before['accounting']['applicable_hit']:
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
        'model_id': raw_after['model_id'],
        'accounting_basis': 'applicable; raw counts retained separately',
        'raw_before': raw_before['accounting'],
        'raw_after': raw_after['accounting'],
        'before': {'hit': raw_before['accounting']['applicable_hit'], 'total': raw_before['accounting']['applicable_total']},
        'after': {'hit': raw_after['accounting']['applicable_hit'], 'total': raw_after['accounting']['applicable_total']},
        'newly_hit': compare['delta_bins'],
        'still_missing': raw_after['accounting']['applicable_total'] - raw_after['accounting']['applicable_hit'],
        'groups_basis': 'raw (legacy compatibility)',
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
    print(f'RAW BEFORE: {covered_before}/{n} ({covered_before/n:.2%})')
    print(f'RAW AFTER:  {covered_after}/{n} ({covered_after/n:.2%})')
    print('APPLICABLE BEFORE:', raw_before['accounting'])
    print('APPLICABLE AFTER:', raw_after['accounting'])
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
