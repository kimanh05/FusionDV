.section .text.init,"ax",@progbits
.globl _start
_start:

    li t0, 0xffffffffffffffff
    csrw mscratch, t0
    csrr t1, mscratch
    bne t1, t0, fail
    li t2, 0x00000000000000f0
    csrrw t3, mscratch, t2
    bne t3, t0, fail
    csrr t4, mscratch
    li t5, 0x00000000000000f0
    bne t4, t5, fail
    # A zero mask must not modify mscratch.
    csrrs t3, mscratch, x0
    bne t3, t5, fail
    csrrc t3, mscratch, x0
    bne t3, t5, fail
    csrrsi t3, mscratch, 0
    bne t3, t5, fail
    csrrci t3, mscratch, 0
    bne t3, t5, fail
    csrr t6, misa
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
.align 4
payload: .space 128
trap_flag: .word 0
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
