
.section .text.init,"ax",@progbits
.globl _start
_start:

    la t0, trap_entry
    csrw mtvec, t0
    ecall

    la t0, trap_flag
    lw t1, 0(t0)
    li t2, 1
    bne t1, t2, fail
    j pass

    .align 2
trap_entry:
    csrr t1, mcause
    li t2, 11
    bne t1, t2, fail

    csrr t3, mepc
    addi t3, t3, 4
    csrw mepc, t3

    la t4, trap_flag
    li t5, 1
    sw t5, 0(t4)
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
.align 3
payload:   .dword 0
trap_flag: .word 0

.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost:    .dword 0
.globl fromhost
fromhost:  .dword 0
