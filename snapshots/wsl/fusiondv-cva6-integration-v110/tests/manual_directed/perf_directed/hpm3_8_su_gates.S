/* COV-089 FL-082/TP-046. Case: hpm3_8_su_gates; exact expectations are preserved. */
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
  csrw 0x323,zero
  csrw 0x324,zero
  csrw 0x325,zero
  csrw 0x326,zero
  csrw 0x327,zero
  csrw 0x328,zero
  li t0,0
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,1
  li s10,0
  la s8,site_1
  la s11,resume_1
  li s9,0xc0302373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_1
  csrw mepc,t0
  mret
enter_1:
site_1:
  csrr t1,0xc03
  j lower_fail
resume_1:
  li t0,1
  bne s10,t0,fail
  li t0,8
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,2
  li s10,0
  la s8,site_2
  la s11,resume_2
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_2
  csrw mepc,t0
  mret
enter_2:
  csrr t1,0xc03
  bnez t1,lower_fail
site_2:
  .word 0xffffffff
resume_2:
  li t0,1
  bne s10,t0,fail
  li t0,8
  csrw mcounteren,t0
  li t0,8
  csrw scounteren,t0
  li s0,3
  li s10,0
  la s8,site_3
  la s11,resume_3
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_3
  csrw mepc,t0
  mret
enter_3:
  csrr t1,0xc03
  bnez t1,lower_fail
site_3:
  .word 0xffffffff
resume_3:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,8
  csrw scounteren,t0
  li s0,4
  li s10,0
  la s8,site_4
  la s11,resume_4
  li s9,0xc0302373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_4
  csrw mepc,t0
  mret
enter_4:
site_4:
  csrr t1,0xc03
  j lower_fail
resume_4:
  li t0,1
  bne s10,t0,fail
  li t0,8
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,5
  li s10,0
  la s8,site_5
  la s11,resume_5
  li s9,0xc0302373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_5
  csrw mepc,t0
  mret
enter_5:
site_5:
  csrr t1,0xc03
  j lower_fail
resume_5:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,6
  li s10,0
  la s8,site_6
  la s11,resume_6
  li s9,0xc0402373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_6
  csrw mepc,t0
  mret
enter_6:
site_6:
  csrr t1,0xc04
  j lower_fail
resume_6:
  li t0,1
  bne s10,t0,fail
  li t0,16
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,7
  li s10,0
  la s8,site_7
  la s11,resume_7
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_7
  csrw mepc,t0
  mret
enter_7:
  csrr t1,0xc04
  bnez t1,lower_fail
site_7:
  .word 0xffffffff
resume_7:
  li t0,1
  bne s10,t0,fail
  li t0,16
  csrw mcounteren,t0
  li t0,16
  csrw scounteren,t0
  li s0,8
  li s10,0
  la s8,site_8
  la s11,resume_8
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_8
  csrw mepc,t0
  mret
enter_8:
  csrr t1,0xc04
  bnez t1,lower_fail
site_8:
  .word 0xffffffff
resume_8:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,16
  csrw scounteren,t0
  li s0,9
  li s10,0
  la s8,site_9
  la s11,resume_9
  li s9,0xc0402373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_9
  csrw mepc,t0
  mret
enter_9:
site_9:
  csrr t1,0xc04
  j lower_fail
resume_9:
  li t0,1
  bne s10,t0,fail
  li t0,16
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,10
  li s10,0
  la s8,site_10
  la s11,resume_10
  li s9,0xc0402373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_10
  csrw mepc,t0
  mret
enter_10:
site_10:
  csrr t1,0xc04
  j lower_fail
resume_10:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,11
  li s10,0
  la s8,site_11
  la s11,resume_11
  li s9,0xc0502373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_11
  csrw mepc,t0
  mret
enter_11:
site_11:
  csrr t1,0xc05
  j lower_fail
resume_11:
  li t0,1
  bne s10,t0,fail
  li t0,32
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,12
  li s10,0
  la s8,site_12
  la s11,resume_12
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_12
  csrw mepc,t0
  mret
enter_12:
  csrr t1,0xc05
  bnez t1,lower_fail
site_12:
  .word 0xffffffff
resume_12:
  li t0,1
  bne s10,t0,fail
  li t0,32
  csrw mcounteren,t0
  li t0,32
  csrw scounteren,t0
  li s0,13
  li s10,0
  la s8,site_13
  la s11,resume_13
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_13
  csrw mepc,t0
  mret
enter_13:
  csrr t1,0xc05
  bnez t1,lower_fail
site_13:
  .word 0xffffffff
resume_13:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,32
  csrw scounteren,t0
  li s0,14
  li s10,0
  la s8,site_14
  la s11,resume_14
  li s9,0xc0502373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_14
  csrw mepc,t0
  mret
enter_14:
site_14:
  csrr t1,0xc05
  j lower_fail
resume_14:
  li t0,1
  bne s10,t0,fail
  li t0,32
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,15
  li s10,0
  la s8,site_15
  la s11,resume_15
  li s9,0xc0502373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_15
  csrw mepc,t0
  mret
enter_15:
site_15:
  csrr t1,0xc05
  j lower_fail
resume_15:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,16
  li s10,0
  la s8,site_16
  la s11,resume_16
  li s9,0xc0602373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_16
  csrw mepc,t0
  mret
enter_16:
site_16:
  csrr t1,0xc06
  j lower_fail
resume_16:
  li t0,1
  bne s10,t0,fail
  li t0,64
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,17
  li s10,0
  la s8,site_17
  la s11,resume_17
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_17
  csrw mepc,t0
  mret
enter_17:
  csrr t1,0xc06
  bnez t1,lower_fail
site_17:
  .word 0xffffffff
resume_17:
  li t0,1
  bne s10,t0,fail
  li t0,64
  csrw mcounteren,t0
  li t0,64
  csrw scounteren,t0
  li s0,18
  li s10,0
  la s8,site_18
  la s11,resume_18
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_18
  csrw mepc,t0
  mret
enter_18:
  csrr t1,0xc06
  bnez t1,lower_fail
site_18:
  .word 0xffffffff
resume_18:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,64
  csrw scounteren,t0
  li s0,19
  li s10,0
  la s8,site_19
  la s11,resume_19
  li s9,0xc0602373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_19
  csrw mepc,t0
  mret
enter_19:
site_19:
  csrr t1,0xc06
  j lower_fail
resume_19:
  li t0,1
  bne s10,t0,fail
  li t0,64
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,20
  li s10,0
  la s8,site_20
  la s11,resume_20
  li s9,0xc0602373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_20
  csrw mepc,t0
  mret
enter_20:
site_20:
  csrr t1,0xc06
  j lower_fail
resume_20:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,21
  li s10,0
  la s8,site_21
  la s11,resume_21
  li s9,0xc0702373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_21
  csrw mepc,t0
  mret
enter_21:
site_21:
  csrr t1,0xc07
  j lower_fail
resume_21:
  li t0,1
  bne s10,t0,fail
  li t0,128
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,22
  li s10,0
  la s8,site_22
  la s11,resume_22
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_22
  csrw mepc,t0
  mret
enter_22:
  csrr t1,0xc07
  bnez t1,lower_fail
site_22:
  .word 0xffffffff
resume_22:
  li t0,1
  bne s10,t0,fail
  li t0,128
  csrw mcounteren,t0
  li t0,128
  csrw scounteren,t0
  li s0,23
  li s10,0
  la s8,site_23
  la s11,resume_23
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_23
  csrw mepc,t0
  mret
enter_23:
  csrr t1,0xc07
  bnez t1,lower_fail
site_23:
  .word 0xffffffff
resume_23:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,128
  csrw scounteren,t0
  li s0,24
  li s10,0
  la s8,site_24
  la s11,resume_24
  li s9,0xc0702373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_24
  csrw mepc,t0
  mret
enter_24:
site_24:
  csrr t1,0xc07
  j lower_fail
resume_24:
  li t0,1
  bne s10,t0,fail
  li t0,128
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,25
  li s10,0
  la s8,site_25
  la s11,resume_25
  li s9,0xc0702373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_25
  csrw mepc,t0
  mret
enter_25:
site_25:
  csrr t1,0xc07
  j lower_fail
resume_25:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,26
  li s10,0
  la s8,site_26
  la s11,resume_26
  li s9,0xc0802373
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_26
  csrw mepc,t0
  mret
enter_26:
site_26:
  csrr t1,0xc08
  j lower_fail
resume_26:
  li t0,1
  bne s10,t0,fail
  li t0,256
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,27
  li s10,0
  la s8,site_27
  la s11,resume_27
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,2048
  csrs mstatus,t0
  la t0,enter_27
  csrw mepc,t0
  mret
enter_27:
  csrr t1,0xc08
  bnez t1,lower_fail
site_27:
  .word 0xffffffff
resume_27:
  li t0,1
  bne s10,t0,fail
  li t0,256
  csrw mcounteren,t0
  li t0,256
  csrw scounteren,t0
  li s0,28
  li s10,0
  la s8,site_28
  la s11,resume_28
  li s9,0xffffffff
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_28
  csrw mepc,t0
  mret
enter_28:
  csrr t1,0xc08
  bnez t1,lower_fail
site_28:
  .word 0xffffffff
resume_28:
  li t0,1
  bne s10,t0,fail
  li t0,0
  csrw mcounteren,t0
  li t0,256
  csrw scounteren,t0
  li s0,29
  li s10,0
  la s8,site_29
  la s11,resume_29
  li s9,0xc0802373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_29
  csrw mepc,t0
  mret
enter_29:
site_29:
  csrr t1,0xc08
  j lower_fail
resume_29:
  li t0,1
  bne s10,t0,fail
  li t0,256
  csrw mcounteren,t0
  li t0,0
  csrw scounteren,t0
  li s0,30
  li s10,0
  la s8,site_30
  la s11,resume_30
  li s9,0xc0802373
  li t0,0x721800
  csrc mstatus,t0
  li t0,0
  csrs mstatus,t0
  la t0,enter_30
  csrw mepc,t0
  mret
enter_30:
site_30:
  csrr t1,0xc08
  j lower_fail
resume_30:
  li t0,1
  bne s10,t0,fail
  csrw mcounteren,zero
  csrw scounteren,zero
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
