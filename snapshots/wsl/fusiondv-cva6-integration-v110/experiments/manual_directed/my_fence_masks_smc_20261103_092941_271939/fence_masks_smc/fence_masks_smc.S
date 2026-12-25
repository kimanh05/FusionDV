/* COV-012 FL-013 TP-008: masks and post-FENCE.I visibility; no pre-fence stale requirement. */
.section .text.init,"ax",@progbits
.option norvc
.option norelax
.globl _start
_start:
  li s0,1
  fence i,i
  fence o,o
  fence r,r
  fence w,w
  fence rw,rw
  fence iorw,iorw
  li s0,2
  jal ra,patch_target
  li t0,1
  bne a1,t0,fail
  la t0,patch_target
  li t1,0x00200593
  sw t1,0(t0)
  fence rw,rw
  fence.i
  li s0,3
  jal ra,patch_target
  li t0,2
  bne a1,t0,fail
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
.balign 8
patch_target:
  addi a1,zero,1
  jalr zero,0(ra)
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.align 6
.globl fromhost
fromhost: .dword 0
