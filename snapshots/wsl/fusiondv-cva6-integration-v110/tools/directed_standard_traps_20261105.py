#!/usr/bin/env python3
"""Directed standard traps and platform MMIO, with a separate exact-bin filter."""
import csv
from pathlib import Path

import directed_standard_traps_runner_20261105 as hpm

BASE = hpm.F / 'reports/directed_standard_hpm_final_20261105'


def ecall(source, delegate):
    privilege = int(source == 'S')
    cause = 8 + privilege
    mode = 's' if delegate else 'm'
    return [
        'csrw mie,zero', 'li t0,-1', 'csrw pmpaddr0,t0', 'li t0,31', 'csrw pmpcfg0,t0',
        'csrw satp,zero', f'li t0,{1 << cause if delegate else 0}', 'csrw medeleg,t0',
        'la t0,handler', f'csrw {mode}tvec,t0', 'la t0,call_site', 'csrw mepc,t0',
        'li t0,0x1800', 'csrc mstatus,t0', f'li t0,{privilege << 11}', 'csrs mstatus,t0',
        'mret', 'call_site: ecall', 'j fail', '.balign 256', 'handler:',
        f'csrr t0,{mode}cause', f'li t1,{cause}', 'bne t0,t1,fail',
        f'csrr t0,{mode}epc', 'la t1,call_site', 'bne t0,t1,fail',
        f'csrr s2,{mode}tval', f'csrr t0,{mode}status',
        f'srli t0,t0,{8 if delegate else 11}', f'andi t0,t0,{1 if delegate else 3}',
        f'li t1,{privilege}', 'bne t0,t1,fail',
    ]


def supervisor_priority():
    return [
        'csrw mie,zero', 'li t0,-1', 'csrw pmpaddr0,t0', 'li t0,31', 'csrw pmpcfg0,t0',
        'csrw satp,zero', 'li t0,0x222', 'csrw mideleg,t0', 'csrs mip,t0',
        'csrw sie,t0', 'la t0,handler', 'csrw stvec,t0',
        'li s0,0', 'csrsi sstatus,2', 'la t0,lower', 'csrw mepc,t0',
        'li t0,0x1800', 'csrc mstatus,t0', 'li t0,0x800', 'csrs mstatus,t0', 'mret',
        'lower: j fail', '.balign 256', 'handler:',
        'csrr t0,scause', 'li t1,1', 'slli t1,t1,63', 'bltu t0,t1,fail', 'sub t0,t0,t1',
        'csrr t2,sip', 'csrr t3,sie', 'and t2,t2,t3', 'pending_sample: andi t2,t2,0x222',
        'beqz s0,first', 'li t1,1', 'beq s0,t1,second', 'li t1,2', 'bne s0,t1,fail',
        'li t1,5', 'bne t0,t1,fail', 'li t1,0x20',
        'csrc sie,t1', 'j priority_done',
        'first: li t1,9', 'bne t0,t1,fail', 
        'li t1,0x200', 'j advance',
        'second: li t1,1', 'bne t0,t1,fail', 
        'li t1,2', 'advance: csrc sie,t1', 'addi s0,s0,1', 'sret',
        'priority_done:',
    ]


def programs():
    for src, delegate in [('U',False),('S',False),('U',True)]:
        target = 'S' if delegate else 'M'
        yield f'ecall_{src}_to_{target}', ecall(src,delegate), [
            f'cg_exception.cp_cause.cause{8 + int(src=="S")}_ecall_{src}',
            f'cg_exception.cp_ecall_source.{src}',
            f'cg_exception.cp_target_priv.{target}',
            f'cg_exception.cross_ecall_source_target.{src}_x_{target}',
        ] + (['cg_trap_context.cp_delegation_scenario.S_ECALL_cause9_forced_to_M'] if src=='S' else []), 'ECALL_ROUTING'
    yield 'supervisor_irq_priority', supervisor_priority(), [
        'cg_interrupt.cp_priority_pending_set.SEIP_SSIP_STIP_selects_SEIP',
        'cg_interrupt.cp_priority_pending_set.after_SEIP_clear_SSIP_STIP_selects_SSIP',
        'cg_interrupt.cp_priority_pending_set.after_SSIP_clear_STIP_selects_STIP',
    ], 'IRQ_PRIORITY'
    for name, addr, expected in [('start',0x10000,0x01f4141300100413),
                                 ('middle',0x18000,0x01f4141300100413),('end_minus_1',0x1fff8,0)]:
        yield 'bootrom_'+name, [f'li t0,{addr:#x}', 'ld t1,0(t0)', f'li t2,{expected:#x}',
                               'bne t1,t2,fail'], [
            'cg_memory_map.cp_boundary_address.BOOTROM_'+name,
            'cg_memory_map.cross_boundary_access.BOOTROM_'+name+'_x_R',
        ], 'CVA6_CONTRACT'
    yield 'machine_irq_priority', [
        'csrw mie,zero', 'csrci mstatus,8', 'csrw mideleg,zero',
        'la t0,handler', 'csrw mtvec,t0', 'li t0,0x02000000', 'li t1,1',
        'sw t1,0(t0)', 'li t0,0x02004000', 'sd zero,0(t0)', 'fence iorw,iorw',
        'li t0,0x88', 'csrw mie,t0', 'li s0,0', 'csrsi mstatus,8',
        'li t0,256', 'wait: addi t0,t0,-1', 'bnez t0,wait', 'j fail',
        'handler:', 'csrr t0,mcause', 'li t1,1', 'slli t1,t1,63', 'bltu t0,t1,fail',
        'sub t0,t0,t1', 'csrr t2,mip', 'csrr t3,mie', 'and t2,t2,t3', 'andi t2,t2,0x88',
        'beqz s0,first', 'li t1,7', 'bne t0,t1,fail', 'li t1,0x80', 'bne t2,t1,fail',
        'li t0,0x02004000', 'li t1,-1', 'sd t1,0(t0)', 'fence iorw,iorw', 'j done',
        'first: li t1,3', 'bne t0,t1,fail', 'li t1,0x88', 'bne t2,t1,fail',
        'li t0,0x02000000', 'sw zero,0(t0)', 'fence iorw,iorw',
        'csrci mie,8', 'li s0,1', 'mret', 'done:',
    ], ['cg_interrupt.cp_priority_pending_set.after_MEIP_clear_MSIP_MTIP_selects_MSIP',
        'cg_interrupt.cp_priority_pending_set.after_MSIP_clear_MTIP_selects_MTIP'], 'IRQ_PRIORITY'
    yield 'plic_priority_zero', [
        'li t0,0x0c000000', 'lw t1,0(t0)', 'bnez t1,fail',
        'li t1,1', 'sw t1,0(t0)', 'fence iorw,iorw', 'lw t2,0(t0)', 'bnez t2,fail',
        'lw s0,4(t0)', 'li t1,1', 'sw t1,4(t0)', 'fence iorw,iorw',
        'lw t2,4(t0)', 'sw s0,4(t0)', 'bne t1,t2,fail',
    ], ['cg_memory_map.cp_boundary_address.PLIC_start','cg_memory_map.cp_region.PLIC',
        'cg_memory_map.cross_boundary_access.PLIC_start_x_R',
        'cg_memory_map.cross_boundary_access.PLIC_start_x_W'], 'CVA6_CONTRACT'


def exclusions(ids, obs):
    with (BASE/'scope_exclusions.tsv').open() as f:
        dropped = {r['bin']:(r['reason'],r['source']) for r in csv.DictReader(f,delimiter='\t')}
    clauses = {
        'cg_csr': {'binary_hi','mpp_h','unimpl_commit'},
        'cg_d_ext_conv': {'i2f_oor','no_int'},
        'cg_f_ext_conv': {'i2f_oor','fmv'},
        'cg_interrupt': {'m_src_deleg'},
        'cg_exception': {'impossible'},
        'cg_m_ext': {'unsigned_ops'},
        'cg_rv64i_alu': {'no_source'},
        'cg_atomic': {'not_ram','atomic_on_bootrom'},
    }
    by_id={bid:key for key,bid in ids.items()}
    with (hpm.sc.prior.OLD/'coverign_exact_candidates.tsv').open() as f:
        for r in csv.DictReader(f,delimiter='\t'):
            bid=r['id']
            if r['ignore_clause'] in clauses.get(r['group'],set()) and not obs[by_id[bid]]:
                path=Path(r['source'].rsplit(':',1)[0])
                assert hpm.fp.m.sha(path)==r['source_sha256']
                dropped[bid]=('INAPPLICABLE_'+r['ignore_clause'].upper(),r['source'])
    for bid,key in by_id.items():
        if obs[key]:
            continue
        if bid.startswith(('cg_memory_map.cp_region_window.control_0x02010000',
                           'cg_memory_map.cross_window_boundary_access.control_0x02010000_')):
            dropped[bid]=('CLINT_ALIAS_NO_VTCPU_CONTROL_BLOCK',
                          'corev_apu/tb/ariane_testharness.sv:529-538; corev_apu/clint/clint.sv:37-39,53-54')
        if bid.startswith('cg_atomic.') and bid.endswith('cache_controlled_LRSC_AMO'):
            dropped[bid]=('NO_CACHE_CONTROLLED_WINDOW',
                          'src/cov/atomic_cov.sv:57-70,117; corev_apu/tb/ariane_testharness.sv:529-538')
    return dropped


def additional_check(row):
    if row['name'] != 'supervisor_irq_priority':
        return True
    elf = Path(row['elf'])
    symbols = hpm.fp.m.symbols(elf)
    trace = Path(row['directory'])/'trace_rvfi_hart_00.dasm'
    commits, _ = hpm.fp.parse(trace,symbols['tohost'])
    samples = [x['writes'].get('x7') for x in commits if int(x['pc'],16)==symbols['pending_sample']]
    row['cva6_pending_enabled_samples'] = samples
    return samples == [0x222,0x22,0x20]


if __name__ == '__main__':
    hpm.BASE = BASE
    hpm.programs = programs
    hpm.exclusions = exclusions
    hpm.EXTRA_DEVIATIONS = {'ECALL_ROUTING': {'DEV_074_ECALL_TVAL'}, 'IRQ_PRIORITY': {'DEV_074_IRQ_TVAL'}}
    hpm.additional_check = additional_check
    hpm.main()
