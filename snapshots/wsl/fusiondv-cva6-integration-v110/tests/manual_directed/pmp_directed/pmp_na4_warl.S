/* COV-058 FL-051 TP-029: unsupported NA4 must preserve entry configuration per project contract. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  csrw mie,zero
  csrw medeleg,zero
  li t0,0x20000
  csrc mstatus,t0
  csrw satp,zero
  csrw pmpcfg0,zero
  li s0,1
  li t0,0x20002003
  csrw pmpaddr0,t0
  li t0,0x1f
  csrw pmpcfg0,t0
  csrr t1,pmpcfg0
  li t0,0x1f
  bne t1,t0,fail
  li s0,2
  li t0,0x17
  csrw pmpcfg0,t0
  csrr t1,pmpcfg0
  li t0,0x1f
  bne t1,t0,fail
  csrw pmpcfg0,zero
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
.section .data,"aw",@progbits
.balign 64
lock_data: .zero 64
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
