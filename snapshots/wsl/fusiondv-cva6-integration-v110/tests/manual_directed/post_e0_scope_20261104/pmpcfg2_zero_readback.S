/* Post-E0: NR_PMP=8 still exposes pmpcfg2; absent entries read zero. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  la t0,fail
  csrw mtvec,t0
  csrr t0,pmpcfg2
  bnez t0,fail
  li t1,-1
  csrw pmpcfg2,t1
  csrr t0,pmpcfg2
  bnez t0,fail
  csrs pmpcfg2,t1
  csrr t0,pmpcfg2
  bnez t0,fail
  csrc pmpcfg2,t1
  csrr t0,pmpcfg2
  bnez t0,fail
  li a0,1
  j finish
fail:
  li a0,3
finish:
  la t0,tohost
  sd a0,0(t0)
  fence rw,rw
halt: j halt
.section .tohost,"aw",@progbits
.balign 64
.globl tohost
tohost: .dword 0
.balign 64
.globl fromhost
fromhost: .dword 0
