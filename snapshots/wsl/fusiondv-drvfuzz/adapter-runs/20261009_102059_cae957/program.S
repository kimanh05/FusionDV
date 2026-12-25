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
li x13, 0xb52710fe686a9241
li x14, 0xbe4a01ecacafa6a8
li x15, 0x5ba548061b6bb209
li x16, 0x7e8ebf86f81c6d35
li x17, 0x337ac6dec8c805be
li x18, 0x3fe83adddcf770e4
li x19, 0x2b496db44fe017d7
li x20, 0xbc828f77cc1d5ed2
li x8, 0xafe8d683088a1dc0
fmv.d.x f13, x8
li x8, 0x7dfd1a5311139697
fmv.d.x f14, x8
li x8, 0xf593f2872ce13b6c
fmv.d.x f15, x8
li x8, 0x534125a3c5153764
fmv.d.x f16, x8
li x8, 0xa25c105b523847e6
fmv.d.x f17, x8
li x8, 0x30a5ea065033f6e7
fmv.d.x f18, x8
li x8, 0x31c5e5f7a81c87d7
fmv.d.x f19, x8
li x8, 0x4e81873092d7a6bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc6084ef433fa0317
sd x10, 0(x9)
li x10, 0xd84861971a4b1e33
sd x10, 8(x9)
li x10, 0xc944b6799f5a8244
sd x10, 16(x9)
li x10, 0x344c6595ce339d9f
sd x10, 24(x9)
li x10, 0x67d39257e939541c
sd x10, 32(x9)
li x10, 0xa140ac5bd3550f4d
sd x10, 40(x9)
li x10, 0xdc8e3d700c5b7f9f
sd x10, 48(x9)
li x10, 0x6cdf3a17cca9e102
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srl x14, x16, x18
fsgnj.d f18, f18, f16
csrrs x16, fflags, x0
fmax.s f14, f20, f19
csrrs x16, fflags, x0
c.ebreak
fltq.d x18, f14, f17
csrrs x19, fflags, x0
div x16, x19, x14
binvi x15, x15, 2
fsgnj.d f18, f17, f15
csrrs x15, fflags, x0
fli.s f16, 0x1.0p-3
csrrs x15, fflags, x0
add x14, x17, x20
add x18, x17, x20
li x10, 2415919057
amominu.w.rl x19, x13, (x10)
slti x16, x18, -1348
divu x19, x18, x18
fdiv.d f17, f14, f20, rne
csrrs x18, fflags, x0
li x9, 2415919045
amominu.d x18, x14, (x9)
li x12, 2415919070
amoswap.d x19, x17, (x12)
fmv.d.x f20, x18
csrrs x16, fflags, x0
li x10, 2415919044
amoswap.w.aqrl x18, x13, (x10)
mulw x15, x19, x18
fleq.d x19, f20, f14
csrrs x16, fflags, x0
or x14, x19, x14
fcvt.s.l f19, x16, dyn
csrrs x18, fflags, x0
xori x13, x20, -1737
zext.h x14, x16
flt.s x14, f16, f15
csrrs x19, fflags, x0
fleq.s x13, f13, f14
csrrs x13, fflags, x0
feq.d x16, f15, f14
csrrs x16, fflags, x0
addw x15, x17, x13
zext.h x16, x13
fsgnj.s f17, f15, f20
csrrs x19, fflags, x0
divw x14, x20, x19
sh3add x13, x19, x16
div x19, x17, x15
fcvt.lu.d x13, f16, dyn
csrrs x17, fflags, x0
fmin.s f14, f16, f15
csrrs x17, fflags, x0
sraiw x14, x14, 9
add.uw x18, x16, x13
fltq.d x18, f20, f20
csrrs x14, fflags, x0
li x9, 2415919060
amoand.w.aq x16, x14, (x9)
fsqrt.s f13, f19, dyn
csrrs x16, fflags, x0
c.add x14, x15
fadd.d f18, f18, f15, rmm
csrrs x18, fflags, x0
fsgnj.d f19, f20, f17
csrrs x17, fflags, x0
fleq.d x20, f18, f13
csrrs x14, fflags, x0
slt x13, x16, x18
fmv.w.x f13, x13
csrrs x15, fflags, x0
ori x20, x16, 1477
li x2, 2415919038
c.sdsp x16, 8(sp)
min x20, x16, x14
cpopw x19, x17
fminm.s f20, f14, f20
csrrs x16, fflags, x0
csrrwi x13, dscratch0, 0
fmax.d f14, f16, f18
csrrs x14, fflags, x0
fleq.s x13, f14, f20
csrrs x18, fflags, x0
li x8, 2415919071
lbu x19, 10(x8)
orc.b x17, x19
li x9, 2415919070
c.ld x15, 8(x9)
fsgnj.d f20, f16, f17
csrrs x19, fflags, x0
fsqrt.d f18, f18, dyn
csrrs x16, fflags, x0
bclr x17, x20, x20
c.addiw x18, 6
li x10, 2415919066
lh x16, 4(x10)
xori x17, x13, -1096
c.and x13, x14
fcvt.lu.d x14, f15, rdn
csrrs x18, fflags, x0
fcvt.lu.s x20, f20, rtz
csrrs x15, fflags, x0
fltq.d x16, f18, f18
csrrs x13, fflags, x0
c.addw x14, x15
sub x15, x15, x17
flt.d x17, f13, f19
csrrs x18, fflags, x0
fence.i
min x17, x20, x14
addw x18, x14, x16
c.sub x14, x14
mul x16, x17, x14
li x10, 2415919038
amomaxu.d x16, x17, (x10)
fcvt.l.s x16, f15, rmm
csrrs x17, fflags, x0
c.lui x19, 0xfffe7
addi x16, x13, 786
fence.i
li x8, 2415919054
amomin.w x15, x18, (x8)
fnmadd.d f19, f16, f13, f14, rtz
csrrs x15, fflags, x0
fcvt.l.d x17, f19, rmm
csrrs x20, fflags, x0
flt.s x15, f19, f17
csrrs x19, fflags, x0
binv x14, x20, x18
fleq.s x20, f16, f18
csrrs x15, fflags, x0
li x12, 2415919054
lbu x20, 11(x12)
c.add x18, x20
fence.i
divw x19, x13, x14
or x17, x20, x16
fence.i
divw x20, x13, x20
slli x20, x18, 63
fle.s x13, f14, f20
csrrs x17, fflags, x0
c.add x17, x14
orc.b x14, x17
ctzw x18, x14
sllw x15, x19, x16
li x12, 2415919033
amomin.d.aqrl x14, x15, (x12)
fsgnjn.d f17, f15, f19
csrrs x20, fflags, x0
bseti x20, x19, 50
li x11, 2415919063
amomin.d.rl x15, x16, (x11)
srlw x16, x14, x17
fmv.d.x f16, x18
csrrs x13, fflags, x0
mulhsu x19, x17, x15
c.add x16, x16
lui x13, 303104
fence.i
c.andi x13, -23
fmul.d f15, f17, f14, rup
csrrs x19, fflags, x0
li x11, 2415919036
amoadd.w.aq x19, x20, (x11)
c.ebreak
li x11, 2415919045
sd x15, 11(x11)
sext.h x17, x19
sub x13, x13, x19
minu x19, x13, x19
fcvt.s.wu f16, x18, dyn
csrrs x15, fflags, x0
srai x15, x13, 59
ctz x13, x16
bclri x13, x20, 40
min x13, x14, x13
sll x20, x13, x14
divuw x17, x17, x17
fround.s f20, f20, rtz
csrrs x16, fflags, x0
fence.tso
fmadd.s f20, f15, f16, f14, rtz
csrrs x20, fflags, x0
fence.i
maxu x14, x20, x17
fcvt.d.wu f18, x15
csrrs x14, fflags, x0
bset x13, x17, x19
fsqrt.s f20, f14, rdn
csrrs x13, fflags, x0
fmv.x.d x17, f20
csrrs x13, fflags, x0
xor x14, x15, x13
fcvt.d.w f19, x14
csrrs x17, fflags, x0
add.uw x15, x20, x17
csrrwi x13, time, 1
c.srli x13, 60
sraiw x15, x19, 11
mulhu x15, x15, x18
sh3add x18, x16, x16
fcvt.s.w f14, x16, rne
csrrs x14, fflags, x0
c.add x13, x19
srai x20, x14, 47
addw x14, x13, x15
li x12, 2415919072
amomaxu.w x16, x18, (x12)
bclr x13, x17, x18
fcvt.d.wu f19, x17
csrrs x14, fflags, x0
divuw x20, x17, x16
fround.s f16, f13, rdn
csrrs x15, fflags, x0
fcvt.w.d x19, f18, rup
csrrs x20, fflags, x0
flt.d x18, f17, f18
csrrs x15, fflags, x0
li x11, 2415919043
amoadd.w.aq x18, x15, (x11)
fmul.d f14, f16, f15, dyn
csrrs x14, fflags, x0
add x18, x15, x17
ori x17, x20, -1675
fsgnjx.d f18, f13, f18
csrrs x17, fflags, x0
li x8, 2415919043
amomaxu.w.rl x20, x13, (x8)
li x11, 2415919038
fsd f18, 3(x11)
csrrs x18, fflags, x0
c.slli x16, 34
sh2add x18, x18, x17
fcvtmod.w.d x13, f15, rtz
csrrs x18, fflags, x0
flt.s x15, f19, f16
csrrs x19, fflags, x0
divuw x14, x19, x19
c.ebreak
li x9, 2415919054
lbu x13, 10(x9)
li x12, 2415919055
c.ld x15, 0(x12)
fcvt.l.d x19, f15, rmm
csrrs x14, fflags, x0
fsub.d f17, f19, f20, rup
csrrs x15, fflags, x0
fminm.s f16, f18, f18
csrrs x19, fflags, x0
fmv.w.x f19, x14
csrrs x19, fflags, x0
sra x13, x20, x13
li x12, 2415919039
lhu x15, 1(x12)
csrrsi x16, mtval2, 15
c.addiw x20, -20
flt.d x18, f18, f16
csrrs x14, fflags, x0
li x2, 2415919057
c.lwsp x16, 16(sp)
binvi x18, x16, 36
li x11, 2415919039
amomaxu.w.aqrl x20, x15, (x11)
and x18, x20, x20
c.addi x19, -31
slt x14, x18, x17
froundnx.d f14, f16, rdn
csrrs x20, fflags, x0
c.or x15, x15
fmv.w.x f13, x14
csrrs x19, fflags, x0
c.addiw x17, -1
flt.s x15, f18, f14
csrrs x18, fflags, x0
mul x13, x15, x19
bexti x16, x13, 4
fence.i
fcvt.s.lu f20, x13, rdn
csrrs x20, fflags, x0
mulh x13, x16, x13
fdiv.s f15, f18, f19, rup
csrrs x15, fflags, x0
fltq.d x18, f20, f14
csrrs x15, fflags, x0
sraiw x19, x14, 26
fence i, ir
fle.d x15, f15, f17
csrrs x18, fflags, x0
fcvt.w.d x16, f19, rmm
csrrs x16, fflags, x0
fround.s f15, f16, rtz
csrrs x19, fflags, x0
c.srai x15, 48
fli.s f14, 1.5
csrrs x15, fflags, x0
sll x20, x18, x18
li x10, 2415919045
sw x16, 13(x10)
fmv.x.d x20, f18
csrrs x16, fflags, x0
li x11, 2415919038
amomin.w.aqrl x16, x18, (x11)
li x11, 2415919034
amoor.w.aq x19, x18, (x11)
fsgnj.d f20, f20, f18
csrrs x19, fflags, x0
fcvt.s.wu f20, x20, dyn
csrrs x13, fflags, x0
clz x20, x20
c.addiw x17, -27
fence.i
fcvt.d.w f13, x18
csrrs x14, fflags, x0
ctz x18, x15
ori x20, x16, -49
cpop x14, x19
li x12, 2415919049
sh x18, 6(x12)
fdiv.s f15, f17, f15, dyn
csrrs x20, fflags, x0
li x8, 2415919036
lhu x17, 12(x8)
srai x20, x16, 21
and x15, x15, x17
fltq.d x18, f20, f16
csrrs x18, fflags, x0
li x10, 2415919052
amoor.d.aqrl x17, x15, (x10)
fmsub.s f13, f13, f16, f16, rne
csrrs x18, fflags, x0
c.li x19, 5
srl x19, x19, x15
c.or x14, x15
froundnx.d f16, f19, dyn
csrrs x18, fflags, x0
li x8, 2415919041
amoxor.d.rl x15, x15, (x8)
c.nop
fcvt.wu.s x20, f14, rne
csrrs x19, fflags, x0
fmul.s f16, f13, f18, dyn
csrrs x19, fflags, x0
or x16, x14, x16
li x2, 2415919062
c.swsp x15, 8(sp)
froundnx.d f15, f13, dyn
csrrs x15, fflags, x0
fcvt.l.d x20, f18, rtz
csrrs x14, fflags, x0
li x11, 2415919038
sd x15, 9(x11)
li x12, 2415919035
lh x17, 3(x12)
slliw x13, x13, 24
slt x15, x20, x13
sh1add x19, x18, x18
fcvtmod.w.d x17, f17, rtz
csrrs x15, fflags, x0
c.addw x14, x13
mulh x14, x16, x15
binv x17, x15, x18
bclri x18, x14, 5
c.andi x14, -23
srai x20, x13, 23
zext.h x20, x13
sra x13, x20, x17
c.sub x13, x13
li x12, 2415919049
amoadd.d.aq x14, x14, (x12)
li x8, 2415919039
amomin.d x18, x20, (x8)
sh2add x16, x14, x15
fltq.d x16, f13, f20
csrrs x17, fflags, x0
fmaxm.s f14, f19, f19
csrrs x14, fflags, x0
mulhu x13, x17, x15
divu x20, x18, x15
fnmsub.d f18, f19, f16, f20, dyn
csrrs x13, fflags, x0
fcvt.d.l f19, x16, rup
csrrs x13, fflags, x0
c.li x14, -13
csrrwi x20, dpc, 28
binvi x19, x20, 36
c.andi x14, -28
div x14, x15, x18
fsgnj.d f15, f17, f18
csrrs x16, fflags, x0
fmul.d f14, f14, f16, dyn
csrrs x19, fflags, x0
li x2, 2415919066
c.sdsp x19, 16(sp)
fmul.d f20, f17, f13, rne
csrrs x17, fflags, x0
c.xor x14, x15
li x11, 2415919059
amominu.w x18, x17, (x11)
srli x13, x14, 11
li x12, 2415919035
amomax.d x13, x16, (x12)
fsgnjx.s f15, f18, f19
csrrs x14, fflags, x0
fdiv.s f15, f13, f13, rtz
csrrs x16, fflags, x0
c.srai x14, 4
li x16, -9094078090306934066
csrrs x13, mtval, x16
fcvt.lu.d x18, f14, rup
csrrs x14, fflags, x0
fcvt.w.d x20, f15, rmm
csrrs x18, fflags, x0
sraiw x14, x17, 14
li x10, 2415919035
fsd f16, 1(x10)
csrrs x19, fflags, x0
fcvtmod.w.d x16, f17, rtz
csrrs x17, fflags, x0
c.addiw x15, 2
divw x17, x16, x16
li x11, 2415919037
amomaxu.w.aqrl x14, x17, (x11)
li x8, 2415919039
lw x17, 13(x8)
fnmadd.s f14, f20, f14, f15, dyn
csrrs x15, fflags, x0
fcvt.s.d f15, f14, rne
csrrs x17, fflags, x0
li x10, 2415919061
ld x15, 13(x10)
li x2, 2415919037
c.sdsp x19, 16(sp)
fence.tso
div x18, x17, x13
maxu x20, x19, x20
li x10, 2415919032
ld x17, 16(x10)
fsub.s f20, f20, f16, rmm
csrrs x14, fflags, x0
li x9, 2415919041
amomaxu.w.aqrl x14, x16, (x9)
fli.d f18, 0.5
csrrs x14, fflags, x0
li x2, 2415919050
c.sdsp x16, 16(sp)
c.subw x15, x14
bexti x13, x20, 58
remu x15, x14, x16
bext x19, x20, x19
mulh x13, x16, x13
fmv.x.d x14, f19
csrrs x17, fflags, x0
li x8, 2415919040
sw x19, 6(x8)
fmv.x.d x14, f13
csrrs x20, fflags, x0
c.or x13, x15
li x12, 2415919068
amomaxu.w x20, x16, (x12)
fleq.s x19, f17, f20
csrrs x17, fflags, x0
fcvt.d.lu f15, x13, rne
csrrs x16, fflags, x0
fence.i
fcvt.s.lu f19, x13, dyn
csrrs x17, fflags, x0
ctz x18, x17
sh3add.uw x18, x18, x18
li x10, 2415919053
c.lw x15, 8(x10)
sra x16, x16, x14
bext x18, x20, x18
fdiv.d f15, f19, f18, rmm
csrrs x13, fflags, x0
li x10, 2415919048
fsd f14, 6(x10)
csrrs x18, fflags, x0
fcvt.s.lu f16, x17, rtz
csrrs x20, fflags, x0
and x13, x17, x18
fmul.s f20, f19, f15, rdn
csrrs x19, fflags, x0
li x12, 2415919037
amomax.d x14, x17, (x12)
srai x20, x20, 24
lui x15, 962560
add.uw x17, x16, x17
li x10, 2415919070
amoor.d x13, x14, (x10)
fminm.d f17, f14, f20
csrrs x15, fflags, x0
li x2, 2415919065
c.sdsp x17, 8(sp)
sll x17, x14, x18
addiw x13, x15, 1923
fence.i
remu x14, x17, x14
fcvt.s.lu f16, x20, rne
csrrs x17, fflags, x0
c.or x13, x15
c.or x13, x15
fmul.s f13, f15, f18, dyn
csrrs x19, fflags, x0
fsub.s f19, f19, f16, dyn
csrrs x18, fflags, x0
ctz x16, x20
fcvt.d.w f15, x19
csrrs x13, fflags, x0
fleq.s x13, f15, f15
csrrs x16, fflags, x0
li x10, 2415919034
amoxor.w.rl x19, x18, (x10)
bseti x18, x20, 33
li x10, 2415919061
amomin.w x17, x13, (x10)
sll x17, x14, x15
li x9, 2415919045
sb x13, 14(x9)
add x13, x13, x14
li x11, 2415919046
c.sd x14, 8(x11)
li x10, 2415919071
amoswap.d.aq x19, x14, (x10)
fclass.s x17, f18
csrrs x17, fflags, x0
fsgnjx.d f18, f13, f15
csrrs x13, fflags, x0
fround.s f13, f19, rdn
csrrs x13, fflags, x0
c.lui x17, 0x1d
fmv.d.x f20, x19
csrrs x19, fflags, x0
fmul.s f13, f20, f17, rne
csrrs x18, fflags, x0
sraw x14, x13, x17
div x20, x14, x17
fence.tso
li x11, 2415919049
amoor.d.aq x16, x16, (x11)
srai x17, x18, 18
andi x14, x15, 1075
c.sub x13, x13
fsub.s f18, f15, f19, dyn
csrrs x20, fflags, x0
feq.s x18, f18, f17
csrrs x17, fflags, x0
fmul.d f20, f19, f19, rne
csrrs x19, fflags, x0
mulhu x18, x19, x16
fadd.s f15, f17, f14, rtz
csrrs x16, fflags, x0
li x8, 2415919057
lwu x19, 9(x8)
fcvt.s.l f18, x13, dyn
csrrs x16, fflags, x0
sh1add.uw x13, x16, x19
li x9, 2415919048
amoor.w.rl x18, x20, (x9)
li x12, 2415919057
amoswap.d.rl x13, x20, (x12)
fence.i
add.uw x14, x18, x15
fence.i
fcvt.wu.s x13, f17, dyn
csrrs x16, fflags, x0
fmin.d f17, f14, f15
csrrs x20, fflags, x0
mulhsu x16, x17, x16
c.ebreak
add.uw x19, x14, x18
fcvt.wu.s x18, f17, rmm
csrrs x14, fflags, x0
froundnx.d f15, f18, dyn
csrrs x19, fflags, x0
srl x14, x15, x13
clz x16, x19
li x8, 2415919033
lh x20, 7(x8)
li x12, 2415919061
amoswap.w.rl x17, x14, (x12)
fdiv.d f20, f18, f15, dyn
csrrs x20, fflags, x0
fcvt.lu.d x18, f15, rup
csrrs x19, fflags, x0
slli.uw x20, x18, 39
fli.d f18, 4.0
csrrs x16, fflags, x0
froundnx.d f14, f20, rmm
csrrs x17, fflags, x0
srli x17, x15, 5
binvi x14, x15, 50
li x12, 2415919041
sb x15, 1(x12)
sext.b x14, x15
srl x20, x15, x20
fle.s x20, f19, f18
csrrs x14, fflags, x0
clz x17, x20
fmsub.s f15, f14, f20, f15, rne
csrrs x17, fflags, x0
fmv.d.x f19, x19
csrrs x13, fflags, x0
fcvt.d.wu f15, x19
csrrs x14, fflags, x0
li x9, 2415919069
amoadd.w.aq x18, x19, (x9)
sext.h x20, x16
li x2, 2415919045
c.sdsp x18, 8(sp)
mulh x20, x18, x19
bclri x14, x18, 41
fence.i
li x12, 2415919041
amomin.d.rl x18, x14, (x12)
zext.h x15, x19
fsqrt.s f13, f14, dyn
csrrs x13, fflags, x0
li x11, 2415919070
amoor.w x14, x19, (x11)
li x10, 2415919041
amoadd.w.aq x20, x16, (x10)
fcvt.d.w f15, x18
csrrs x17, fflags, x0
c.and x14, x15
fsgnjx.s f17, f18, f16
csrrs x20, fflags, x0
li x12, 2415919036
lh x19, 15(x12)
li x9, 2415919032
sd x15, 9(x9)
fadd.d f13, f19, f16, dyn
csrrs x18, fflags, x0
minu x13, x17, x16
rem x13, x18, x13
c.mv x16, x17
sraiw x16, x15, 29
c.or x15, x13
fcvt.lu.s x18, f20, dyn
csrrs x17, fflags, x0
li x8, 2415919060
amoand.d x13, x14, (x8)
li x13, 612886592478999480
csrrc x15, dpc, x13
fmv.x.d x20, f15
csrrs x17, fflags, x0
sh1add x20, x17, x20
fcvt.l.s x17, f14, dyn
csrrs x14, fflags, x0
fcvt.w.s x17, f14, rmm
csrrs x18, fflags, x0
fnmadd.s f17, f20, f17, f15, rmm
csrrs x13, fflags, x0
li x10, 2415919041
amoor.w x17, x16, (x10)
li x12, 2415919035
amominu.w.aq x14, x16, (x12)
fadd.d f17, f19, f14, dyn
csrrs x20, fflags, x0
orc.b x13, x18
fmax.s f16, f16, f17
csrrs x14, fflags, x0
li x10, 2415919059
flw f19, 4(x10)
csrrs x16, fflags, x0
c.ebreak
li x9, 2415919053
amoand.d.rl x20, x18, (x9)
li x9, 2415919064
flw f20, 11(x9)
csrrs x20, fflags, x0
fcvt.w.d x19, f20, dyn
csrrs x15, fflags, x0
flt.d x14, f13, f17
csrrs x18, fflags, x0
addiw x17, x18, -267
fmsub.d f19, f17, f16, f20, rmm
csrrs x16, fflags, x0
fltq.d x17, f19, f14
csrrs x16, fflags, x0
xori x17, x15, 1680
fcvt.s.w f14, x13, rdn
csrrs x15, fflags, x0
binvi x16, x15, 47
fmul.d f18, f20, f19, dyn
csrrs x16, fflags, x0
li x14, -510401372368697364
csrrs x18, dpc, x14
fcvt.wu.s x15, f13, dyn
csrrs x13, fflags, x0
cpopw x19, x18
c.srli x13, 49
fcvt.w.s x18, f17, dyn
csrrs x15, fflags, x0
c.andi x14, -24
fmul.s f17, f19, f13, rdn
csrrs x16, fflags, x0
fsgnj.s f16, f19, f20
csrrs x13, fflags, x0
fnmadd.s f15, f20, f14, f16, rne
csrrs x15, fflags, x0
fsgnjx.s f17, f14, f13
csrrs x14, fflags, x0
fence.tso
ctz x13, x14
subw x17, x18, x17
sraw x16, x19, x14
li x12, 2415919071
lbu x15, 15(x12)
c.add x13, x18
bext x18, x14, x13
fsub.s f17, f14, f17, rtz
csrrs x13, fflags, x0
fsgnjx.d f20, f14, f13
csrrs x16, fflags, x0
srliw x20, x19, 3
fence.i
sltiu x16, x15, -351
mul x16, x18, x20
li x12, 2415919055
amomax.w x13, x15, (x12)
fmaxm.d f18, f15, f19
csrrs x20, fflags, x0
fcvt.w.s x18, f13, dyn
csrrs x18, fflags, x0
fnmsub.s f19, f17, f16, f17, dyn
csrrs x15, fflags, x0
c.sub x14, x14
li x12, 2415919059
lhu x13, 4(x12)
flt.d x19, f20, f16
csrrs x19, fflags, x0
li x10, 2415919035
amominu.d.aq x13, x16, (x10)
fcvt.lu.s x17, f18, dyn
csrrs x16, fflags, x0
li x12, 2415919045
lb x18, 0(x12)
bclr x19, x19, x19
minu x16, x17, x14
fround.s f14, f19, dyn
csrrs x20, fflags, x0
slt x13, x19, x14
fence.i
fmul.d f19, f19, f13, dyn
csrrs x15, fflags, x0
li x9, 2415919050
lwu x15, 3(x9)
c.mv x13, x20
sltu x17, x15, x13
fcvt.s.lu f20, x15, rmm
csrrs x16, fflags, x0
fminm.d f14, f16, f18
csrrs x19, fflags, x0
li x12, 2415919048
c.sw x14, 8(x12)
fsgnjx.d f18, f14, f15
csrrs x16, fflags, x0
fmadd.s f14, f13, f16, f14, dyn
csrrs x20, fflags, x0
fmin.d f20, f17, f20
csrrs x20, fflags, x0
li x11, 2415919064
sw x18, 3(x11)
fence.i
binvi x19, x14, 42
c.li x20, -23
li x8, 2415919049
lw x17, 9(x8)
c.sub x15, x13
fnmsub.s f17, f13, f15, f17, dyn
csrrs x15, fflags, x0
binvi x17, x19, 59
c.add x19, x16
li x11, 2415919062
lbu x18, 13(x11)
li x9, 2415919043
amoadd.w x16, x15, (x9)
li x12, 2415919069
amoxor.w.rl x13, x15, (x12)
mulw x13, x19, x16
c.nop
sh3add x15, x20, x19
ctz x13, x17
c.addi16sp sp, 16
orc.b x17, x17
fsgnjn.s f17, f18, f16
csrrs x15, fflags, x0
cpopw x20, x19
flt.d x18, f20, f15
csrrs x18, fflags, x0
fsub.s f18, f20, f20, dyn
csrrs x20, fflags, x0
fminm.s f13, f16, f13
csrrs x14, fflags, x0
fsgnjn.d f15, f18, f18
csrrs x18, fflags, x0
sext.b x14, x20
addw x14, x14, x17
addi x14, x16, 1552
fsgnj.d f18, f20, f19
csrrs x15, fflags, x0
fdiv.d f15, f16, f17, dyn
csrrs x16, fflags, x0
fmul.d f19, f16, f17, dyn
csrrs x16, fflags, x0
fmul.d f15, f18, f16, rne
csrrs x15, fflags, x0
fmv.d.x f13, x17
csrrs x19, fflags, x0
srl x15, x17, x20
clzw x14, x14
sh2add.uw x18, x18, x20
li x12, 2415919047
amoor.w.rl x17, x16, (x12)
andi x17, x13, -1501
fmaxm.d f16, f14, f14
csrrs x18, fflags, x0
li x10, 2415919034
amoxor.w.rl x14, x17, (x10)
flt.s x19, f13, f19
csrrs x17, fflags, x0
fclass.d x16, f20
csrrs x15, fflags, x0
add.uw x20, x13, x14
maxu x17, x17, x19
fle.d x17, f19, f17
csrrs x19, fflags, x0
li x11, 2415919046
amoswap.d.aq x15, x14, (x11)
flt.s x19, f17, f20
csrrs x16, fflags, x0
li x11, 2415919061
sh x16, 6(x11)
sh1add.uw x18, x19, x14
sh3add x19, x16, x17
subw x15, x16, x19
fleq.s x16, f14, f13
csrrs x17, fflags, x0
c.nop
fence.i
c.and x14, x15
slli x19, x18, 20
fmin.d f14, f17, f20
csrrs x17, fflags, x0
fsgnj.s f14, f20, f16
csrrs x15, fflags, x0
c.srli x13, 23
subw x13, x14, x15
fcvt.wu.d x17, f15, dyn
csrrs x13, fflags, x0
div x19, x18, x14
rem x17, x17, x19
fsub.d f19, f20, f14, dyn
csrrs x20, fflags, x0
li x8, 2415919038
lhu x16, 12(x8)
fcvt.wu.s x20, f14, rup
csrrs x15, fflags, x0
fmul.d f18, f20, f13, rup
csrrs x20, fflags, x0
fcvtmod.w.d x20, f15, rtz
csrrs x17, fflags, x0
fmin.d f20, f15, f20
csrrs x17, fflags, x0
fle.s x16, f20, f19
csrrs x20, fflags, x0
fltq.s x13, f20, f18
csrrs x17, fflags, x0
li x12, 2415919059
lbu x17, 8(x12)
mulw x17, x14, x20
fnmsub.s f18, f20, f14, f19, dyn
csrrs x16, fflags, x0
addw x14, x16, x19
fli.s f16, 0.5
csrrs x19, fflags, x0
fsub.s f14, f19, f20, rmm
csrrs x14, fflags, x0
li x2, 2415919043
c.lwsp x13, 12(sp)
fcvt.w.s x20, f16, rne
csrrs x14, fflags, x0
maxu x13, x16, x13
fle.s x20, f14, f15
csrrs x14, fflags, x0
fmv.d.x f19, x19
csrrs x15, fflags, x0
div x18, x15, x18
srlw x14, x13, x15
froundnx.s f20, f20, rne
csrrs x15, fflags, x0
sltiu x15, x20, 980
li x8, 2415919047
lb x17, 10(x8)
remuw x15, x19, x14
fence.tso
fcvt.d.lu f14, x16, dyn
csrrs x17, fflags, x0
fsgnjn.s f20, f16, f14
csrrs x18, fflags, x0
min x19, x15, x19
c.and x14, x13
sra x15, x16, x17
li x10, 2415919043
c.sw x15, 4(x10)
c.or x15, x15
fence.i
feq.d x13, f14, f17
csrrs x19, fflags, x0
sh1add.uw x14, x20, x20
li x8, 2415919043
amomaxu.w x16, x16, (x8)
li x8, 2415919060
sd x19, 6(x8)
c.or x15, x15
bclri x19, x15, 28
fdiv.s f14, f15, f13, dyn
csrrs x14, fflags, x0
li x12, 2415919042
sh x13, 6(x12)
c.addiw x15, 14
li x11, 2415919070
lh x18, 16(x11)
fminm.s f13, f15, f19
csrrs x20, fflags, x0
li x8, 2415919052
amoswap.w x19, x15, (x8)
or x15, x17, x19
li x9, 2415919051
amoswap.d.aq x20, x19, (x9)
c.addi16sp sp, 16
sh2add.uw x14, x17, x14
fround.s f13, f13, rup
csrrs x15, fflags, x0
ori x13, x16, 37
fcvt.s.w f20, x18, dyn
csrrs x20, fflags, x0
srliw x13, x13, 21
feq.d x18, f20, f15
csrrs x17, fflags, x0
flt.d x13, f17, f17
csrrs x16, fflags, x0
froundnx.s f19, f20, rup
csrrs x17, fflags, x0
fcvt.l.d x13, f18, rne
csrrs x18, fflags, x0
li x11, 2415919036
amomax.w.aq x17, x16, (x11)
fcvt.s.wu f20, x18, rtz
csrrs x18, fflags, x0
sh3add x20, x14, x16
and x13, x14, x19
fleq.s x18, f17, f20
csrrs x17, fflags, x0
li x12, 2415919045
lb x19, 9(x12)
fmaxm.s f19, f13, f13
csrrs x15, fflags, x0
fence.i
sh2add x15, x15, x14
maxu x18, x18, x18
li x11, 2415919066
fsd f15, 7(x11)
csrrs x19, fflags, x0
maxu x20, x17, x13
li x10, 2415919049
lbu x19, 10(x10)
fmin.s f15, f19, f16
csrrs x20, fflags, x0
zext.h x18, x18
li x9, 2415919033
lhu x13, 14(x9)
fence.i
li x10, 2415919037
amominu.w.aqrl x18, x19, (x10)
slli x13, x18, 20
li x9, 2415919062
sb x20, 7(x9)
remw x15, x17, x19
fmv.d.x f13, x17
csrrs x19, fflags, x0
li x8, 2415919051
lh x20, 11(x8)
c.nop
ctzw x15, x17
li x9, 2415919052
fsw f20, 13(x9)
csrrs x14, fflags, x0
sh3add.uw x20, x13, x15
remu x20, x18, x20
fmax.d f16, f18, f20
csrrs x17, fflags, x0
fmadd.d f18, f14, f13, f14, rmm
csrrs x18, fflags, x0
mulh x20, x20, x18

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