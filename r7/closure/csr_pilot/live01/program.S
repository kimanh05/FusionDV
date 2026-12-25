.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 la t0, fail
 csrw mtvec, t0
 li t0, 0
 csrw 0x7c3, t0
 csrr t1, 0x7c3
 bne t0, t1, fail
 li t0, 1
 csrw 0x7c3, t0
 csrr t1, 0x7c3
 bne t0, t1, fail
 li t0, 2
 csrw 0x7c3, t0
 csrr t1, 0x7c3
 bne t0, t1, fail
 li t0, 2147483648
 csrw 0x7c3, t0
 csrr t1, 0x7c3
 bne t0, t1, fail
 li t0, 4294967295
 csrw 0x7c3, t0
 csrr t1, 0x7c3
 bne t0, t1, fail
 csrr t1, 0x7c4
 srli t1, t1, 33
 bnez t1, fail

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
