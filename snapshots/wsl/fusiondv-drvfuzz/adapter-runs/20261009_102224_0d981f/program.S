    .section .text
    .globl  _start

_start:
    la      t0, trap_handler
    csrw    mtvec, t0

    csrr    t0, mstatus
    li      t1, 0x00003000       # set FS field to Dirty (0b11) so FP regs usable
    or      t0, t0, t1
    csrw    mstatus, t0
    csrw    fcsr, x0             # clear floating-point status
    csrw    mscratch, x0         # clear mscratch

    # Open up PMP: a single NAPOT covers the full address space, allowing S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0
    
    j       user_code

user_code:
li x13, 0x3fe42ee8a5a9971e
li x14, 0x6f2c6959984ddb4e
li x15, 0x229701d9bb154d6c
li x16, 0x5f7f583ed9127fa5
li x17, 0x80f477e710eef5fb
li x18, 0xed75e4099b1e4392
li x19, 0xaa41531ed84eab05
li x20, 0xd64b01e8ea94b9a3
li x8, 0xcb337f9502aa98f9
fmv.d.x f13, x8
li x8, 0xc492d372006c882f
fmv.d.x f14, x8
li x8, 0xe2f910a7f2f7102b
fmv.d.x f15, x8
li x8, 0x7a556e0dedf5d12c
fmv.d.x f16, x8
li x8, 0x5b5c01543f0d9a24
fmv.d.x f17, x8
li x8, 0xcffdcf0579003298
fmv.d.x f18, x8
li x8, 0x25c98d181f1b44a3
fmv.d.x f19, x8
li x8, 0x675f6fea2ea4515
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3b08b0d3a4024cf4
sd x10, 0(x9)
li x10, 0x3be5463bed33f8cb
sd x10, 8(x9)
li x10, 0x86c8fb885b225fc2
sd x10, 16(x9)
li x10, 0xfbacdc26f05520d0
sd x10, 24(x9)
li x10, 0x86d35aa8be3ba318
sd x10, 32(x9)
li x10, 0x3f90af6334b14939
sd x10, 40(x9)
li x10, 0x6b2c656d48797bb
sd x10, 48(x9)
li x10, 0x171062bccfc82792
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.l.d x20, f18, dyn
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f20, 0.375
csrrs x13, fflags, x0
sraw x18, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x20, fflags, x0
li x10, 2415919053
amoor.d x16, x18, (x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x13, x18, 1639
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x17, 15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x16, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x16
fleq.d x18, f13, f13
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x13, x14, (x10)
fminm.d f19, f13, f20
csrrs x15, fflags, x0
fltq.s x20, f19, f13
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x14, x16
fdiv.s f17, f20, f20, dyn
csrrs x18, fflags, x0
or x17, x14, x16
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x11)
csrrs x14, fflags, x0
add x18, x14, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x13, -1822
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x20, fflags, x0
li x15, 26
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x17, fflags, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, rmm
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x15
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 15(x8)
c.srai x15, 62
bexti x15, x13, 25
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2415919064
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x20, (x8)
li x2, 2415919041
c.sdsp x16, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8166875139345625661 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 149552905230283925 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addi x18, -3
fsqrt.d f17, f19, rne
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add.uw x13, x20, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 53
c.srli x14, 26
fmsub.s f19, f13, f16, f17, rmm
csrrs x14, fflags, x0
clzw x13, x20
li x9, 2415919037
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x17, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
slli.uw x17, x17, 33
fmul.d f15, f13, f15, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x13, fflags, x0
c.mv x13, x13
fround.s f15, f18, dyn
csrrs x19, fflags, x0
li x8, 2415919057
amomin.d x14, x15, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x16, x17, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x13, x14, x19
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 2(x11)
fcvt.s.l f15, x18, rdn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 12(x8)
c.andi x14, 3
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x20, 33
fcvt.l.d x20, f18, rne
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f19, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x20, f17, f20
csrrs x16, fflags, x0
fltq.d x17, f19, f17
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x15
fltq.s x17, f18, f16
csrrs x17, fflags, x0
fminm.d f20, f20, f20
csrrs x14, fflags, x0
sll x17, x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.d f19, f18, f13, dyn
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f15, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x14
fleq.s x20, f19, f20
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x13, 0xfffff
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 11(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 12(x8)
csrrs x16, fflags, x0
fence.i
bclr x20, x18, x19
fadd.s f20, f15, f15, rup
csrrs x14, fflags, x0
flt.d x13, f15, f15
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x17, 29
fclass.d x15, f20
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x14, x13, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fcvt.w.s x13, f15, dyn
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 17
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 7(x11)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 0(x10)
fsqrt.d f19, f19, rup
csrrs x13, fflags, x0
srliw x17, x14, 26
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fltq.d x20, f17, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x10, 2415919053
amoswap.w.rl x13, x16, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x20, x20, 22
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 15(x9)
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x13, x17
fli.d f15, 8.0
csrrs x20, fflags, x0
fmul.d f18, f13, f14, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
fminm.d f17, f18, f15
csrrs x18, fflags, x0
fence w, io
lui x20, 241664
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x13, 176128
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x13, f18, dyn
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
clzw x20, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 3
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x14, x20
fence.i
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 3(x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.s f18, f17
csrrs x15, fflags, x0
fltq.d x14, f17, f16
csrrs x17, fflags, x0
fmaxm.s f16, f19, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x19
fence o, i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x14, x14
c.subw x13, x13
li x8, 2415919042
amoswap.d.rl x20, x13, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x18, 49152
li x17, -1 # SDModel boundary_value: integer boundary operand
binvi x16, x17, 57
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, rdn
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
csrrwi x20, mtval, 25
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
sltiu x13, x13, -805
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 13(x10)
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x19, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 32
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x15
sh1add x20, x19, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x17, -525
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 7(x12)
li x12, 2415919064
amoswap.d x15, x15, (x12)
c.xor x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x20, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x16, x17
fsqrt.s f15, f18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x13
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x9, 2415919064
lbu x14, 4(x9)
fmin.s f20, f20, f16
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x13
fmul.s f17, f19, f15, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x14, x13, x20
csrrwi x17, cycle, 30
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x14, x13, (x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x16, x20, (x8)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x17, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
c.li x18, -25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x20, x16
and x13, x13, x14
froundnx.d f13, f17, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x18
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 29
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x19
fsgnj.s f13, f16, f14
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x15, x14
li x2, 2415919037
c.lwsp x20, 0(sp)
fleq.d x18, f19, f16
csrrs x15, fflags, x0
cpop x18, x14
fence.tso
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 14(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x16
li x10, 2415919064
lh x18, 13(x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 16(x9)
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3715129377 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1359439008 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
li x14, 2489732383193947875
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch1, x14
li x10, 2415919061
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x18, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x18, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x15, 13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 12(sp)
fence.i
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 14(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, 28
fmsub.s f15, f14, f18, f15, rtz
csrrs x17, fflags, x0
fmaxm.s f16, f18, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, dyn
csrrs x13, fflags, x0
li x10, 2415919043
amomaxu.w.rl x20, x20, (x10)
li x8, 2415919035
sb x17, 10(x8)
li x19, 4732999916570354129
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x19, time, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x13, x19
li x10, 2415919044
lwu x19, 8(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x14, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x16, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f14, f19, f19, f14, dyn
csrrs x17, fflags, x0
froundnx.d f14, f14, rtz
csrrs x18, fflags, x0
fence.i
li x10, 2415919072
amoand.w.aqrl x16, x14, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x18, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8935439615771159258 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5071982391541095869 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 29
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x14, x18, 351
c.xor x13, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f17, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
andi x14, x19, -1241
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x16, -1080
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.wu.s x16, f18, rne
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x18
fcvt.d.lu f16, x13, dyn
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x13
fmadd.s f16, f19, f18, f19, rne
csrrs x13, fflags, x0
remuw x15, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x15, x15
li x10, 2415919067
fsd f15, 12(x10)
csrrs x19, fflags, x0
add.uw x14, x17, x15
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 3(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x14, x16, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x16, (x9)
fmv.x.w x14, f18
csrrs x14, fflags, x0
li x10, 2415919060
amomin.w.rl x18, x14, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x16, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x19, fflags, x0
sext.h x17, x16
fmv.x.d x16, f16
csrrs x19, fflags, x0
fmsub.s f17, f17, f20, f20, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x13, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x15
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 12(x10)
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clz x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x12)
c.li x17, 10
fnmadd.s f14, f13, f20, f17, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraw x16, x16, x15
fmaxm.d f16, f18, f14
csrrs x14, fflags, x0
c.addi16sp sp, 16
fmaxm.s f13, f13, f14
csrrs x14, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 9(x9)
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 1(x11)
csrrs x18, fflags, x0
li x19, -5458794703638497150
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x14, time, x19
fmsub.s f19, f13, f18, f17, rdn
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x16, -1214
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x18, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fminm.s f20, f17, f14
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 23
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 4(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f14, f16, f18, dyn
csrrs x17, fflags, x0
fmaxm.d f20, f20, f20
csrrs x15, fflags, x0
c.li x16, -11
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 11(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x17, x19, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x14, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, 1315
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x13, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 630
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f19, f14, f18
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x18, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x17, f20
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 3(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
clz x19, x15
fsub.s f20, f13, f20, rmm
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sra x16, x17, x16
fcvt.w.s x18, f20, rdn
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x19, x14
flt.s x17, f13, f14
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x16, x13, x14
fclass.s x16, f18
csrrs x15, fflags, x0
fnmadd.s f13, f20, f14, f15, rmm
csrrs x16, fflags, x0
fmaxm.d f16, f17, f13
csrrs x20, fflags, x0
fleq.d x19, f15, f13
csrrs x16, fflags, x0
li x11, 2415919044
amoswap.w.aqrl x19, x20, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x15, 1762
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, 1241
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x13, -25
c.addiw x17, 13
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 20
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 13(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x14, x20, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x18
mulhsu x20, x15, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, -13
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x18, x16, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x16, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x17, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x17, x20, -1061
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x20, x20, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rtz
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -2
fence.i
bclr x16, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x19
fsgnjn.d f18, f14, f18
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x16, -1705
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x19, x20, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 3(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 23
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x19
and x18, x13, x16
li x9, 2415919055
amomax.d x14, x13, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
min x19, x15, x20
lui x16, 20480
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x19, 4
li x15, -1 # SDModel boundary_value: integer boundary operand
max x19, x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x20, x15
feq.d x16, f19, f13
csrrs x18, fflags, x0
li x17, -9223372036854775786
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, mcause, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 35
li x11, 2415919061
amoor.w.aq x19, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f15, 0x1.0p-4
csrrs x19, fflags, x0
fleq.s x17, f20, f14
csrrs x14, fflags, x0
li x11, 2415919050
amoswap.w.rl x16, x13, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
add x20, x14, x15
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 13(x12)
li x8, 2415919063
amomin.d x17, x18, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, dyn
csrrs x14, fflags, x0
sub x14, x16, x18
fleq.d x15, f15, f19
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x14, x20, (x9)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 46
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x15
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 1(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 61
c.lui x16, 0xffff9
slli.uw x16, x18, 7
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x14, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 43
c.or x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f14, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919052
ld x15, 4(x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x15, x16, x20
li x10, 2415919056
amominu.d.aqrl x17, x19, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x14, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x17
min x18, x20, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x18
sext.b x20, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x18
fnmsub.d f16, f17, f20, f19, rtz
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, 5
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x19, x16, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x13
clzw x15, x15
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 5(x11)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rtz
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x19, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f20, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x17, f18, f17
csrrs x15, fflags, x0
li x9, 2415919050
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 51
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f15, f20, f17, rmm
csrrs x18, fflags, x0
fsgnj.d f18, f15, f15
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x14, x15
csrrwi x13, dscratch0, 17
c.addiw x16, -29
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919067
amomax.w.aq x16, x20, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x19
c.xor x15, x13
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x19, x14, 55
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x14, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x18, x13, (x10)
fence.i
lui x15, 438272
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x19
bexti x16, x13, 55
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x16, 1348
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 8(x9)
c.subw x15, x14
sh3add x14, x18, x19
fence or, or
mulh x18, x17, x13
mul x18, x20, x18
li x2, 2415919054
c.ldsp x19, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
andi x16, x14, -328
li x8, 2415919045
amoswap.w x14, x19, (x8)
c.li x19, 15
li x13, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x15
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 11(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x19, 225
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x20, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rtz
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x20
li x10, 2415919040
amomaxu.w.rl x17, x20, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x13, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919047
amoand.d.aqrl x13, x19, (x9)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 3(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4011980129 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4103058560 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f20, f16, f16, f14, dyn
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x16, -260
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -24
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x13, x14, 949
li x9, 2415919060
c.sd x14, 8(x9)
fnmadd.s f18, f20, f20, f19, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x13, 0x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x16, f18
csrrs x14, fflags, x0
li x10, 2415919046
c.lw x13, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f17, f18, f18
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x19, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x17, 613
c.addw x14, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
fmin.d f18, f15, f15
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x16, (x11)
li x12, 2415919059
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x19, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 10(x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f15, f20, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 25
li x10, 2415919057
lw x18, 5(x10)
csrrsi x20, dcsr, 8
fence.i
fltq.s x18, f13, f14
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x17, x19, (x10)
ctz x19, x13
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 58
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x18, x18
li x9, 2415919041
amoand.w x17, x20, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x18, x19, -1836
li x11, 2415919040
amoand.w.rl x15, x19, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x19, x19, x20
minu x13, x13, x14
fence.i
fmax.s f18, f14, f14
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x20, -465
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x19
sllw x14, x17, x14
xori x17, x13, -1084
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x19, 29
li x18, 6903213507874057097
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch0, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x17, (x11)
li x10, 2415919071
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x16, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 0(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x20, f14, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f14, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
and x20, x20, x16
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x20
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 13(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x17, 56
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
clz x18, x13
fmul.d f20, f19, f14, dyn
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x19, fflags, x0
fltq.d x20, f17, f13
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x17, x14, 2
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x14, f15, f14
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 0(x10)
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x14, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x13, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x15, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x13, x13
li x10, 2415919049
sh x14, 1(x10)
maxu x13, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919038
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x16, (x8)
li x8, 2415919034
amomin.w.aqrl x19, x13, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
li x16, -2281577273336851881
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x17
li x10, 2415919039
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x15, (x10)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rne
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 10
remw x16, x19, x19
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 9(x8)
li x10, 2415919046
sd x15, 13(x10)
c.subw x14, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x18, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 57
li x8, 2415919032
amominu.d x13, x14, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x20, x19
c.srai x14, 3
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0

exit:
    li      t0, 1                # report success
    la      t1, tohost
    sd      t0, 0(t1)
1:
    j       1b


.align 2
switch_to_s_mode:
    # Set up the page table: identity-map the 1GB region containing 0x80000000
    la      t0, pgtbl
    li      t1, (0x80000 << 10) | 0xCF # PPN=0x80000, full permissions
    sd      t1, 16(t0)

    # Write satp to enable paging (Sv39)
    li      t2, 8
    slli    t2, t2, 60
    srli    t1, t0, 12
    or      t2, t2, t1
    csrw    satp, t2
    sfence.vma

    # Set MPP to S-mode (1) and prepare for mret
    li      t0, ~(3 << 11)
    csrr    t1, mstatus
    and     t1, t1, t0
    li      t2, (1 << 11)
    or      t1, t1, t2
    csrw    mstatus, t1

    csrw    mepc, ra
    mret

.align 2
exit_s_mode:
    ecall                        # Trigger Environment Call (Cause 9)
    ret                          # Handler will adjust mepc to skip this


    .align  2
trap_handler:
    csrr    t0, mepc             # faulting PC
    csrr    t1, mcause           # trap cause
    csrr    t4, mtval

    # Extract the exception code
    slli    t5, t1, 1
    srli    t1, t5, 1

    # --- Added: handle requests to return to M-mode ---
    li      t3, 9                # Ecall from S-mode
    bne     t1, t3, check_page_fault
    # If it is an ecall, set MPP so mret returns to M-mode
    li      t2, 3 << 11
    csrs    mstatus, t2          # Set MPP to 3 (Machine)
    li      t2, 4                # Skip the ecall instruction
    j       update_mepc

check_page_fault:
    # --- Added: detect page faults (13 or 15) ---
    li      t3, 13
    beq     t1, t3, handle_as_normal_fault
    li      t3, 15
    beq     t1, t3, handle_as_normal_fault
    
    # If it's neither a page fault nor an ecall, fall back to the original logic
    j       original_logic

handle_as_normal_fault:
    # Page faults still need instruction-length decoding and skipping; reuse the original logic
    j       original_logic

original_logic:
    # Original logic: decode instruction length
    li      t2, 2                
    li      t3, 2                
    beq     t1, t3, illegal_len
    li      t3, 1                
    beq     t1, t3, instr_fault_len
    li      t3, 12               
    beq     t1, t3, instr_fault_len

    lhu     t4, 0(t0)
    j       decode_length

other_len:
    lhu     t4, 0(t0)
    j       decode_length

illegal_len:
    beqz    t4, other_len
    j       decode_length
    
instr_fault_len:
    li      t2, 4
    j       update_mepc

decode_length:
    andi    t4, t4, 3
    li      t3, 3
    bne     t4, t3, compressed_len
    li      t2, 4
    j       update_mepc

compressed_len:
    li      t2, 2

update_mepc:
    add     t0, t0, t2
    csrw    mepc, t0
    csrw    mcause, x0
    csrw    mtval, x0
    mret

    .section .data
    .balign 4096
pgtbl:
    .zero 4096

    .section .tohost,"aw",@progbits
    .align  6
    .globl  tohost
    .globl  fromhost
tohost:
    .dword  0
fromhost:
    .dword  0