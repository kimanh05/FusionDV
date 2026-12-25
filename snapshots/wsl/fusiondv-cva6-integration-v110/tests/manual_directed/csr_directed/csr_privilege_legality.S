/* COV-038 FL-032/TP-019; COV-039 FL-040/TP-019. Case: csr_privilege_legality; exact expectations are preserved. */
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
  li t0,0x6000
  csrs mstatus,t0
  csrw fcsr,zero
  csrw pmpcfg0,zero
  li t0,0x24000000
  csrw pmpaddr0,t0
  li t0,15
  csrw pmpcfg0,t0
  la t0,illegal_handler
  csrw mtvec,t0
  li s0,1
  li s10,0
  la s8,site_1
  la s11,resume_1
  li s9,0xf1101073
site_1:
  csrw 0xf11,zero
  j lower_fail
resume_1:
  li t0,1
  bne s10,t0,fail
  li s0,2
  li s10,0
  la s8,site_2
  la s11,resume_2
  li s9,0x7ff02373
site_2:
  csrr t1,0x7ff
  j lower_fail
resume_2:
  li t0,1
  bne s10,t0,fail
  li s0,3
  li s10,0
  la s8,site_3
  la s11,resume_3
  li s9,0x7ff02373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_3
  csrw mepc,t0
  mret
enter_3:
site_3:
  csrr t1,0x7ff
  j lower_fail
resume_3:
  li t0,1
  bne s10,t0,fail
  li s0,4
  li s10,0
  la s8,site_4
  la s11,resume_4
  li s9,0xf1102373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_4
  csrw mepc,t0
  mret
enter_4:
site_4:
  csrr t1,0xf11
  j lower_fail
resume_4:
  li t0,1
  bne s10,t0,fail
  li s0,5
  li s10,0
  la s8,site_5
  la s11,resume_5
  li s9,0x34002373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_5
  csrw mepc,t0
  mret
enter_5:
site_5:
  csrr t1,0x340
  j lower_fail
resume_5:
  li t0,1
  bne s10,t0,fail
  li s0,6
  li s10,0
  la s8,site_6
  la s11,resume_6
  li s9,0xb0902373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_6
  csrw mepc,t0
  mret
enter_6:
site_6:
  csrr t1,0xb09
  j lower_fail
resume_6:
  li t0,1
  bne s10,t0,fail
  li s0,7
  li s10,0
  la s8,site_7
  la s11,resume_7
  li s9,0x7ff02373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_7
  csrw mepc,t0
  mret
enter_7:
site_7:
  csrr t1,0x7ff
  j lower_fail
resume_7:
  li t0,1
  bne s10,t0,fail
  li s0,8
  li s10,0
  la s8,site_8
  la s11,resume_8
  li s9,0xf1102373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_8
  csrw mepc,t0
  mret
enter_8:
site_8:
  csrr t1,0xf11
  j lower_fail
resume_8:
  li t0,1
  bne s10,t0,fail
  li s0,9
  li s10,0
  la s8,site_9
  la s11,resume_9
  li s9,0x34002373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_9
  csrw mepc,t0
  mret
enter_9:
site_9:
  csrr t1,0x340
  j lower_fail
resume_9:
  li t0,1
  bne s10,t0,fail
  li s0,10
  li s10,0
  la s8,site_10
  la s11,resume_10
  li s9,0xb0902373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_10
  csrw mepc,t0
  mret
enter_10:
site_10:
  csrr t1,0xb09
  j lower_fail
resume_10:
  li t0,1
  bne s10,t0,fail
  li s0,11
  li s10,0
  la s8,site_11
  la s11,resume_11
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_11
  csrw mepc,t0
  mret
enter_11:
  li t0,21
  csrw fflags,t0
  csrr t1,fflags
  bne t0,t1,lower_fail
site_11:
  .word 0xffffffff
resume_11:
  li t0,1
  bne s10,t0,fail
  li s0,12
  li s10,0
  la s8,site_12
  la s11,resume_12
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_12
  csrw mepc,t0
  mret
enter_12:
  li t0,21
  csrw fflags,t0
  csrr t1,fflags
  bne t0,t1,lower_fail
site_12:
  .word 0xffffffff
resume_12:
  li t0,1
  bne s10,t0,fail
  li a0,1
  j finish
.balign 4
illegal_handler:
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
lower_fail:
  .word 0xffffffff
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
