.section .text.init
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrwi fcsr, 0
 li t0, 0xffffffff5ed56107
 fmv.d.x f20, t0
.globl sqrt_rup
sqrt_rup:
 fsqrt.s f18, f20, rup
 csrr s0, fcsr
 csrr s1, frm
 csrr s2, fflags
 csrwi fcsr, 0
 li t0, 0x7ff8000000000000
 fmv.d.x f17, t0
 li t0, 0xda01c5028b3fdb00
 fmv.d.x f16, t0
.globl div_unboxed
 div_unboxed:
 fdiv.s f19, f17, f16, dyn
 csrr s3, fcsr
 csrr s4, frm
 csrr s5, fflags
 la t0, tohost
 li t1, 1
 sd t1, 0(t0)
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
