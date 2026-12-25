/* COV-047 FL-039/TP-024. Case: id_zero_csrs; exact expectations are preserved. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  la t0,fail
  csrw mtvec,t0
  li s0,1
  csrr t1,0xf13
  bnez t1,fail
  li s0,2
  csrr t1,0xf15
  bnez t1,fail
  li a0,1
  j finish
fail:
  slli a0,s0,1
  ori a0,a0,1
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
