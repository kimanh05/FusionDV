    .section .text
    .globl   _start

_start:
    la       t0, trap_handler
    csrw     mtvec, t0

    csrr     t0, mstatus
    li       t1, 0x00003000         # enable FPU (FS = 0b11)
    or       t0, t0, t1
    csrw     mstatus, t0
    csrw     fcsr, x0               # clear floating-point status

    j        user_code

user_code:
li x13, 0x697240f582aac2a0
li x14, 0x3e6700ba4e87cce8
li x15, 0x18c3d19b6b7c9c6d
li x16, 0x773a2e4d9bf2eb79
li x17, 0xa93bc9025aad508b
li x18, 0xefad8b5accadefe4
li x19, 0x9917276f99512076
li x20, 0xe29d1f78f94af011
li x8, 0xb60d4cff7113ee5e
fmv.d.x f13, x8
li x8, 0x6aa9468ca4a8c787
fmv.d.x f14, x8
li x8, 0x755c51980bdf79cc
fmv.d.x f15, x8
li x8, 0x42e3336187a6d107
fmv.d.x f16, x8
li x8, 0xe9b4afc96c83e103
fmv.d.x f17, x8
li x8, 0xa7a0ebb67200893b
fmv.d.x f18, x8
li x8, 0x473e59c556d52d2e
fmv.d.x f19, x8
li x8, 0x9ca05fddd0adf9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe1bfe19828dd55ea
sd x10, 0(x9)
li x10, 0xa7863dda5c27a5d5
sd x10, 8(x9)
li x10, 0xa510b38e67bded1b
sd x10, 16(x9)
li x10, 0x65d007ac93dde714
sd x10, 24(x9)
li x10, 0x437ab2e3427bb96e
sd x10, 32(x9)
li x10, 0xd9153e76eee1b51
sd x10, 40(x9)
li x10, 0x6921fc5ecfd80975
sd x10, 48(x9)
li x10, 0xcfad78ca5c9e1b4b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.w x17, f17
csrrs x14, fflags, x0
fcvt.s.w f18, x15, dyn
csrrs x17, fflags, x0
c.mv x20, x18
srli x18, x15, 15
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x16
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 2(x11)
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x17, x20
c.ebreak
csrrci x15, dscratch1, 10
remu x17, x18, x15
rem x14, x18, x13
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, -22
fcvt.lu.d x17, f19, rne
csrrs x14, fflags, x0
lui x16, 1044480
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x14, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919065
ld x20, 12(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x14, x13, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x14
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x19, -629
fcvt.s.w f19, x18, rtz
csrrs x19, fflags, x0
sll x17, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x14, 14
li x11, 2415919049
ld x20, 3(x11)
remuw x19, x18, x13
fence.i
fmin.s f20, f19, f13
csrrs x19, fflags, x0
flt.d x14, f15, f15
csrrs x13, fflags, x0
fmsub.s f17, f18, f19, f14, dyn
csrrs x17, fflags, x0
fmv.x.w x20, f19
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x11, 2415919033
fsd f18, 3(x11)
csrrs x15, fflags, x0
subw x18, x16, x14
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 16(x11)
csrrci x16, dscratch0, 12
c.mv x20, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.d.x f19, x18
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fsub.s f18, f13, f16, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f15, f14, f18
csrrs x16, fflags, x0
add x13, x15, x15
fence.i
fsgnjn.s f15, f18, f16
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x10)
fli.s f13, 0.4375
csrrs x13, fflags, x0
c.li x20, 18
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, dyn
csrrs x14, fflags, x0
c.nop
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x18, x17, x14
fence.i
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x20, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fltq.s x17, f17, f14
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rne
csrrs x14, fflags, x0
fcvt.lu.d x13, f20, dyn
csrrs x14, fflags, x0
mulw x19, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x14, x18, x13
li x15, -3385414536141116939
csrrc x19, mtval, x15
fmax.d f17, f14, f16
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x14
c.add x19, x16
srliw x19, x14, 9

exit:
    li       t0, 1                  # always report success (exit code 0)
    la       t1, tohost
    sd       t0, 0(t1)
1:
    j        1b

    .align   2
trap_handler:
    csrr     t0, mepc               # offending PC
    csrr     t1, mcause             # trap cause
    slli     t5, t1, 1              # clear interrupt bit -> synchronous cause only
    srli     t1, t5, 1

    li       t2, 2                  # default length (compressed)
    li       t3, 2                  # illegal instruction -> mtval holds encoding
    beq      t1, t3, use_mtval
    li       t3, 1                  # instruction access fault
    beq      t1, t3, update_mepc
    li       t3, 12                 # instruction page fault
    beq      t1, t3, update_mepc

    lhu      t4, 0(t0)              # fetch lower half-word of instruction
    j        decode_length

use_mtval:
    csrr     t4, mtval              # mtval contains the faulting instruction

decode_length:
    andi     t4, t4, 3
    li       t3, 3
    bne      t4, t3, compressed_len
    li       t2, 4                  # standard 32-bit instruction
    j        update_mepc

compressed_len:
    li       t2, 2                  # compressed instruction

update_mepc:
    add      t0, t0, t2             # skip offending instruction
    csrw     mepc, t0
    csrw     mcause, x0
    csrw     mtval, x0
    csrw     mip, x0
    mret

    .section .tohost,"aw",@progbits
    .align   6
    .globl   tohost
    .globl   fromhost
tohost:
    .dword  0
fromhost:
    .dword  0
