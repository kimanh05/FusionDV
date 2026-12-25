/* COV-028/030 FL-022/024 TP-014/015: FCLASS D special values and exact FS-Off illegal traps. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  li t0,0x6000
  csrs mstatus,t0
  csrw fcsr,zero
  li s0,1
  li t0,0x7ff0000000000000
  fmv.d.x f0,t0
  fclass.d t1,f0
  li t2,128
  bne t1,t2,fail
  csrr t1,fflags
  bnez t1,fail
  li s0,2
  li t0,0xfff0000000000000
  fmv.d.x f0,t0
  fclass.d t1,f0
  li t2,1
  bne t1,t2,fail
  csrr t1,fflags
  bnez t1,fail
  li s0,3
  li t0,0x7ff0000000000001
  fmv.d.x f0,t0
  fclass.d t1,f0
  li t2,256
  bne t1,t2,fail
  csrr t1,fflags
  bnez t1,fail
  la t0,fp_off_handler
  csrw mtvec,t0
  li t0,0x6000
  csrc mstatus,t0
  li s0,4
  li s10,0
  la s8,off_4
  la s11,resume_4
  li s9,0x2000053
off_4:
  fadd.d f0,f0,f0,rne
  j fail
resume_4:
  li t0,1
  bne s10,t0,fail
  li s0,5
  li s10,0
  la s8,off_5
  la s11,resume_5
  li s9,0x102373
off_5:
  csrr t1,fflags
  j fail
resume_5:
  li t0,1
  bne s10,t0,fail
  li s0,6
  li s10,0
  la s8,off_6
  la s11,resume_6
  li s9,0x302373
off_6:
  csrr t1,fcsr
  j fail
resume_6:
  li t0,1
  bne s10,t0,fail
  li a0,1
  j finish
.balign 4
fp_off_handler:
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
