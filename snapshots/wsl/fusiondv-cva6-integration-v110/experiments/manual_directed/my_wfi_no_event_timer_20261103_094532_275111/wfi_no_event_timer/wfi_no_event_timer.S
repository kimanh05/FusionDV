/* COV-048 FL-041/TP-025; COV-049 FL-042/TP-025. Case: wfi_no_event_timer; no interrupt trap expected. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  li s0,1
  csrw mie,zero
  csrw mideleg,zero
  li t0,0x72180a
  csrc mstatus,t0
  la t0,unexpected_trap
  csrw mtvec,t0
  li s1,0x02000000
  li s2,0x02004000
  li s3,0x0200bff8
  sw zero,0(s1)
  li t0,-1
  sd t0,0(s2)
  sd zero,0(s3)
  li t0,1000
  sd t0,0(s2)
  fence iorw,iorw
  ld t1,0(s2)
  bne t0,t1,fail
  li t0,128
  csrw mie,t0
  csrr t1,mip
  bnez t1,fail
  li s7,0
  wfi
  li s7,42
  li t0,-1
  sd t0,0(s2)
  fence iorw,iorw
  .rept 64
  addi zero,zero,0
  .endr
  csrr t1,mip
  bnez t1,fail
  li t0,42
  bne s7,t0,fail
  csrw mie,zero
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
