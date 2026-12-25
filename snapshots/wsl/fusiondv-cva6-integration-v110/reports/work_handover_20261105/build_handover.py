#!/usr/bin/env python3
"""Create a compact handover, separate from the benchmark arm inputs."""
import csv
import hashlib
import json
from pathlib import Path
import re
import sys
import zipfile

root = Path(__file__).resolve().parents[2]
handover = Path(__file__).resolve().parent
directed = root / 'reports/directed_closure_20261105'
fp = root / 'reports/mentor_fp_check_20261104'
results = json.loads((directed / 'results.json').read_text())

with (handover / 'directed_metrics.tsv').open('w', newline='') as f:
    writer = csv.writer(f, delimiter='\t')
    writer.writerow(['test', 'strict_pass', 'cycles', 'dut_seconds', 'spike_seconds',
                     'new_observed', 'new_validated', 'first_mismatch'])
    for row in results:
        text = (Path(row['directory']) / 'dut.log').read_text()
        cycles = re.search(r'after (\d+) cycles', text)
        writer.writerow([row['name'], row['strict_pass'], cycles[1] if cycles else '',
                         row['dut']['seconds'], row['spike']['seconds'],
                         len(row['new_observed']), len(row['new_validated']),
                         json.dumps(row['strict_first_mismatch'])])

out = Path(sys.argv[1])
paths = {
    handover / name for name in (
        'setup_check.sh', 'setup_check.log', 'unit_tools.log', 'unit_tests.log',
        'benchmark_protocol.json', 'directed_metrics.tsv', 'build_handover.py')
}
paths.update(root / 'docs' / name for name in (
    'FUSIONDV_CODEBASE_GUIDE_VI.md', 'BENCHMARK_PROTOCOL_VI.md'))
paths.update(root / 'configs' / name for name in (
    'cva6_runner_profiles_v114.json', 'cva6_sequence_cascade_v117.json',
    'cva6_state_proxy_v120.json', 'cva6_state_bmc_v118.json'))
paths.update(root / 'tools' / name for name in (
    'c70_checkpoint_20261105.py', 'directed_closure_20261105.py'))
paths.update(fp / name for name in (
    'test.ld', 'final_summary.json', 'program_results.tsv', 'inventory.json',
    'isolated_inventory.json', 'mismatch_cases.json', 'failure_families.json',
    'results.json', 'isolated_results.json', 'protected_sha256.json', 'validated_merged.dat'))
paths.update(fp.glob('*_evidence.json'))
paths.update(directed / name for name in (
    'test.ld', 'summary.json', 'results.json', 'inventory.json', 'remaining_bins.tsv',
    'observed.dat', 'validated.dat'))
paths.update(p for p in (directed / 'tests').rglob('*') if p.is_file())
for row in results:
    d = Path(row['directory'])
    paths.update(d / name for name in ('dut.log', 'spike.log', 'trace_rvfi_hart_00.dasm',
                                       'logs/round1b/coverage_smoke.dat'))
    paths.add(d.parent / 'checkpoint.json')
for p in (root/'experiments/benchmark_v126', root/'experiments/benchmark_v127',
          root/'experiments/e2_e3_benchmark'):
    for name in ('results.csv', 'results.json', 'REPORT_VI.md'):
        paths.update(p.glob('*/'+name))
        paths.update(p.glob(name))

credential = re.compile(
    rb'-----BEGIN [A-Z ]*PRIVATE KEY-----|gh[pousr]_[a-zA-Z0-9]{25,}|'
    rb'(?:AKIA|ASIA)[A-Z0-9]{16}|sk-(?:proj-|ant-)?[a-zA-Z0-9_-]{24,}|'
    rb'(?i:authorization:\s*bearer)\s+[a-zA-Z0-9._-]{12,}'
)
checkpoint = root/'reports/C70_traditional_20261105.zip'
with zipfile.ZipFile(checkpoint) as z:
    for item in z.infolist():
        if Path(item.filename).suffix not in {'.dat', '.elf'} and item.file_size < 20_000_000:
            assert not credential.search(z.read(item)), item.filename
manifest = {}
with zipfile.ZipFile(out, 'x', zipfile.ZIP_DEFLATED) as z:
    for p in sorted(paths):
        name = str(p.relative_to(root))
        data = p.read_bytes()
        assert not credential.search(data), name
        z.writestr(name, data)
        manifest[name] = hashlib.sha256(data).hexdigest()
    z.writestr('SHA256.json', json.dumps(manifest, indent=2, sort_keys=True) + '\n')
with zipfile.ZipFile(out) as z:
    assert all(hashlib.sha256(z.read(name)).hexdigest() == h for name, h in manifest.items())
print(hashlib.sha256(out.read_bytes()).hexdigest(), out, len(manifest), 'verified files')
