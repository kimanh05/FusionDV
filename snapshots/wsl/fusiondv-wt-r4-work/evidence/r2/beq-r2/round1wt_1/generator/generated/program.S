.option norvc
.section .text.init
.globl _start
_start:
 addi t0, zero, 272
 addi t2, zero, 272
 beq t0, t2, target
 j fail
.org 0x200
target:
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
