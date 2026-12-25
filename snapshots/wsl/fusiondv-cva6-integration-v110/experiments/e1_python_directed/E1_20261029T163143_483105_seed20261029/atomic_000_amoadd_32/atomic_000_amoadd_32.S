.section .text.init,"ax",@progbits
.globl _start
_start:

    la t0, payload
    li t1, 0x80000000
    sw t1, 0(t0)
    li t2, 0xffffffff
    li t4, -2147483648
    amoadd.w t3, t2, (t0)
    bne t3, t4, fail

    lw t3, 0(t0)
    li t4, 2147483647
    bne t3, t4, fail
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
