/* COV-047 FL-039/TP-024. Case: cache_control_csrs; explicit expected values unchanged. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  la t0,unexpected_trap
  csrw mtvec,t0
  li s0,1
  csrr t1,0x7c0
  li t0,1
  bne t1,t0,fail
  csrw 0x7c0,zero
  csrr t1,0x7c0
  bnez t1,fail
  li t0,-1
  csrw 0x7c0,t0
  csrr t1,0x7c0
  li t0,1
  bne t1,t0,fail
  li s0,2
  csrr t1,0x7c1
  li t0,1
  bne t1,t0,fail
  csrw 0x7c1,zero
  csrr t1,0x7c1
  bnez t1,fail
  li t0,-1
  csrw 0x7c1,t0
  csrr t1,0x7c1
  li t0,1
  bne t1,t0,fail
  li a0,1
  j finish
unexpected_trap:
  csrr s8,mcause
  csrr s9,mtval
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
