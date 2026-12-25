#!/usr/bin/env python3
"""Directed checks for platform CSR values and non-deterministic counters."""
import csv
from pathlib import Path
import shutil
import sys

import directed_closure_20261105 as prior

fp = prior.fp
checkpoint = prior.checkpoint
F = prior.F
BASE = F / 'reports/directed_closure_20261105'


def counter_body(privilege):
    return [
        'li t0,5', 'csrw mcounteren,t0', 'csrw scounteren,t0',
        'csrci mcountinhibit,5', 'li t0,-1', 'csrw pmpaddr0,t0',
        'li t0,31', 'csrw pmpcfg0,t0', 'csrw satp,zero', 'csrw medeleg,zero',
        'la t0,trap_check', 'csrw mtvec,t0', 'la t0,lower', 'csrw mepc,t0',
        'li t0,0x1800', 'csrc mstatus,t0', f'li t0,{privilege << 11}',
        'csrs mstatus,t0', 'mret', 'lower:',
        'csrr t1,cycle', 'csrr t2,instret', 'nop', 'nop',
        'csrr t3,cycle', 'csrr t4,instret',
        'sltu s0,t1,t3', 'sltu s1,t2,t4', 'and s0,s0,s1',
        'expected_trap: .word 0', 'j fail', 'trap_check:',
        'csrr t0,mcause', 'li t1,2', 'bne t0,t1,fail',
        'csrr t0,mepc', 'la t1,expected_trap', 'bne t0,t1,fail',
        'li t0,1', 'bne s0,t0,fail', 'csrr t0,mstatus',
        'srli t0,t0,11', 'andi t0,t0,3', f'li t1,{privilege}', 'bne t0,t1,fail',
    ]


def programs():
    for csr, expected in [('mvendorid', 0x602), ('marchid', 3)]:
        yield ('id_' + csr, [f'csrr t1,{csr}', f'li t2,{expected}', 'bne t1,t2,fail'],
               ['cg_csr.cp_id_csr.' + csr], 'CVA6_SELF_CHECK')
    for csr, name in [(0x7c0, 'icache'), (0x7c1, 'dcache')]:
        body = [f'csrr t1,{csr:#x}', 'li t0,1', 'bgtu t1,t0,fail',
                'li t0,-1', f'csrw {csr:#x},t0', f'csrr t2,{csr:#x}',
                'li t0,1', 'bne t0,t2,fail', f'csrw {csr:#x},zero',
                f'csrr t2,{csr:#x}', 'bnez t2,fail', f'csrw {csr:#x},t1']
        yield (name + '_csr_warl', body, [
            f'cg_csr.cp_cache_csr.{name}_{csr:#X}'.replace('0X', '0x'),
            'cg_csr.cp_cache_access_kind.read', 'cg_csr.cp_cache_access_kind.write',
            'cg_csr.cp_cache_value.value_0', 'cg_csr.cp_cache_value.value_1',
            f'cg_csr.cross_cache_csr_access_kind.{name}_{csr:#x}_x_read',
            f'cg_csr.cross_cache_csr_access_kind.{name}_{csr:#x}_x_write',
            f'cg_csr.cross_cache_csr_value.{name}_{csr:#x}_x_value_0',
            f'cg_csr.cross_cache_csr_value.{name}_{csr:#x}_x_value_1',
        ], 'CVA6_SELF_CHECK')
    yield ('counter_s_gate', counter_body(1), [
        'cg_perf.cp_counter_scenario.S_cycle_mcounteren1_allow',
        'cg_perf.cp_counter_scenario.S_instret_mcounteren1_allow',
    ], 'DUAL_SELF_CHECK')
    yield ('counter_u_gates', counter_body(0), [
        'cg_perf.cp_counter_scenario.U_cycle_both_gates1_allow',
        'cg_perf.cp_counter_scenario.U_instret_both_gates1_allow',
    ], 'DUAL_SELF_CHECK')
    yield ('pmp_locked_tor', [
        'li t1,0x24000000', 'csrw pmpaddr0,t1', 'li t2,0x24000100', 'csrw pmpaddr1,t2',
        'li t2,0x8900', 'csrw pmpcfg0,t2', 'csrr t3,pmpcfg0', 'bne t3,t2,fail',
        'addi t2,t1,4', 'csrw pmpaddr0,t2', 'csrr t3,pmpaddr0', 'bne t3,t1,fail',
    ], ['cg_pmp.cp_pmp_priority_lock_scenario.locked_TOR_protects_lower_bound'], 'STRICT_SPIKE')
    yield ('pmp_locked_tor_upper_control', [
        'li t1,0x24000000', 'csrw pmpaddr0,t1', 'li t2,0x24000100', 'csrw pmpaddr1,t2',
        'li t3,0x8900', 'csrw pmpcfg0,t3', 'csrr t4,pmpcfg0', 'bne t4,t3,fail',
        'addi t3,t2,4', 'csrw pmpaddr1,t3', 'csrr t4,pmpaddr1', 'bne t4,t2,fail',
    ], [], 'STRICT_SPIKE')
    yield ('pmp_locked_tor_preceding_tor', [
        'li t1,0x24000000', 'csrw pmpaddr0,t1', 'li t2,0x24000100', 'csrw pmpaddr1,t2',
        'li t2,0x8908', 'csrw pmpcfg0,t2', 'csrr t3,pmpcfg0', 'bne t3,t2,fail',
        'addi t2,t1,4', 'csrw pmpaddr0,t2', 'csrr t3,pmpaddr0', 'bne t3,t1,fail',
    ], ['cg_pmp.cp_pmp_priority_lock_scenario.locked_TOR_protects_lower_bound'], 'STRICT_SPIKE')
    ram = 'cg_memory_map.cross_boundary_access.RAM_start_x_'
    yield ('ram_start_read_write', [
        'la t0,_start', 'ld t1,0(t0)', 'li t2,0x12345678', 'sd t2,0(t0)',
        'ld t3,0(t0)', 'sd t1,0(t0)', 'bne t2,t3,fail',
    ], [ram + 'R', ram + 'W'], 'STRICT_SPIKE')
    yield ('ram_start_amo', [
        'la t0,_start', 'ld t1,0(t0)', 'li t2,0x12345678', 'amoswap.d.aqrl t3,t2,(t0)',
        'ld t4,0(t0)', 'sd t1,0(t0)', 'bne t3,t1,fail', 'bne t4,t2,fail',
    ], [ram + 'AMO'], 'STRICT_SPIKE')
    yield ('ram_start_lrsc', [
        'la t0,_start', 'ld t1,0(t0)', 'li t2,0x12345678', 'lr.d.aq t3,(t0)',
        'sc.d.rl t4,t2,(t0)', 'ld t5,0(t0)', 'sd t1,0(t0)', 'bnez t4,fail',
        'bne t3,t1,fail', 'bne t5,t2,fail',
    ], [ram + 'LRSC'], 'STRICT_SPIKE')
    yield ('negative_control_marchid', [
        'csrr t1,marchid', 'li t2,4', 'bne t1,t2,fail',
    ], ['cg_csr.cp_id_csr.marchid'], 'NEGATIVE_CONTROL')


def write_native(path, bins):
    with path.open('wb') as f:
        f.write(b'# SystemC::Coverage-3\n')
        for key, count in bins.items():
            f.write(b"C '" + key + b"' " + str(count).encode() + b'\n')


def main():
    out = Path(sys.argv[1]).resolve()
    out.mkdir()
    fp.m.O = out
    shutil.copy2(BASE / 'test.ld', out / 'test.ld')
    pinned = checkpoint.read_json(prior.FP / 'protected_sha256.json')
    pinned.update({str(BASE / name): fp.m.sha(BASE / name)
                   for name in ['observed.dat', 'validated.dat', 'summary.json', 'remaining_bins.tsv']})
    fp.m.save(out / 'protected_sha256.json', pinned)
    assert all(fp.m.sha(p) == h for p, h in pinned.items())
    obs = checkpoint.native((BASE / 'observed.dat').read_bytes())
    val = checkpoint.native((BASE / 'validated.dat').read_bytes())
    ids = {k: prior.bin_id(k) for k in obs}
    with (prior.OLD / 'exact_bin_policy.tsv').open() as f:
        ignored = {r['id'] for r in csv.DictReader(f, delimiter='\t') if r['disposition'] == 'NATIVE_IGNORE'}
    assert len(ignored) == 6 and obs.keys() == val.keys()
    inventory = []
    for name, body, targets, gate in programs():
        targets = [t.replace('_0x7c', '_0x7C') for t in targets]
        assert set(targets) <= set(ids.values()), targets
        test = prior.make_test(out, name, body, targets)
        test['gate'] = gate
        if gate == 'DUAL_SELF_CHECK' and not test['compile_returncode']:
            test['spike_command'][-2] = '--isa=rv64gc_zicntr'
        inventory.append(test)
    fp.m.save(out / 'inventory.json', inventory)
    results = []
    for i, test in enumerate(inventory):
        if test['compile_returncode']:
            results.append(test)
            continue
        row = fp.run((i, test))
        rtl_tohost, spike_tohost = row['strict_first_tohost']
        self_ok = bool(rtl_tohost == 1 and row['dut_completion'] and not row['deviations'])
        negative = test['gate'] == 'NEGATIVE_CONTROL'
        if negative:
            assert rtl_tohost == 3 and not self_ok, row
        row['contract_pass'] = {
            'NEGATIVE_CONTROL': False,
            'CVA6_SELF_CHECK': self_ok,
            'DUAL_SELF_CHECK': self_ok and spike_tohost == 1 and row['spike']['returncode'] == 0,
            'STRICT_SPIKE': row['strict_pass'],
        }[test['gate']]
        row['new_observed'] = []
        row['new_validated'] = []
        if row['coverage_eligible'] and not negative:
            hits = checkpoint.native(Path(row['coverage_output']).read_bytes())
            assert hits.keys() == obs.keys()
            for key, count in hits.items():
                bid = ids[key]
                if count and not obs[key]:
                    row['new_observed'].append(bid)
                obs[key] += count
                if count and bid in test['target'] and row['contract_pass']:
                    if not val[key]:
                        row['new_validated'].append(bid)
                    val[key] += count
        print('CONTRACT', test['name'], row['contract_pass'], row['strict_first_tohost'],
              row['new_observed'], row['new_validated'], flush=True)
        results.append(row)
        fp.m.save(out / 'results.json', results)
    fp.m.save(out / 'results.json', results)

    def score(bins):
        return {'raw': sum(bool(v) for v in bins.values()), 'raw_total': len(bins),
                'applicable': sum(bool(v) for k, v in bins.items() if ids[k] not in ignored),
                'applicable_total': len(bins) - len(ignored)}

    write_native(out / 'observed.dat', obs)
    write_native(out / 'validated.dat', val)
    with (out / 'remaining_bins.tsv').open('w') as f:
        writer = csv.writer(f, delimiter='\t')
        writer.writerow(['group', 'bin', 'observed_hit', 'validated_hit'])
        for k, bid in sorted(ids.items(), key=lambda pair: pair[1]):
            if not val[k] and bid not in ignored:
                writer.writerow([bid.split('.')[0], bid, int(bool(obs[k])), 0])
    assert all(fp.m.sha(p) == h for p, h in pinned.items())
    summary = {
        'tests': len(results) - 1,
        'negative_control_rejected': results[-1].get('strict_first_tohost', [None])[0] == 3,
        'contract_pass': sum(bool(x.get('contract_pass')) for x in results),
        'dut_completion': sum(bool(x.get('dut_completion')) for x in results[:-1]),
        'build_errors': sum(bool(x['compile_returncode']) for x in results),
        'observed': score(obs), 'validated': score(val),
        'new_observed': sorted(b for x in results for b in x.get('new_observed', [])),
        'new_validated': sorted(b for x in results for b in x.get('new_validated', [])),
    }
    fp.m.save(out / 'summary.json', summary)
    print(summary)


if __name__ == '__main__':
    main()
