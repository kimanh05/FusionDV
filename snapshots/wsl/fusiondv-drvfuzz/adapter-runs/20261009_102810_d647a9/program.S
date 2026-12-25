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
li x13, 0x2b3893f02db8e2a9
li x14, 0xc19e430e497e7960
li x15, 0x33b45a0e8dd50630
li x16, 0x980d7da3f0770283
li x17, 0xb636f154c21a78d7
li x18, 0x26baed906596f026
li x19, 0x7428f6ff562332a6
li x20, 0x4f9cb07fe0ad842e
li x8, 0x1ec0d57c6575a1d8
fmv.d.x f13, x8
li x8, 0x583ed666fd15dd9e
fmv.d.x f14, x8
li x8, 0x4596c1016d30937d
fmv.d.x f15, x8
li x8, 0x221d7f2268bb5b88
fmv.d.x f16, x8
li x8, 0x2eb85925c5039208
fmv.d.x f17, x8
li x8, 0x705a4b6d29f4a923
fmv.d.x f18, x8
li x8, 0xc1241e74eb262c63
fmv.d.x f19, x8
li x8, 0x448f8c0144a724a8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb940b48bcee321e8
sd x10, 0(x9)
li x10, 0x7c15d47e09946199
sd x10, 8(x9)
li x10, 0x168a940d580a53b4
sd x10, 16(x9)
li x10, 0x1f1d31d4e6c96b93
sd x10, 24(x9)
li x10, 0x2b445905cad81098
sd x10, 32(x9)
li x10, 0xdfc2b3909adde57f
sd x10, 40(x9)
li x10, 0xfb86142606651207
sd x10, 48(x9)
li x10, 0x490487c8b5ef4035
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
subw x20, x20, x17
sext.h x18, x16
fsqrt.d f13, f20, rne
csrrs x18, fflags, x0
fsgnjx.d f13, f20, f18
csrrs x16, fflags, x0
c.srai x13, 18
xori x13, x16, -651
li x8, 2415919048
sw x16, 3(x8)
c.addiw x17, -9
max x20, x16, x19
fmv.x.d x17, f19
csrrs x17, fflags, x0
fsgnjx.s f17, f13, f18
csrrs x15, fflags, x0
fcvt.d.lu f18, x16, rne
csrrs x20, fflags, x0
fence.i
li x12, 2415919047
amominu.w.rl x20, x13, (x12)
sltiu x13, x13, 512
fmv.x.d x15, f19
csrrs x16, fflags, x0
fcvt.s.wu f19, x20, dyn
csrrs x14, fflags, x0
li x9, 2415919070
amomax.d.aq x16, x14, (x9)
csrrci x20, dscratch0, 1
li x2, 2415919072
c.sdsp x18, 16(sp)
c.ebreak
orc.b x13, x20
mulh x13, x20, x15
sext.h x18, x18
slt x18, x15, x13
srl x13, x17, x20
li x8, 2415919063
lh x20, 15(x8)
fence.i
li x9, 2415919050
lhu x13, 5(x9)
c.addiw x17, -20
c.sub x14, x13
feq.s x20, f16, f16
csrrs x19, fflags, x0
srl x17, x16, x20
and x19, x19, x13
fmul.s f14, f19, f14, rmm
csrrs x18, fflags, x0
fmin.s f14, f16, f19
csrrs x16, fflags, x0
sraiw x16, x17, 29
fcvt.s.lu f15, x19, dyn
csrrs x14, fflags, x0
srai x18, x19, 63
fmv.d.x f14, x18
csrrs x17, fflags, x0
fcvt.l.s x19, f16, rdn
csrrs x19, fflags, x0
fmsub.d f18, f18, f18, f20, dyn
csrrs x18, fflags, x0
sh3add x17, x15, x16
or x13, x15, x17
cpopw x19, x20
fround.s f17, f20, rne
csrrs x20, fflags, x0
min x20, x18, x19
bseti x13, x14, 22
slli.uw x15, x14, 27
fcvt.s.d f15, f18, dyn
csrrs x19, fflags, x0
li x10, 2415919049
amoor.w.aqrl x13, x14, (x10)
slli x18, x14, 61
sraw x14, x20, x13
addi x14, x18, -905
li x11, 2415919034
amomax.w.aqrl x20, x18, (x11)
fmin.s f14, f18, f18
csrrs x20, fflags, x0
fcvt.l.d x18, f17, rne
csrrs x17, fflags, x0
sh1add x14, x17, x18
mulw x13, x13, x20
addi x13, x19, -2000
fsgnjx.s f15, f14, f17
csrrs x14, fflags, x0
fltq.s x17, f17, f13
csrrs x14, fflags, x0
li x9, 2415919040
flw f13, 4(x9)
csrrs x16, fflags, x0
sraw x20, x14, x18
sraiw x19, x15, 23
fcvt.s.w f19, x17, rne
csrrs x14, fflags, x0
fsgnjx.s f19, f13, f14
csrrs x19, fflags, x0
c.li x13, 4
li x2, 2415919036
c.swsp x19, 8(sp)
fcvt.l.s x20, f13, rne
csrrs x19, fflags, x0
flt.s x20, f14, f20
csrrs x14, fflags, x0
bexti x19, x19, 54
fmaxm.s f14, f20, f18
csrrs x20, fflags, x0
fsgnjx.s f14, f16, f17
csrrs x13, fflags, x0
li x9, 2415919051
amomax.w x13, x15, (x9)
li x9, 2415919053
lb x14, 10(x9)
fround.d f19, f20, rmm
csrrs x18, fflags, x0
fmadd.d f13, f14, f16, f14, rmm
csrrs x18, fflags, x0
fsgnj.d f17, f17, f18
csrrs x19, fflags, x0
c.srai x15, 31
li x8, 2415919036
amomaxu.w.aqrl x13, x18, (x8)
fnmadd.s f13, f13, f17, f20, rup
csrrs x13, fflags, x0
mulhu x14, x15, x20
fmin.d f14, f13, f16
csrrs x19, fflags, x0
fence.i
li x8, 2415919043
fld f17, 4(x8)
csrrs x15, fflags, x0
fsgnj.s f20, f14, f13
csrrs x16, fflags, x0
li x18, 1074501980
csrrc x17, dcsr, x18
fmsub.d f16, f16, f17, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919044
lb x17, 5(x12)
li x11, 2415919045
amomin.d.aq x18, x14, (x11)
add.uw x14, x16, x19
mulw x16, x19, x19
c.addi x17, -14
bclri x13, x20, 18
addi x14, x16, 409
fmul.s f20, f17, f20, rmm
csrrs x15, fflags, x0
fle.s x17, f13, f19
csrrs x17, fflags, x0
froundnx.d f15, f20, dyn
csrrs x17, fflags, x0
li x8, 2415919066
amoadd.d.aq x16, x16, (x8)
li x9, 2415919064
c.ld x13, 0(x9)
c.slli x16, 57
fence.i
li x11, 2415919040
amoswap.d.rl x14, x14, (x11)
feq.s x16, f14, f18
csrrs x15, fflags, x0
remuw x19, x19, x20
fcvt.w.s x15, f19, rmm
csrrs x19, fflags, x0
sext.b x14, x14
li x8, 2415919068
ld x18, 3(x8)
fcvt.lu.s x18, f16, rup
csrrs x16, fflags, x0
csrrwi x14, dcsr, 1
remuw x18, x14, x17
slti x18, x16, -1360
fence.i
flt.s x17, f19, f13
csrrs x17, fflags, x0
fsub.s f19, f15, f15, dyn
csrrs x15, fflags, x0
max x16, x19, x16
c.sub x15, x14
remw x13, x19, x17
li x11, 2415919037
amoand.d.aqrl x17, x17, (x11)
fminm.s f19, f14, f18
csrrs x19, fflags, x0
fence.tso
fnmadd.s f16, f20, f20, f17, rup
csrrs x14, fflags, x0
minu x14, x15, x13
fle.s x18, f17, f20
csrrs x17, fflags, x0
sllw x17, x14, x15
fence.i
subw x13, x14, x13
fsub.d f17, f20, f19, dyn
csrrs x16, fflags, x0
binvi x20, x19, 60
c.lui x16, 0xfffec
clz x17, x16
froundnx.s f17, f18, dyn
csrrs x17, fflags, x0
fcvt.wu.d x15, f20, rdn
csrrs x20, fflags, x0
bset x17, x18, x13
feq.s x15, f18, f15
csrrs x14, fflags, x0
fcvt.d.l f20, x14, rmm
csrrs x17, fflags, x0
sext.b x17, x15
c.mv x18, x20
clzw x17, x13
li x8, 2415919043
amomax.w x18, x13, (x8)
fcvt.s.lu f17, x13, rup
csrrs x18, fflags, x0
fence.i
li x2, 2415919055
c.swsp x13, 16(sp)
slti x14, x15, -681
li x8, 2415919054
amomax.d.rl x13, x18, (x8)
li x11, 2415919072
sb x16, 3(x11)
divw x13, x20, x13
li x8, 2415919047
lwu x15, 7(x8)
fence.tso
bext x14, x17, x16
fmin.d f17, f16, f19
csrrs x20, fflags, x0
li x10, 2415919043
ld x15, 1(x10)
div x15, x15, x14
fleq.d x15, f13, f18
csrrs x17, fflags, x0
min x16, x20, x18
c.li x19, 26
bexti x14, x16, 38
fmul.d f15, f14, f20, dyn
csrrs x13, fflags, x0
fcvt.l.d x13, f18, dyn
csrrs x13, fflags, x0
fmv.x.w x14, f20
csrrs x20, fflags, x0
c.addi x13, 3
fmv.d.x f17, x16
csrrs x18, fflags, x0
fle.d x14, f16, f17
csrrs x16, fflags, x0
c.srai x15, 26
srli x19, x15, 1
li x12, 2415919048
amomax.w.aq x15, x16, (x12)
li x11, 2415919040
sw x19, 13(x11)
subw x20, x18, x17
li x2, 2415919048
c.swsp x20, 8(sp)
c.slli x16, 23
li x2, 2415919072
c.swsp x15, 8(sp)
fcvt.l.d x15, f15, dyn
csrrs x14, fflags, x0
li x8, 2415919067
lhu x17, 9(x8)
sll x20, x15, x18
cpop x19, x17
fleq.s x20, f20, f15
csrrs x19, fflags, x0
feq.s x17, f13, f20
csrrs x16, fflags, x0
froundnx.s f14, f16, dyn
csrrs x20, fflags, x0
cpopw x15, x18
fmax.s f14, f17, f17
csrrs x15, fflags, x0
li x11, 2415919042
lw x20, 16(x11)
remw x20, x17, x20
sh2add x16, x16, x17
li x8, 2415919049
lhu x17, 7(x8)
fsqrt.s f17, f15, dyn
csrrs x16, fflags, x0
sh2add x13, x15, x13
fmv.w.x f17, x16
csrrs x14, fflags, x0
c.addw x14, x14
lui x19, 249856
fence.i
sub x13, x17, x13
li x8, 2415919064
lw x17, 8(x8)
c.addiw x18, -10
li x11, 2415919067
amoxor.w x16, x17, (x11)
remu x19, x18, x16
slt x20, x13, x19
remw x19, x19, x19
li x11, 2415919067
c.ld x13, 16(x11)
srlw x15, x18, x13
fmsub.d f13, f15, f18, f17, rdn
csrrs x17, fflags, x0
orc.b x17, x19
fcvt.lu.s x14, f17, rtz
csrrs x15, fflags, x0
add x15, x17, x18
c.slli x15, 61
sh3add x16, x20, x18
sh3add.uw x18, x19, x19
sltiu x19, x19, -1514
fltq.d x17, f18, f15
csrrs x15, fflags, x0
fcvt.d.s f17, f17
csrrs x18, fflags, x0
fli.d f19, 0.4375
csrrs x14, fflags, x0
fsgnj.d f20, f16, f13
csrrs x19, fflags, x0
fmul.d f17, f20, f15, rdn
csrrs x20, fflags, x0
li x9, 2415919041
amoor.w.rl x19, x20, (x9)
li x11, 2415919069
amominu.d.aqrl x16, x18, (x11)
fence.tso
li x8, 2415919056
c.sw x15, 12(x8)
c.or x14, x14
fmadd.d f20, f18, f19, f19, dyn
csrrs x17, fflags, x0
mulw x14, x20, x20
binvi x16, x13, 39
fsub.s f15, f14, f20, rmm
csrrs x13, fflags, x0
fnmadd.d f18, f20, f15, f16, dyn
csrrs x18, fflags, x0
fcvt.d.s f19, f15
csrrs x18, fflags, x0
fcvt.d.lu f13, x15, dyn
csrrs x19, fflags, x0
c.slli x18, 60
fence.i
c.addi16sp sp, 16
li x8, 2415919048
amoor.d.rl x13, x13, (x8)
sltu x20, x14, x15
sltu x13, x20, x17
li x8, 2415919050
c.sw x15, 12(x8)
sext.b x14, x14
orc.b x16, x17
c.subw x15, x14
fcvt.w.d x17, f20, rdn
csrrs x13, fflags, x0
fence.i
fcvt.d.l f15, x16, rtz
csrrs x13, fflags, x0
li x9, 2415919072
lhu x15, 1(x9)
fsgnjn.d f16, f19, f20
csrrs x16, fflags, x0
fcvt.d.lu f15, x19, rmm
csrrs x16, fflags, x0
sext.b x17, x20
fcvt.d.w f16, x20
csrrs x13, fflags, x0
sub x17, x15, x17
maxu x18, x18, x16
sltu x15, x14, x18
li x11, 2415919045
sb x16, 5(x11)
fmv.d.x f20, x15
csrrs x19, fflags, x0
fence.i
fsqrt.d f13, f14, dyn
csrrs x19, fflags, x0
srliw x15, x20, 16
fsgnj.d f14, f13, f19
csrrs x19, fflags, x0
li x19, -762781725346084229
csrrc x15, time, x19
li x12, 2415919070
lbu x15, 3(x12)
li x9, 2415919035
amomin.d.aqrl x19, x19, (x9)
sh2add x16, x20, x13
li x9, 2415919042
lbu x16, 15(x9)
binvi x14, x14, 56
c.slli x17, 61
li x12, 2415919055
amomin.w.aq x19, x14, (x12)
li x8, 2415919060
amoadd.w x13, x17, (x8)
c.mv x15, x14
li x12, 2415919054
lbu x15, 16(x12)
c.sub x15, x14
li x10, 2415919051
sb x15, 7(x10)
mulh x18, x19, x14
fsgnj.s f15, f17, f14
csrrs x18, fflags, x0
flt.s x16, f17, f16
csrrs x16, fflags, x0
c.nop
fence.i
li x20, 3
csrrs x20, frm, x20
fsgnjn.s f19, f14, f16
csrrs x13, fflags, x0
bexti x13, x14, 9
sltiu x13, x15, -1237
xori x17, x19, 1171
c.xor x15, x15
sra x13, x17, x15
li x12, 2415919032
fsd f16, 1(x12)
csrrs x14, fflags, x0
c.addw x14, x14
srliw x18, x13, 28
c.nop
sh1add.uw x20, x19, x19
xori x18, x13, -1228
add x17, x17, x18
fle.s x14, f15, f16
csrrs x16, fflags, x0
fclass.d x15, f14
csrrs x14, fflags, x0
fmax.d f17, f17, f14
csrrs x20, fflags, x0
add x16, x15, x18
addw x15, x19, x19
li x12, 2415919048
amomax.w.aqrl x19, x15, (x12)
lui x17, 507904
fle.s x16, f19, f18
csrrs x20, fflags, x0
li x8, 2415919058
amoxor.w.aqrl x14, x20, (x8)
fence.i
bset x19, x15, x16
remw x13, x19, x18
sraw x17, x20, x15
li x8, 2415919055
flw f15, 11(x8)
csrrs x16, fflags, x0
c.addi16sp sp, 16
fcvt.d.s f18, f17
csrrs x13, fflags, x0
li x9, 2415919049
amomaxu.w x15, x17, (x9)
mulw x16, x20, x15
fmv.w.x f16, x14
csrrs x17, fflags, x0
fcvt.wu.s x19, f14, dyn
csrrs x13, fflags, x0
fcvt.d.l f13, x20, dyn
csrrs x15, fflags, x0
c.li x18, -16
fmv.w.x f15, x17
csrrs x14, fflags, x0
fence.i
fcvt.d.s f13, f18
csrrs x19, fflags, x0
fence.tso
froundnx.d f17, f18, rup
csrrs x13, fflags, x0
binvi x18, x20, 28
fadd.s f20, f20, f20, dyn
csrrs x16, fflags, x0
feq.s x15, f16, f17
csrrs x19, fflags, x0
fltq.d x14, f17, f18
csrrs x17, fflags, x0
li x12, 2415919057
amoswap.d.aq x13, x19, (x12)
fcvt.w.s x18, f15, rup
csrrs x13, fflags, x0
fcvtmod.w.d x15, f14, rtz
csrrs x13, fflags, x0
fle.d x13, f17, f14
csrrs x13, fflags, x0
fdiv.s f15, f17, f15, rtz
csrrs x14, fflags, x0
fround.s f17, f14, rtz
csrrs x13, fflags, x0
fround.d f20, f18, rne
csrrs x13, fflags, x0
li x10, 2415919036
amoor.w.rl x18, x17, (x10)
fcvt.d.s f16, f20
csrrs x18, fflags, x0
fround.s f17, f16, rne
csrrs x19, fflags, x0
fsgnjn.d f14, f14, f15
csrrs x15, fflags, x0
sll x16, x15, x16
srliw x17, x13, 27
fcvt.d.l f18, x20, rup
csrrs x19, fflags, x0
fcvt.s.lu f14, x19, rdn
csrrs x19, fflags, x0
sraiw x15, x14, 19
li x9, 2415919061
amoswap.d x17, x13, (x9)
csrrci x19, mscratch, 28
li x9, 2415919033
amoswap.d.aqrl x18, x17, (x9)
fle.d x14, f20, f17
csrrs x14, fflags, x0
sext.b x20, x14
bseti x20, x19, 25
fcvt.d.w f20, x15
csrrs x19, fflags, x0
sh3add.uw x17, x17, x15
c.addiw x15, 13
fminm.d f14, f17, f16
csrrs x20, fflags, x0
sh1add x18, x19, x19
and x15, x15, x15
li x9, 2415919070
amomaxu.d.aq x16, x17, (x9)
slti x14, x17, 1620
fdiv.d f14, f18, f13, dyn
csrrs x16, fflags, x0
fmax.d f19, f18, f16
csrrs x19, fflags, x0
fcvt.w.s x16, f18, rmm
csrrs x20, fflags, x0
li x9, 2415919044
amoor.w.rl x16, x20, (x9)
fence.tso
binvi x15, x13, 47
rem x20, x16, x16
c.xor x13, x14
li x10, 2415919052
sh x19, 3(x10)
sllw x18, x13, x15
fsqrt.d f16, f18, rne
csrrs x14, fflags, x0
fcvt.d.w f13, x14
csrrs x16, fflags, x0
bext x16, x16, x17
li x8, 2415919067
lw x16, 4(x8)
remu x17, x20, x17
fmsub.d f20, f20, f13, f13, rtz
csrrs x14, fflags, x0
sext.h x13, x18
fsub.d f13, f14, f14, rup
csrrs x16, fflags, x0
c.lui x18, 0xffffe
divuw x14, x14, x18
orc.b x19, x18
srli x20, x20, 62
fleq.s x20, f20, f13
csrrs x20, fflags, x0
li x10, 2415919059
c.ld x14, 8(x10)
c.addiw x14, 28
divuw x13, x14, x13
fcvt.lu.s x18, f19, rmm
csrrs x13, fflags, x0
maxu x17, x13, x17
fround.d f19, f13, rup
csrrs x14, fflags, x0
sh2add.uw x16, x18, x14
mulw x18, x16, x18
sh1add.uw x18, x13, x20
fmv.d.x f18, x19
csrrs x20, fflags, x0
fleq.s x14, f20, f19
csrrs x13, fflags, x0
fmsub.s f18, f16, f19, f19, rup
csrrs x13, fflags, x0
fleq.s x18, f14, f19
csrrs x15, fflags, x0
c.srli x15, 44
c.slli x16, 62
li x12, 2415919051
amoxor.d.rl x15, x18, (x12)
li x9, 2415919055
lh x14, 15(x9)
fsub.s f15, f20, f15, dyn
csrrs x15, fflags, x0
li x9, 2415919036
amoadd.d.aq x19, x18, (x9)
sh2add.uw x15, x16, x13
fcvt.s.d f16, f13, dyn
csrrs x16, fflags, x0
li x12, 2415919064
amomax.w x13, x15, (x12)
fround.s f18, f13, rdn
csrrs x20, fflags, x0
fcvt.w.s x19, f14, rup
csrrs x14, fflags, x0
li x10, 2415919043
sb x17, 7(x10)
rem x18, x19, x14
c.mv x13, x19
minu x14, x16, x16
clz x15, x17
li x10, 2415919043
amomax.w.aqrl x19, x14, (x10)
li x2, 2415919038
c.ldsp x14, 16(sp)
sh3add x19, x15, x15
c.li x17, -30
li x11, 2415919071
amoxor.d.rl x15, x20, (x11)
mulhu x18, x17, x20
slt x18, x13, x16
bext x15, x14, x14
mulh x15, x15, x13
fsgnj.d f19, f17, f16
csrrs x18, fflags, x0
fcvt.d.s f16, f20
csrrs x18, fflags, x0
fmaxm.s f18, f17, f17
csrrs x19, fflags, x0
li x12, 2415919054
amomin.w.aq x18, x13, (x12)
li x9, 2415919054
flw f18, 3(x9)
csrrs x16, fflags, x0
li x2, 2415919068
c.sdsp x17, 16(sp)
fadd.s f14, f18, f15, rtz
csrrs x17, fflags, x0
bset x19, x20, x14
csrrci x13, mscratch, 7
flt.d x18, f18, f15
csrrs x14, fflags, x0
fsqrt.d f16, f16, dyn
csrrs x13, fflags, x0
li x2, 2415919068
c.ldsp x18, 0(sp)
fsub.s f13, f14, f17, dyn
csrrs x16, fflags, x0
max x13, x20, x14
c.mv x13, x17
fmsub.d f14, f16, f19, f14, rne
csrrs x18, fflags, x0
c.add x16, x14
div x18, x17, x17
c.srai x14, 41
li x10, 2415919064
c.sw x14, 12(x10)
fmax.s f19, f17, f16
csrrs x18, fflags, x0
fsgnjx.s f15, f17, f16
csrrs x18, fflags, x0
slliw x13, x20, 22
sltu x18, x19, x14
fsub.s f16, f17, f19, rdn
csrrs x17, fflags, x0
fmadd.d f17, f15, f16, f16, rtz
csrrs x15, fflags, x0
fence iorw, or
li x11, 2415919043
fsd f15, 5(x11)
csrrs x20, fflags, x0
addw x14, x16, x14
slli.uw x16, x17, 30
fround.d f13, f14, rup
csrrs x13, fflags, x0
fclass.d x20, f13
csrrs x15, fflags, x0
fcvt.d.w f15, x19
csrrs x17, fflags, x0
fmin.d f16, f19, f16
csrrs x20, fflags, x0
remuw x17, x16, x14
fcvt.lu.s x14, f18, dyn
csrrs x15, fflags, x0
li x8, 2415919036
fsd f17, 12(x8)
csrrs x13, fflags, x0
c.subw x15, x15
fmin.d f15, f14, f14
csrrs x16, fflags, x0
li x9, 2415919054
sb x16, 10(x9)
sext.h x15, x20
fround.s f18, f14, dyn
csrrs x13, fflags, x0
fsgnjn.s f18, f17, f15
csrrs x20, fflags, x0
fdiv.d f14, f20, f20, rdn
csrrs x13, fflags, x0
fsgnj.s f15, f13, f13
csrrs x15, fflags, x0
bclr x18, x15, x20
sub x17, x17, x20
subw x16, x15, x14
li x8, 2415919035
amominu.w.aqrl x17, x16, (x8)
fence ior, ir
li x12, 2415919057
amoand.w.rl x15, x15, (x12)
fcvt.l.s x18, f16, rne
csrrs x16, fflags, x0
srl x18, x18, x15
fle.d x15, f13, f16
csrrs x17, fflags, x0
fround.d f17, f17, rdn
csrrs x14, fflags, x0
fence or, irw
li x11, 2415919052
amoand.w.aq x13, x14, (x11)
fence.tso
fleq.s x14, f20, f18
csrrs x20, fflags, x0
cpopw x17, x14
fence.i
c.or x15, x13
zext.h x16, x13
li x11, 2415919046
amoxor.d.aqrl x15, x13, (x11)
li x10, 2415919052
amoor.w.aq x20, x15, (x10)
fcvt.w.s x13, f15, rne
csrrs x20, fflags, x0
divw x20, x14, x15
fmin.s f17, f17, f19
csrrs x16, fflags, x0
mul x20, x16, x20
fence.i
fsgnj.d f19, f14, f19
csrrs x17, fflags, x0
li x2, 2415919065
c.ldsp x18, 8(sp)
li x9, 2415919043
lw x14, 16(x9)
min x18, x15, x15
li x10, 2415919055
amoswap.d x18, x14, (x10)
sext.b x15, x15
li x8, 2415919041
c.sw x15, 8(x8)
li x10, 2415919071
amomaxu.d.aq x13, x20, (x10)
fmsub.s f16, f13, f18, f18, rmm
csrrs x16, fflags, x0
fclass.d x14, f17
csrrs x17, fflags, x0
fnmsub.s f13, f13, f18, f14, rdn
csrrs x17, fflags, x0
rem x15, x16, x17
srliw x14, x16, 27
fsqrt.s f15, f18, dyn
csrrs x15, fflags, x0
xori x17, x14, 633
fence.i
fence.tso
sh2add.uw x14, x17, x14
fcvt.d.wu f20, x16
csrrs x16, fflags, x0
li x8, 2415919054
c.sd x13, 16(x8)
bext x17, x15, x19
fmv.w.x f20, x19
csrrs x20, fflags, x0
ctz x15, x17
fcvt.lu.d x17, f19, dyn
csrrs x17, fflags, x0
fnmsub.d f19, f19, f14, f15, rne
csrrs x14, fflags, x0
fmul.d f15, f19, f18, rne
csrrs x15, fflags, x0
fli.d f14, 0x1.0p-16
csrrs x18, fflags, x0
li x8, 2415919062
lw x13, 0(x8)
sext.b x15, x15
bexti x13, x17, 56
fcvtmod.w.d x14, f14, rtz
csrrs x19, fflags, x0
bexti x20, x16, 60
li x11, 2415919051
amomax.d.aq x14, x19, (x11)
cpopw x15, x20
li x12, 2415919037
c.lw x13, 0(x12)
fcvt.lu.d x14, f20, rmm
csrrs x19, fflags, x0
fcvt.wu.d x16, f13, rmm
csrrs x19, fflags, x0
c.addw x15, x14
srlw x13, x17, x18
li x12, 2415919035
c.sd x13, 8(x12)
li x10, 2415919048
amomin.w.aqrl x15, x14, (x10)
fsgnjx.d f15, f18, f13
csrrs x13, fflags, x0
bclri x15, x17, 49
sh3add.uw x16, x16, x13
li x8, 2415919055
lbu x15, 0(x8)
fsub.s f19, f14, f16, rdn
csrrs x16, fflags, x0
fdiv.d f17, f17, f18, rup
csrrs x18, fflags, x0
and x16, x18, x17
c.srai x15, 48
max x15, x18, x17
fmv.d.x f18, x19
csrrs x15, fflags, x0
fround.s f13, f15, rup
csrrs x16, fflags, x0
li x8, 2415919069
amomin.d.rl x17, x17, (x8)
fmsub.d f20, f13, f16, f15, dyn
csrrs x14, fflags, x0
srli x15, x19, 10
fmv.d.x f18, x15
csrrs x13, fflags, x0
fsqrt.d f13, f16, rup
csrrs x14, fflags, x0
fmax.d f17, f18, f19
csrrs x18, fflags, x0
mul x13, x17, x17
fcvt.d.w f14, x13
csrrs x16, fflags, x0
li x12, 2415919046
c.ld x14, 0(x12)
li x8, 2415919071
amomax.w.aq x17, x17, (x8)
fcvt.wu.s x15, f13, rne
csrrs x16, fflags, x0
li x8, 2415919039
c.sw x14, 8(x8)
fsgnj.s f20, f15, f14
csrrs x14, fflags, x0
cpop x15, x19
li x12, 2415919062
lw x15, 10(x12)
c.add x18, x20
c.srai x13, 52
feq.d x19, f18, f19
csrrs x14, fflags, x0
li x9, 2415919042
c.sd x13, 8(x9)
li x9, 2415919033
sb x20, 15(x9)
fsqrt.s f17, f13, rtz
csrrs x15, fflags, x0
lui x17, 577536
fnmsub.s f15, f16, f17, f17, rdn
csrrs x17, fflags, x0
fence.i
fmadd.s f15, f16, f17, f20, rmm
csrrs x18, fflags, x0
srlw x15, x20, x17
li x8, 2415919052
c.sd x15, 8(x8)
fsub.d f20, f16, f18, rup
csrrs x19, fflags, x0
sltu x20, x16, x20
remu x14, x19, x15
fcvt.s.w f17, x18, rne
csrrs x15, fflags, x0
fcvt.w.d x19, f19, rmm
csrrs x15, fflags, x0
fdiv.s f15, f13, f19, dyn
csrrs x13, fflags, x0
li x10, 2415919053
amomax.d x13, x15, (x10)
sh3add.uw x17, x17, x15
fmin.s f20, f15, f19
csrrs x18, fflags, x0
bext x15, x20, x19
li x8, 2415919067
amominu.w.aqrl x19, x14, (x8)
fcvt.l.d x18, f14, rdn
csrrs x19, fflags, x0
c.li x13, 1
fcvt.wu.s x14, f20, rtz
csrrs x19, fflags, x0
mulhsu x17, x13, x13
fcvt.s.w f15, x20, rup
csrrs x16, fflags, x0
li x10, 2415919046
sw x20, 13(x10)
mulhu x14, x15, x20
li x8, 2415919054
lbu x14, 6(x8)
divu x18, x14, x15
mulw x20, x17, x19
fltq.d x20, f15, f19
csrrs x20, fflags, x0
li x9, 2415919067
lh x17, 0(x9)
sh3add.uw x15, x19, x16
c.addi16sp sp, 16
sh1add x15, x13, x14
li x9, 2415919053
sh x17, 15(x9)
fence.i
remu x14, x17, x14
sraiw x16, x17, 30
fsub.d f20, f13, f20, rtz
csrrs x18, fflags, x0
fnmadd.d f15, f20, f13, f15, dyn
csrrs x19, fflags, x0
c.mv x16, x16
clz x17, x19
li x10, 2415919058
amoswap.w x16, x13, (x10)
fmaxm.s f16, f17, f16
csrrs x16, fflags, x0
c.slli x16, 59
c.or x13, x14
fsgnjx.d f13, f15, f18
csrrs x17, fflags, x0
feq.d x17, f20, f19
csrrs x14, fflags, x0
slli x19, x20, 56
sh2add x17, x13, x18
rem x16, x14, x15
addw x13, x13, x20
ori x13, x16, -1496
sext.b x19, x17
sh1add x13, x19, x14
fcvt.l.s x13, f14, rtz
csrrs x18, fflags, x0
fcvt.w.s x20, f14, dyn
csrrs x15, fflags, x0
flt.s x17, f17, f19
csrrs x13, fflags, x0
li x12, 2415919063
amoadd.w x19, x18, (x12)
slti x19, x14, -1227
c.addi x17, 26
sub x15, x17, x16
fsqrt.s f19, f19, dyn
csrrs x14, fflags, x0
fround.s f19, f17, rup
csrrs x20, fflags, x0
li x2, 2415919056
c.sdsp x18, 0(sp)
remuw x13, x14, x14
fcvt.w.s x15, f13, rmm
csrrs x15, fflags, x0
li x10, 2415919067
amomin.w.rl x13, x13, (x10)
li x12, 2415919048
sh x13, 6(x12)
li x9, 2415919037
sd x18, 12(x9)
fli.s f19, 1.0
csrrs x15, fflags, x0
fnmadd.d f18, f19, f16, f20, rdn
csrrs x18, fflags, x0
srlw x20, x15, x16
li x8, 2415919059
lhu x15, 6(x8)
sra x19, x20, x13
sub x16, x17, x17
fsqrt.d f17, f14, rmm
csrrs x15, fflags, x0
li x9, 2415919049
amoand.d.rl x15, x13, (x9)
ctzw x15, x15
fmsub.s f20, f14, f18, f13, rtz
csrrs x14, fflags, x0
max x15, x18, x14
sllw x17, x19, x15
slt x15, x20, x15
feq.s x14, f19, f16
csrrs x16, fflags, x0
ori x16, x19, -1834
li x9, 2415919040
amomax.w.aq x19, x18, (x9)
fclass.d x15, f16
csrrs x15, fflags, x0
feq.s x14, f17, f20
csrrs x19, fflags, x0
ctz x20, x19
fcvtmod.w.d x17, f17, rtz
csrrs x18, fflags, x0
fmv.w.x f17, x18
csrrs x19, fflags, x0
li x12, 2415919037
amominu.d.rl x19, x15, (x12)
fsgnj.d f14, f18, f16
csrrs x15, fflags, x0
xori x15, x20, 2027
bseti x18, x13, 18
c.nop
li x18, 1080260821318699247
csrrc x18, instret, x18
c.nop
li x8, 2415919049
fld f18, 16(x8)
csrrs x19, fflags, x0
fle.s x18, f13, f14
csrrs x17, fflags, x0
c.and x14, x14
mulhsu x13, x18, x20
fence.i
fmaxm.d f20, f13, f16
csrrs x19, fflags, x0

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