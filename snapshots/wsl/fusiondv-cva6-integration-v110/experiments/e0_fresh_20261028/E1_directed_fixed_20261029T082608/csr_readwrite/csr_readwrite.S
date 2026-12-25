
.section .text.init,"ax",@progbits
.globl _start
_start:

    li t0, 0x55aa55aa55aa55aa
    csrw mscratch, t0
    csrr t1, mscratch
    bne t0, t1, fail

    csrrsi t2, mscratch, 1
    csrr t1, mscratch
    li t3, 0x55aa55aa55aa55ab
    bne t1, t3, fail

    csrrci t2, mscratch, 1
    csrr t1, mscratch
    bne t1, t0, fail

    csrr t1, mstatus
    csrr t1, misa
    csrr t1, mie
    csrr t1, mip
    csrr t1, mtvec
    csrr t1, mhartid
    j pass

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
