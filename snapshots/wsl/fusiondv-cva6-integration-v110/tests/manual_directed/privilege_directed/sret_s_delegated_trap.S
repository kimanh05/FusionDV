/* COV-041/042/043: SRET-to-S with MPRV=0 and S->S delegated illegal trap, then exact M misaligned-load return. */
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
  li s0,1
  li s7,0
  li s10,0
  li t0,4
  csrw medeleg,t0
  la t0,m_handler
  csrw mtvec,t0
  la t0,s_handler
  csrw stvec,t0
  li t0,0x721920
  csrc mstatus,t0
  li t0,0x920
  csrs mstatus,t0
  la t0,sret_target
  csrw sepc,t0
  la t0,sret_site
  csrw mepc,t0
  mret
sret_site:
  sret
  .word 0xffffffff
sret_target:
  li s7,42
delegated_site:
  .word 0xffffffff
  j fail
.balign 4
s_handler:
  csrr t0,scause
  li t1,2
  bne t0,t1,s_abort
  csrr t0,sepc
  la t1,delegated_site
  bne t0,t1,s_abort
  csrr t0,stval
  li t1,0xffffffff
  bne t0,t1,s_abort
  li s10,1
m_return_site:
  ld t2,1(zero)
s_abort:
  li s10,2
  ld t2,1(zero)
.balign 4
m_handler:
  csrr t0,mcause
  li t1,4
  bne t0,t1,fail
  csrr t0,mepc
  la t1,m_return_site
  bne t0,t1,fail
  csrr t0,mtval
  li t1,1
  bne t0,t1,fail
  li t0,1
  bne s10,t0,fail
  li t0,42
  bne s7,t0,fail
  csrw medeleg,zero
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
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
