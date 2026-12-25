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
li x13, 0xb42a088c2492e815
li x14, 0xc85bf1bcf3ac959b
li x15, 0x6fc4ac626c2ccd54
li x16, 0x9be461fdbb6e696f
li x17, 0x821a8449deef6db3
li x18, 0xef6376753bee4232
li x19, 0x73ed3a5697f53db
li x20, 0xddfa1ddf24201876
li x8, 0xb62b3095ccd49b98
fmv.d.x f13, x8
li x8, 0x5b65bc7b78ea7a50
fmv.d.x f14, x8
li x8, 0x8dcb99bc70f194b4
fmv.d.x f15, x8
li x8, 0x3359cd638d49bed8
fmv.d.x f16, x8
li x8, 0xce8e116b4816aea0
fmv.d.x f17, x8
li x8, 0xf68e748ccd0a1126
fmv.d.x f18, x8
li x8, 0x11ed2788a3032cae
fmv.d.x f19, x8
li x8, 0xfd3a5035ca8986a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6b7f046cdc3091d8
sd x10, 0(x9)
li x10, 0xa0ca2101937968d2
sd x10, 8(x9)
li x10, 0xbed24d379d3452e4
sd x10, 16(x9)
li x10, 0x398bc7dc0e764aef
sd x10, 24(x9)
li x10, 0x200f3d78cb39e597
sd x10, 32(x9)
li x10, 0x5a331b4166e93d8f
sd x10, 40(x9)
li x10, 0xf9982aeb959c93
sd x10, 48(x9)
li x10, 0x92755111cdfe089b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
bset x18, x16, x16
li x8, 2415919053
lhu x13, 0(x8)
cpopw x14, x16
li x8, 2415919041
c.ld x13, 16(x8)
fmsub.s f16, f19, f14, f19, rup
csrrs x18, fflags, x0
fcvt.d.w f16, x18
csrrs x19, fflags, x0
and x14, x16, x16
li x18, 1090761872
csrrs x13, dcsr, x18
fence.i
li x12, 2415919064
amoadd.d.aq x20, x20, (x12)
li x8, 2415919035
lh x16, 6(x8)
fleq.s x19, f19, f20
csrrs x16, fflags, x0
fence.i
li x2, 2415919036
c.swsp x16, 4(sp)
feq.s x17, f13, f20
csrrs x18, fflags, x0
andi x13, x14, -1709
fence.i
li x12, 2415919039
sh x15, 4(x12)
li x10, 2415919035
amoswap.d.aqrl x15, x14, (x10)
fcvt.w.s x16, f15, dyn
csrrs x17, fflags, x0
fsgnj.d f17, f17, f16
csrrs x13, fflags, x0
feq.d x19, f19, f18
csrrs x18, fflags, x0
sh1add x16, x18, x14
fcvt.d.l f14, x13, rne
csrrs x17, fflags, x0
li x11, 2415919056
amomax.w.rl x17, x16, (x11)
fcvt.d.w f14, x14
csrrs x19, fflags, x0
fnmsub.d f19, f16, f18, f14, rdn
csrrs x15, fflags, x0
sext.h x15, x15
sltu x15, x19, x15
li x12, 2415919072
amoor.w.rl x18, x15, (x12)
fence io, or
fclass.s x13, f16
csrrs x15, fflags, x0
andi x15, x15, -1262
fcvt.d.lu f19, x20, dyn
csrrs x16, fflags, x0
li x10, 2415919048
amominu.d.aqrl x15, x16, (x10)
fsgnjx.d f18, f18, f19
csrrs x19, fflags, x0
fcvt.l.s x16, f16, dyn
csrrs x20, fflags, x0
li x10, 2415919057
amoadd.d x19, x18, (x10)
sh3add x17, x14, x17
fsgnj.s f16, f17, f16
csrrs x14, fflags, x0
fcvt.w.d x15, f16, rdn
csrrs x14, fflags, x0
c.sub x15, x14
remw x20, x20, x13
srai x15, x20, 40
flt.s x20, f19, f20
csrrs x15, fflags, x0
mulhu x14, x13, x14
addiw x20, x18, 1984
fsgnjx.s f19, f15, f15
csrrs x16, fflags, x0
li x9, 2415919060
amoand.d.aqrl x13, x19, (x9)
add.uw x13, x17, x14
slt x14, x14, x20
fmax.s f20, f20, f20
csrrs x18, fflags, x0
divu x14, x17, x14
fminm.s f18, f18, f14
csrrs x13, fflags, x0
fmaxm.d f16, f15, f20
csrrs x14, fflags, x0
mulw x19, x19, x16
c.addw x15, x14
sext.h x17, x16
fdiv.s f14, f20, f20, rtz
csrrs x18, fflags, x0
add x13, x20, x15
bclr x18, x16, x13
mulhu x20, x16, x17
li x11, 2415919067
flw f18, 14(x11)
csrrs x20, fflags, x0
fsgnjn.d f15, f19, f18
csrrs x18, fflags, x0
li x2, 2415919070
c.swsp x16, 12(sp)
li x8, 2415919034
lbu x16, 10(x8)
li x12, 2415919043
amomaxu.d.aq x18, x20, (x12)
c.li x14, 13
li x10, 2415919053
lw x16, 4(x10)
li x11, 2415919072
amoxor.d.aq x15, x18, (x11)
li x10, 2415919071
amoadd.d x19, x16, (x10)
c.nop
fmv.d.x f15, x15
csrrs x15, fflags, x0
srli x17, x17, 45
maxu x17, x14, x14
c.mv x15, x13
fcvt.d.s f18, f18
csrrs x19, fflags, x0
mulh x14, x17, x13
fcvt.l.d x19, f16, rne
csrrs x20, fflags, x0
fmv.x.w x19, f16
csrrs x19, fflags, x0
li x8, 2415919050
lhu x20, 15(x8)
fcvt.s.lu f15, x14, rup
csrrs x18, fflags, x0
fmv.x.d x16, f20
csrrs x14, fflags, x0
bext x18, x17, x16
fcvt.wu.d x18, f19, dyn
csrrs x20, fflags, x0
li x10, 2415919044
amoswap.d.aq x16, x17, (x10)
addiw x13, x19, 846
sh2add.uw x19, x14, x15
c.srli x14, 54
bclri x13, x15, 55
srli x14, x18, 60
flt.s x15, f19, f14
csrrs x17, fflags, x0
c.addi x20, 23
flt.s x18, f20, f18
csrrs x16, fflags, x0
bseti x15, x18, 7
fround.s f17, f18, rup
csrrs x13, fflags, x0
mulh x17, x20, x15
li x12, 2415919070
amoor.w.rl x17, x19, (x12)
c.addiw x14, -27
li x11, 2415919052
lw x18, 15(x11)
fcvt.wu.s x14, f19, dyn
csrrs x15, fflags, x0
fcvt.s.l f18, x14, dyn
csrrs x19, fflags, x0
mulh x16, x16, x14
mulw x13, x16, x14
fcvtmod.w.d x20, f20, rtz
csrrs x18, fflags, x0
sh2add.uw x17, x13, x13
fsgnjx.d f17, f16, f16
csrrs x17, fflags, x0
remw x18, x14, x19
fcvt.s.l f14, x20, rdn
csrrs x14, fflags, x0
li x2, 2415919040
c.ldsp x20, 0(sp)
fence.i
c.slli x14, 5
sh2add x14, x14, x19
and x17, x17, x15
fmaxm.d f15, f15, f15
csrrs x18, fflags, x0
sext.h x16, x20
zext.h x20, x17
fcvtmod.w.d x19, f20, rtz
csrrs x13, fflags, x0
srliw x17, x14, 21
slli.uw x17, x18, 6
fcvt.d.wu f19, x14
csrrs x14, fflags, x0
li x2, 2415919060
c.swsp x19, 8(sp)
sh1add x13, x17, x14
flt.s x19, f16, f14
csrrs x14, fflags, x0
li x12, 2415919064
lwu x18, 16(x12)
orc.b x18, x18
fsgnj.d f15, f16, f20
csrrs x15, fflags, x0
addiw x20, x14, -1864
fcvt.w.s x14, f13, rne
csrrs x16, fflags, x0
li x10, 2415919059
amominu.d x14, x18, (x10)
li x12, 2415919032
c.lw x13, 12(x12)
c.addiw x18, 12
fcvt.w.s x18, f14, rmm
csrrs x13, fflags, x0
xor x17, x13, x15
sltiu x17, x15, -1901
li x11, 2415919041
c.sw x15, 8(x11)
remu x17, x15, x16
fcvt.lu.s x19, f16, rdn
csrrs x15, fflags, x0
remuw x13, x20, x15
addiw x13, x20, 517
fence.tso
sraiw x18, x16, 12
fclass.d x16, f20
csrrs x20, fflags, x0
ori x14, x19, 450
sll x15, x13, x18
c.mv x20, x13
fmv.x.d x15, f16
csrrs x19, fflags, x0
li x12, 2415919059
amomax.d x17, x20, (x12)
li x11, 2415919060
fld f19, 13(x11)
csrrs x16, fflags, x0
fmin.d f19, f18, f16
csrrs x14, fflags, x0
divu x13, x18, x13
li x8, 2415919033
lw x13, 13(x8)
li x8, 2415919057
amomin.d x16, x13, (x8)
flt.s x14, f19, f15
csrrs x15, fflags, x0
minu x15, x18, x13
fminm.s f18, f17, f15
csrrs x17, fflags, x0
subw x18, x14, x16
binvi x16, x18, 4
fnmadd.s f19, f13, f14, f14, rup
csrrs x19, fflags, x0
fsgnj.s f18, f16, f15
csrrs x17, fflags, x0
sh2add x13, x20, x14
flt.d x13, f13, f16
csrrs x15, fflags, x0
fmax.s f17, f20, f13
csrrs x15, fflags, x0
mul x20, x13, x15
fnmsub.d f19, f14, f17, f15, dyn
csrrs x13, fflags, x0
fcvt.d.w f15, x18
csrrs x14, fflags, x0
fleq.s x17, f13, f16
csrrs x16, fflags, x0
fcvt.d.l f19, x13, rtz
csrrs x13, fflags, x0
fence.i
subw x13, x13, x17
fence.tso
bext x17, x14, x20
li x8, 2415919055
amomaxu.w.aqrl x17, x15, (x8)
fmaxm.s f19, f19, f15
csrrs x14, fflags, x0
ctz x19, x16
divw x18, x17, x20
fle.s x17, f19, f14
csrrs x18, fflags, x0
sraiw x20, x19, 29
feq.s x16, f17, f20
csrrs x13, fflags, x0
c.lui x19, 0xa
c.or x13, x13
fmadd.d f13, f20, f15, f20, dyn
csrrs x18, fflags, x0
add x15, x15, x14
fltq.s x17, f16, f19
csrrs x13, fflags, x0
c.mv x16, x17
li x9, 2415919036
sb x20, 15(x9)
fleq.s x19, f15, f18
csrrs x14, fflags, x0
srai x14, x16, 45
fence.tso
li x10, 2415919050
fsw f20, 7(x10)
csrrs x14, fflags, x0
xor x17, x17, x16
li x8, 2415919042
c.ld x15, 8(x8)
fadd.s f15, f13, f14, rdn
csrrs x19, fflags, x0
sltu x13, x17, x15
slti x17, x14, 554
fsgnj.d f15, f19, f17
csrrs x20, fflags, x0
fence.i
fle.d x14, f13, f13
csrrs x13, fflags, x0
flt.d x20, f18, f14
csrrs x15, fflags, x0
fltq.d x16, f17, f19
csrrs x15, fflags, x0
srli x20, x18, 56
srliw x20, x19, 21
c.li x16, -12
max x20, x18, x13
fcvt.s.w f15, x19, dyn
csrrs x16, fflags, x0
lui x16, 233472
fltq.s x13, f20, f16
csrrs x18, fflags, x0
bext x17, x16, x14
fcvt.l.s x17, f17, dyn
csrrs x13, fflags, x0
fmadd.s f16, f13, f19, f17, dyn
csrrs x16, fflags, x0
fcvt.d.lu f15, x18, rdn
csrrs x19, fflags, x0
li x11, 2415919042
lbu x16, 9(x11)
fsqrt.s f19, f15, rmm
csrrs x17, fflags, x0
fdiv.d f19, f16, f16, rup
csrrs x17, fflags, x0
li x9, 2415919041
amominu.d.aqrl x15, x19, (x9)
sraiw x18, x15, 18
srli x19, x15, 48
li x9, 2415919071
c.sw x14, 4(x9)
fcvt.s.l f14, x15, rmm
csrrs x13, fflags, x0
mulw x15, x20, x16
li x10, 2415919072
amoxor.w.aq x17, x15, (x10)
li x20, 3344428708264684516
csrrc x13, dpc, x20
li x11, 2415919039
ld x18, 8(x11)
fli.d f14, 2.0
csrrs x15, fflags, x0
li x11, 2415919043
amomax.w.rl x14, x14, (x11)
feq.d x13, f14, f15
csrrs x13, fflags, x0
c.li x13, 2
max x14, x16, x13
c.lui x15, 0x3
slli x15, x16, 61
li x11, 2415919070
amominu.d x19, x16, (x11)
sext.h x19, x15
add.uw x13, x19, x19
bset x16, x16, x15
subw x15, x13, x18
li x11, 2415919045
sh x17, 11(x11)
clzw x19, x15
bclri x20, x19, 35
li x9, 2415919060
ld x18, 14(x9)
li x10, 2415919036
amoswap.d.rl x19, x16, (x10)
fcvt.d.wu f20, x19
csrrs x14, fflags, x0
sext.b x18, x14
fnmadd.d f17, f16, f17, f17, rtz
csrrs x16, fflags, x0
li x12, 2415919066
c.sd x15, 0(x12)
li x15, 23
csrrs x15, fflags, x15
slt x17, x16, x14
li x11, 2415919071
c.sd x13, 16(x11)
bset x18, x16, x14
c.add x14, x17
fence.i
fcvt.d.lu f20, x19, rmm
csrrs x20, fflags, x0
fmv.x.w x15, f15
csrrs x13, fflags, x0
min x14, x15, x13
sll x15, x17, x18
fmsub.s f20, f15, f18, f14, rmm
csrrs x14, fflags, x0
c.and x13, x13
fence.tso
mulh x16, x13, x20
feq.s x13, f17, f16
csrrs x20, fflags, x0
sh1add.uw x13, x13, x13
c.addi x14, 21
fle.d x14, f17, f19
csrrs x15, fflags, x0
fence o, o
fence ir, ir
fmax.d f16, f19, f17
csrrs x18, fflags, x0
fsub.d f17, f18, f20, rmm
csrrs x18, fflags, x0
li x16, -6088435279724865433
csrrc x18, instret, x16
li x12, 2415919035
fsw f18, 12(x12)
csrrs x20, fflags, x0
li x11, 2415919048
fld f18, 16(x11)
csrrs x20, fflags, x0
fcvt.s.w f17, x18, rdn
csrrs x19, fflags, x0
srai x17, x17, 21
li x12, 2415919040
lbu x20, 14(x12)
c.addi x17, -26
sh1add.uw x18, x13, x18
ori x15, x19, -1090
fence.tso
fsqrt.d f18, f13, rne
csrrs x14, fflags, x0
fleq.d x16, f19, f17
csrrs x13, fflags, x0
fmaxm.d f16, f15, f19
csrrs x14, fflags, x0
fli.s f17, inf
csrrs x17, fflags, x0
li x9, 2415919035
sw x17, 6(x9)
clz x15, x13
slliw x15, x15, 3
fmadd.s f17, f17, f18, f20, rup
csrrs x18, fflags, x0
li x8, 2415919058
amoand.d x17, x14, (x8)
fcvt.s.l f18, x20, rup
csrrs x19, fflags, x0
li x9, 2415919066
fld f15, 0(x9)
csrrs x19, fflags, x0
fmsub.s f14, f15, f13, f18, rmm
csrrs x18, fflags, x0
sll x13, x17, x15
fcvt.s.wu f20, x15, rne
csrrs x20, fflags, x0
sh1add x16, x18, x13
fcvt.d.lu f15, x15, dyn
csrrs x20, fflags, x0
fence.i
orc.b x18, x16
c.add x14, x19
slliw x18, x13, 18
fclass.d x15, f18
csrrs x18, fflags, x0
bext x18, x17, x13
sh3add x19, x14, x18
bext x16, x14, x15
li x12, 2415919065
amoor.d.aqrl x14, x20, (x12)
li x11, 2415919038
amoxor.d x19, x13, (x11)
slli x13, x14, 39
max x18, x20, x14
li x10, 2415919050
amoand.d.aq x14, x15, (x10)
slti x18, x14, -1728
fltq.s x16, f18, f13
csrrs x18, fflags, x0
fcvt.d.s f16, f15
csrrs x18, fflags, x0
divw x16, x13, x18
li x12, 2415919053
lh x18, 6(x12)
fnmadd.s f17, f13, f18, f19, rmm
csrrs x17, fflags, x0
ctz x17, x14
fence.i
subw x16, x15, x16
flt.s x15, f17, f20
csrrs x16, fflags, x0
mulhsu x13, x18, x17
li x11, 2415919065
amomax.d.aqrl x16, x16, (x11)
zext.h x20, x16
fmadd.d f16, f20, f14, f13, rmm
csrrs x17, fflags, x0
bset x19, x17, x14
li x12, 2415919039
lw x19, 10(x12)
xor x13, x17, x15
mulhu x18, x19, x14
fmin.s f13, f19, f15
csrrs x17, fflags, x0
fdiv.d f13, f15, f13, dyn
csrrs x16, fflags, x0
cpopw x14, x15
li x12, 2415919059
fld f20, 16(x12)
csrrs x16, fflags, x0
fcvt.lu.d x20, f18, rup
csrrs x13, fflags, x0
fence w, w
li x11, 2415919052
fsd f14, 0(x11)
csrrs x15, fflags, x0
srlw x20, x20, x18
fsgnjn.d f17, f18, f18
csrrs x19, fflags, x0
fminm.s f18, f13, f17
csrrs x18, fflags, x0
bseti x17, x17, 57
feq.s x15, f13, f19
csrrs x16, fflags, x0
sub x15, x20, x15
fnmsub.d f17, f19, f16, f17, dyn
csrrs x13, fflags, x0
c.nop
li x9, 2415919059
ld x14, 0(x9)
xori x14, x19, 1610
csrrsi x18, dpc, 2
ori x14, x19, -1437
sltu x15, x18, x18
li x10, 2415919062
amoadd.w.rl x16, x14, (x10)
sh2add.uw x18, x13, x17
c.addi x17, -32
fsgnjn.s f17, f17, f16
csrrs x14, fflags, x0
fmv.x.d x15, f20
csrrs x20, fflags, x0
li x10, 2415919072
c.lw x15, 16(x10)
sllw x20, x19, x14
sltiu x14, x13, 590
fmv.x.d x17, f17
csrrs x20, fflags, x0
c.andi x14, 22
and x20, x19, x14
zext.h x13, x15
li x11, 2415919070
amoor.w.rl x19, x14, (x11)
feq.s x18, f19, f20
csrrs x16, fflags, x0
maxu x18, x20, x19
zext.h x19, x13
froundnx.s f19, f15, rmm
csrrs x14, fflags, x0
fcvt.s.d f19, f17, rne
csrrs x20, fflags, x0
feq.s x16, f16, f15
csrrs x20, fflags, x0
li x9, 2415919064
amomin.w.rl x19, x15, (x9)
fence.i
fcvt.s.wu f19, x16, rne
csrrs x20, fflags, x0
fmv.x.w x13, f19
csrrs x20, fflags, x0
fle.s x14, f13, f18
csrrs x15, fflags, x0
addw x15, x18, x17
fcvt.s.l f14, x17, rne
csrrs x14, fflags, x0
fle.d x18, f17, f15
csrrs x14, fflags, x0
fmv.x.d x13, f17
csrrs x14, fflags, x0
li x11, 2415919049
lw x17, 1(x11)
fence.i
li x9, 2415919035
amoadd.d.aq x19, x14, (x9)
fence.i
fround.s f13, f16, dyn
csrrs x16, fflags, x0
fence.i
min x15, x14, x16
fence.tso
fmin.s f16, f18, f20
csrrs x19, fflags, x0
c.addw x15, x13
li x10, 2415919059
amomax.d.rl x14, x19, (x10)
sra x16, x19, x13
divuw x14, x20, x17
fle.s x16, f19, f13
csrrs x18, fflags, x0
fmsub.s f18, f16, f14, f13, rdn
csrrs x18, fflags, x0
fnmadd.d f16, f17, f18, f15, rdn
csrrs x15, fflags, x0
sh3add x14, x20, x18
li x11, 2415919052
amoand.d x16, x13, (x11)
fmadd.s f13, f16, f20, f16, rdn
csrrs x16, fflags, x0
fnmsub.s f20, f15, f14, f18, rne
csrrs x20, fflags, x0
sub x14, x17, x18
max x16, x14, x17
bext x19, x18, x16
li x8, 2415919050
amoxor.d.aq x16, x15, (x8)
slliw x16, x20, 7
slliw x19, x20, 19
bext x16, x20, x19
fmaxm.s f16, f15, f15
csrrs x14, fflags, x0
li x12, 2415919065
amoswap.d x17, x19, (x12)
li x10, 2415919045
fld f15, 13(x10)
csrrs x20, fflags, x0
addiw x14, x15, 2008
li x9, 2415919058
amomin.w.aq x16, x17, (x9)
feq.s x17, f16, f14
csrrs x13, fflags, x0
fence.i
divw x14, x13, x14
c.add x15, x14
fcvt.lu.s x17, f15, dyn
csrrs x13, fflags, x0
fsgnjx.d f17, f17, f16
csrrs x15, fflags, x0
fsub.s f17, f16, f14, rne
csrrs x15, fflags, x0
ctzw x20, x20
fence.i
li x10, 2415919048
fsd f18, 15(x10)
csrrs x15, fflags, x0
divuw x13, x13, x17
fmax.d f19, f15, f14
csrrs x16, fflags, x0
subw x18, x15, x20
li x10, 2415919064
sb x15, 14(x10)
slliw x20, x20, 1
slli.uw x18, x16, 29
li x10, 2415919038
flw f18, 5(x10)
csrrs x13, fflags, x0
li x11, 2415919037
lb x18, 9(x11)
fcvtmod.w.d x19, f18, rtz
csrrs x13, fflags, x0
fle.s x16, f20, f16
csrrs x17, fflags, x0
li x2, 2415919049
c.swsp x16, 8(sp)
li x9, 2415919059
fsw f14, 9(x9)
csrrs x16, fflags, x0
mulhu x16, x19, x15
ori x16, x13, -1830
fmin.s f15, f15, f14
csrrs x19, fflags, x0
fmax.s f20, f17, f20
csrrs x19, fflags, x0
fsub.d f14, f15, f16, dyn
csrrs x18, fflags, x0
fmv.w.x f14, x13
csrrs x16, fflags, x0
sh3add x18, x15, x17
fcvt.d.w f17, x18
csrrs x20, fflags, x0
fmax.d f18, f19, f15
csrrs x20, fflags, x0
fsub.d f20, f18, f20, rne
csrrs x20, fflags, x0
li x9, 2415919054
lh x14, 9(x9)
fle.d x20, f13, f15
csrrs x15, fflags, x0
andi x20, x14, -544
fcvt.d.wu f18, x18
csrrs x18, fflags, x0
c.slli x15, 62
sh2add x14, x16, x18
fdiv.d f17, f13, f20, rtz
csrrs x18, fflags, x0
c.mv x14, x17
c.add x13, x20
li x10, 2415919040
amoor.w.aq x14, x17, (x10)
li x2, 2415919044
c.sdsp x17, 0(sp)
add.uw x14, x15, x17
remu x15, x17, x16
li x8, 2415919069
lb x15, 4(x8)
li x10, 2415919046
amoadd.d x14, x13, (x10)
c.srli x14, 36
slli x15, x14, 17
lui x13, 630784
xor x15, x14, x16
c.subw x13, x14
bset x15, x13, x17
fmul.d f16, f20, f18, dyn
csrrs x19, fflags, x0
sext.h x20, x15
bset x17, x14, x14
slli x15, x14, 21
fmul.s f16, f14, f13, rtz
csrrs x16, fflags, x0
c.andi x15, 23
li x12, 2415919061
amomaxu.w.aq x14, x18, (x12)
fsub.d f19, f15, f15, rdn
csrrs x13, fflags, x0
li x9, 2415919056
flw f18, 8(x9)
csrrs x19, fflags, x0
fmsub.s f16, f15, f19, f14, rmm
csrrs x17, fflags, x0
fltq.d x16, f19, f18
csrrs x17, fflags, x0
sh2add.uw x19, x16, x17
clzw x18, x17
mulhu x17, x19, x17
li x11, 2415919060
amomaxu.w.rl x16, x16, (x11)
li x9, 2415919037
amomax.d x14, x17, (x9)
li x12, 2415919060
amominu.d.rl x19, x13, (x12)
li x10, 2415919060
amominu.w x17, x13, (x10)
fsub.d f14, f18, f14, dyn
csrrs x13, fflags, x0
li x12, 2415919060
amoswap.w.aqrl x16, x19, (x12)
sraiw x20, x19, 20
c.subw x15, x13
max x19, x17, x19
c.add x15, x14
ori x16, x16, 118
binv x17, x15, x18
remu x14, x19, x14
c.ebreak
fmv.x.d x20, f17
csrrs x16, fflags, x0
fadd.s f19, f13, f18, rmm
csrrs x16, fflags, x0
orc.b x18, x19
c.or x15, x15
fsub.d f17, f14, f19, rtz
csrrs x16, fflags, x0
li x18, 6239790661549622263
csrrc x17, time, x18
flt.d x15, f16, f16
csrrs x19, fflags, x0
sraw x17, x15, x17
feq.d x19, f15, f15
csrrs x16, fflags, x0
fcvt.s.d f15, f17, rmm
csrrs x13, fflags, x0
c.mv x18, x15
fround.d f13, f17, dyn
csrrs x18, fflags, x0
fsgnj.s f17, f18, f15
csrrs x16, fflags, x0
li x12, 2415919038
flw f14, 8(x12)
csrrs x17, fflags, x0
fence.i
li x9, 2415919034
amoadd.d.aqrl x13, x20, (x9)
sh2add x13, x18, x20
sh1add x18, x19, x15
fround.s f16, f17, dyn
csrrs x20, fflags, x0
fence irw, iow
fence.i
li x12, 2415919053
amoor.d.aq x13, x20, (x12)
or x20, x17, x16
c.srai x13, 56
c.srli x13, 2
fmsub.d f17, f13, f18, f17, rtz
csrrs x16, fflags, x0
fcvt.s.w f14, x20, rne
csrrs x13, fflags, x0
li x11, 2415919055
amomaxu.w x17, x13, (x11)
bset x19, x20, x18
li x8, 2415919046
amoadd.w.rl x20, x18, (x8)
c.add x14, x17
fleq.s x15, f20, f19
csrrs x20, fflags, x0
fcvt.l.d x13, f17, dyn
csrrs x15, fflags, x0
li x8, 2415919050
amoand.d.rl x15, x14, (x8)
fence.i
slli x16, x17, 31
mulhu x18, x19, x19
li x12, 2415919061
c.lw x15, 4(x12)
fence.i
c.addiw x18, 5
c.or x15, x14
fmul.d f17, f17, f16, dyn
csrrs x14, fflags, x0
srliw x16, x15, 2
c.slli x15, 41
li x10, 2415919040
c.lw x15, 0(x10)
li x11, 2415919033
sw x16, 11(x11)
ctzw x15, x17
clz x17, x16
and x15, x13, x18
li x11, 2415919051
c.sw x15, 12(x11)
fnmadd.d f19, f13, f18, f19, rne
csrrs x18, fflags, x0
divuw x13, x13, x17
fadd.d f17, f17, f17, rdn
csrrs x14, fflags, x0
li x10, 2415919036
c.sd x13, 8(x10)
fmaxm.s f19, f16, f20
csrrs x18, fflags, x0
fmin.d f14, f16, f20
csrrs x14, fflags, x0
xori x18, x20, -229
froundnx.d f20, f19, rne
csrrs x17, fflags, x0
feq.d x14, f16, f14
csrrs x16, fflags, x0
fsgnj.s f16, f13, f15
csrrs x15, fflags, x0
sh3add x13, x19, x13
zext.h x20, x17
fcvt.l.d x20, f20, dyn
csrrs x20, fflags, x0
li x12, 2415919072
sd x15, 5(x12)
c.slli x16, 44
fmax.s f15, f14, f17
csrrs x19, fflags, x0
c.add x19, x16
fnmadd.d f15, f14, f15, f14, rmm
csrrs x17, fflags, x0
li x9, 2415919064
sb x14, 9(x9)
fadd.s f13, f13, f15, rup
csrrs x18, fflags, x0
sltiu x19, x15, -441
cpop x14, x18
fsub.d f15, f17, f19, rne
csrrs x15, fflags, x0
slti x20, x20, -1899
remu x16, x17, x16
fmv.d.x f14, x18
csrrs x15, fflags, x0
li x10, 2415919072
amominu.d.rl x18, x18, (x10)
andi x19, x15, 728
li x9, 2415919054
fsw f18, 14(x9)
csrrs x17, fflags, x0
c.li x18, -2
fsgnjx.d f16, f19, f15
csrrs x16, fflags, x0
fsgnjx.d f14, f18, f20
csrrs x20, fflags, x0
fmsub.s f13, f17, f16, f13, rne
csrrs x18, fflags, x0
fsgnjx.d f16, f13, f18
csrrs x19, fflags, x0
bexti x15, x15, 41
li x2, 2415919038
c.lwsp x19, 12(sp)
froundnx.s f16, f20, dyn
csrrs x19, fflags, x0
c.add x18, x14
li x9, 2415919037
c.lw x13, 12(x9)
orc.b x13, x19
remuw x16, x20, x19
c.addiw x17, 23
clzw x14, x14
srlw x20, x19, x13
fsgnj.d f19, f16, f16
csrrs x15, fflags, x0
fcvt.w.d x17, f17, dyn
csrrs x13, fflags, x0
fcvt.wu.s x19, f16, rup
csrrs x20, fflags, x0
fmaxm.d f13, f20, f15
csrrs x18, fflags, x0
c.slli x19, 16
fcvt.wu.s x14, f19, rmm
csrrs x20, fflags, x0
li x10, 2415919060
sh x16, 9(x10)
bset x16, x15, x20
div x15, x20, x17
remw x15, x19, x17
mulhu x14, x14, x13
c.lui x16, 0xffff1
fcvt.d.wu f13, x17
csrrs x19, fflags, x0
fence irw, rw
li x2, 2415919071
c.sdsp x13, 16(sp)
li x12, 2415919035
amomaxu.w.aqrl x20, x14, (x12)
c.addw x14, x15
minu x19, x15, x13
fleq.d x18, f19, f19
csrrs x15, fflags, x0
ctz x19, x18
fcvt.w.s x13, f20, rmm
csrrs x17, fflags, x0
li x8, 2415919034
lwu x18, 8(x8)
c.li x13, 25
div x20, x19, x14
zext.h x14, x15
fnmadd.d f16, f19, f20, f17, rup
csrrs x19, fflags, x0
divuw x18, x19, x14
c.srli x15, 25
c.nop
bclri x20, x13, 43
mulhu x18, x18, x18
li x8, 2415919046
c.sw x13, 12(x8)
li x2, 2415919046
c.ldsp x14, 0(sp)
flt.s x20, f20, f20
csrrs x14, fflags, x0
fcvt.s.d f19, f17, rmm
csrrs x18, fflags, x0
li x10, 2415919041
amoswap.w x16, x19, (x10)
li x9, 2415919038
amomaxu.d.rl x16, x16, (x9)
c.addw x15, x15
li x10, 2415919060
amominu.d.rl x18, x14, (x10)
slt x19, x17, x20
fsgnj.s f17, f16, f18
csrrs x15, fflags, x0
fmaxm.d f19, f15, f19
csrrs x13, fflags, x0
remuw x15, x18, x19
fcvt.l.d x13, f16, dyn
csrrs x16, fflags, x0
li x11, 2415919046
amomin.w.aq x14, x14, (x11)
fmv.d.x f16, x13
csrrs x16, fflags, x0
sraiw x16, x16, 9
sraw x15, x17, x15
fround.s f18, f13, dyn
csrrs x17, fflags, x0
fcvt.lu.s x17, f18, dyn
csrrs x18, fflags, x0
minu x20, x16, x17
fsub.s f16, f16, f19, rup
csrrs x18, fflags, x0
fcvt.s.wu f15, x17, rdn
csrrs x14, fflags, x0
sraw x17, x17, x13
srlw x17, x16, x20
fmv.d.x f16, x14
csrrs x19, fflags, x0
fnmadd.d f19, f16, f20, f19, rne
csrrs x17, fflags, x0
li x2, 2415919068
c.ldsp x18, 8(sp)
li x8, 2415919055
lhu x20, 16(x8)
c.nop
fence.i
li x11, 2415919065
c.sw x13, 8(x11)
fmaxm.s f17, f16, f20
csrrs x20, fflags, x0
fsgnjn.d f19, f14, f18
csrrs x17, fflags, x0
cpop x14, x17
fleq.d x20, f15, f18
csrrs x17, fflags, x0
froundnx.d f18, f16, rmm
csrrs x13, fflags, x0
fcvt.lu.d x17, f20, dyn
csrrs x13, fflags, x0
fltq.s x17, f20, f20
csrrs x13, fflags, x0
srli x20, x13, 1
divuw x18, x15, x14
sub x15, x14, x13
fmin.d f15, f15, f18
csrrs x13, fflags, x0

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