/* COV-049 FL-042 TP-025: TSR SRET and TW WFI illegal gating; U WFI illegal. No WFI waiting scenario. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  csrw mie,zero
  csrw medeleg,zero
  csrw satp,zero
  li t0,0x20000
  csrc mstatus,t0
  csrw pmpcfg0,zero
  li t0,0x24000000
  csrw pmpaddr0,t0
  li t0,15
  csrw pmpcfg0,t0
  la t0,gate_trap_handler
  csrw mtvec,t0
  li s0,1
  li s10,0
  la s8,gate_1
  la s11,resume_1
  li s9,0x10200073
  li t0,0x721800
  csrc mstatus,t0
  li t0,0x400800
  csrs mstatus,t0
  la t0,gate_1
  csrw mepc,t0
  mret
gate_1:
  sret
  .word 0xffffffff
resume_1:
  li t0,1
  bne s10,t0,fail
  li s0,2
  li s10,0
  la s8,gate_2
  la s11,resume_2
  li s9,0x10500073
  li t0,0x721800
  csrc mstatus,t0
  li t0,0x200800
  csrs mstatus,t0
  la t0,gate_2
  csrw mepc,t0
  mret
gate_2:
  wfi
  .word 0xffffffff
resume_2:
  li t0,1
  bne s10,t0,fail
  li s0,3
  li s10,0
  la s8,gate_3
  la s11,resume_3
  li s9,0x10500073
  li t0,0x721800
  csrc mstatus,t0
  li t0,0x0
  csrs mstatus,t0
  la t0,gate_3
  csrw mepc,t0
  mret
gate_3:
  wfi
  .word 0xffffffff
resume_3:
  li t0,1
  bne s10,t0,fail
  li t0,0x700000
  csrc mstatus,t0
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
gate_trap_handler:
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
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
