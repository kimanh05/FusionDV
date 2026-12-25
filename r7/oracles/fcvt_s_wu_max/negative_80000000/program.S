.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, rne
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 0
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, rtz
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 1
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, rdn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 2
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, rup
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 3
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, rmm
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 4
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, rne
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 0
 csrw frm, t0
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, rtz
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 1
 csrw frm, t0
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, rdn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 2
 csrw frm, t0
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, rup
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 3
 csrw frm, t0
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, rmm
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 4
 csrw frm, t0
 csrw fflags, zero
 li a7, 0xffffffff80000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, rne
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 0
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, rtz
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 1
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, rdn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 2
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, rup
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 3
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 csrw frm, zero
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, rmm
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
 bne t3, t2, fail
 li t0, 4
 csrw frm, t0
 csrw fflags, zero
 li a7, 0x1234567880000000
 fcvt.s.wu fa4, a7, dyn
 csrr t3, fflags
 fmv.x.d t1, fa4
 li t2, 0xffffffff4f000000
 bne t1, t2, fail
 li t2, 0x0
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
