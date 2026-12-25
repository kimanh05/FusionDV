.option norvc
.section .text.init
.globl _start
_start:
 li t0, 2147483960
 li t1, 536870990
 csrw pmpaddr0, t1
 li t1, 155
 csrw pmpcfg0, t1
 li t2, 1
 sd t2, 0(t0)
 ld t3, 0(t0)
 bne t2, t3, fail
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.org 312
.dword 0
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
