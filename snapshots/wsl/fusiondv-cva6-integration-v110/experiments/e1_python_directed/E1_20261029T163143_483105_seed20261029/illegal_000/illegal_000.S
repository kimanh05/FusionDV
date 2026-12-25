.section .text.init,"ax",@progbits
.globl _start
_start:

    la t0, illegal_handler
    csrw mtvec, t0
    la s0, illegal_site
    li s1, 0
illegal_site:
    .word 0xffffffff
after_illegal:
    li s2, 1
    bne s1, s2, fail
    j pass
.align 2
illegal_handler:
    csrr t1, mcause
    li t2, 2
    bne t1, t2, fail
    csrr t3, mepc
    bne t3, s0, fail
    addi t3, t3, 4
    csrw mepc, t3
    li s1, 1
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
