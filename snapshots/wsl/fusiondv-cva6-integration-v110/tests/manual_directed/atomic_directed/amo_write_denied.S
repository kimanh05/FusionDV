/* COV-018 FL-017 TP-011: AMO W/D all aq/rl fault on R-only page, exact cause/PC/VA and unchanged data. No LR. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  csrw mie,zero
  csrw medeleg,zero
  li t0,0xe1800
  csrc mstatus,t0
  csrw satp,zero
  la t0,page_fault_handler
  csrw mtvec,t0
  csrw pmpcfg0,zero
  li t0,0x24000000
  csrw pmpaddr0,t0
  li t0,15
  csrw pmpcfg0,t0
  la s1,vm_root
  la s2,vm_l1
  la s3,vm_l0
  la s4,vm_data
  li s5,0x123456789abcdef
  sd s5,0(s4)
  li s6,0x40000000
  la t0,vm_l1
  srli t0,t0,12
  slli t0,t0,10
  ori t0,t0,1
  sd t0,8(s1)
  la t0,vm_l0
  srli t0,t0,12
  slli t0,t0,10
  ori t0,t0,1
  sd t0,0(s2)
  srli t0,s1,12
  li t1,0x8000000000000000
  or t0,t0,t1
  csrw satp,t0
  li s0,1
  li s10,0
  srli t0,s4,12
  slli t0,t0,10
  ori t0,t0,0xc3
  sd t0,0(s3)
  fence rw,rw
  sfence.vma x0,x0
  la s8,amo_site_1
  la s9,resume_1
  li s7,37
  li t0,0xe1800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
amo_site_1:
  amoadd.w t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_1:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s4)
  bne t2,s5,fail
  li s0,2
  li s10,0
  srli t0,s4,12
  slli t0,t0,10
  ori t0,t0,0xc3
  sd t0,0(s3)
  fence rw,rw
  sfence.vma x0,x0
  la s8,amo_site_2
  la s9,resume_2
  li s7,37
  li t0,0xe1800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
amo_site_2:
  amoadd.w.aq t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_2:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s4)
  bne t2,s5,fail
  li s0,3
  li s10,0
  srli t0,s4,12
  slli t0,t0,10
  ori t0,t0,0xc3
  sd t0,0(s3)
  fence rw,rw
  sfence.vma x0,x0
  la s8,amo_site_3
  la s9,resume_3
  li s7,37
  li t0,0xe1800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
amo_site_3:
  amoadd.w.rl t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_3:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s4)
  bne t2,s5,fail
  li s0,4
  li s10,0
  srli t0,s4,12
  slli t0,t0,10
  ori t0,t0,0xc3
  sd t0,0(s3)
  fence rw,rw
  sfence.vma x0,x0
  la s8,amo_site_4
  la s9,resume_4
  li s7,37
  li t0,0xe1800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
amo_site_4:
  amoadd.w.aqrl t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_4:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s4)
  bne t2,s5,fail
  li s0,5
  li s10,0
  srli t0,s4,12
  slli t0,t0,10
  ori t0,t0,0xc3
  sd t0,0(s3)
  fence rw,rw
  sfence.vma x0,x0
  la s8,amo_site_5
  la s9,resume_5
  li s7,37
  li t0,0xe1800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
amo_site_5:
  amoadd.d t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_5:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s4)
  bne t2,s5,fail
  li s0,6
  li s10,0
  srli t0,s4,12
  slli t0,t0,10
  ori t0,t0,0xc3
  sd t0,0(s3)
  fence rw,rw
  sfence.vma x0,x0
  la s8,amo_site_6
  la s9,resume_6
  li s7,37
  li t0,0xe1800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
amo_site_6:
  amoadd.d.aq t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_6:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s4)
  bne t2,s5,fail
  li s0,7
  li s10,0
  srli t0,s4,12
  slli t0,t0,10
  ori t0,t0,0xc3
  sd t0,0(s3)
  fence rw,rw
  sfence.vma x0,x0
  la s8,amo_site_7
  la s9,resume_7
  li s7,37
  li t0,0xe1800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
amo_site_7:
  amoadd.d.rl t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_7:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s4)
  bne t2,s5,fail
  li s0,8
  li s10,0
  srli t0,s4,12
  slli t0,t0,10
  ori t0,t0,0xc3
  sd t0,0(s3)
  fence rw,rw
  sfence.vma x0,x0
  la s8,amo_site_8
  la s9,resume_8
  li s7,37
  li t0,0xe1800
  csrc mstatus,t0
  li t0,0x20800
  csrs mstatus,t0
amo_site_8:
  amoadd.d.aqrl t2,s7,(s6)
  li t0,0x20000
  csrc mstatus,t0
  j fail
resume_8:
  li t0,1
  bne s10,t0,fail
  ld t2,0(s4)
  bne t2,s5,fail
  csrw satp,zero
  sfence.vma x0,x0
  li a0,1
  j finish
.balign 4
page_fault_handler:
  li t0,0x20000
  csrc mstatus,t0
  bnez s10,fail
  csrr t0,mcause
  li t1,15
  bne t0,t1,fail
  csrr t0,mepc
  bne t0,s8,fail
  csrr t0,mtval
  bne t0,s6,fail
  addi s10,s10,1
  csrw mepc,s9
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
.section .vmdata,"aw",@progbits
.balign 4096
vm_root: .zero 4096
vm_l1: .zero 4096
vm_l0: .zero 4096
vm_data: .zero 4096
