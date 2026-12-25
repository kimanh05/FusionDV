/* COV-088 FL-081/TP-046. Case: cycle_instret_frozen; exact expectations are preserved. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  csrw mie,zero
  la t0,unexpected_trap
  csrw mtvec,t0
  li s0,1
  li t0,5
  csrw mcountinhibit,t0
  csrr t1,mcountinhibit
  andi t1,t1,5
  bne t0,t1,fail
  li t0,0x1234
  csrw mcycle,t0
  csrr t1,mcycle
  bne t1,t0,fail
  addi t3,zero,7
  csrr t2,mcycle
  bne t2,t0,fail
  li s0,2
  li t0,0x3456
  csrw minstret,t0
  csrr t1,minstret
  bne t1,t0,fail
  addi t3,t3,11
  csrr t2,minstret
  bne t2,t0,fail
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
