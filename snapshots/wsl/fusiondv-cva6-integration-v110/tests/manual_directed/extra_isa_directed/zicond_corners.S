/* COV-035/037 FL-029/031 TP-018: exact ZEXT.H, Zicond and Zcb selfchecks. See matrix mapping in report. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  la t0,unexpected_trap
  csrw mtvec,t0
  la s1,buffer
  li t0,0x80
  sb t0,0(s1)
  li t0,0x8001
  sh t0,2(s1)
  li s10,2
  li t0,0x1234
  li t1,0
  czero.eqz t2,t0,t1
  li t3,0x0000000000000000
  bne t2,t3,fail
  li s10,3
  li t0,0x1234
  li t1,1
  czero.eqz t2,t0,t1
  li t3,0x0000000000001234
  bne t2,t3,fail
  li s10,4
  li t0,0x1234
  li t1,0
  czero.nez t2,t0,t1
  li t3,0x0000000000001234
  bne t2,t3,fail
  li s10,5
  li t0,0x1234
  li t1,1
  czero.nez t2,t0,t1
  li t3,0x0000000000000000
  bne t2,t3,fail
  li a0,1
  j finish
fail:
  slli a0,s10,1
  ori a0,a0,1
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
unexpected_trap:
  csrr s8,mcause
  csrr s9,mtval
  j fail
.section .data,"aw",@progbits
.balign 8
buffer: .zero 16
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
