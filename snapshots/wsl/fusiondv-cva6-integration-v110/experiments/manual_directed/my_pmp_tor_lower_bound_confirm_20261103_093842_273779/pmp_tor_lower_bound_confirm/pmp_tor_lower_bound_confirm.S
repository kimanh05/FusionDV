/* COV-061 FL-054/TP-030. Case: pmp_tor_lower_bound_confirm; checks locked TOR cfg and upper bound before lower-bound write; exact expectations are preserved. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  li s0,1
  csrw pmpcfg0,zero
  la t0,fail
  csrw mtvec,t0
  la s1,bounds
  srli s2,s1,2
  csrw pmpaddr5,s2
  addi s3,s2,16
  csrw pmpaddr6,s3
  li t0,0x0089000000000000
  csrw pmpcfg0,t0
  csrr t0,pmpcfg0
  li t1,0x0089000000000000
  bne t0,t1,fail
  csrr t0,pmpaddr6
  bne t0,s3,fail
  csrr t0,pmpaddr5
  bne t0,s2,fail
  li s0,2
  addi t0,s2,8
  csrw pmpaddr5,t0
  csrr t1,pmpaddr5
  bne t1,s2,fail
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
.section .data,"aw",@progbits
.balign 64
bounds: .zero 64
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
