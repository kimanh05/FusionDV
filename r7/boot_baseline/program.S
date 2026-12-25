.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 la t5, tohost
 li t4, 1
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
