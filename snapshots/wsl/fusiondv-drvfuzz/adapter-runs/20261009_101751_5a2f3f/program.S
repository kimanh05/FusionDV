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
li x13, 0x808e9449e576c6af
li x14, 0x70dcff2ccd69aaf0
li x15, 0x4d4b586c5d2b2114
li x16, 0x2e3d292ee28f67e9
li x17, 0x431c3fe383d17f5e
li x18, 0x77bcbf8e6a985d00
li x19, 0x9125e861965569f3
li x20, 0x1ca630c394c4b11e
li x8, 0xa8aed8ec951f17bc
fmv.d.x f13, x8
li x8, 0x41c9be9ddc89528e
fmv.d.x f14, x8
li x8, 0x12848cf04cd1dc61
fmv.d.x f15, x8
li x8, 0x10faadfb66aad5f6
fmv.d.x f16, x8
li x8, 0xac9369472fcc8adf
fmv.d.x f17, x8
li x8, 0x7b64e343944ec772
fmv.d.x f18, x8
li x8, 0x6d1a22c6e02da1cc
fmv.d.x f19, x8
li x8, 0x47b9c695f0ec8fe5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc4e206f2370d377f
sd x10, 0(x9)
li x10, 0xeb8241c8f44eecdd
sd x10, 8(x9)
li x10, 0x65888c88d9c4c7d6
sd x10, 16(x9)
li x10, 0x6a6a8750a50bdc29
sd x10, 24(x9)
li x10, 0x827c0779e232c6df
sd x10, 32(x9)
li x10, 0xb993341b3ea33163
sd x10, 40(x9)
li x10, 0x57723c60c1a63b5f
sd x10, 48(x9)
li x10, 0x79c96cf9c591d9d5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x15, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x19, 48
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x16
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 15(x10)
fsgnjx.s f20, f15, f16
csrrs x13, fflags, x0
fcvt.d.s f15, f18
csrrs x18, fflags, x0
li x9, 2415919035
fsd f19, 5(x9)
csrrs x20, fflags, x0
fmv.w.x f19, x15
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x13, 10
li x9, 2415919040
amoswap.d.aqrl x20, x18, (x9)
feq.d x15, f14, f15
csrrs x15, fflags, x0
sext.h x15, x19
fsgnjx.s f15, f17, f16
csrrs x14, fflags, x0
li x2, 2415919035
c.swsp x16, 16(sp)
li x16, 9124120155487428836
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, dpc, x16
fle.d x15, f19, f14
csrrs x16, fflags, x0
fence.i
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, 23
fltq.s x14, f20, f15
csrrs x13, fflags, x0
li x12, 2415919043
sd x15, 6(x12)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f17, f16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 6
c.addi x19, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x14, x16, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 8(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, dyn
csrrs x20, fflags, x0
fmsub.d f18, f16, f16, f13, rne
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x20, -372
sh3add x17, x14, x18
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x16, f14, rup
csrrs x14, fflags, x0
li x9, 2415919053
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x20, (x9)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, dyn
csrrs x13, fflags, x0
li x8, 2415919038
fld f16, 14(x8)
csrrs x17, fflags, x0
fli.d f20, 16.0
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
fence.i
bset x20, x20, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 21
fmsub.s f16, f17, f15, f13, rup
csrrs x19, fflags, x0
fadd.s f15, f18, f20, dyn
csrrs x18, fflags, x0
slli x13, x13, 38
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919043
flw f19, 11(x10)
csrrs x18, fflags, x0
fnmadd.s f16, f16, f13, f20, dyn
csrrs x17, fflags, x0
c.srli x14, 50
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1524754324 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4221285714 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x18, (x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x9)
fmadd.s f19, f17, f19, f15, rne
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f17, f18, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x16, 970752
li x12, 2415919043
lhu x14, 13(x12)
fcvt.w.s x13, f16, dyn
csrrs x17, fflags, x0
max x19, x15, x19
fcvt.s.wu f14, x17, dyn
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x16
fmv.w.x f14, x20
csrrs x19, fflags, x0
c.ebreak
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x13, (x12)
fence.i
fsgnj.s f17, f13, f16
csrrs x18, fflags, x0
fleq.s x18, f15, f15
csrrs x13, fflags, x0
li x12, 2415919053
lhu x14, 6(x12)
fmv.x.d x13, f14
csrrs x17, fflags, x0
binvi x20, x13, 50
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x19, x14
add.uw x17, x15, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x19, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 6
c.addw x14, x13
ctzw x19, x14
sra x16, x13, x18
fminm.s f19, f18, f14
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x18, x19, (x8)
mul x19, x20, x13
fmv.x.w x14, f15
csrrs x18, fflags, x0
li x11, 2415919046
amoor.d.rl x15, x20, (x11)
sh1add x20, x16, x20
c.andi x13, -18
c.srai x15, 29
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x17, x15, x17
li x9, 2415919061
lhu x15, 12(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, dyn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
c.addi16sp sp, 16
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x17, 42
feq.s x15, f18, f19
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 13(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x17, x15, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 60
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
xor x17, x17, x14
c.li x16, 24
fminm.s f20, f16, f16
csrrs x17, fflags, x0
c.slli x18, 10
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x20, x18, x20
fcvt.s.wu f20, x16, rmm
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x17, (x10)
fli.s f20, 0x1.0p-16
csrrs x17, fflags, x0
slti x15, x14, 1323
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x15, x13, x14
fnmadd.d f20, f18, f13, f20, dyn
csrrs x17, fflags, x0
sext.h x13, x17
fmaxm.s f20, f14, f20
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x19, x16, x20
slt x17, x13, x15
fleq.d x17, f20, f16
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x19, x16, x14
li x9, 2415919061
amoadd.d.aq x20, x16, (x9)
fcvt.d.l f19, x16, dyn
csrrs x14, fflags, x0
fle.d x13, f13, f13
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x13, x20, 609
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x15, x20, x15
fltq.d x20, f16, f14
csrrs x17, fflags, x0
fnmsub.s f16, f14, f14, f14, rne
csrrs x13, fflags, x0
remuw x16, x15, x14
fmul.d f20, f17, f17, rmm
csrrs x16, fflags, x0
fdiv.d f18, f13, f17, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x13, -118
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rtz
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x17, x19
fltq.s x13, f20, f16
csrrs x13, fflags, x0
li x2, 2415919034
c.sdsp x18, 16(sp)
cpop x13, x15
feq.d x18, f19, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 8(x12)
fcvt.s.w f18, x13, rtz
csrrs x14, fflags, x0
fcvt.lu.d x18, f19, rtz
csrrs x17, fflags, x0
flt.d x14, f13, f18
csrrs x20, fflags, x0
fsgnjx.d f16, f20, f14
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, -1911
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x18, 12
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x16, x18, 78
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x13, f16, f16
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 8(x11)
fsub.s f14, f19, f13, dyn
csrrs x13, fflags, x0
fmin.d f14, f20, f20
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
li x11, 2415919056
amoand.w x18, x13, (x11)
remw x16, x18, x18
fsqrt.d f16, f14, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
fcvt.d.wu f13, x16
csrrs x18, fflags, x0
c.sub x13, x13
fround.s f15, f17, dyn
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x15, x14, x19
fcvt.wu.s x14, f15, rtz
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x15
li x11, 2415919034
ld x20, 0(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x14, (x9)
fcvt.s.l f20, x15, rne
csrrs x14, fflags, x0
li x9, 2415919042
lwu x19, 9(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x13, x20, x14
clzw x19, x16
rem x18, x18, x17
flt.s x14, f17, f15
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 4(x12)
c.addiw x13, 24
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x20, x17
fminm.s f18, f18, f13
csrrs x16, fflags, x0
fcvt.d.lu f15, x16, rup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x20, x16, (x8)
fle.d x14, f17, f17
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x15, 12
li x12, 2415919050
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x18, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x14, x19, x15
mulw x20, x16, x18
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 10(x11)
divu x14, x17, x15
c.srai x13, 6
flt.d x15, f19, f14
csrrs x13, fflags, x0
srai x15, x15, 7
slliw x17, x18, 1
c.addi x19, -28
fnmsub.d f17, f20, f17, f17, dyn
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 39
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x18, x19, (x9)
clz x17, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x13, 29
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 0(x12)
fsgnjn.s f17, f19, f19
csrrs x18, fflags, x0
minu x17, x15, x18
li x10, 2415919050
amominu.w x13, x19, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence iw, ow
csrrsi x20, dcsr, 12
binvi x13, x15, 49
fsgnjn.s f19, f18, f18
csrrs x19, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x15, x16, x19
slliw x20, x15, 2
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x18, x14, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919071
c.swsp x15, 4(sp)
fmv.x.d x13, f15
csrrs x18, fflags, x0
fleq.d x17, f20, f13
csrrs x20, fflags, x0
sh1add x17, x17, x16
lui x15, 647168
li x11, 2415919046
amoswap.d.aq x14, x13, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
min x16, x14, x17
lui x13, 831488
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 4(x9)
fleq.s x20, f18, f17
csrrs x13, fflags, x0
slt x19, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f17, f18, rne
csrrs x16, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919049
amoor.w x19, x17, (x12)
li x12, 2415919062
fsw f19, 5(x12)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919067
fsd f16, 4(x8)
csrrs x20, fflags, x0
fmsub.s f18, f13, f19, f16, rup
csrrs x15, fflags, x0
fmadd.d f17, f13, f19, f14, dyn
csrrs x18, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 7(x11)
csrrs x14, fflags, x0
mulhsu x17, x14, x17
remu x14, x13, x15
fdiv.d f14, f17, f17, rmm
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x14, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
li x10, 2415919063
amoxor.d.rl x19, x13, (x10)
fcvt.d.s f16, f18
csrrs x13, fflags, x0
c.sub x14, x14
li x8, 2415919044
sb x15, 7(x8)
fadd.d f15, f13, f16, rmm
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 14(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x15
fnmadd.s f18, f17, f13, f18, rmm
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 17
minu x18, x20, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
fmsub.d f18, f19, f18, f13, rdn
csrrs x15, fflags, x0
mulhu x19, x17, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x13, 818
csrrwi x16, fflags, 5
srlw x20, x18, x19
li x9, 2415919057
sw x16, 13(x9)
li x8, 2415919055
c.sw x14, 8(x8)
mul x15, x20, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x19, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3982814109 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x19, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x14
li x12, 2415919036
fsw f20, 0(x12)
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
fsqrt.s f16, f16, dyn
csrrs x16, fflags, x0
srai x20, x17, 29
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 11
fmsub.d f14, f13, f13, f19, dyn
csrrs x18, fflags, x0
li x10, 2415919071
flw f13, 3(x10)
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x13, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fround.d f16, f16, rne
csrrs x15, fflags, x0
divw x19, x18, x16
remu x17, x16, x15
sltiu x16, x18, 220
max x13, x14, x19
fence r, irw
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 5(x9)
li x10, 2415919057
amomax.w.aq x19, x19, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 13
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x11)
divu x20, x15, x15
feq.d x20, f14, f14
csrrs x17, fflags, x0
fmv.w.x f14, x18
csrrs x20, fflags, x0
li x11, 2415919043
amoadd.d x19, x13, (x11)
sh3add.uw x20, x14, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x20, (x9)
mul x13, x20, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x19, 23
fltq.d x17, f13, f20
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x20, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x17, x15, (x10)
fmul.s f13, f16, f17, dyn
csrrs x18, fflags, x0
fsgnj.d f17, f18, f14
csrrs x17, fflags, x0
li x8, 2415919035
amoadd.d.aq x15, x17, (x8)
xori x17, x14, -653
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
c.srli x14, 38
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x12, 2415919060
amomax.w.aqrl x17, x16, (x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, 15
xori x13, x18, -1330
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x16
fence.i
sh3add.uw x18, x20, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
flt.d x17, f19, f16
csrrs x20, fflags, x0
fcvt.l.d x19, f14, rdn
csrrs x17, fflags, x0
fcvtmod.w.d x19, f15, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x20, (x8)
fmadd.s f16, f19, f20, f14, dyn
csrrs x18, fflags, x0
c.addw x15, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rdn
csrrs x16, fflags, x0
fmadd.s f13, f16, f14, f13, rtz
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x19, x13
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
fltq.d x17, f15, f18
csrrs x14, fflags, x0
c.mv x13, x14
li x8, 2415919057
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x13, (x8)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x15, x18, x13
li x8, 2415919037
amoswap.w x13, x16, (x8)
flt.s x13, f17, f17
csrrs x18, fflags, x0
li x10, 2415919046
amoand.w.aqrl x20, x15, (x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x19
ori x16, x16, 601
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x16, x13, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x17, -1880
fround.s f16, f13, rtz
csrrs x13, fflags, x0
sltiu x20, x17, 1760
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x14
divw x19, x18, x18
li x10, 2415919071
c.lw x15, 0(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
c.ebreak
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x18, fflags, x0
li x12, 2415919050
amoor.w.rl x17, x18, (x12)
fcvt.d.lu f16, x15, rtz
csrrs x17, fflags, x0
fence.i
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 6(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4645127185571854176 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1993774237959116838 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, -2036
li x2, 2415919045
c.sdsp x14, 0(sp)
fadd.d f14, f18, f15, rmm
csrrs x15, fflags, x0
sltu x15, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x13
andi x20, x15, -1084
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 8(x9)
fcvt.l.d x16, f19, rne
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x15, (x10)
csrrwi x20, time, 0
fmaxm.s f20, f13, f19
csrrs x18, fflags, x0
fle.d x16, f18, f16
csrrs x18, fflags, x0
sltu x19, x13, x19
fcvt.d.s f16, f13
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x14
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
fmaxm.d f19, f16, f15
csrrs x14, fflags, x0
sext.h x20, x14
fltq.d x17, f13, f14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3240654997 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1436567796 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x19, x18, x17
fli.d f18, 256.0
csrrs x14, fflags, x0
li x12, 2415919047
amoand.d.aq x15, x20, (x12)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
max x17, x13, x15
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x18
fence.i
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 9(x9)
sh2add.uw x18, x13, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x18, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x16, (x8)
sub x16, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x19, x14, x14
fli.d f18, 0x1.0p-3
csrrs x16, fflags, x0
fsqrt.s f17, f16, dyn
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 15(x12)
csrrs x18, fflags, x0
li x8, 2415919032
amomaxu.d x16, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x19, x14, x20
add.uw x13, x19, x13
fsgnj.d f17, f13, f17
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x17, x20
fmaxm.d f15, f18, f17
csrrs x15, fflags, x0
li x9, 2415919069
amoadd.d.rl x17, x16, (x9)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 10(x10)
csrrs x14, fflags, x0
bexti x19, x14, 13
fsgnj.s f17, f18, f18
csrrs x15, fflags, x0
c.ebreak
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x19, x18
fcvt.l.s x20, f15, rup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x13, f20, f17
csrrs x13, fflags, x0
li x8, 2415919069
sd x20, 1(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x13, x13, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fleq.d x20, f14, f19
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -26
c.slli x18, 63
li x9, 2415919065
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x14, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x16, x20, x19
lui x19, 974848
and x20, x17, x15
fsqrt.d f20, f15, dyn
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x16, f17, dyn
csrrs x17, fflags, x0
binv x16, x17, x17
lui x14, 557056
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, rmm
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 9(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
rem x14, x13, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fmax.d f18, f15, f17
csrrs x17, fflags, x0
c.sub x13, x14
fmsub.d f15, f15, f16, f13, rup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x14, x17
c.slli x19, 46
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x14, x13, -1410
fmin.d f19, f16, f13
csrrs x19, fflags, x0
fcvt.lu.d x20, f18, rmm
csrrs x13, fflags, x0
li x12, 2415919061
sb x16, 3(x12)
div x16, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
bclri x14, x19, 57
fcvt.s.wu f17, x19, dyn
csrrs x19, fflags, x0
froundnx.s f18, f17, dyn
csrrs x15, fflags, x0
fence.i
li x2, 2415919051
c.sdsp x15, 8(sp)
fleq.d x15, f13, f17
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
li x8, 2415919062
amoxor.w.aq x17, x13, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
clzw x13, x20
li x11, 2415919043
amoand.w.aqrl x13, x15, (x11)
fmul.s f17, f14, f14, dyn
csrrs x19, fflags, x0
bclri x16, x16, 58
fdiv.d f18, f19, f19, rtz
csrrs x17, fflags, x0
fmin.s f19, f14, f14
csrrs x14, fflags, x0
li x2, 2415919064
c.swsp x19, 12(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 30
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 30
fleq.d x17, f18, f14
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x12)
c.srli x13, 49
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -17
min x18, x16, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x13
li x10, 2415919063
lh x15, 1(x10)
addi x20, x17, 1672
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x19, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x18, x18
slti x18, x20, 662
fcvt.d.lu f16, x17, dyn
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 29
fence ow, io
fadd.d f18, f13, f14, rup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x19
li x12, 2415919038
amoswap.d.rl x16, x18, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919056
c.lwsp x20, 0(sp)
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -1809569461453347754 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
fcvt.d.s f14, f15
csrrs x13, fflags, x0
fleq.d x18, f16, f14
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x19, 39
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x19, (x10)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 3(x12)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 2(x9)
slli.uw x14, x14, 54
sllw x16, x20, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x19, x19, x18
srl x19, x16, x15
li x10, 2415919054
amoswap.w x15, x16, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x14, x20, x13
li x11, 2415919039
amoand.d x18, x13, (x11)
clzw x18, x14
slli x19, x13, 39
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x14, x16, 856
csrrwi x17, instret, 5
fmaxm.s f15, f13, f16
csrrs x14, fflags, x0
fence.i
feq.s x14, f15, f16
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
ctzw x17, x13
sraw x19, x18, x16
ctzw x15, x13
sext.b x19, x15
binv x18, x20, x16
li x11, 2415919045
amoswap.w.aq x14, x18, (x11)
srlw x17, x15, x17
fmv.w.x f20, x13
csrrs x15, fflags, x0
min x16, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919070
amoadd.d.aqrl x14, x19, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x20, f13, f17
csrrs x20, fflags, x0
fence.i
divu x15, x20, x16
li x10, 2415919049
sw x15, 0(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x17, x16, 951
li x2, 2415919069
c.lwsp x18, 0(sp)
fmsub.s f17, f17, f20, f20, rup
csrrs x16, fflags, x0
slt x13, x19, x16
fsgnjn.d f19, f15, f14
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x18, x15
csrrwi x15, fflags, 27
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
c.li x20, 30
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x13, x18
fcvt.s.l f16, x15, rne
csrrs x16, fflags, x0
li x2, 2415919069
c.ldsp x15, 8(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x19, 40
li x10, 2415919038
sw x20, 2(x10)
bseti x17, x18, 35
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 12
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x19, x19, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x16, x17, (x12)
fcvt.d.l f17, x13, rtz
csrrs x19, fflags, x0
sh1add x15, x16, x14
c.lui x15, 0x1d
subw x18, x13, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x17, x16, 9
fmul.s f15, f19, f16, dyn
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x13, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
max x16, x16, x18
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 16(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x13, x19
sraiw x19, x14, 5
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x19, 62
bseti x19, x17, 17
feq.s x18, f18, f15
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3936326992465239468 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4425232974063070581 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x14, x13
li x12, 2415919036
amoxor.w.aq x13, x20, (x12)
mulhu x20, x13, x16
c.add x19, x15
li x2, 2415919039
c.lwsp x18, 16(sp)
sltiu x16, x14, 1988
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x15, x14, (x11)
mulw x13, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x12)
xor x13, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f20, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x16, x13, -1293
csrrsi x13, mcause, 12
fminm.d f13, f13, f13
csrrs x13, fflags, x0
fence.i
subw x14, x16, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x15, x14, 49
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
fli.d f16, 0.75
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rup
csrrs x18, fflags, x0
sltiu x20, x15, 714
fcvt.wu.d x18, f16, dyn
csrrs x19, fflags, x0
fence.i
fmv.w.x f17, x20
csrrs x19, fflags, x0
div x20, x13, x15
li x2, 2415919062
c.lwsp x17, 8(sp)
li x11, 2415919054
li x16, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x20, (x11)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x9, 2415919056
sh x14, 4(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x19, x19, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
divu x19, x20, x20
li x2, 2415919056
c.sdsp x20, 16(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 2(x9)
csrrs x16, fflags, x0
fli.s f18, 4.0
csrrs x18, fflags, x0
fmsub.s f20, f13, f13, f18, rne
csrrs x16, fflags, x0
orc.b x14, x17
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 9(x8)
sltu x14, x14, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
max x14, x15, x13
fcvt.s.w f14, x16, rtz
csrrs x13, fflags, x0
c.sub x14, x13
fcvt.d.w f14, x16
csrrs x20, fflags, x0
fence.i
sh2add.uw x13, x13, x13
c.addiw x19, -5
c.srai x15, 49
fsgnjn.s f16, f14, f14
csrrs x18, fflags, x0
fclass.s x18, f14
csrrs x17, fflags, x0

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