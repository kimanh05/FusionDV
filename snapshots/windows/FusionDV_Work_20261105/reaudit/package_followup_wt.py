"""Verify persisted deltas against their native keys and package the new WT evidence."""
import collections
from copy import deepcopy
import hashlib
import json
from pathlib import Path
import shutil
import sys
import tarfile

from audit import C, OUT, rows, sha, write
from wt_followup import HARNESS, R, SEED, SIM, independent_readback


def load(path):
    return json.loads(path.read_text())


def main():
    destination, *runs = map(lambda arg: Path(arg).resolve(), sys.argv[1:])
    destination.mkdir(exist_ok=True)
    policy = OUT / 'frozen_policy.tsv'
    scope = {r['bin'] for r in rows(policy) if r['decision'] == 'include'}
    seed = (SEED/'observed.dat', SEED/'adjudicated/validated.dat')
    previous = seed
    pins = load(OUT/'protected_sha256.json')
    assert all(sha(p) == h for p,h in pins.items())
    audit = rows(destination/'audit_280.tsv')
    assert len(audit) == len({r['bin'] for r in audit}) == 280
    assert all(r['bin'] in scope for r in audit)
    credits, tests, counterexamples, raw_cache = [], [], [], {}
    for run in runs:
        summary = load(run/'summary.json')
        assert sha(run/'frozen_policy.tsv') == sha(policy)
        assert summary['seed_sha256'] == {str(p):sha(p) for p in previous}
        assert summary['sim_sha256'] == sha(HARNESS)
        next_files = (run/'observed.dat', run/'validated.dat')
        datasets = [[R.cp.native(p.read_bytes()) for p in pair] for pair in (previous,next_files)]
        assert all(d.keys() == datasets[0][0].keys() for pair in datasets for d in pair)
        keys = {R.sc.prior.bin_id(k): k for k in datasets[0][0]}
        assert len(keys) == 2219 and len(scope) == 2020
        by_test = {r['name']:r for r in load(run/'results.json')}
        for name,r in by_test.items():
            assert sha(r['elf']) == r['elf_sha256']
            assert r['dut']['command'][0] == str(HARNESS) and r['dut']['command'][4] == r['elf']
            assert r['spike_command'][-1] == r['elf']
            attempt = Path(r['directory'])
            tests.append(dict(stage=run.name,test=name,elf_sha256=r['elf_sha256'],
                rtl_tohost=r['strict_first_tohost'][0],spike_tohost=r['strict_first_tohost'][1],
                rtl_exit=r['dut']['returncode'],spike_exit=r['spike']['returncode'],
                strict=r['strict_pass'],oracle=r.get('oracle',{}).get('mode',''),
                oracle_pass=r.get('oracle',{}).get('passed',''),deviations=','.join(r['deviations']),
                target_hits=len(r.get('target_hits',{})),run_path=r['directory'],
                rtl_trace_sha256=sha(attempt/'trace_rvfi_hart_00.dasm'),
                spike_trace_sha256=sha(attempt/'spike.log')))
            oracle = r.get('oracle', {})
            mode = oracle.get('mode', '')
            if oracle.get('passed') and mode.startswith('independent_'):
                checks = oracle['readbacks']
                actual = checks['trace_rvfi_hart_00.dasm']['positive']
                expected = oracle['expected']
                privileges = checks.get('rtl_source_and_handler_privileges', {}).get('positive')
                assert independent_readback(mode, actual, expected, privileges)
                trials = []
                for i in range(len(actual)):
                    corrupted = deepcopy(actual)
                    corrupted[i][0] ^= 1
                    trials.append((f'corrupt_readback_{i}',corrupted,privileges))
                if privileges:
                    for i in range(len(privileges)):
                        wrong = deepcopy(privileges)
                        wrong[i][0] = 1
                        trials.append((f'corrupt_privilege_{i}',actual,wrong))
                if mode == 'independent_rvfi_warl_readback':
                    trials.extend((label,[[x[0] ^ mask] for x in actual],privileges)
                                  for label,mask in [('clear_C_both',4),('corrupt_MXL_both',1<<62)])
                for trial,corrupted,priv in trials:
                    assert not independent_readback(mode, corrupted, expected, priv)
                    counterexamples.append(dict(stage=run.name,test=name,oracle=mode,mutation=trial,
                        expected=json.dumps(expected),tampered_readbacks=json.dumps(corrupted),
                        tampered_privileges=json.dumps(priv),checker_verdict='REJECT'))
        stage_credits = rows(run/'new_hits.tsv') if (run/'new_hits.tsv').exists() else []
        for index,field in enumerate(('observed_delta','validated_delta')):
            old,new = (ds[index] for ds in datasets)
            assert all(old[k] <= new[k] for k in old)
            delta = [b for b in scope if not old[keys[b]] and new[keys[b]]]
            assert sorted(delta) == sorted(r['bin'] for r in stage_credits if r[field]=='1')
        for row in stage_credits:
            name, b = row['test'], row['bin']
            test, negative = by_test[name], by_test[name+'_negative']
            raw_path = row['coverage_path']
            if raw_path not in raw_cache:
                raw_cache[raw_path] = R.cp.native(Path(raw_path).read_bytes()), sha(raw_path)
            raw,raw_sha = raw_cache[raw_path]
            key = keys[b]
            assert raw.keys() == datasets[0][0].keys() and raw[key] == int(row['count'])
            assert raw_sha == row['coverage_sha256'] and raw_path == test['coverage_output']
            assert row['elf_sha256'] == test['elf_sha256'] and row['negative_dir'] == negative['directory']
            if row['validated_delta'] == '1':
                assert test['oracle']['passed'] and test['target_contracts'][b] == row['contract']
                assert test['strict_first_tohost'][0] == 1 and negative['strict_first_tohost'][0] == 3
                assert test['target_hits'][b] == int(row['count'])
                if row['oracle'] == 'strict_spike':
                    assert test['strict_pass'] and test['strict_first_tohost'] == [1,1]
                    assert negative['strict_first_tohost'] == [3,3]
            credits.append(dict(stage=run.name,native_key_sha256=hashlib.sha256(key).hexdigest(),
                rtl_trace_sha256=sha(Path(test['directory'])/'trace_rvfi_hart_00.dasm'),
                spike_trace_sha256=sha(Path(test['directory'])/'spike.log'),negative_elf_sha256=negative['elf_sha256'],**row))
        previous = next_files
    for field in ('observed_delta','validated_delta'):
        names = [r['bin'] for r in credits if r[field]=='1']
        assert len(names) == len(set(names))
    assert all(sha(p) == h for p,h in pins.items())
    write(destination/'new_hits_verified.tsv', credits)
    write(destination/'tests_verified.tsv', tests)
    write(destination/'oracle_mutations.tsv', counterexamples)
    evidence_by_bin = {r['bin']: r for r in credits if r['validated_delta']=='1'}
    for row in audit:
        bin_id = row['bin']
        hit = evidence_by_bin.get(bin_id)
        row['runtime_result'] = ''
        row['runtime_evidence'] = ''
        if hit:
            row['runtime_result'] = 'exact_native_hit_validated'
            row['runtime_evidence'] = hit['coverage_path']
        elif bin_id.endswith('.MPP_x_value_2') or bin_id.endswith('.c_addi16sp_x_zero'):
            probe = 'mpp_reserved_probe' if bin_id.endswith('.MPP_x_value_2') else 'compressed_addi16sp_zero'
            row['runtime_result'] = ('reserved_csr_value_readback_reproduced_no_mret' if probe=='mpp_reserved_probe'
                                     else 'reserved_encoding_traps_no_native_hit')
            row['runtime_evidence'] = next(r['run_path'] for r in tests if r['test']==probe)
    write(destination/'audit_280_final.tsv',audit)
    shutil.copy2(runs[-1]/'remaining.tsv',destination/'remaining.tsv')
    shutil.copy2(policy,destination/'frozen_policy.tsv')
    result = dict(before=load(runs[0]/'summary.json')['before'],after=load(runs[-1]/'summary.json')['after'],
        native=2219, denominator=2020, positive_cases=sum(not r['test'].endswith('_negative') for r in tests),
        categories=dict(collections.Counter(r['category'] for r in audit)),
        credits=dict(collections.Counter(r['oracle'] for r in credits if r['validated_delta']=='1')),
        protected={p:h for p,h in pins.items() if 'C70_traditional' in p or 'e0_observed_plus_validated' in p},
        pinned_paths_verified=len(pins), stages=[str(run) for run in runs])
    R.fp.m.save(destination/'verified_summary.json',result)
    with tarfile.open(destination/'wt_evidence.tar.gz','w:gz') as tar:
        for run in runs:
            tar.add(run,arcname=run.name)
        for file in seed:
            tar.add(file,arcname='seed/'+file.name)
        for work_dir in ('work-ver-cov','work-ver-cov-scoped-hpdcfg'):
            tar.add(C/work_dir/(SIM.name+'__ver.d'),arcname=work_dir+'/'+SIM.name+'__ver.d')
    print(result)


if __name__ == '__main__':
    main()
