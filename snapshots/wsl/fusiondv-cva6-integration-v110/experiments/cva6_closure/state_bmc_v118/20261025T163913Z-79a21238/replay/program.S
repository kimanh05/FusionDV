.section .text.init
.globl _start
_start:
  li t0, 16
  li t1, 9
  divu t2, t0, t1
  li t3, 1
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
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
