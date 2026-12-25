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
li x13, 0x9cc358463ab82df
li x14, 0x123a6727a41a05ec
li x15, 0x1975f2327924f089
li x16, 0xf70848b3506da3f2
li x17, 0xb26da73c70eadc6a
li x18, 0x3fd1357bf2f02b1f
li x19, 0x1ed76b0ed3de9068
li x20, 0x7df024754547e04f
li x8, 0xb3fbd999a40e247
fmv.d.x f13, x8
li x8, 0x5a8f2ecd1ab3fc73
fmv.d.x f14, x8
li x8, 0xdd65e5021ee4341c
fmv.d.x f15, x8
li x8, 0x5373599e687b7222
fmv.d.x f16, x8
li x8, 0x94c417383d90a312
fmv.d.x f17, x8
li x8, 0xbaed6dbc7eca0f10
fmv.d.x f18, x8
li x8, 0x2a15b2884ff117af
fmv.d.x f19, x8
li x8, 0x5154d750502b067d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x45853adb1b219d87
sd x10, 0(x9)
li x10, 0x98f461e4d607cef
sd x10, 8(x9)
li x10, 0x3c03f98cfb6d5c4c
sd x10, 16(x9)
li x10, 0x53cf743748bdbf13
sd x10, 24(x9)
li x10, 0x2ccf0c1d36ee40b
sd x10, 32(x9)
li x10, 0x242684e63af3bb49
sd x10, 40(x9)
li x10, 0xa937758e5b2d409a
sd x10, 48(x9)
li x10, 0xbf6337cd4283b811
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x18, x15, -1829
sll x16, x18, x19
fence.i
fsub.s f16, f18, f13, dyn
csrrs x19, fflags, x0
fsgnjn.d f20, f19, f14
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x20, x16, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x17, f16, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f15, f20, f20, dyn
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.s f14, f13, rdn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919069
c.swsp x20, 8(sp)
flt.s x17, f19, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x19, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x15, -692
fcvt.l.s x20, f13, rdn
csrrs x15, fflags, x0
c.subw x14, x15
fence.i
fsqrt.d f16, f16, dyn
csrrs x13, fflags, x0
fltq.s x18, f13, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x13, x18
fmsub.s f16, f19, f14, f16, dyn
csrrs x13, fflags, x0
fence.i
rem x18, x17, x14
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919051
c.sd x14, 0(x8)
li x11, 2415919050
sd x14, 5(x11)
fmaxm.d f15, f18, f20
csrrs x15, fflags, x0
c.ebreak
remu x17, x15, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x17
mulw x14, x20, x13
csrrwi x15, mscratch, 25
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x13, 0x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919063
lw x18, 7(x8)
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.s x17, f18, dyn
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 26
li x12, 2415919067
fld f16, 10(x12)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.lu.d x18, f18, rup
csrrs x20, fflags, x0
froundnx.d f13, f16, rne
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srli x15, 35
fcvt.l.s x18, f18, rne
csrrs x20, fflags, x0
c.srli x13, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919071
lw x18, 6(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x19, x17, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 15
remw x17, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919056
c.lw x15, 4(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f15, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 0(x12)
remu x16, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x19, x17
c.ebreak
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x14, 2450742559084121827
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, mtval2, x14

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
