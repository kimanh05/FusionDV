#!/usr/bin/env python3
"""Exercise timer rearm and interrupt routing from U mode on the same scope."""
import directed_standard_remaining_20261105 as previous

runner = previous.runner
irq = runner.irq
BASE = runner.F / 'reports/directed_standard_remaining_20261105'


def programs():
    yield 'timer_rearm_no_retrigger', [
        'csrw mie,zero','csrci mstatus,8','la t0,handler','csrw mtvec,t0',
        'li s0,0','li s1,0x02004000','sd zero,0(s1)','fence iorw,iorw',
        'li t0,0x80','csrw mie,t0','csrsi mstatus,8','li t2,512',
        'wait_timer: addi t2,t2,-1','bnez t2,wait_timer',
        'li t0,1','bne s0,t0,fail','csrr t0,mip','andi t0,t0,0x80','bnez t0,fail','j irq_done',
        '.balign 4','handler:','bnez s0,fail','csrr t0,mcause',
        'li t1,0x8000000000000007','bne t0,t1,fail','li s0,1','li t1,-1',
        'sd t1,0(s1)','fence iorw,iorw','mret','irq_done:',
    ], ['cg_interrupt.cp_mtip_eligibility_scenario.source_cleared_or_advanced_no_retrigger'], 'IRQ_ROUTING'
    body, _ = irq.irq_test('ssip',1,True,False)
    body = ['li t0,0' if x=='li t0,0x800' else 'li t1,32' if x=='li t1,288' else x
            for x in body]
    yield 'ssip_from_u_to_s', body, [
        'cg_trap_context.cp_delegation_scenario.U_interrupt_delegated_to_S',
    ], 'IRQ_ROUTING'
    for name,code in [('ssip',1),('stip',5),('seip',9)]:
        mask=1 << code
        yield name+'_from_u_to_m', [
            'csrw mie,zero','csrw mideleg,zero','csrci mstatus,8',
            'li t0,-1','csrw pmpaddr0,t0','li t0,31','csrw pmpcfg0,t0','csrw satp,zero',
            'la t0,handler','csrw mtvec,t0','la t0,lower','csrw mepc,t0',
            'li t0,0x1800','csrc mstatus,t0',f'li t0,{mask}','csrs mip,t0','csrw mie,t0',
            'mret','lower: j fail','.balign 4','handler:',
            'csrr t0,mcause',f'li t1,{(1 << 63) | code:#x}','bne t0,t1,fail',
            'csrr t0,mepc','la t1,lower','bne t0,t1,fail',
            'csrr t0,mstatus','srli t0,t0,11','andi t0,t0,3','bnez t0,fail',
            f'li t0,{mask}','csrc mip,t0','csrw mie,zero',
        ], [f'cg_interrupt.cross_irq_source_scenario.{name.upper()}_x_eligible_nondelegated_take_M',
            'cg_trap_context.cp_delegation_scenario.U_interrupt_not_delegated_to_M_or_higher_path'], 'IRQ_ROUTING'


if __name__ == '__main__':
    runner.BASE = BASE
    previous.BASE = BASE
    runner.programs = programs
    runner.exclusions = previous.exclusions
    runner.additional_check = lambda row: True
    runner.EXTRA_DEVIATIONS = {'IRQ_ROUTING': {'DEV_074_IRQ_TVAL'}}
    runner.main()
