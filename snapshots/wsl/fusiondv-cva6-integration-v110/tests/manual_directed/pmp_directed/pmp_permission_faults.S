/* COV-060 / COV-018: S/U PMP denied R/W/AMO and active-bank no-match; no LR tested. */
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
  li s3,5
  addi s6,s1,0
  li t0,0xf00000000000018
  csrw pmpcfg0,t0
  la s8,fault_site_1
  la s9,resume_1
  li s7,37
  li t0,0x21800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
fault_site_1:
  ld t2,0(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_1:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s1)
  bne t2,s2,fail
  ld t2,64(s1)
  bne t2,s2,fail
  li s0,2
  li s10,0
  li s3,5
  addi s6,s1,0
  li t0,0xf00000000000018
  csrw pmpcfg0,t0
  la s8,fault_site_2
  la s9,resume_2
  li s7,37
  li t0,0x21800
  csrc mstatus,t0
  li t0,0x20000
  csrs mstatus,t0
fault_site_2:
  ld t2,0(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_2:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s1)
  bne t2,s2,fail
  ld t2,64(s1)
  bne t2,s2,fail
  li s0,3
  li s10,0
  li s3,7
  addi s6,s1,0
  li t0,0xf00000000000018
  csrw pmpcfg0,t0
  la s8,fault_site_3
  la s9,resume_3
  li s7,37
  li t0,0x21800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
fault_site_3:
  sd s7,0(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_3:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s1)
  bne t2,s2,fail
  ld t2,64(s1)
  bne t2,s2,fail
  li s0,4
  li s10,0
  li s3,7
  addi s6,s1,0
  li t0,0xf00000000000018
  csrw pmpcfg0,t0
  la s8,fault_site_4
  la s9,resume_4
  li s7,37
  li t0,0x21800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
fault_site_4:
  amoadd.d t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_4:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s1)
  bne t2,s2,fail
  ld t2,64(s1)
  bne t2,s2,fail
  li s0,5
  li s10,0
  li s3,5
  addi s6,s1,64
  li t0,0x18
  csrw pmpcfg0,t0
  la s8,fault_site_5
  la s9,resume_5
  li s7,37
  li t0,0x21800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
fault_site_5:
  ld t2,0(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_5:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s1)
  bne t2,s2,fail
  ld t2,64(s1)
  bne t2,s2,fail
  li s0,6
  li s10,0
  li s3,5
  addi s6,s1,64
  li t0,0x18
  csrw pmpcfg0,t0
  la s8,fault_site_6
  la s9,resume_6
  li s7,37
  li t0,0x21800
  csrc mstatus,t0
  li t0,0x20000
  csrs mstatus,t0
fault_site_6:
  ld t2,0(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_6:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s1)
  bne t2,s2,fail
  ld t2,64(s1)
  bne t2,s2,fail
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
