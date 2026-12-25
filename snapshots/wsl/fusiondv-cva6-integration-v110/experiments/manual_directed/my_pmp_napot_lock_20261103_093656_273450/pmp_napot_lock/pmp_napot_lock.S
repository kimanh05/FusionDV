/* COV-058/061 FL-051/054 TP-029/030: NAPOT32, locked entry ignored writes and locked permission in M. */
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
  la s1,lock_data
  li s2,0x123456789abcdef
  sd s2,0(s1)
  srli s3,s1,2
  ori s3,s3,3
  csrw pmpaddr7,s3
  csrr t0,pmpaddr7
  andi t1,s3,-2
  bne t0,t1,fail
  li t0,0x1f00000000000000
  csrw pmpcfg0,t0
  csrr t0,pmpaddr7
  bne t0,s3,fail
  li s0,2
  li t0,0x9900000000000000
  csrw pmpcfg0,t0
  csrw pmpcfg0,zero
  csrr t0,pmpcfg0
  li t1,0x9900000000000000
  bne t0,t1,fail
  addi t0,s3,0x100
  csrw pmpaddr7,t0
  csrr t0,pmpaddr7
  bne t0,s3,fail
  li s0,3
  li s10,0
  la t0,store_fault_handler
  csrw mtvec,t0
  li t2,0x55667788
fault_site:
  sd t2,0(s1)
  j fail
resume:
  li t0,1
  bne s10,t0,fail
  ld t0,0(s1)
  bne t0,s2,fail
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
.balign 4
store_fault_handler:
  bnez s10,fail
  csrr t0,mcause
  li t1,7
  bne t0,t1,fail
  csrr t0,mepc
  la t1,fault_site
  bne t0,t1,fail
  csrr t0,mtval
  bne t0,s1,fail
  li s10,1
  la t0,resume
  csrw mepc,t0
  li t0,0x1800
  csrs mstatus,t0
  mret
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
