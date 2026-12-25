from pathlib import Path
import hashlib
import json
import shutil
root = Path('/home/kiman/fusiondv-cva6-integration-v110')
cva6 = Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0')
out = root / 'experiments/cva6_closure/round1h/dut-v115-20261024T092059Z-cf5cb6a95257'
r = json.loads((out / 'result.json').read_text())
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
baseline = cva6 / 'logs/round1g/coverage_round1g_merged.dat'
assert sha(baseline) == r['inputs'][str(baseline)]
log = (out / 'dut.log').read_text()
assert r['returncode'] == 0 and '*** SUCCESS *** (tohost = 0)' in log
for name in ('trace_hart_0.dasm', 'trace_rvfi_hart_00.dasm'):
    p = out / ('preexisting_' + name)
    if p.exists():
        assert sha(p) == sha(cva6 / name)
backup = out / 'preexisting_shared_coverage.dat'
if backup.exists():
    assert sha(backup) == sha(cva6 / 'logs/round1b/coverage_smoke.dat')
backups = list((root / 'experiments/cva6_closure/round1h/v115_backups').rglob('cva6_execution_runner_v114.py'))
assert backups and all(sha(p) == sha(root / 'tools/cva6_execution_runner_v114.py') for p in backups)
c = r['coverage_comparison']
summary = dict(status=r['status'], returncode=r['returncode'], isolated_hit=c['isolated_hit'],
               newly_hit_count=len(c['newly_hit']), baseline_hits_absent_in_isolated_count=len(c['baseline_hits_absent_in_isolated']),
               target=c['target'], deviations=r['deviation_lines'], baseline_unchanged=True,
               previous_traces_restored=True, v114_unchanged=True, coverage_merge='NOT_RUN',
               official_coverage='506/2275', architectural_equivalence='NOT_CHECKED',
               next_step='Feedback: 44 candidate new bins; COV-013 remains missing. Review and authorize a separate merge workflow before changing official coverage. No diagnostic merge.')
(out / 'verification_summary.json').write_text(json.dumps(summary, indent=2) + '\n')
for source, name in ((out / 'result.json', 'dut_v115_result.json'), (out / 'verification_summary.json', 'dut_v115_verification.json')):
    shutil.copy2(source, Path(__file__).resolve().parent / name)
print(json.dumps(summary, indent=2))
