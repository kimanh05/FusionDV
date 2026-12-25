.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
 li t0, 0x3ff8000000000000
 fmv.d.x ft1, t0
 fcvt.s.d ft0, ft1
 fmv.x.w t1, ft0
 li t2, 0x3fc00000
 bne t1, t2, fail
 csrr t3, fflags
 bnez t3, fail
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
