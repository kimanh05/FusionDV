/* COV-060/070: S-mode fetch denied by lowest NAPOT entry; exact cause1/PC/tval and nonexecution marker. */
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
  la t0,fault_handler
  csrw mtvec,t0
  la s1,probe_data
  li s2,0x123456789abcdef
  sd s2,0(s1)
  sd s2,64(s1)
  srli t0,s1,2
  ori t0,t0,3
  csrw pmpaddr0,t0
  li t0,0x24000000
  csrw pmpaddr7,t0
  li s0,1
  li s10,0
  li s3,1
  mv s6,s1
  li t0,0x02a00b93
  sw t0,0(s1)
  fence rw,rw
  fence.i
  li t0,0x0f0000000000001b
  csrw pmpcfg0,t0
  mv s8,s1
  la s9,resume
  li s7,0
  li t0,0x21800
  csrc mstatus,t0
  li t0,0x800
  csrs mstatus,t0
  csrw mepc,s1
  mret
  j fail
resume:
  bnez s7,fail
  li t0,1
  bne s10,t0,fail
  csrw pmpcfg0,zero
  li a0,1
  j finish
fail:
  li t0,0x20000
  csrc mstatus,t0
  slli a0,s0,1
  ori a0,a0,1
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
.balign 4
fault_handler:
  li t0,0x20000
  csrc mstatus,t0
  bnez s10,fail
  csrr t0,mcause
  bne t0,s3,fail
  csrr t0,mepc
  bne t0,s8,fail
  csrr t0,mtval
  bne t0,s6,fail
  li s10,1
  csrw mepc,s9
  li t0,0x1800
  csrs mstatus,t0
  mret
.section .data,"aw",@progbits
.balign 128
probe_data: .zero 128
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
