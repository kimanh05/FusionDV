/* COV-069 FL-062 TP-034: TVM0 allows satp R/W and SFENCE; TVM1 rejects each with exact illegal cause/PC/raw tval. */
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
  la t0,trap_handler
  csrw mtvec,t0
  csrw pmpcfg0,zero
  li t0,0x24000000
  csrw pmpaddr0,t0
  li t0,15
  csrw pmpcfg0,t0
  li s0,1
  li s10,0
  la s8,fault_0
  la s11,resume_0
  li s9,0xffffffff
  li t0,0x121800
  csrc mstatus,t0
  li t0,0x800
  csrs mstatus,t0
  la t0,smode_0
  csrw mepc,t0
  mret
smode_0:
  csrr t1,satp
  bnez t1,s_fail
  csrw satp,zero
  sfence.vma x0,x0
fault_0:
  .word 0xffffffff
s_fail:
  .word 0xffffffff
resume_0:
  li t0,1
  bne s10,t0,fail
  li s0,2
  li s10,0
  la s8,fault_1
  la s11,resume_1
  li s9,0x18002373
  li t0,0x121800
  csrc mstatus,t0
  li t0,0x100800
  csrs mstatus,t0
  la t0,smode_1
  csrw mepc,t0
  mret
smode_1:
fault_1:
  csrr t1,satp
s_fail_1:
  .word 0xffffffff
resume_1:
  li t0,1
  bne s10,t0,fail
  li s0,3
  li s10,0
  la s8,fault_2
  la s11,resume_2
  li s9,0x18001073
  li t0,0x121800
  csrc mstatus,t0
  li t0,0x100800
  csrs mstatus,t0
  la t0,smode_2
  csrw mepc,t0
  mret
smode_2:
fault_2:
  csrw satp,zero
s_fail_2:
  .word 0xffffffff
resume_2:
  li t0,1
  bne s10,t0,fail
  li s0,4
  li s10,0
  la s8,fault_3
  la s11,resume_3
  li s9,0x12000073
  li t0,0x121800
  csrc mstatus,t0
  li t0,0x100800
  csrs mstatus,t0
  la t0,smode_3
  csrw mepc,t0
  mret
smode_3:
fault_3:
  sfence.vma x0,x0
s_fail_3:
  .word 0xffffffff
resume_3:
  li t0,1
  bne s10,t0,fail
  li t0,0x100000
  csrc mstatus,t0
  li a0,1
  j finish
.balign 4
trap_handler:
  bnez s10,fail
  csrr t0,mcause
  li t1,2
  bne t0,t1,fail
  csrr t0,mepc
  bne t0,s8,fail
  csrr t0,mtval
  bne t0,s9,fail
  li s10,1
  csrw mepc,s11
  li t0,0x1800
  csrs mstatus,t0
  mret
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
