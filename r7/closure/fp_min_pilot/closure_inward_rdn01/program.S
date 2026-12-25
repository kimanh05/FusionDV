.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li a0, 0
 li t3, 0
 la t0, unexpected_trap
 csrw mtvec, t0
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
 li a7, 0xc1dffffffff00000
 fmv.d.x fa5, a7
 fcvt.w.d a0, fa5, rdn
 csrr t3, fflags
 li t2, 0xffffffff80000000
 bne a0, t2, result_mismatch
 li t2, 1
 bne t3, t2, fflags_mismatch
 li s0, 0
 j diagnostic
result_mismatch:
 li s0, 1
 j diagnostic
fflags_mismatch:
 li s0, 2
 j diagnostic
.balign 4
unexpected_trap:
 li s0, 3
diagnostic:
 csrr s1, mcause
 csrr s2, mepc
 csrr s3, mtval
 la t5, diagnostic_signature
 sd a0, 0(t5)
 sd t3, 8(t5)
 sd s1, 16(t5)
 sd s2, 24(t5)
 sd s3, 32(t5)
 sd s0, 40(t5)
 li t4, 1
 beqz s0, finish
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
.balign 8
diagnostic_signature: .zero 48
