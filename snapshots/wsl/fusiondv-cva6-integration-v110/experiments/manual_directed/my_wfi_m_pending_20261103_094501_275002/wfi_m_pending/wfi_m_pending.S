/* COV-048 FL-041/TP-025; COV-049 FL-042/TP-025. Case: wfi_m_pending; no interrupt trap expected. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  li s0,1
  csrw mie,zero
  csrw medeleg,zero
  csrw mideleg,zero
  li t0,0x72180a
  csrc mstatus,t0
  la t0,unexpected_trap
  csrw mtvec,t0
  li s1,0x02000000
  li s2,0x02004000
  li t0,-1
  sd t0,0(s2)
  li t0,1
  sw t0,0(s1)
  fence iorw,iorw
  .rept 64
  addi zero,zero,0
  .endr
  li t0,8
  csrw mie,t0
  csrr t1,mip
  bne t0,t1,fail
  li s7,0
  wfi
  addi s7,s7,42
  li t0,42
  bne s7,t0,fail
  li s0,2
  li t0,0x200000
  csrs mstatus,t0
  li s7,0
  wfi
  addi s7,s7,43
  li t0,43
  bne s7,t0,fail
  li t0,0x200000
  csrc mstatus,t0
  csrw mie,zero
  sw zero,0(s1)
  fence iorw,iorw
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
