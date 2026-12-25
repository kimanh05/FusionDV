#!/usr/bin/env python3
"""Standard interrupt CSR checks with explicit native coverage accounting."""
import collections
import csv
from pathlib import Path
import shutil
import sys

import directed_selfcheck_20261105 as sc

F, fp, cp = sc.F, sc.fp, sc.checkpoint
BASE = F / 'reports/directed_selfcheck_final_20261105'
C = cp.C


def irq_test(name, code, supervisor, vectored, check_tval=False):
    status, cause, tval = ('sstatus', 'scause', 'stval') if supervisor else ('mstatus', 'mcause', 'mtval')
    vector = 'stvec' if supervisor else 'mtvec'
    epc = 'sepc' if supervisor else 'mepc'
    mask = 1 << code
    code_name = f'{name.upper()}_{code}'
    body = ['csrw mie,zero', 'csrw mideleg,zero', 'csrci mstatus,8',
            f'la t0,{"vector_table" if vectored else "handler"}']
    if vectored:
        body += ['ori t0,t0,1']
    body += [f'csrw {vector},t0', f'csrr t1,{vector}', 'bne t0,t1,fail']
    if supervisor:
        body += ['li t0,-1', 'csrw pmpaddr0,t0', 'li t0,31', 'csrw pmpcfg0,t0',
                 'csrw satp,zero', f'li t0,{mask}', 'csrw mideleg,t0', 'csrs mip,t0',
                 'csrw sie,t0', 'csrr t1,sip', 'and t1,t1,t0', 'bne t1,t0,fail',
                 'csrsi sstatus,2', 'la t0,wait_start', 'csrw mepc,t0',
                 'li t0,0x1800', 'csrc mstatus,t0', 'li t0,0x800', 'csrs mstatus,t0',
                 'mret', 'j fail']
    else:
        addr = '0x02000000' if code == 3 else '0x02004000'
        body += [f'li t0,{addr}']
        body += ['li t1,1', 'sw t1,0(t0)'] if code == 3 else ['sd zero,0(t0)']
        body += ['fence iorw,iorw', f'li t0,{mask}', 'csrw mie,t0']
    body += ['wait_start:']
    if not supervisor:
        body += ['csrsi mstatus,8']
    body += ['li t2,256', 'poll: addi t2,t2,-1', 'bnez t2,poll', 'wait_end: j fail']
    if vectored:
        body += ['.balign 256', 'vector_table:']
        body += ['j handler' if slot == code else 'j fail' for slot in range(12)]
    elif supervisor:
        body += ['.balign 256']
    body += ['handler:', f'csrr t0,{cause}', f'li t1,{(1 << 63) | code:#x}', 'bne t0,t1,fail',
             f'csrr s2,{tval}']
    if check_tval:
        body += ['bnez s2,fail']
    body += [f'csrr t0,{epc}',
             'la t1,wait_start', 'bltu t0,t1,fail', 'la t1,wait_end', 'bltu t1,t0,fail',
             f'csrr t0,{status}', f'andi t0,t0,0x122' if supervisor else 'andi t0,t0,0x88',
             f'li t1,{0x120 if supervisor else 0x80}', 'bne t0,t1,fail']
    if supervisor:
        body += ['csrw sie,zero']
        if code == 1:
            body += ['csrci sip,2']
    elif code == 3:
        body += ['li t0,0x02000000', 'sw zero,0(t0)', 'fence iorw,iorw']
    else:
        body += ['li t0,0x02004000', 'li t1,-1', 'sd t1,0(t0)', 'fence iorw,iorw']
    targets = [
        'cg_trap_vector.cp_cause.' + code_name,
        'cg_trap_vector.cp_trap_kind.interrupt',
        f'cg_trap_vector.cross_vector_mode_csr_kind.{"Vectored" if vectored else "Direct"}_x_{vector}_x_interrupt',
        f'cg_interrupt.cp_selected_irq.{name.upper()}',
        f'cg_interrupt.cp_irq_gating_delegation_scenario.eligible_{"delegated_take_S" if supervisor else "nondelegated_take_M"}',
        f'cg_interrupt.cross_irq_source_scenario.{name.upper()}_x_eligible_{"delegated_take_S" if supervisor else "nondelegated_take_M"}',
    ]
    if vectored:
        targets += ['cg_trap_vector.cp_target_check.PC_equals_BASE_plus_4xcause',
                    'cg_trap_vector.cross_mode_target_check.Vectored_x_PC_equals_BASE_plus_4xcause',
                    f'cg_trap_vector.cross_vectored_csr_cause.{vector}_x_{code_name}']
    if name == 'msip':
        targets += ['cg_interrupt.cp_msip_eligibility_scenario.pending1_MSIE1_globalMIE1_take_code3']
    if name == 'mtip':
        targets += ['cg_interrupt.cp_mtip_eligibility_scenario.pending1_MTIE1_globalMIE1_take_code7']
    if name == 'seip':
        targets += ['cg_interrupt.cp_external_irq_scenario.delegated_SEIP_take_S_code9']
    if check_tval:
        targets = ['cg_exception.cp_tval_contract_scenario.interrupt_0']
    return body, targets


def exclusions(bid):
    if bid.startswith('cg_fence_t.'):
        return 'OUT_OF_SCOPE_CUSTOM_EXTENSION', 'src/cov/fence_t_cov.sv:19-25'
    if bid.startswith(('cg_csr.cp_cache_', 'cg_csr.cross_cache_')):
        return 'OUT_OF_SCOPE_CUSTOM_CSR', 'src/cov/csr_cov.sv:93-103,134-143'
    if bid.startswith(('cg_memory_map.cp_boundary_address.UART_', 'cg_memory_map.cross_boundary_access.UART_')):
        return 'MODEL_UART_ADDRESS_NOT_ON_HARNESS', 'src/cov/cva6_cov_pkg.sv:171; corev_apu/tb/ariane_soc_pkg.sv:56'
    return None


def main():
    out = Path(sys.argv[1]).resolve()
    out.mkdir()
    fp.m.O = out
    shutil.copy2(BASE / 'test.ld', out / 'test.ld')
    pins = cp.read_json(BASE/'protected_sha256.json')
    pins.update({str(BASE/name): fp.m.sha(BASE/name) for name in ('observed.dat', 'validated.dat')})
    pins[str(cp.OUT)] = '424154eaf2ba02e9466ee815d4e4a8f76ef90d72d49d4f21ff059d27f821bafc'
    assert all(fp.m.sha(p)==h for p,h in pins.items())
    obs = cp.native((BASE/'observed.dat').read_bytes())
    val = cp.native((BASE/'validated.dat').read_bytes())
    ids = {k: sc.prior.bin_id(k) for k in obs}
    with (sc.prior.OLD/'exact_bin_policy.tsv').open() as f:
        ignored = {r['id'] for r in csv.DictReader(f, delimiter='\t') if r['disposition']=='NATIVE_IGNORE'}
    assert len(ignored)==6 and obs.keys()==val.keys()
    # The built model uses the VtCPU matrix map (no alternate Ariane map define).
    args = (C/'work-ver-cov-scoped-hpdcfg/Variane_testharness__verFiles.dat').read_text().splitlines()
    assert any(line.startswith('C ') for line in args)
    assert not any('CVA6_COV_ARIANE_SOC_MAP' in line for line in args if line.startswith('C '))
    pins[str(C/'work-ver-cov-scoped-hpdcfg/Variane_testharness__verFiles.dat')] = fp.m.sha(C/'work-ver-cov-scoped-hpdcfg/Variane_testharness__verFiles.dat')
    dropped = {bid: exclusions(bid) for bid in ids.values() if exclusions(bid)}
    with (out/'scope_exclusions.tsv').open('w') as f:
        writer=csv.writer(f,delimiter='\t')
        writer.writerow(['bin','reason','source'])
        for bid, (reason, source) in sorted(dropped.items()):
            writer.writerow([bid,reason,source])
    def score(bins, excluded):
        return {'hit': sum(bool(v) for k,v in bins.items() if ids[k] not in excluded),
                'total': sum(ids[k] not in excluded for k in bins)}
    def metrics():
        return {label: {mode: score(bins, excluded) for mode,excluded in (
            ('raw',set()), ('native_applicable',ignored), ('standard_scope',ignored | dropped.keys()))}
            for label,bins in [('observed',obs),('validated',val)]}
    before=metrics()
    inventory=[]
    for irq, code in [('msip',3),('mtip',7),('ssip',1),('stip',5),('seip',9)]:
        for vectored in (False,True):
            body, targets = irq_test(irq,code,irq.startswith('s'),vectored)
            targets = sorted(set(targets) & set(ids.values()))
            test = sc.prior.make_test(out,irq+('_vectored' if vectored else '_direct'),body,targets)
            test['gate'] = 'IRQ_ROUTING_ONLY'
            inventory.append(test)
    for irq,code in [('msip',3),('ssip',1)]:
        body,targets=irq_test(irq,code,irq.startswith('s'),False,check_tval=True)
        test=sc.prior.make_test(out,irq+'_tval_contract',body,targets)
        test['gate']='IRQ_TVAL'
        inventory.append(test)
    fp.m.save(out/'inventory.json',inventory)
    results=[]
    for i,test in enumerate(inventory):
        if test['compile_returncode']:
            results.append(test)
            continue
        row=fp.run((i,test))
        rtl,spike=row['strict_first_tohost']
        allowed = {'DEV_074_IRQ_TVAL'} if test['gate']=='IRQ_ROUTING_ONLY' else set()
        row['excluded_from_gate'] = sorted(allowed)
        row['cva6_selfcheck_pass'] = bool(rtl==1 and row.get('dut_completion')
                                           and set(row['deviations']) <= allowed)
        row['dual_selfcheck_pass'] = bool(row['cva6_selfcheck_pass'] and spike==1 and row['spike']['returncode']==0)
        row['new_observed'],row['new_validated']=[],[]
        if row['coverage_eligible']:
            hits=cp.native(Path(row['coverage_output']).read_bytes())
            assert hits.keys()==obs.keys()
            for key,n in hits.items():
                bid=ids[key]
                if n and not obs[key]:
                    row['new_observed'].append(bid)
                obs[key]+=n
                if n and row['dual_selfcheck_pass'] and bid in test['target']:
                    if not val[key]:
                        row['new_validated'].append(bid)
                    val[key]+=n
        results.append(row)
        fp.m.save(out/'results.json',results)
        print('IRQ',test['name'],row['strict_first_tohost'],row['dual_selfcheck_pass'],
              row['new_observed'],row['new_validated'],flush=True)
    sc.write_native(out/'observed.dat',obs)
    sc.write_native(out/'validated.dat',val)
    with (out/'remaining_standard.tsv').open('w') as f:
        writer=csv.writer(f,delimiter='\t')
        writer.writerow(['group','bin','observed_hit','validated_hit'])
        for k,bid in sorted(ids.items(),key=lambda kv:kv[1]):
            if bid not in ignored and bid not in dropped and not val[k]:
                writer.writerow([bid.split('.')[0],bid,int(bool(obs[k])),0])
    assert all(fp.m.sha(p)==h for p,h in pins.items())
    fp.m.save(out/'protected_sha256.json',pins)
    summary={'before':before,'after':metrics(),'tests':len(results),
             'build_errors':sum(bool(r['compile_returncode']) for r in results),
             'dut_completed':sum(bool(r.get('dut_completion')) for r in results),
             'dual_selfcheck_pass':sum(bool(r.get('dual_selfcheck_pass')) for r in results),
             'excluded_by_reason':collections.Counter(reason for reason,_ in dropped.values()),
             'new_observed':sorted(b for r in results for b in r.get('new_observed',[])),
             'new_validated':sorted(b for r in results for b in r.get('new_validated',[]))}
    fp.m.save(out/'summary.json',summary)
    print(summary)


if __name__=='__main__':
    main()
