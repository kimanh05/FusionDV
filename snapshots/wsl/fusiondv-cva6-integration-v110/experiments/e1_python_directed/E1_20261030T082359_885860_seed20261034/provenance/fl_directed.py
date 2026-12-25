"""Directed scenarios grounded in the user's Feature List v2.1.

These are partial requirement checks, not feature closure or ISS trace diff.
"""
from .generator import DirectedCase, wrap


def fl_trap_case(index, rng):
    if index % 2 == 0:
        body = '''
    .option norvc
    csrw mie, zero
    csrw medeleg, zero
    la t0, machine_handler
    ori t0, t0, 1
    csrw mtvec, t0
    # FL-037: every writable scratch bit, zero and all ones, read back.
    li t0, 0
    li t2, 66
scratch_loop:
    csrw mscratch, t0
    csrr t1, mscratch
    bne t0, t1, fail
    csrw sscratch, t0
    csrr t1, sscratch
    bne t0, t1, fail
    addi t2, t2, -1
    beqz t2, scratch_done
    li t3, 65
    beq t2, t3, scratch_ones
    li t3, 64
    beq t2, t3, scratch_first_bit
    slli t0, t0, 1
    j scratch_loop
scratch_ones:
    li t0, -1
    j scratch_loop
scratch_first_bit:
    li t0, 1
    j scratch_loop
scratch_done:
    # FL-081 diagnostic: explicit machine counter stimuli, no timing equality.
    csrr t0, mcycle
    .rept 16
    nop
    .endr
    csrr t1, mcycle
    bgeu t0, t1, fail
    csrr t0, minstret
    .rept 16
    nop
    .endr
    csrr t1, minstret
    bgeu t0, t1, fail
    # FL-064/065/067: misaligned load and store; exact cause/PC/VA.
    li s6, 0
    la t0, payload
    li s5, 0x1122334455667788
    sd s5, 0(t0)
    sd zero, 8(t0)
    addi s4, t0, 1
    li s3, 4
    la s0, load_site
load_site:
    ld t4, 0(s4)
    li t0, 1
    bne s6, t0, fail
    li s3, 6
    la s0, store_site
store_site:
    sd s5, 0(s4)
    li t0, 2
    bne s6, t0, fail
    la t0, payload
    ld t1, 0(t0)
    bne t1, s5, fail
    ld t1, 8(t0)
    bnez t1, fail
    j pass
    .balign 256
machine_handler:
    csrr t0, mcause
    bne t0, s3, fail
    csrr t0, mepc
    bne t0, s0, fail
    csrr t1, mtval
    bne t1, s4, fail
    csrr t1, mstatus
    srli t1, t1, 11
    andi t1, t1, 3
    li t2, 3
    bne t1, t2, fail
    addi s6, s6, 1
    addi t0, t0, 4
    csrw mepc, t0
    mret
'''
        return DirectedCase(f'fl_trap_{index:03d}_scratch_misaligned', 'fl_trap', wrap(body),
            {'fl_ids':['FL-037','FL-064','FL-065','FL-067','FL-036','FL-081'],
             'scope':'scratch readback, M load/store misaligned, vectored synchronous BASE; counter read diagnostic',
             'expected_causes':[4,6], 'scratch_patterns_per_csr':66})
    body = '''
    .option norvc
    csrw mie, zero
    csrw medeleg, zero
    csrw satp, zero
    # Unlocked TOR RWX covers program and tohost for S/U execution.
    csrw pmpcfg0, zero
    li t0, 0x24000000
    csrw pmpaddr0, t0
    li t0, 15
    csrw pmpcfg0, t0
    csrr t1, pmpcfg0
    andi t1, t1, 255
    bne t0, t1, fail
    la t0, machine_handler
    ori t0, t0, 1
    csrw mtvec, t0
    la t0, supervisor_handler
    ori t0, t0, 1
    csrw stvec, t0
    li s7, 0
    la s0, user_first
    csrw mepc, s0
    li t0, 0x21800
    csrc mstatus, t0
    mret
user_first:
    .word 0xffffffff
    j fail
user_second:
    .word 0xffffffff
    j fail
user_done:
    li t0, 2
    bne s7, t0, fail
    j pass
    .balign 256
machine_handler:
    bnez s7, fail
    csrr t0, mcause
    li t1, 2
    bne t0, t1, fail
    csrr t0, mepc
    bne t0, s0, fail
    csrr t0, mtval
    li t1, 0xffffffff
    bne t0, t1, fail
    csrr t0, mstatus
    li t1, 0x1800
    and t0, t0, t1
    bnez t0, fail
    li s7, 1
    li t0, 4
    csrw medeleg, t0
    csrr t1, medeleg
    and t1, t1, t0
    bne t1, t0, fail
    la s0, user_second
    csrw mepc, s0
    mret
    .balign 256
supervisor_handler:
    li t0, 1
    bne s7, t0, fail
    csrr t0, scause
    li t1, 2
    bne t0, t1, fail
    csrr t0, sepc
    bne t0, s0, fail
    csrr t0, stval
    li t1, 0xffffffff
    bne t0, t1, fail
    csrr t0, sstatus
    andi t0, t0, 256
    bnez t0, fail
    li s7, 2
    la t0, user_done
    csrw sepc, t0
    sret
'''
    return DirectedCase(f'fl_trap_{index:03d}_u_m_s_delegation','fl_trap',wrap(body),
        {'fl_ids':['FL-005','FL-034','FL-036','FL-037','FL-038','FL-063','FL-067'],
         'preconditions':'Bare; PMP entry0 TOR RWX to 0x90000000; no IRQ; MPP=U',
         'expected_causes':[2,2], 'destinations':['M','S'],
         'scope':'U illegal undelegated/delegated; exact xepc/xcause/xtval and xPP; MRET/SRET'})
