.option norvc
.section .text.init
.globl _start
_start:
 la t0, fail
 csrw mtvec, t0
 li t0, 2147484008
 li t1, 536871002
 csrw pmpaddr0, t1
 li t1, 536871004
 csrw pmpaddr1, t1
 li t1, 35072
 csrw pmpcfg0, t1
 li t2, 1
  lr.d t3, (t0)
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
.org 360
.dword 1
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
