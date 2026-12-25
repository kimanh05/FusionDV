.section .text.init,"ax",@progbits
.globl _start
_start:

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

pass:
    la t0, tohost
    li t1, 1
    sd t1, 0(t0)
stop:
    j stop
fail:
    la t0, tohost
    li t1, 3
    sd t1, 0(t0)
    j stop

.section .data
.align 4
payload: .space 128
trap_flag: .word 0
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
