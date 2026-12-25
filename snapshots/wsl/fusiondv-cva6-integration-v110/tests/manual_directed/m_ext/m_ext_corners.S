/*
 * Test ID:     COV-014
 * Feature ID:  FL-015
 * Testplan ID: TP-009
 * ISA:         RV64IM
 *
 * Target:
 *   cg_m_ext.cp_signed_overflow_case
 *   cg_m_ext.cp_divisor_zero
 *   cg_m_ext.cross_div_opcode_signed_overflow
 *   cg_m_ext.cross_div_opcode_divisor_zero
 *
 * PASS: tohost = 1
 * FAIL: tohost = (failure_id << 1) | 1
 */

.section .text.init, "ax", @progbits
.option norvc
.option norelax
.globl _start

_start:
    # Test 1: RV64 signed overflow
    # INT64_MIN / -1

    li t0, 1
    slli t0, t0, 63
    li t1, -1

    li s0, 1
    div t2, t0, t1
    bne t2, t0, fail

    li s0, 2
    rem t2, t0, t1
    bnez t2, fail

    # Test 2: RV32 signed overflow
    # INT32_MIN / -1

    li t3, 1
    slli t3, t3, 31
    addiw t4, t3, 0

    li s0, 3
    divw t5, t3, t1
    bne t5, t4, fail

    li s0, 4
    remw t5, t3, t1
    bnez t5, fail

    # Test 3: Divide by zero
    # All eight DIV/REM variants

    li t4, 7
    li t5, 0
    li a1, -1

    li s0, 5
    div t6, t4, t5
    bne t6, a1, fail

    li s0, 6
    divu t6, t4, t5
    bne t6, a1, fail

    li s0, 7
    rem t6, t4, t5
    bne t6, t4, fail

    li s0, 8
    remu t6, t4, t5
    bne t6, t4, fail

    li s0, 9
    divw t6, t4, t5
    bne t6, a1, fail

    li s0, 10
    divuw t6, t4, t5
    bne t6, a1, fail

    li s0, 11
    remw t6, t4, t5
    bne t6, t4, fail

    li s0, 12
    remuw t6, t4, t5
    bne t6, t4, fail

pass:
    li a0, 1
    j finish

fail:
    slli a0, s0, 1
    ori a0, a0, 1

finish:
    la t0, tohost
    sd a0, 0(t0)
    fence rw, rw

halt:
    j halt

.section .tohost, "aw", @progbits
.align 6
.globl tohost
tohost:
    .dword 0

.align 6
.globl fromhost
fromhost:
    .dword 0
