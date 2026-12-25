#!/usr/bin/env python3
"""Exercise remaining standard CVA6 bins without changing the scope filter."""
import csv
from pathlib import Path

import directed_standard_traps_runner_20261105 as runner

BASE = runner.F / 'reports/directed_standard_traps_final_20261105'


def memory_fault(address, operation, cause, deny=False):
    body = ['csrw mie,zero', 'la t0,handler', 'csrw mtvec,t0', f'li s0,{address:#x}']
    if deny:
        body += ['li t0,-1', 'csrw pmpaddr0,t0', 'li t0,8', 'csrw pmpcfg0,t0',
                 'li t0,0x1800', 'csrc mstatus,t0', 'li t0,0x20000', 'csrs mstatus,t0']
    body += ['fault_site:', operation, 'j fail', '.balign 4', 'handler:',
             'li t0,0x20000', 'csrc mstatus,t0', 'csrr t0,mcause',
             f'li t1,{cause}', 'bne t0,t1,fail', 'csrr t0,mepc',
             'la t1,fault_site', 'bne t0,t1,fail',
             'csrr t0,mtval', 'bne t0,s0,fail']
    return body


def programs():
    prefix = 'cg_exception.cp_load_exception_scenario.'
    yield 'lr_misaligned', memory_fault(0x80002001, 'lr.d t1,(s0)', 4), [
        prefix+'LR_cause4_misaligned'], 'DUAL_CONTRACT'
    yield 'lr_pmp_denied', memory_fault(0x80002000, 'lr.d t1,(s0)', 5, deny=True), [
        prefix+'LR_cause5_access_fault', 'cg_atomic_permission.cp_lrsc_permission_scenario.LR_R_denied',
    ], 'DUAL_CONTRACT'
    yield 'load_misaligned_pmp_denied', memory_fault(0x80002001, 'ld t1,0(s0)', 4, deny=True), [
        'cg_exception.cp_priority_scenario.data_misaligned_plus_access_selects_misaligned',
        'cg_pmp.cp_fault_combination.misaligned_plus_access_fault_selects_misaligned',
        'cg_pmp.cp_selected_fault.misaligned',
    ], 'DUAL_CONTRACT'
    yield 'lr_pmp_readonly', [
        'csrw mie,zero', 'li s0,0x80002000', 'li s1,0xabcdef', 'sd s1,0(s0)',
        'li t0,-1', 'csrw pmpaddr0,t0', 'li t0,9', 'csrw pmpcfg0,t0',
        'li t0,0x1800', 'csrc mstatus,t0', 'li t0,0x20000', 'csrs mstatus,t0',
        'lr.d t1,(s0)', 'csrc mstatus,t0', 'bne t1,s1,fail',
    ], ['cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow'], 'DUAL_CONTRACT'
    for name,op,cause in [('read','ld t1,0(s0)',5),('write','sd zero,0(s0)',7)]:
        yield 'unmapped_'+name, memory_fault(0x50000000, op, cause), [
            'cg_memory_map.cp_special_region_scenario.unmapped_data_access_fault',
        ], 'DUAL_CONTRACT'
    for name,addr in [('middle',0x02008000),('end_minus_1',0x0200fff8)]:
        root='cg_memory_map.'
        yield 'clint_reserved_'+name, [
            'csrw mie,zero', f'li t0,{addr:#x}', 'ld t1,0(t0)', 'bnez t1,fail',
            'li t1,0x1234', 'sd t1,0(t0)', 'fence iorw,iorw', 'ld t2,0(t0)',
            'bnez t2,fail',
        ], [root+'cp_boundary_address.CLINT_'+name,
            root+'cross_boundary_access.CLINT_'+name+'_x_R',
            root+'cross_boundary_access.CLINT_'+name+'_x_W'], 'CVA6_CONTRACT'
    yield 'zext_h', [
        'li t1,0xdeadbeef', '.word 0x080343bb', 
        'li t3,0xbeef', 'bne t2,t3,fail',
    ], ['cg_extra_isa.cp_zbb_opcode.ZEXT_H'], 'DUAL_CONTRACT'
    yield 'compressed_zext_h', [
        'li s0,0xdeadbeef', '.option push', '.option arch,+zbb,+zcb', '.option rvc',
        'c.zext.h s0', '.option pop', 'li t0,0xbeef', 'bne s0,t0,fail',
    ], ['cg_extra_isa.cp_exact_opcode.C_ZEXT_H'], 'DUAL_CONTRACT'
    yield 'fencei_visibility', [
        'jal ra,patch_target', 'li t0,1', 'bne a1,t0,fail',
        'la t0,patch_target', 'li t1,0x0000806700200593', 'sd t1,0(t0)',
        'fence rw,rw', 'jal ra,patch_target', 'mv s1,a1',
        'li t0,1', 'beq s1,t0,before_ok', 'li t0,2', 'bne s1,t0,fail',
        'before_ok: fence.i', 'jal ra,patch_target', 'li t0,2', 'bne a1,t0,fail',
        'j fence_done', '.balign 8', 'patch_target:', 'addi a1,zero,1', 'ret',
        'fence_done:',
    ], ['cg_fence.cp_fencei_visibility.old_instruction_observed_before_fence'], 'DUAL_CONTRACT'


def exclusions(ids, obs):
    with (BASE/'scope_exclusions.tsv').open() as f:
        return {r['bin']:(r['reason'],r['source']) for r in csv.DictReader(f,delimiter='\t')}


def additional_check(row):
    if row['name'] != 'fencei_visibility':
        return True
    elf = Path(row['elf'])
    sym = runner.fp.m.symbols(elf)
    commits, _ = runner.fp.parse(Path(row['directory'])/'trace_rvfi_hart_00.dasm', sym['tohost'])
    values = [x['writes']['x11'] for x in commits
              if int(x['pc'],16)==sym['patch_target'] and 'x11' in x['writes']]
    row['cva6_patch_results'] = values
    return values == [1,1,2]


if __name__ == '__main__':
    compile_test = runner.sc.prior.make_test

    def make_test(out, name, body, targets):
        test = compile_test(out,name,body,targets)
        if name in {'zext_h','compressed_zext_h'} and not test['compile_returncode']:
            test['spike_command'][-2] = '--isa=rv64gc_zbb' + ('_zcb' if name.startswith('compressed') else '')
        return test

    runner.sc.prior.make_test = make_test
    runner.BASE = BASE
    runner.programs = programs
    runner.exclusions = exclusions
    runner.additional_check = additional_check
    runner.main()
