.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 la t0, fail
 csrw mtvec, t0
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
 li t0, 0
 csrw frm, t0
 csrw fflags, zero
 li a7, 0xc1e0000000080000
 fmv.d.x fa5, a7
 fcvt.w.d a0, fa5, rtz
 csrr t3, fflags
 li t2, 0xffffffff80000000
 bne a0, t2, fail
 li t2, 0x1
 bne t3, t2, fail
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
