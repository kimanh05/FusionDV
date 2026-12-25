.section .text.init,"ax",@progbits
.globl _start
_start:

    la t0, payload
    li t1, 0x0
    sb t1, 1(t0)
    lb t2, 1(t0)
    li t3, 0
    bne t2, t3, fail
    lbu t2, 1(t0)
    li t3, 0x0
    bne t2, t3, fail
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
