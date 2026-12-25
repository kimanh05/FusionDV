#!/usr/bin/env python3
"""Open-source CVA6 directed HPM, RAM and compressed trap tests."""
import collections
import csv
from pathlib import Path
import shutil
import sys

import directed_standard_irq_20261105 as irq

F, fp, cp, sc = irq.F, irq.fp, irq.cp, irq.sc
BASE = F / 'reports/directed_standard_irq_final_20261105'


def programs():
    for idx in (6, 7, 8):
        prefix = f'cg_perf.cp_hpm_scenario.hpm[{idx - 3}]_x_'
        ctr, event, alias = (hex(base + idx) for base in (0xb00, 0x320, 0xc00))
        yield f'hpm{idx}_machine_storage', [
            'li t0,5', f'csrw {event},t0', f'csrr t1,{event}', 'bne t0,t1,fail',
            f'csrw {event},zero', f'csrr t1,{event}', 'bnez t1,fail',
            'li t0,0x12345', f'csrw {ctr},t0', f'csrr t1,{ctr}', 'bne t0,t1,fail',
        ], [prefix + s for s in ('machine_read','machine_write','event_select_if_defined')], 'CVA6_CONTRACT'
        for mode, allowed in [('s',True),('u',True),('s',False),('u',False)]:
            priv = int(mode == 's')
            bit = 1 << idx
            body = [
                f'csrw {event},zero', 'li s0,0x12345', f'csrw {ctr},s0',
                'li t0,-1', 'csrw pmpaddr0,t0', 'li t0,31', 'csrw pmpcfg0,t0',
                'csrw satp,zero', 'csrw medeleg,zero',
                f'li t0,{bit if allowed or not priv else 0}', 'csrw mcounteren,t0',
                f'li t0,{bit if allowed else 0}', 'csrw scounteren,t0',
                'la t0,trap_check', 'csrw mtvec,t0', 'la t0,lower', 'csrw mepc,t0',
                'li t0,0x1800', 'csrc mstatus,t0', f'li t0,{priv << 11}',
                'csrs mstatus,t0', 'mret', 'lower:', f'read_counter: csrr t1,{alias}',
            ]
            if allowed:
                body += ['bne t1,s0,fail', 'exit_trap: .word 0']
            body += ['j fail','trap_check:','csrr t0,mcause','li t1,2','bne t0,t1,fail',
                     'csrr t0,mepc',f'la t1,{"exit_trap" if allowed else "read_counter"}',
                     'bne t0,t1,fail','csrr t0,mstatus','srli t0,t0,11','andi t0,t0,3',
                     f'li t1,{priv}','bne t0,t1,fail']
            scenario = 'lower_priv_allow_when_gates1' if allowed else 'lower_priv_trap_when_required_gate0'
            yield f'hpm{idx}_{mode}_{"allow" if allowed else "deny"}', body, [prefix+scenario], 'CVA6_CONTRACT'
    for boundary, addr in [('middle',0x88000000),('end_minus_1',0x8ffffff8)]:
        prefix = 'cg_memory_map.cross_boundary_access.RAM_' + boundary + '_x_'
        yield 'ram_' + boundary, [
            f'li t0,{addr:#x}', 'li t1,0x12345', 'sd t1,0(t0)', 'ld t2,0(t0)', 'bne t1,t2,fail',
            'li t3,0x76543', 'amoswap.d.aqrl t2,t3,(t0)', 'bne t1,t2,fail',
            'lr.d.aq t2,(t0)', 'sc.d.rl t4,t1,(t0)', 'bnez t4,fail', 'bne t2,t3,fail',
            'ld t2,0(t0)', 'bne t2,t1,fail',
        ], ([prefix+kind for kind in ('R','W','AMO','LRSC')]
            + ['cg_memory_map.cp_boundary_address.RAM_'+boundary]), 'DUAL_CONTRACT'
        yield 'ram_execute_' + boundary, [
            f'li t0,{addr:#x}', 'li t1,0x0000806702500513', 'sd t1,0(t0)',
            'fence.i', 'jalr ra,0(t0)', 'li t1,37', 'bne a0,t1,fail',
        ], [prefix+'X'], 'DUAL_CONTRACT'
    yield 'compressed_breakpoint', [
        'la t0,handler', 'csrw mtvec,t0', '.option rvc', 'break_pc: c.ebreak',
        '.option norvc', 'j fail', '.balign 4', 'handler:',
        'csrr t0,mcause', 'li t1,3', 'bne t0,t1,fail',
        'csrr t0,mepc', 'la t1,break_pc', 'bne t0,t1,fail',
    ], ['cg_compressed.cp_c_ctrl_opcode.c_ebreak',
        'cg_exception.cp_instruction_exception_cause.cause3_breakpoint'], 'DUAL_CONTRACT'


def exclusions(ids, obs):
    with (BASE/'scope_exclusions.tsv').open() as f:
        dropped = {r['bin']:(r['reason'],r['source']) for r in csv.DictReader(f,delimiter='\t')}
    for key, bid in ids.items():
        reason = None
        if bid.startswith(('cg_memory_map.cp_boundary_address.CC_', 'cg_memory_map.cross_boundary_access.CC_')):
            reason = 'NO_CACHE_CONTROLLED_WINDOW'
        if any(bid.startswith('cg_memory_map.'+p+window) for p in ('cp_region_window.','cross_window_boundary_access.')
               for window in ('clock_0x00100000','reset_0x00110000','peripheral_0x00001000')):
            reason = 'NO_SOC_WINDOW_IN_HARNESS'
        if reason:
            dropped[bid] = (reason,'src/cov/cva6_cov_pkg.sv:171-180; corev_apu/tb/ariane_testharness.sv:529-538')
    by_id = {bid:k for k,bid in ids.items()}
    clauses = {'reg_only','nz_imm','compact_only','sp_only','nop_x0','lui_no_sp'}
    with (sc.prior.OLD/'coverign_exact_candidates.tsv').open() as f:
        for r in csv.DictReader(f,delimiter='\t'):
            compressed = r['group']=='cg_compressed' and r['ignore_clause'] in clauses
            hpm = r['group']=='cg_perf' and r['ignore_clause'] in {'impl_no_warl','warl_no_impl'}
            if (compressed or hpm) and not obs[by_id[r['id']]]:
                path = Path(r['source'].rsplit(':',1)[0])
                assert fp.m.sha(path)==r['source_sha256']
                reason = 'IMPOSSIBLE_COMPRESSED_OPERAND_FORM' if compressed else 'HPM_SCENARIO_NOT_IMPLEMENTED'
                source = r['source']
                if hpm:
                    source += '; core/perf_counters.sv:151-190,198-232'
                dropped[r['id']] = (reason,source)
    return dropped


def main():
    out=Path(sys.argv[1]).resolve()
    out.mkdir()
    fp.m.O=out
    shutil.copy2(BASE/'test.ld',out/'test.ld')
    pins=cp.read_json(BASE/'protected_sha256.json')
    pins.update({str(BASE/n):fp.m.sha(BASE/n) for n in ('observed.dat','validated.dat','scope_exclusions.tsv')})
    assert all(fp.m.sha(p)==h for p,h in pins.items())
    obs=cp.native((BASE/'observed.dat').read_bytes())
    val=cp.native((BASE/'validated.dat').read_bytes())
    assert obs.keys()==val.keys()
    ids={k:sc.prior.bin_id(k) for k in obs}
    with (sc.prior.OLD/'exact_bin_policy.tsv').open() as f:
        ignored={r['id'] for r in csv.DictReader(f,delimiter='\t') if r['disposition']=='NATIVE_IGNORE'}
    dropped=exclusions(ids,obs)
    assert len(ignored)==6 and not (ignored & dropped.keys())
    with (out/'scope_exclusions.tsv').open('w') as f:
        w=csv.writer(f,delimiter='\t')
        w.writerow(['bin','reason','source'])
        w.writerows((bid,*fields) for bid,fields in sorted(dropped.items()))
    scope=ignored | dropped.keys()
    def score():
        return {label:{kind:{'hit':sum(bool(n) for k,n in bins.items() if ids[k] not in exc),
                             'total':sum(ids[k] not in exc for k in bins)}
                       for kind,exc in [('raw',set()),('native_applicable',ignored),('standard_scope',scope)]}
                for label,bins in [('observed',obs),('validated',val)]}
    before=score()
    inventory=[]
    for name,body,targets,gate in programs():
        assert set(targets) <= set(ids.values()) - scope, targets
        test=sc.prior.make_test(out,name,body,targets)
        if gate=='CVA6_CONTRACT' and not test['compile_returncode']:
            test['spike_command'][-2]='--isa=rv64gc_zicntr_zihpm'
        test['gate']=gate
        inventory.append(test)
    fp.m.save(out/'inventory.json',inventory)
    results=[]
    for i,test in enumerate(inventory):
        if test['compile_returncode']:
            results.append(test)
            continue
        row=fp.run((i,test))
        rtl,spike=row['strict_first_tohost']
        row['contract_pass']=bool(rtl==1 and row.get('dut_completion') and not row['deviations']
                                  and (test['gate']=='CVA6_CONTRACT'
                                       or (spike==1 and row['spike']['returncode']==0)))
        row['new_observed'],row['new_validated']=[],[]
        if row['coverage_eligible']:
            hits=cp.native(Path(row['coverage_output']).read_bytes())
            assert hits.keys()==obs.keys()
            for k,n in hits.items():
                bid=ids[k]
                if n and not obs[k]:
                    row['new_observed'].append(bid)
                obs[k]+=n
                if n and row['contract_pass'] and bid in test['target']:
                    if not val[k]:
                        row['new_validated'].append(bid)
                    val[k]+=n
        results.append(row)
        fp.m.save(out/'results.json',results)
        print('CONTRACT',test['name'],row['strict_first_tohost'],row['contract_pass'],
              row['new_observed'],row['new_validated'],flush=True)
    sc.write_native(out/'observed.dat',obs)
    sc.write_native(out/'validated.dat',val)
    with (out/'remaining_standard.tsv').open('w') as f:
        w=csv.writer(f,delimiter='\t')
        w.writerow(['group','bin','observed_hit','validated_hit'])
        for k,bid in sorted(ids.items(),key=lambda kv:kv[1]):
            if bid not in scope and not val[k]:
                w.writerow([bid.split('.')[0],bid,int(bool(obs[k])),0])
    assert all(fp.m.sha(p)==h for p,h in pins.items())
    fp.m.save(out/'protected_sha256.json',pins)
    summary=dict(before=before,after=score(),tests=len(results),
                 build_errors=sum(bool(r['compile_returncode']) for r in results),
                 dut_completed=sum(bool(r.get('dut_completion')) for r in results),
                 contract_pass=sum(bool(r.get('contract_pass')) for r in results),
                 excluded_by_reason=collections.Counter(reason for reason,_ in dropped.values()),
                 new_observed=sorted(b for r in results for b in r.get('new_observed',[])),
                 new_validated=sorted(b for r in results for b in r.get('new_validated',[])))
    fp.m.save(out/'summary.json',summary)
    print(summary)


if __name__=='__main__':
    main()
