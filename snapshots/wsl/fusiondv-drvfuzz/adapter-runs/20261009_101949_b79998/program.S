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
li x13, 0xb31b4a62a4ef7c62
li x14, 0x88dc8cbaebda911f
li x15, 0x19411181ea957fbe
li x16, 0xddbc5cddfb76c714
li x17, 0x763f78e7fa3cc8bd
li x18, 0x368dca7008104ad6
li x19, 0xcd527fe4df37f978
li x20, 0x20a41ce1c30cdc01
li x8, 0x8a0c4609f2c5b53b
fmv.d.x f13, x8
li x8, 0x9f39cc4bc6352df9
fmv.d.x f14, x8
li x8, 0x67170ab32f560c5a
fmv.d.x f15, x8
li x8, 0x8f31b1b64b971d51
fmv.d.x f16, x8
li x8, 0x432cf6f0cb6fdd3
fmv.d.x f17, x8
li x8, 0xc20b4b63757b9a15
fmv.d.x f18, x8
li x8, 0x7d34d7ab85d90822
fmv.d.x f19, x8
li x8, 0x6530f2b364d910d7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x231c4afd223e133e
sd x10, 0(x9)
li x10, 0x5f9b79c3a48b429
sd x10, 8(x9)
li x10, 0x9645c029c57367af
sd x10, 16(x9)
li x10, 0x9fe03a498f731e96
sd x10, 24(x9)
li x10, 0x93730d193246ed86
sd x10, 32(x9)
li x10, 0xefbaadb1bf5d5592
sd x10, 40(x9)
li x10, 0x8e32e2938a5a82f6
sd x10, 48(x9)
li x10, 0xb387f9e70ac64900
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srlw x16, x16, x18
fcvtmod.w.d x13, f13, rtz
csrrs x16, fflags, x0
slt x13, x19, x16
bexti x17, x13, 46
ctz x20, x19
fcvt.lu.d x14, f17, dyn
csrrs x17, fflags, x0
add x17, x13, x18
fence i, iw
fcvt.d.l f17, x18, dyn
csrrs x18, fflags, x0
li x11, 2415919069
c.ld x15, 8(x11)
li x2, 2415919038
c.sdsp x16, 16(sp)
minu x17, x17, x20
mulw x18, x14, x17
li x9, 2415919066
sb x16, 4(x9)
fli.s f19, 0.4375
csrrs x19, fflags, x0
binvi x14, x13, 35
feq.d x20, f15, f16
csrrs x19, fflags, x0
flt.d x14, f14, f15
csrrs x15, fflags, x0
li x8, 2415919060
amomin.w x13, x14, (x8)
fence.i
li x10, 2415919071
amomax.w.aqrl x15, x13, (x10)
fsgnj.d f13, f19, f13
csrrs x18, fflags, x0
binv x17, x20, x17
li x8, 2415919072
fld f18, 0(x8)
csrrs x13, fflags, x0
slli.uw x20, x20, 48
sh2add x20, x19, x18
li x11, 2415919062
lw x16, 9(x11)
sext.b x18, x17
li x8, 2415919034
amominu.d.rl x20, x18, (x8)
li x12, 2415919045
amomaxu.w.aq x15, x14, (x12)
addiw x20, x18, 1708
fsgnj.s f19, f18, f13
csrrs x17, fflags, x0
c.lui x15, 0xfffea
srai x17, x17, 29
slli.uw x15, x18, 32
mulhsu x13, x18, x16
sra x13, x14, x19
fcvt.l.s x15, f13, dyn
csrrs x18, fflags, x0
fcvt.w.s x19, f20, rmm
csrrs x19, fflags, x0
binvi x15, x18, 13
c.or x14, x14
flt.d x19, f17, f20
csrrs x14, fflags, x0
froundnx.s f17, f17, rdn
csrrs x14, fflags, x0
c.addiw x16, 1
cpop x15, x20
fcvtmod.w.d x19, f14, rtz
csrrs x18, fflags, x0
sraiw x18, x19, 12
fcvt.lu.s x18, f18, rmm
csrrs x19, fflags, x0
srli x18, x15, 54
li x8, 2415919045
c.sd x15, 8(x8)
srli x20, x19, 60
c.nop
fsgnj.d f15, f18, f19
csrrs x16, fflags, x0
fli.s f18, 0x1.0p-8
csrrs x14, fflags, x0
li x10, 2415919046
sd x20, 11(x10)
fmadd.s f17, f14, f18, f19, rup
csrrs x18, fflags, x0
fcvt.d.s f16, f15
csrrs x20, fflags, x0
fltq.d x16, f18, f18
csrrs x13, fflags, x0
sllw x17, x20, x18
mulhsu x19, x17, x13
c.sub x14, x13
sext.h x17, x15
fence.i
fcvt.d.l f14, x13, rne
csrrs x17, fflags, x0
fmin.d f18, f14, f16
csrrs x14, fflags, x0
sh3add x17, x20, x13
mul x15, x16, x20
bset x14, x13, x13
li x8, 2415919048
lh x18, 8(x8)
fcvt.s.lu f18, x18, dyn
csrrs x14, fflags, x0
li x11, 2415919049
lhu x13, 10(x11)
c.and x15, x15
fcvt.d.l f17, x19, rup
csrrs x16, fflags, x0
c.lui x20, 0x3
fltq.d x19, f15, f16
csrrs x16, fflags, x0
fli.d f18, 0.25
csrrs x20, fflags, x0
sraiw x16, x17, 17
c.addi16sp sp, 16
xor x17, x19, x14
li x10, 2415919056
fsw f18, 15(x10)
csrrs x20, fflags, x0
fence.i
li x10, 2415919061
fsw f16, 1(x10)
csrrs x13, fflags, x0
fcvt.s.l f19, x13, rup
csrrs x15, fflags, x0
c.subw x15, x14
li x10, 2415919050
amoand.d x20, x17, (x10)
li x12, 2415919052
amomaxu.w.aq x18, x13, (x12)
fence.i
srl x20, x14, x18
fsqrt.s f19, f15, rup
csrrs x20, fflags, x0
fnmsub.d f17, f16, f19, f14, dyn
csrrs x14, fflags, x0
c.and x13, x14
fdiv.d f17, f18, f20, rdn
csrrs x13, fflags, x0
fcvt.l.d x20, f16, rne
csrrs x20, fflags, x0
remu x15, x15, x19
c.andi x15, -23
fli.s f19, 1.75
csrrs x18, fflags, x0
li x12, 2415919070
lb x15, 9(x12)
c.srli x14, 38
fadd.d f13, f17, f15, dyn
csrrs x13, fflags, x0
fcvt.s.lu f15, x17, dyn
csrrs x15, fflags, x0
c.addi x20, -21
li x9, 2415919071
lbu x15, 5(x9)
li x11, 2415919066
lwu x13, 10(x11)
fcvt.s.d f18, f18, rmm
csrrs x19, fflags, x0
clz x16, x19
sh3add.uw x18, x18, x20
sh2add.uw x14, x15, x15
fence.i
fmsub.s f19, f19, f14, f17, dyn
csrrs x17, fflags, x0
bclri x14, x13, 14
li x11, 2415919052
sw x13, 6(x11)
fsub.s f17, f16, f16, rup
csrrs x20, fflags, x0
li x11, 2415919060
ld x15, 5(x11)
bseti x15, x16, 32
fence.i
mulhsu x15, x16, x18
li x8, 2415919042
fsw f20, 12(x8)
csrrs x19, fflags, x0
fcvt.s.lu f20, x19, dyn
csrrs x20, fflags, x0
li x11, 2415919042
lw x20, 9(x11)
add.uw x20, x19, x19
fnmadd.d f19, f18, f14, f18, rup
csrrs x18, fflags, x0
fence.i
fmv.d.x f18, x13
csrrs x13, fflags, x0
feq.d x19, f13, f14
csrrs x16, fflags, x0
remuw x19, x13, x20
fcvt.d.lu f15, x15, rne
csrrs x16, fflags, x0
li x12, 2415919042
sb x18, 5(x12)
fleq.d x20, f15, f17
csrrs x14, fflags, x0
li x12, 2415919041
amoor.w.aq x20, x14, (x12)
li x8, 2415919040
amoadd.w.aqrl x13, x19, (x8)
fcvt.s.d f15, f13, rup
csrrs x20, fflags, x0
clz x18, x20
li x2, 2415919045
c.swsp x14, 12(sp)
fmax.d f17, f14, f16
csrrs x13, fflags, x0
fcvt.s.wu f15, x17, rtz
csrrs x16, fflags, x0
fence.i
li x2, 2415919052
c.sdsp x14, 8(sp)
fsub.s f13, f13, f13, rne
csrrs x20, fflags, x0
li x8, 2415919048
flw f13, 0(x8)
csrrs x19, fflags, x0
fsgnj.d f15, f13, f20
csrrs x15, fflags, x0
addi x19, x18, 582
fence.i
bseti x19, x18, 19
fcvt.d.s f16, f18
csrrs x14, fflags, x0
fli.s f16, 2.5
csrrs x20, fflags, x0
minu x17, x15, x13
add x13, x17, x19
fsgnj.s f15, f13, f19
csrrs x17, fflags, x0
c.srai x13, 7
clzw x17, x15
fmin.s f15, f13, f13
csrrs x15, fflags, x0
fle.s x13, f17, f15
csrrs x18, fflags, x0
li x8, 2415919062
amomin.d x13, x17, (x8)
csrrwi x14, dscratch1, 23
ori x19, x15, -265
fence ior, iow
srli x16, x14, 39
fminm.d f13, f16, f20
csrrs x17, fflags, x0
li x8, 2415919058
amomaxu.d.aq x19, x16, (x8)
srai x20, x15, 51
sh3add.uw x14, x15, x15
c.ebreak
remuw x16, x14, x20
sltiu x13, x13, 1184
bclri x19, x13, 46
fsqrt.d f18, f20, dyn
csrrs x14, fflags, x0
fcvt.d.lu f15, x17, rtz
csrrs x17, fflags, x0
fminm.s f19, f17, f19
csrrs x16, fflags, x0
min x15, x18, x13
li x8, 2415919042
amoadd.d.aq x19, x18, (x8)
div x16, x19, x17
fmin.d f19, f17, f19
csrrs x15, fflags, x0
fsub.s f14, f17, f19, rtz
csrrs x20, fflags, x0
c.subw x15, x14
li x10, 2415919063
ld x20, 0(x10)
fmv.w.x f19, x19
csrrs x13, fflags, x0
fence.tso
li x11, 2415919066
fsw f13, 15(x11)
csrrs x14, fflags, x0
fminm.s f13, f19, f18
csrrs x18, fflags, x0
min x18, x13, x17
li x10, 2415919072
fld f16, 15(x10)
csrrs x19, fflags, x0
li x2, 2415919044
c.ldsp x14, 0(sp)
li x8, 2415919063
amoxor.d x13, x16, (x8)
fnmadd.s f13, f18, f18, f20, dyn
csrrs x17, fflags, x0
fence.i
mulhsu x18, x17, x20
lui x14, 270336
c.mv x16, x18
li x11, 2415919033
fsd f17, 8(x11)
csrrs x18, fflags, x0
fcvt.lu.s x18, f14, rtz
csrrs x18, fflags, x0
clzw x14, x15
and x19, x13, x18
c.and x15, x14
fcvt.d.wu f20, x15
csrrs x20, fflags, x0
fsub.d f19, f13, f13, rne
csrrs x14, fflags, x0
ctz x15, x17
fround.d f17, f16, dyn
csrrs x16, fflags, x0
mulhsu x20, x14, x13
fmaxm.s f13, f20, f18
csrrs x13, fflags, x0
li x11, 2415919039
fsd f16, 16(x11)
csrrs x19, fflags, x0
sraiw x20, x15, 15
li x12, 2415919058
amomax.d x17, x15, (x12)
fdiv.s f18, f13, f17, rdn
csrrs x17, fflags, x0
li x10, 2415919061
fsw f17, 7(x10)
csrrs x18, fflags, x0
sh2add x17, x17, x19
fcvt.d.s f17, f13
csrrs x16, fflags, x0
li x10, 2415919065
ld x18, 13(x10)
c.addi x15, 22
li x2, 2415919064
c.sdsp x14, 8(sp)
li x9, 2415919072
lbu x15, 2(x9)
c.ebreak
li x8, 2415919041
sh x19, 3(x8)
fmul.s f18, f20, f17, dyn
csrrs x16, fflags, x0
fmv.x.d x15, f15
csrrs x13, fflags, x0
divuw x16, x18, x20
divuw x16, x19, x13
fcvtmod.w.d x13, f15, rtz
csrrs x13, fflags, x0
c.addiw x14, -1
c.add x16, x17
feq.s x13, f17, f13
csrrs x14, fflags, x0
fclass.d x14, f20
csrrs x20, fflags, x0
sra x16, x17, x15
or x18, x14, x15
bexti x16, x16, 7
li x9, 2415919069
c.sw x13, 4(x9)
c.srai x15, 40
fmv.x.w x13, f15
csrrs x17, fflags, x0
sext.b x19, x17
lui x15, 73728
minu x15, x15, x17
fence.tso
sh3add x14, x15, x14
ori x17, x17, 1216
c.mv x19, x19
fmax.d f20, f13, f15
csrrs x18, fflags, x0
c.lui x14, 0xfffe3
max x19, x20, x17
div x20, x15, x19
flt.s x18, f19, f20
csrrs x15, fflags, x0
addiw x18, x14, 821
li x11, 2415919071
lh x14, 14(x11)
fle.d x15, f19, f19
csrrs x18, fflags, x0
li x8, 2415919034
amoswap.w.aq x18, x18, (x8)
fence.i
li x11, 2415919048
amomax.d.aqrl x19, x13, (x11)
li x8, 2415919032
amoxor.d.rl x13, x20, (x8)
fcvt.d.l f13, x17, rtz
csrrs x18, fflags, x0
andi x15, x17, 316
fcvt.s.w f15, x15, rmm
csrrs x13, fflags, x0
li x10, 2415919034
amoand.d.aq x19, x17, (x10)
feq.s x17, f13, f16
csrrs x14, fflags, x0
fsub.s f17, f13, f15, rup
csrrs x15, fflags, x0
li x11, 2415919044
amoand.w.rl x20, x18, (x11)
slti x17, x20, -1017
li x10, 2415919070
amomin.w.aq x17, x20, (x10)
li x10, 2415919045
c.sd x13, 16(x10)
c.mv x16, x18
fence.i
minu x16, x13, x16
fsgnj.d f19, f16, f17
csrrs x20, fflags, x0
ori x18, x14, 1159
froundnx.d f14, f15, rmm
csrrs x16, fflags, x0
remu x13, x19, x19
sh1add x17, x19, x13
flt.s x16, f17, f13
csrrs x19, fflags, x0
fmin.s f16, f20, f17
csrrs x19, fflags, x0
c.mv x18, x18
li x11, 2415919042
ld x20, 10(x11)
rem x17, x14, x19
srliw x15, x18, 17
flt.s x17, f15, f13
csrrs x17, fflags, x0
fle.d x20, f20, f15
csrrs x16, fflags, x0
fclass.d x20, f13
csrrs x15, fflags, x0
orc.b x15, x19
c.srai x14, 34
c.and x15, x13
fle.s x13, f13, f16
csrrs x14, fflags, x0
c.andi x13, -19
remu x14, x14, x17
max x18, x13, x17
min x14, x18, x16
li x10, 2415919071
amoswap.w x16, x17, (x10)
li x10, 2415919036
lw x14, 4(x10)
fltq.d x17, f17, f14
csrrs x17, fflags, x0
fence.i
xori x14, x16, 135
srl x13, x18, x16
bclri x20, x14, 26
li x12, 2415919043
lb x19, 10(x12)
fcvt.wu.s x19, f16, dyn
csrrs x16, fflags, x0
li x9, 2415919046
amominu.d.aq x19, x14, (x9)
li x12, 2415919053
lwu x14, 15(x12)
fclass.s x20, f20
csrrs x20, fflags, x0
sh3add x18, x16, x14
fcvt.l.d x18, f15, dyn
csrrs x20, fflags, x0
froundnx.s f16, f15, rne
csrrs x16, fflags, x0
fcvt.d.l f17, x14, rtz
csrrs x14, fflags, x0
min x16, x15, x20
li x12, 2415919044
fld f16, 13(x12)
csrrs x18, fflags, x0
li x11, 2415919063
amoor.d.aqrl x16, x15, (x11)
fcvt.d.l f14, x14, rup
csrrs x15, fflags, x0
fli.d f19, nan
csrrs x18, fflags, x0
fnmsub.d f17, f16, f19, f18, rdn
csrrs x14, fflags, x0
sraw x16, x18, x16
li x8, 2415919045
amoadd.d.aqrl x13, x18, (x8)
fmv.d.x f16, x16
csrrs x16, fflags, x0
fround.s f17, f20, rdn
csrrs x17, fflags, x0
slli.uw x18, x17, 11
fnmadd.d f15, f16, f13, f15, rtz
csrrs x17, fflags, x0
flt.d x15, f16, f13
csrrs x20, fflags, x0
c.addiw x18, 7
andi x20, x20, -1201
and x20, x18, x14
rem x20, x16, x14
fence.i
c.add x15, x19
sra x20, x18, x20
fmv.d.x f14, x14
csrrs x17, fflags, x0
ctz x16, x17
fadd.d f19, f18, f16, rne
csrrs x15, fflags, x0
fcvt.d.lu f14, x14, rtz
csrrs x17, fflags, x0
li x12, 2415919056
sb x17, 2(x12)
fltq.d x16, f13, f16
csrrs x18, fflags, x0
c.li x14, 6
sh2add x20, x20, x15
li x8, 2415919059
amoand.d.rl x17, x20, (x8)
fround.s f20, f20, rtz
csrrs x18, fflags, x0
flt.d x17, f19, f14
csrrs x14, fflags, x0
fcvt.d.lu f19, x18, dyn
csrrs x18, fflags, x0
fmv.x.w x19, f14
csrrs x19, fflags, x0
binv x20, x18, x18
fcvt.s.lu f15, x14, rmm
csrrs x13, fflags, x0
li x11, 2415919062
amoswap.d.aq x13, x19, (x11)
c.lui x19, 0x2
c.addi16sp sp, 16
fmsub.d f14, f16, f16, f16, dyn
csrrs x14, fflags, x0
orc.b x18, x19
li x12, 2415919039
amomaxu.d.aq x20, x15, (x12)
fmv.x.d x17, f20
csrrs x19, fflags, x0
fle.s x15, f13, f18
csrrs x13, fflags, x0
li x9, 2415919055
amomin.w.aqrl x13, x13, (x9)
sll x14, x13, x16
addi x15, x19, -1174
c.srai x15, 59
fmaxm.d f14, f15, f19
csrrs x18, fflags, x0
fnmadd.s f19, f18, f20, f18, rne
csrrs x20, fflags, x0
fle.s x15, f19, f19
csrrs x20, fflags, x0
slli x14, x20, 37
c.add x20, x18
fclass.s x16, f16
csrrs x13, fflags, x0
srliw x14, x13, 31
li x10, 2415919047
amomax.d.rl x20, x18, (x10)
fnmsub.d f16, f19, f15, f13, dyn
csrrs x15, fflags, x0
fclass.d x14, f16
csrrs x20, fflags, x0
li x8, 2415919046
amoor.d x20, x17, (x8)
li x8, 2415919056
amominu.w.aqrl x15, x15, (x8)
li x11, 2415919052
amomin.d x19, x15, (x11)
sllw x18, x20, x18
slti x17, x13, 672
c.or x15, x13
fmin.d f19, f16, f20
csrrs x19, fflags, x0
li x8, 2415919067
amoadd.w.aq x18, x14, (x8)
li x2, 2415919069
c.swsp x18, 8(sp)
li x12, 2415919040
amoadd.w.rl x17, x14, (x12)
li x2, 2415919055
c.lwsp x20, 4(sp)
srliw x14, x14, 2
fcvt.lu.s x15, f18, dyn
csrrs x15, fflags, x0
sh1add x17, x16, x16
divu x17, x20, x18
c.srli x13, 45
sllw x14, x17, x20
fmadd.s f17, f16, f16, f19, dyn
csrrs x18, fflags, x0
fleq.s x14, f17, f18
csrrs x18, fflags, x0
bseti x16, x17, 22
xori x14, x13, 570
fmax.s f20, f13, f17
csrrs x17, fflags, x0
clzw x13, x17
divw x15, x13, x19
sll x16, x13, x17
add x17, x13, x17
binvi x16, x13, 43
fclass.s x17, f20
csrrs x19, fflags, x0
flt.s x17, f18, f18
csrrs x15, fflags, x0
fcvt.w.d x20, f18, rne
csrrs x15, fflags, x0
addi x18, x16, -1321
c.li x14, 19
li x11, 2415919040
amoand.d.aqrl x16, x15, (x11)
remu x17, x14, x18
li x17, 105
csrrw x14, fcsr, x17
c.nop
fence.i
fcvt.d.wu f13, x15
csrrs x14, fflags, x0
fcvt.s.w f20, x14, rup
csrrs x19, fflags, x0
c.lui x13, 0xffff4
feq.d x19, f13, f14
csrrs x15, fflags, x0
c.add x19, x16
li x9, 2415919044
sb x20, 11(x9)
li x10, 2415919060
amoand.d.aqrl x13, x15, (x10)
li x11, 2415919064
c.sw x15, 8(x11)
fcvt.l.s x19, f19, rne
csrrs x18, fflags, x0
fminm.d f18, f18, f20
csrrs x13, fflags, x0
li x11, 2415919056
amomaxu.w.rl x13, x14, (x11)
slli x19, x15, 62
fence.i
sllw x14, x18, x18
remuw x17, x18, x17
li x9, 2415919041
c.sd x14, 0(x9)
c.mv x17, x14
bexti x13, x16, 31
or x16, x13, x15
fmax.d f18, f13, f18
csrrs x20, fflags, x0
fleq.d x19, f16, f13
csrrs x20, fflags, x0
mulhu x15, x16, x14
c.lui x14, 0x1e
binvi x18, x13, 32
mulw x14, x16, x13
li x11, 2415919034
amominu.d.aqrl x18, x15, (x11)
sh1add x16, x13, x18
feq.d x20, f13, f18
csrrs x15, fflags, x0
sh1add.uw x19, x13, x18
froundnx.s f15, f17, rmm
csrrs x19, fflags, x0
fence.i
divuw x16, x14, x20
fcvt.d.l f19, x19, dyn
csrrs x16, fflags, x0
fmax.d f13, f20, f15
csrrs x20, fflags, x0
sll x18, x18, x18
li x9, 2415919060
amoadd.d.aqrl x19, x16, (x9)
fsgnjn.s f14, f13, f14
csrrs x15, fflags, x0
fsgnj.d f15, f20, f13
csrrs x18, fflags, x0
li x12, 2415919063
amoadd.d.aq x13, x17, (x12)
fnmadd.d f20, f14, f15, f16, dyn
csrrs x18, fflags, x0
li x12, 2415919044
sh x20, 6(x12)
li x8, 2415919048
fsd f17, 6(x8)
csrrs x17, fflags, x0
min x19, x15, x19
li x12, 2415919063
lh x18, 5(x12)
sraiw x19, x15, 25
fmin.s f16, f14, f13
csrrs x14, fflags, x0
remw x18, x14, x13
li x8, 2415919044
amoadd.w x13, x13, (x8)
lui x17, 847872
mulhsu x18, x15, x14
lui x13, 110592
li x10, 2415919035
lb x18, 6(x10)
xor x13, x18, x20
fnmadd.s f19, f14, f14, f20, rup
csrrs x19, fflags, x0
sraw x19, x17, x13
fcvt.s.lu f19, x16, dyn
csrrs x19, fflags, x0
fclass.d x14, f15
csrrs x14, fflags, x0
fadd.d f19, f17, f13, dyn
csrrs x17, fflags, x0
remw x17, x17, x18
fclass.s x20, f13
csrrs x20, fflags, x0
fsgnjx.s f17, f18, f18
csrrs x16, fflags, x0
sext.b x20, x15
li x11, 2415919059
flw f13, 4(x11)
csrrs x17, fflags, x0
froundnx.s f18, f16, rup
csrrs x13, fflags, x0
binv x16, x15, x13
fnmsub.s f15, f20, f16, f20, rtz
csrrs x19, fflags, x0
li x8, 2415919060
c.sw x14, 0(x8)
ctzw x14, x15
srl x14, x17, x13
fli.s f17, 32768.0
csrrs x15, fflags, x0
feq.s x19, f16, f18
csrrs x13, fflags, x0
fsgnj.s f19, f16, f16
csrrs x18, fflags, x0
fcvt.d.w f15, x20
csrrs x13, fflags, x0
fsgnj.d f20, f20, f13
csrrs x15, fflags, x0
mul x16, x16, x14
srai x19, x19, 1
li x9, 2415919065
sd x20, 11(x9)
fclass.d x14, f14
csrrs x20, fflags, x0
li x11, 2415919033
amoor.w.aq x18, x18, (x11)
cpop x18, x20
fadd.s f13, f19, f19, dyn
csrrs x16, fflags, x0
fltq.s x20, f19, f14
csrrs x20, fflags, x0
sext.b x20, x20
bseti x15, x16, 53
sra x19, x13, x13
c.lui x14, 0x11
c.ebreak
bseti x20, x13, 60
maxu x20, x19, x15
slli x16, x20, 32
fsqrt.d f16, f20, rup
csrrs x20, fflags, x0
fsgnj.d f15, f20, f17
csrrs x18, fflags, x0
li x9, 2415919043
amoand.w.rl x15, x16, (x9)
cpopw x16, x18
fcvt.wu.s x16, f19, rup
csrrs x16, fflags, x0
li x8, 2415919034
amominu.w.rl x18, x14, (x8)
srliw x19, x20, 9
fminm.s f18, f20, f20
csrrs x15, fflags, x0
li x8, 2415919034
ld x17, 13(x8)
mulh x13, x18, x19
csrrci x19, mscratch, 6
fmadd.d f17, f15, f14, f18, rdn
csrrs x13, fflags, x0
fcvt.l.s x19, f13, dyn
csrrs x15, fflags, x0
c.addi x16, -21
li x8, 2415919043
c.ld x15, 8(x8)
fmsub.s f18, f16, f18, f19, rup
csrrs x13, fflags, x0
li x11, 2415919049
sb x14, 3(x11)
fence.i
fleq.s x14, f14, f14
csrrs x20, fflags, x0
li x10, 2415919069
amomaxu.w.aq x13, x14, (x10)
csrrsi x13, dcsr, 29
sh3add.uw x13, x16, x14
c.add x13, x18
li x2, 2415919047
c.swsp x13, 4(sp)
c.xor x15, x13
li x10, 2415919058
ld x13, 9(x10)
slli.uw x13, x19, 12
ori x16, x14, 111
slliw x16, x17, 25
c.li x19, -23
fmadd.s f18, f19, f19, f18, dyn
csrrs x17, fflags, x0
fclass.d x14, f15
csrrs x16, fflags, x0
fltq.s x17, f16, f15
csrrs x14, fflags, x0
fle.d x16, f14, f16
csrrs x19, fflags, x0
remu x14, x17, x13
li x8, 2415919060
fsw f17, 12(x8)
csrrs x13, fflags, x0
bexti x14, x14, 19
fmv.d.x f18, x16
csrrs x13, fflags, x0
fmsub.s f17, f17, f15, f18, rmm
csrrs x14, fflags, x0
srli x14, x16, 35
fcvt.s.wu f15, x17, dyn
csrrs x18, fflags, x0
slli.uw x14, x20, 61
feq.d x19, f19, f16
csrrs x19, fflags, x0
addw x15, x17, x13
slli.uw x15, x15, 5
and x14, x14, x17
li x8, 2415919044
amoor.w.aqrl x13, x15, (x8)
fmadd.s f18, f15, f13, f15, rdn
csrrs x15, fflags, x0
ctz x18, x19
fsub.d f15, f16, f19, dyn
csrrs x18, fflags, x0
li x2, 2415919063
c.sdsp x14, 16(sp)
cpop x19, x14
xori x16, x13, -200
li x2, 2415919036
c.swsp x16, 16(sp)
li x10, 2415919059
fsd f13, 8(x10)
csrrs x19, fflags, x0
fmaxm.d f17, f16, f16
csrrs x13, fflags, x0
orc.b x15, x16
li x8, 2415919055
amoxor.w x16, x19, (x8)
li x10, 2415919033
lwu x14, 16(x10)
divw x13, x17, x20
remuw x13, x17, x17
fsub.s f17, f13, f13, dyn
csrrs x20, fflags, x0
fround.d f18, f16, dyn
csrrs x16, fflags, x0
clzw x17, x16
fcvt.w.s x13, f13, rup
csrrs x18, fflags, x0
fcvt.lu.d x18, f16, dyn
csrrs x18, fflags, x0
lui x17, 307200
sh2add.uw x18, x17, x19
orc.b x17, x19
fence.i
add.uw x19, x19, x13
fclass.s x19, f16
csrrs x16, fflags, x0
min x15, x14, x14
fmul.s f15, f16, f19, dyn
csrrs x19, fflags, x0
li x9, 2415919072
amoswap.d.aqrl x16, x15, (x9)
li x10, 2415919060
amomin.d.aq x20, x13, (x10)
c.slli x19, 36
and x20, x19, x16
cpop x15, x20
c.ebreak
flt.d x18, f14, f17
csrrs x15, fflags, x0
bset x20, x15, x15
fcvt.s.w f14, x14, rtz
csrrs x18, fflags, x0
c.li x17, 14
fmv.x.w x16, f18
csrrs x19, fflags, x0
maxu x16, x13, x16
li x10, 2415919032
amoswap.w.rl x15, x13, (x10)
fcvt.s.w f16, x13, rdn
csrrs x17, fflags, x0
c.addi16sp sp, 16
fnmadd.s f19, f19, f17, f14, rne
csrrs x20, fflags, x0
li x12, 2415919071
amomin.d.aqrl x17, x19, (x12)
sh3add.uw x13, x20, x17
fmul.s f16, f14, f17, rdn
csrrs x17, fflags, x0
srliw x17, x20, 15
fcvt.d.wu f13, x18
csrrs x16, fflags, x0
sra x19, x20, x19
fcvt.w.s x14, f17, rne
csrrs x19, fflags, x0
fence.i
fnmadd.s f15, f16, f16, f15, rtz
csrrs x18, fflags, x0
srli x20, x15, 56
fnmsub.s f18, f20, f14, f19, rne
csrrs x13, fflags, x0
li x11, 2415919058
sd x20, 1(x11)
sllw x16, x19, x19
c.ebreak
li x2, 2415919072
c.ldsp x13, 8(sp)
lui x14, 438272
maxu x14, x18, x19
fcvt.wu.d x16, f16, rtz
csrrs x15, fflags, x0
li x12, 2415919037
sb x15, 10(x12)
fcvt.d.s f17, f18
csrrs x19, fflags, x0
li x8, 2415919053
fsw f14, 3(x8)
csrrs x15, fflags, x0
fmsub.s f19, f14, f20, f18, rup
csrrs x20, fflags, x0
fli.d f17, min
csrrs x18, fflags, x0
li x8, 2415919049
c.sw x14, 12(x8)
binvi x13, x18, 53
slti x16, x15, 1530
fli.d f17, 32768.0
csrrs x17, fflags, x0
div x17, x17, x19
sraiw x15, x13, 25
li x12, 2415919032
amomaxu.w.aq x17, x14, (x12)
fle.s x19, f13, f13
csrrs x19, fflags, x0
fsgnjx.d f15, f13, f16
csrrs x15, fflags, x0
fcvt.d.w f16, x17
csrrs x13, fflags, x0
xor x19, x19, x20
fsgnj.s f14, f14, f19
csrrs x14, fflags, x0
li x8, 2415919060
c.lw x13, 16(x8)
mulw x16, x17, x14
sext.h x13, x16
divuw x16, x16, x14
fsqrt.d f13, f19, rne
csrrs x18, fflags, x0
sext.b x18, x19
srli x16, x20, 56
fcvt.lu.d x17, f13, dyn
csrrs x18, fflags, x0
remw x20, x13, x18
fle.s x14, f17, f13
csrrs x13, fflags, x0
fround.d f18, f15, dyn
csrrs x17, fflags, x0
bext x13, x14, x16
fcvt.s.l f16, x15, rdn
csrrs x14, fflags, x0
addi x17, x18, -681
remu x15, x18, x15
li x11, 2415919069
amoxor.d x13, x15, (x11)
c.lui x20, 0xfffe1
c.slli x14, 10
li x11, 2415919033
amominu.w.aq x20, x18, (x11)
fcvt.l.d x19, f14, rdn
csrrs x14, fflags, x0
li x9, 2415919042
lbu x19, 14(x9)
remuw x14, x18, x15
c.lui x16, 0xffffc
srl x13, x13, x19
fltq.d x19, f18, f13
csrrs x13, fflags, x0
li x9, 2415919034
amominu.w.aq x16, x20, (x9)
fmaxm.d f16, f14, f13
csrrs x16, fflags, x0
bexti x16, x14, 40
fmul.s f20, f17, f16, dyn
csrrs x18, fflags, x0
li x9, 2415919064
lhu x16, 14(x9)
srl x15, x14, x13
slti x13, x18, -1305
feq.d x15, f19, f20
csrrs x19, fflags, x0
fcvt.w.d x14, f15, rtz
csrrs x14, fflags, x0
andi x15, x19, 1171
fcvt.l.d x19, f20, rdn
csrrs x13, fflags, x0
li x12, 2415919047
lw x14, 7(x12)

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