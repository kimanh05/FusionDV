.option norvc
.section .text.init
.globl _start
_start:
 li t0, 2147483937
 jalr ra, 224(t0)
return_pc:
 j fail
.org 0x200
target:
 la t1, return_pc
 bne ra, t1, fail
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
