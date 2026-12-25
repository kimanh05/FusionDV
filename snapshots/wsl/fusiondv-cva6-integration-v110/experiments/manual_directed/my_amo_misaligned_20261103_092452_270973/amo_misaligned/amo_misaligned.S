/* COV-072 FL-065/TP-035. Case: amo_misaligned; explicit expected values unchanged. */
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
  la t0,misaligned_handler
  csrw mtvec,t0
  la s1,probe_data
  li s2,0x123456789abcdef
  li s3,0x1122334455667788
  sd s2,0(s1)
  sd s3,8(s1)
  addi s6,s1,1
  li s0,1
  li s10,0
  la s8,site_1
  la s9,resume_1
  li s7,37
site_1:
  amoadd.w t2,s7,(s6)
  j fail
resume_1:
  li t0,1
  bne s10,t0,fail
  ld t0,0(s1)
  bne t0,s2,fail
  ld t0,8(s1)
  bne t0,s3,fail
  li s0,2
  li s10,0
  la s8,site_2
  la s9,resume_2
  li s7,37
site_2:
  amoadd.d t2,s7,(s6)
  j fail
resume_2:
  li t0,1
  bne s10,t0,fail
  ld t0,0(s1)
  bne t0,s2,fail
  ld t0,8(s1)
  bne t0,s3,fail
  li a0,1
  j finish
.balign 4
misaligned_handler:
  bnez s10,fail
  csrr t0,mcause
  li t1,6
  bne t0,t1,fail
  csrr t0,mepc
  bne t0,s8,fail
  csrr t0,mtval
  bne t0,s6,fail
  li s10,1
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
.section .data,"aw",@progbits
.balign 16
probe_data: .zero 32
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
