/* COV-076 FL-069/TP-038; COV-077 FL-070/TP-038; COV-079 FL-072/TP-040; COV-053 FL-046/TP-027. Case: clint_no_take_gates; no interrupt trap expected. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  li s0,1
  csrw mie,zero
  csrw mideleg,zero
  li t0,8
  csrc mstatus,t0
  li t0,0x222
  csrc mip,t0
  la t0,unexpected_trap
  csrw mtvec,t0
  li s1,0x02000000
  li s2,0x02004000
  sw zero,0(s1)
  li t0,-1
  sd t0,0(s2)
  fence iorw,iorw
  ld t1,0(s2)
  bne t1,t0,fail
  lw t1,0(s1)
  bnez t1,fail
  li s0,1
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,mip
  li t0,0
  bne t1,t0,fail
  li t0,1
  sw t0,0(s1)
  fence iorw,iorw
  lw t1,0(s1)
  bne t1,t0,fail
  li s0,2
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,mip
  li t0,8
  bne t1,t0,fail
  li t0,8
  csrw mie,t0
  li s0,3
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,mip
  li t0,8
  bne t1,t0,fail
  sw zero,0(s1)
  fence iorw,iorw
  li s0,4
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,mip
  li t0,0
  bne t1,t0,fail
  csrw mie,zero
  sd zero,0(s2)
  fence iorw,iorw
  li s0,5
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,mip
  li t0,128
  bne t1,t0,fail
  li t0,128
  csrw mie,t0
  li s0,6
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,mip
  li t0,128
  bne t1,t0,fail
  li t0,-1
  sd t0,0(s2)
  fence iorw,iorw
  li s0,7
  li s7,0
  .rept 64
  addi s7,s7,1
  .endr
  li t0,64
  bne s7,t0,fail
  csrr t1,mip
  li t0,0
  bne t1,t0,fail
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
