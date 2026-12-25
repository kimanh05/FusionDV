/* COV-048 FL-041/TP-025; COV-049 FL-042/TP-025. Case: wfi_s_pending; no interrupt trap expected. */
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
  csrw satp,zero
  csrw pmpcfg0,zero
  li t0,0x24000000
  csrw pmpaddr0,t0
  li t0,15
  csrw pmpcfg0,t0
  li t0,2
  csrw mideleg,t0
  csrs mip,t0
  csrw mie,t0
  la t0,s_mode
  csrw mepc,t0
  li t0,0x800
  csrs mstatus,t0
  la t0,return_handler
  csrw mtvec,t0
  li s7,0
  mret
s_mode:
  csrr t1,sip
  li t0,2
  bne t1,t0,s_fail
  wfi
  li s7,42
  csrr t1,sip
  bne t1,t0,s_fail
  csrc sip,t0
  csrr t1,sip
  bnez t1,s_fail
sentinel:
  .word 0xffffffff
s_fail:
  .word 0xffffffff
.balign 4
return_handler:
  csrr t0,mcause
  li t1,2
  bne t0,t1,fail
  csrr t0,mepc
  la t1,sentinel
  bne t0,t1,fail
  csrr t0,mtval
  li t1,0xffffffff
  bne t0,t1,fail
  li t0,42
  bne s7,t0,fail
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
