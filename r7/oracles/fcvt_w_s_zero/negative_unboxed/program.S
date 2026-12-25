.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
 csrw fflags, zero
 li a7, 0x0
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rne
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x0
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rtz
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x0
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rdn
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x0
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rup
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x0
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rmm
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x40b0000000000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rne
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x40b0000000000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rtz
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x40b0000000000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rdn
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x40b0000000000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rup
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x40b0000000000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rmm
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x80000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rne
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x80000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rtz
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x80000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rdn
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x80000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rup
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
 bne t3, t2, fail
 csrw fflags, zero
 li a7, 0x80000000
 fmv.d.x fa5, a7
 fcvt.w.s a0, fa5, rmm
 csrr t3, fflags
 li t2, 0x7fffffff
 bne a0, t2, fail
 li t2, 0x10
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
