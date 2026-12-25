/* COV-040 FL-033/TP-020; COV-079 FL-072/TP-040. Case: enabled_delegated_pending; M-mode must not take S-delegated interrupts; explicit expected values unchanged. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  csrw mie,zero
  li t0,10
  csrs mstatus,t0
  csrr t1,mstatus
  and t1,t1,t0
  bne t1,t0,unexpected_trap
  la t0,unexpected_trap
  csrw mtvec,t0
  li t0,0x222
  csrw mideleg,t0
  csrc mip,t0
  li s0,1
  csrr t1,sip
  bnez t1,fail
  li s0,2
  li s1,2
  csrs mip,s1
  csrr t1,sip
  bne t1,s1,fail
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrw mie,s1
  csrr t1,mie
  bne t1,s1,fail
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,sip
  bne t1,s1,fail
  csrc mip,s1
  csrr t1,sip
  bnez t1,fail
  csrw mie,zero
  li s0,3
  li s1,32
  csrs mip,s1
  csrr t1,sip
  bne t1,s1,fail
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrw mie,s1
  csrr t1,mie
  bne t1,s1,fail
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,sip
  bne t1,s1,fail
  csrc mip,s1
  csrr t1,sip
  bnez t1,fail
  csrw mie,zero
  li s0,4
  li s1,512
  csrs mip,s1
  csrr t1,sip
  bne t1,s1,fail
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrw mie,s1
  csrr t1,mie
  bne t1,s1,fail
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,sip
  bne t1,s1,fail
  csrc mip,s1
  csrr t1,sip
  bnez t1,fail
  csrw mie,zero
  csrw mideleg,zero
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
