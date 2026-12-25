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
li x13, 0x9b780b597f11a53a
li x14, 0x39ea723df11c9527
li x15, 0x5badee052378625
li x16, 0x72bb587bee56da62
li x17, 0xfa9c9fd072328307
li x18, 0x9fc8cb45201b94a5
li x19, 0xe339b4ce470d2604
li x20, 0x1a79b5cbdc39adb7
li x8, 0x7022766ab8a68279
fmv.d.x f13, x8
li x8, 0xa4ac3980f26fb4b2
fmv.d.x f14, x8
li x8, 0xfe390c051ba688e7
fmv.d.x f15, x8
li x8, 0xc7419ce82dd54140
fmv.d.x f16, x8
li x8, 0x3b3fe68c142a19d3
fmv.d.x f17, x8
li x8, 0x2a56ccc16265d88d
fmv.d.x f18, x8
li x8, 0xf420c60797a1c150
fmv.d.x f19, x8
li x8, 0x102569d89e5cc785
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53df63485a025e92
sd x10, 0(x9)
li x10, 0x1f205da89b90cafa
sd x10, 8(x9)
li x10, 0x1e45998e7f2437a0
sd x10, 16(x9)
li x10, 0x1001918834c2fb33
sd x10, 24(x9)
li x10, 0x5b11894f790be67b
sd x10, 32(x9)
li x10, 0x17bfbd5cc65812cc
sd x10, 40(x9)
li x10, 0x78eb7c501f1c543a
sd x10, 48(x9)
li x10, 0x51365b32286641b0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrci x16, cycle, 15
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 11(x11)
fence.i
fnmsub.d f15, f15, f17, f15, rne
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 11(x8)
csrrs x15, fflags, x0
sub x20, x20, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x17
fmv.x.w x13, f19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x13, (x11)
feq.d x13, f18, f17
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x16, -706
bseti x15, x18, 30
fmadd.s f18, f16, f17, f17, dyn
csrrs x15, fflags, x0
c.li x15, -1
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x13
feq.s x17, f14, f15
csrrs x15, fflags, x0
fcvt.s.w f15, x16, rup
csrrs x20, fflags, x0
csrrwi x20, cycle, 5
cpop x20, x19
fcvt.d.l f16, x17, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
li x12, 2415919052
lh x15, 13(x12)
fleq.s x14, f19, f19
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x15, x17
mulhu x14, x14, x19
li x11, 2415919050
amoadd.d.aqrl x20, x17, (x11)
fcvtmod.w.d x16, f16, rtz
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x15
li x12, 2415919048
amomin.d x20, x17, (x12)
andi x15, x16, 1987
lui x13, 901120
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 0(x12)
csrrwi x13, frm, 2
li x2, 2415919041
c.lwsp x14, 12(sp)
fclass.d x13, f16
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x17, fflags, x0
andi x13, x18, 1141
c.addiw x15, 12
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x20, x13
fmaxm.s f16, f17, f17
csrrs x19, fflags, x0
sraw x20, x17, x15
fleq.s x19, f19, f19
csrrs x14, fflags, x0
li x10, 2415919070
fld f20, 0(x10)
csrrs x18, fflags, x0
bseti x18, x18, 52
fli.d f16, 1.25
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
fnmadd.s f18, f15, f15, f15, rup
csrrs x14, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, rmm
csrrs x13, fflags, x0
li x10, 2415919071
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x14, (x10)
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 10(x12)
fence ir, w
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmaxm.d f20, f17, f16
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
fmv.w.x f17, x13
csrrs x15, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x14, f14, f15
csrrs x19, fflags, x0
fcvt.wu.d x15, f18, rne
csrrs x15, fflags, x0
c.nop
sll x20, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919036
sw x20, 15(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.xor x13, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x18, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x14, rup
csrrs x20, fflags, x0
fmul.s f17, f13, f14, dyn
csrrs x17, fflags, x0
li x15, -714724987800370292
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x14, mscratch, x15
fcvtmod.w.d x15, f16, rtz
csrrs x19, fflags, x0
fsqrt.d f16, f14, rdn
csrrs x15, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 6(x12)
srli x18, x16, 34
sh2add x20, x15, x13
fdiv.d f19, f19, f17, dyn
csrrs x14, fflags, x0
fclass.d x16, f19
csrrs x16, fflags, x0
li x2, 2415919067
c.swsp x18, 12(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -7
fmaxm.d f20, f17, f17
csrrs x17, fflags, x0
ctz x17, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 4(x12)
addw x17, x16, x17
fnmsub.s f16, f19, f14, f14, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f19, f18, f18, f19, rmm
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.d x18, f20, rtz
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 6(x8)
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x18, (x12)
fminm.d f15, f18, f17
csrrs x19, fflags, x0
c.nop
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x19
cpop x16, x20
li x8, 2415919071
amomax.w.rl x15, x18, (x8)
fence.i
li x10, 2415919056
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x20, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
ctzw x15, x17
fcvtmod.w.d x15, f17, rtz
csrrs x19, fflags, x0
divuw x19, x20, x14
fcvt.l.s x19, f15, rup
csrrs x18, fflags, x0
binvi x15, x17, 4
c.subw x14, x15
xor x13, x18, x15
li x10, 2415919047
sd x18, 3(x10)
li x8, 2415919067
amoswap.w.aqrl x17, x13, (x8)
li x10, 2415919064
amoadd.w.aqrl x15, x15, (x10)
li x10, 2415919044
c.sw x14, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f15, f19, f20
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x13, (x12)
c.add x14, x14
fcvt.s.wu f17, x14, rdn
csrrs x19, fflags, x0
fence.tso
fltq.d x17, f13, f17
csrrs x18, fflags, x0
c.li x20, -19
fsub.d f20, f18, f18, dyn
csrrs x16, fflags, x0
li x11, 2415919057
sb x20, 13(x11)
fence.tso
fcvt.lu.s x14, f19, rup
csrrs x20, fflags, x0
cpopw x16, x14
li x10, 2415919033
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x14, (x10)
sllw x15, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
c.nop
or x13, x20, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.s f14, f19, f13
csrrs x16, fflags, x0
feq.s x14, f14, f20
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x19, 757
li x11, 2415919032
lbu x13, 8(x11)
bexti x18, x15, 37
fminm.s f18, f18, f19
csrrs x16, fflags, x0
sext.h x16, x15
li x11, 2415919046
flw f17, 1(x11)
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x13, x15, x13
sext.b x17, x19
froundnx.d f19, f17, rne
csrrs x14, fflags, x0
fsub.d f17, f15, f15, rmm
csrrs x15, fflags, x0
li x11, 2415919070
amoxor.d.rl x20, x17, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x15, fflags, x0
csrrwi x18, dscratch1, 21
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x20, x18, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, dyn
csrrs x19, fflags, x0
li x8, 2415919050
amominu.d.aqrl x18, x17, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x16, (x11)
li x2, 2415919067
c.sdsp x19, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919051
amomin.d.aqrl x13, x16, (x11)
slliw x20, x14, 10
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x15
li x10, 2415919034
c.sw x14, 12(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x17, 40
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f15, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 61
fnmsub.d f15, f17, f19, f18, dyn
csrrs x16, fflags, x0
fli.s f13, 0.25
csrrs x17, fflags, x0
li x12, 2415919036
fsw f18, 12(x12)
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x16, x16
bclr x18, x13, x14
divu x19, x16, x17
fmul.s f18, f13, f20, rdn
csrrs x19, fflags, x0
fltq.s x13, f17, f16
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 54
bclri x18, x18, 6
fmsub.s f18, f16, f19, f19, rdn
csrrs x17, fflags, x0
fmsub.d f19, f15, f13, f14, rdn
csrrs x15, fflags, x0
fli.s f14, min
csrrs x17, fflags, x0
fmax.s f17, f17, f17
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x17, x17, (x9)
srli x20, x20, 37
srai x17, x14, 17
flt.d x18, f13, f14
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x11, 2415919048
amomaxu.w.rl x16, x20, (x11)
li x11, 2415919035
amoxor.w x16, x13, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x11, 2415919037
fsd f16, 7(x11)
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 42
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919052
amoswap.d.aqrl x17, x17, (x12)
fmul.s f20, f16, f16, rdn
csrrs x18, fflags, x0
fleq.s x20, f15, f17
csrrs x20, fflags, x0
li x11, 2415919052
c.sw x14, 8(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x18, x14, x19
fcvt.s.wu f17, x13, dyn
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
fence ow, iw
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x18
ctzw x14, x18
cpop x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
fli.d f17, 1.25
csrrs x18, fflags, x0
slt x17, x14, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x19, x17, 48
li x11, 2415919059
amomax.w.rl x13, x18, (x11)
sraw x14, x16, x17
fcvt.w.s x16, f19, rne
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, 281
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x14, x15, (x12)
li x8, 2415919065
amomin.w.rl x18, x17, (x8)
srai x14, x13, 56
c.or x14, x14
ctz x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.wu f19, x20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3797273626 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x19, 1811
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x8)
zext.h x14, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, 29
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 49
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
ctz x17, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f14, f16, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraiw x15, x19, 4
fsgnjn.d f20, f18, f20
csrrs x13, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 14(x12)
li x8, 2415919054
amominu.d.aqrl x14, x17, (x8)
mulhsu x20, x13, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x20
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 14(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 44
fcvt.s.d f13, f15, rne
csrrs x17, fflags, x0
fdiv.s f19, f19, f16, rdn
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
binvi x16, x17, 36
maxu x16, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x14, (x9)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x8)
fsgnjx.d f13, f17, f15
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 16
fcvt.s.lu f14, x16, rne
csrrs x19, fflags, x0
fmax.s f16, f19, f17
csrrs x15, fflags, x0
cpop x13, x16
fcvt.s.w f17, x15, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.s x18, f20, dyn
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rmm
csrrs x14, fflags, x0
subw x20, x16, x14
c.addw x15, x13
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x17, (x12)
fadd.d f18, f14, f14, rmm
csrrs x13, fflags, x0
c.li x17, -16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x17, x20, (x8)
fcvt.d.l f17, x20, rup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x15, rtz
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x14, x13
c.ebreak
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 12(x11)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
fcvt.wu.s x14, f17, rne
csrrs x17, fflags, x0
divu x13, x19, x16
fcvt.d.s f19, f19
csrrs x13, fflags, x0
fmsub.s f17, f19, f18, f19, rne
csrrs x20, fflags, x0
sext.h x19, x20
li x9, 2415919055
sh x20, 11(x9)
sltiu x16, x18, 546
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x20, 1417
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x13, -184
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x14
fround.d f18, f19, rup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x19, x14
mulhsu x14, x16, x14
cpop x13, x18
fleq.s x13, f13, f13
csrrs x16, fflags, x0
c.li x15, -21
ori x15, x17, 1219
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x18
fltq.s x19, f15, f14
csrrs x15, fflags, x0
fnmadd.s f19, f18, f14, f17, dyn
csrrs x13, fflags, x0
subw x19, x19, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x16, -819
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 33
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x20
csrrci x16, dcsr, 19
binvi x15, x19, 55
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rmm
csrrs x13, fflags, x0
fsgnjn.d f14, f16, f18
csrrs x19, fflags, x0
fcvt.s.d f15, f15, rne
csrrs x18, fflags, x0
fence.i
fmul.s f14, f18, f13, dyn
csrrs x18, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 15(x10)
csrrs x19, fflags, x0
fsgnj.d f15, f17, f18
csrrs x14, fflags, x0
fle.s x14, f19, f15
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x18
sraw x14, x14, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, -1
fminm.d f15, f20, f15
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x15, 57
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 8(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x17, x19
li x9, 2415919055
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x17, (x9)
fcvt.l.s x19, f18, dyn
csrrs x16, fflags, x0
fsub.s f20, f14, f18, rtz
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x19, 610304
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 58
bexti x18, x15, 41
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919044
sb x13, 0(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
feq.d x18, f19, f19
csrrs x16, fflags, x0
li x10, 2415919069
amomax.d.aq x16, x15, (x10)
li x10, 2415919057
amoswap.w x20, x16, (x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1478
fence.i
clzw x15, x15
c.mv x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919035
amomaxu.d.aq x13, x14, (x12)
sh1add.uw x20, x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fnmsub.d f18, f18, f17, f19, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f13, f13, f17
csrrs x14, fflags, x0
li x9, 2415919072
amomin.w x15, x15, (x9)
li x13, 5354096962263390420
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x18, dpc, x13
bclr x17, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fsgnj.s f18, f16, f18
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x14
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 14(x12)
cpop x18, x15
fdiv.d f18, f14, f14, rmm
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x16, x13, -1238
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltiu x17, x16, -1017
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x14, (x11)
fnmadd.d f19, f17, f16, f19, dyn
csrrs x20, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x13, 6
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x20, (x12)
sltiu x16, x20, 1657
fli.s f17, 0.4375
csrrs x13, fflags, x0
fence irw, ir
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.w.x f18, x17
csrrs x16, fflags, x0
fcvt.w.d x17, f18, rne
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x13
li x12, 2415919035
c.sd x13, 8(x12)
fmv.d.x f15, x20
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
fsub.d f17, f14, f14, dyn
csrrs x13, fflags, x0
froundnx.s f14, f19, rne
csrrs x17, fflags, x0
fcvt.s.wu f15, x15, rtz
csrrs x14, fflags, x0
cpopw x20, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x16
fmax.d f16, f18, f20
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x17, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x13
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 4(x8)
csrrs x15, fflags, x0
c.nop
fcvt.d.wu f17, x19
csrrs x16, fflags, x0
fcvt.w.s x20, f16, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f20, f13, f15
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x17, 55
li x11, 2415919072
amoadd.w.aq x14, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2068532615 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
maxu x17, x13, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 2
fence.i
fsgnjx.d f20, f14, f17
csrrs x17, fflags, x0
or x14, x20, x16
fmadd.s f14, f13, f20, f16, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x14, x20
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 7(x9)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 3(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x8, 2415919052
amominu.d x16, x15, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
or x17, x18, x19
c.add x15, x13
li x10, 2415919061
amoand.w.aq x20, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919072
c.ld x14, 8(x12)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 3(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x16, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3610019560 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3938807349 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x14, x18, x14
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 4(sp)
c.mv x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fli.s f15, 0x1.0p-15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
addi x19, x14, -1836
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
li x12, 2415919072
amoand.d x17, x17, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 20
lui x18, 450560
fmaxm.s f19, f19, f20
csrrs x20, fflags, x0
li x2, 2415919041
c.ldsp x20, 16(sp)
fltq.d x18, f15, f14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x19, f16, f20
csrrs x15, fflags, x0
fcvt.d.w f17, x14
csrrs x16, fflags, x0
csrrci x16, fflags, 3
c.ebreak
fence.tso
or x20, x16, x14
ori x19, x17, 665
fminm.d f16, f13, f19
csrrs x13, fflags, x0
fcvt.s.d f16, f16, rne
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
div x17, x18, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x19, (x11)
addi x20, x19, -1944
mulw x15, x13, x13
fmaxm.d f19, f17, f16
csrrs x18, fflags, x0
fmul.s f13, f20, f20, dyn
csrrs x15, fflags, x0
fltq.d x18, f16, f20
csrrs x19, fflags, x0
fmv.w.x f15, x20
csrrs x16, fflags, x0
li x8, 2415919053
amominu.w.aqrl x13, x14, (x8)
sh3add.uw x20, x17, x13
fcvt.w.d x19, f17, rup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
c.addiw x16, 26
c.xor x15, x15
c.ebreak
li x10, 2415919064
lw x20, 12(x10)
li x9, 2415919072
amomaxu.w.rl x16, x19, (x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
fence iw, ir
li x12, 2415919054
sb x14, 0(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rtz
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fminm.d f13, f18, f14
csrrs x17, fflags, x0
c.add x14, x19
fcvt.lu.s x20, f17, rmm
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
lui x15, 446464
li x11, 2415919065
amoand.d.aq x19, x17, (x11)
sh1add.uw x19, x16, x14
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
c.lui x18, 0xffff9
fence.i
sh2add.uw x15, x16, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -875
fleq.d x19, f15, f14
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x20, x14
bext x20, x20, x17
sh1add x14, x15, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x16, x19
binvi x18, x16, 26
li x13, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x13
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x20, x18
or x17, x19, x14
fence.i
fmul.d f15, f14, f16, rup
csrrs x17, fflags, x0
srliw x13, x20, 26
li x10, 2415919043
amomin.w.aq x13, x16, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x13, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x16
fence iow, iow
fcvtmod.w.d x19, f19, rtz
csrrs x13, fflags, x0
li x9, 2415919060
amomaxu.w x19, x16, (x9)
fmv.d.x f17, x15
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f16, f13, f20, f18, rdn
csrrs x15, fflags, x0
fltq.s x18, f14, f15
csrrs x19, fflags, x0
fcvt.wu.d x19, f14, rtz
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x16, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1644492568 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1972297382 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x20, 1813
addw x13, x20, x18
sra x15, x20, x17
fmin.s f19, f20, f14
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x13
fmax.d f16, f16, f18
csrrs x16, fflags, x0
li x9, 2415919035
amoor.d.rl x18, x17, (x9)
c.subw x13, x13
fleq.d x20, f16, f15
csrrs x19, fflags, x0
li x10, 2415919070
amomaxu.d.rl x20, x15, (x10)
sltiu x16, x13, -801
bset x16, x16, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x15
c.addi x20, -3
c.mv x19, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x17, x15, -652
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x20, x17, 15
c.addiw x19, 27
fnmadd.s f14, f18, f18, f16, dyn
csrrs x17, fflags, x0
li x9, 2415919066
sw x20, 15(x9)
li x11, 2415919058
amoand.d.aq x16, x15, (x11)
mulw x13, x13, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8694612689896368380 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -54600157624915286 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
xori x14, x18, 1572
ori x13, x16, -174
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x16
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 9(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x19
fsgnjx.d f14, f19, f19
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 5(x8)
fcvt.d.s f13, f17
csrrs x18, fflags, x0
min x16, x19, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x15
ctzw x18, x16
sext.h x19, x19
sh2add x14, x13, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x18
fmadd.d f20, f15, f18, f18, dyn
csrrs x19, fflags, x0
fminm.s f20, f17, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.d.w f18, x13
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
min x15, x17, x16
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x18, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 1
mulhu x17, x14, x14
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x17, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x17, x14
fclass.s x20, f14
csrrs x16, fflags, x0
li x11, 2415919032
lwu x13, 5(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x13, x16, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x17
srli x18, x19, 60
fsgnj.d f18, f14, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slliw x20, x17, 18
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x15, x18
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 12(x12)
fround.s f15, f16, rne
csrrs x15, fflags, x0
fence.tso
li x8, 2415919053
amomin.w.rl x17, x19, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x18, fflags, x0
fmaxm.s f16, f17, f16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f14, f14, f18, f18, dyn
csrrs x13, fflags, x0
c.lui x16, 0x4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f20, f15, f20, rdn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -908
sra x16, x20, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 1(x12)
li x10, 2415919055
amoswap.w.aq x15, x14, (x10)
divu x15, x15, x13
li x10, 2415919067
amominu.w x17, x13, (x10)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f19, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
andi x17, x15, -851
add x18, x16, x20
fence.i
li x12, 2415919054
amoxor.d x19, x16, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x14, x20, 62
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919058
amomaxu.d.aq x17, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919060
amoor.w.aq x20, x16, (x11)
fence.i
fmul.s f19, f20, f14, rmm
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x20, -683
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, dyn
csrrs x19, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 5(x9)
li x9, 2415919047
amoor.d.rl x19, x19, (x9)
slliw x17, x13, 6
fadd.d f13, f15, f17, dyn
csrrs x14, fflags, x0
fminm.d f20, f13, f15
csrrs x15, fflags, x0
bclri x15, x16, 43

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