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
li x13, 0xf154ff95b9d6f470
li x14, 0x785f114df833de1c
li x15, 0x193aedc7e3b1688a
li x16, 0x2af6375f51a114c6
li x17, 0x811803fa98ca1d65
li x18, 0x6cb67eb3c5c33d28
li x19, 0x4795be291e0acc39
li x20, 0x7d02191904400c29
li x8, 0xa935dd3152a71f06
fmv.d.x f13, x8
li x8, 0x4b872971549101a0
fmv.d.x f14, x8
li x8, 0x42bd01b1dced6bf4
fmv.d.x f15, x8
li x8, 0x159e6fced5d15ca5
fmv.d.x f16, x8
li x8, 0x75315cd00e1c6682
fmv.d.x f17, x8
li x8, 0x7ec1d69f5825ef3e
fmv.d.x f18, x8
li x8, 0x9ab5562e5ad84dfb
fmv.d.x f19, x8
li x8, 0x4105008c50ca41aa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x11bec0c94aa61034
sd x10, 0(x9)
li x10, 0x929ba337add06c9b
sd x10, 8(x9)
li x10, 0x775b31131be302a4
sd x10, 16(x9)
li x10, 0x3f03787ad25c07ec
sd x10, 24(x9)
li x10, 0xd2c5a8a07ca55a2
sd x10, 32(x9)
li x10, 0x5480df0ef7f4b4d3
sd x10, 40(x9)
li x10, 0x35c930abab5dbe2
sd x10, 48(x9)
li x10, 0x46597e816c16788c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.wu.s x15, f18, rdn
csrrs x14, fflags, x0
bext x14, x13, x14
li x9, 2415919041
fld f16, 9(x9)
csrrs x14, fflags, x0
sh1add x14, x20, x14
minu x18, x14, x16
li x10, 2415919049
lb x20, 16(x10)
bclr x18, x13, x18
srai x18, x14, 53
li x12, 2415919072
lw x20, 13(x12)
c.andi x14, 22
li x10, 2415919068
sw x14, 15(x10)
fmaxm.d f19, f19, f16
csrrs x19, fflags, x0
ctz x14, x20
mulhu x15, x20, x17
fence.tso
clzw x20, x17
ctz x20, x15
c.addi x17, -8
fcvt.d.lu f15, x15, rdn
csrrs x20, fflags, x0
fleq.s x18, f15, f19
csrrs x18, fflags, x0
fmaxm.d f17, f15, f17
csrrs x14, fflags, x0
li x19, -9223372036854775792
csrrs x13, mcause, x19
fmul.s f15, f13, f14, rup
csrrs x19, fflags, x0
rem x13, x20, x19
li x10, 2415919045
flw f18, 12(x10)
csrrs x15, fflags, x0
c.and x14, x14
c.xor x14, x15
li x9, 2415919056
lh x14, 1(x9)
c.nop
fmin.d f15, f17, f15
csrrs x19, fflags, x0
fsub.s f18, f18, f17, dyn
csrrs x18, fflags, x0
ctz x18, x13
li x11, 2415919049
lhu x17, 1(x11)
li x8, 2415919038
amomin.w x13, x17, (x8)
fnmsub.d f16, f17, f18, f20, dyn
csrrs x18, fflags, x0
sraw x15, x18, x15
xor x19, x15, x18
fcvt.wu.s x19, f14, rmm
csrrs x17, fflags, x0
fnmadd.d f17, f17, f16, f19, rne
csrrs x14, fflags, x0
flt.s x16, f15, f19
csrrs x16, fflags, x0
addi x15, x18, -1908
sh2add x16, x14, x20
fmadd.s f17, f18, f17, f16, dyn
csrrs x18, fflags, x0
fcvt.w.s x16, f19, rne
csrrs x18, fflags, x0
li x10, 2415919062
lwu x20, 3(x10)
slli x18, x20, 7
fmsub.d f20, f17, f15, f20, rmm
csrrs x18, fflags, x0
fcvt.w.s x18, f19, dyn
csrrs x18, fflags, x0
fleq.s x16, f17, f18
csrrs x15, fflags, x0
fsgnjx.d f15, f18, f13
csrrs x14, fflags, x0
srl x16, x16, x13
li x9, 2415919033
amoor.d x18, x13, (x9)
fsgnjn.s f13, f19, f15
csrrs x19, fflags, x0
c.addi x18, -27
li x8, 2415919043
amomaxu.w x13, x19, (x8)
mulhsu x15, x20, x19
li x12, 2415919053
c.ld x15, 0(x12)
csrrwi x19, dscratch0, 11
fcvt.wu.d x17, f18, rdn
csrrs x20, fflags, x0
bexti x17, x20, 24
fmsub.d f20, f13, f14, f14, dyn
csrrs x17, fflags, x0
fence ior, iow
mul x18, x20, x17
fcvtmod.w.d x14, f14, rtz
csrrs x19, fflags, x0
lui x16, 737280
fdiv.s f19, f19, f14, dyn
csrrs x14, fflags, x0
add x16, x15, x19
srlw x14, x14, x19
fnmsub.d f17, f16, f13, f18, dyn
csrrs x16, fflags, x0
fnmadd.s f13, f16, f17, f20, dyn
csrrs x15, fflags, x0
addw x16, x19, x13
li x8, 2415919055
ld x19, 2(x8)
li x9, 2415919040
amomax.d.aqrl x14, x20, (x9)
sltiu x15, x15, -477
li x10, 2415919044
amomaxu.w.aq x15, x14, (x10)
min x20, x19, x20
c.slli x18, 31
fmin.s f16, f14, f16
csrrs x13, fflags, x0
flt.d x15, f19, f14
csrrs x18, fflags, x0
fcvt.d.w f18, x19
csrrs x17, fflags, x0
fcvt.wu.d x17, f19, rtz
csrrs x20, fflags, x0
fence.tso
sh3add.uw x18, x17, x17
mulhsu x15, x15, x15
sh3add x18, x18, x14
fmadd.s f16, f15, f20, f15, rmm
csrrs x14, fflags, x0
div x15, x18, x17
fminm.d f15, f19, f17
csrrs x18, fflags, x0
mulhsu x13, x14, x16
li x12, 2415919043
fsd f14, 13(x12)
csrrs x20, fflags, x0
div x13, x16, x16
c.subw x14, x13
fdiv.s f20, f15, f19, rmm
csrrs x15, fflags, x0
fnmadd.s f19, f16, f17, f20, rdn
csrrs x13, fflags, x0
fnmsub.s f18, f20, f14, f18, dyn
csrrs x13, fflags, x0
fmsub.s f18, f13, f20, f14, dyn
csrrs x15, fflags, x0
c.addw x13, x15
c.or x13, x13
li x12, 2415919033
sd x19, 14(x12)
fcvt.s.l f17, x17, rmm
csrrs x16, fflags, x0
fcvt.lu.s x18, f20, rtz
csrrs x13, fflags, x0
li x2, 2415919048
c.ldsp x13, 8(sp)
flt.s x17, f14, f20
csrrs x14, fflags, x0
addiw x17, x18, -208
li x10, 2415919070
amoxor.d.rl x15, x16, (x10)
fcvt.w.s x14, f18, rdn
csrrs x20, fflags, x0
clzw x19, x19
maxu x17, x18, x17
li x12, 2415919070
amoand.w.aq x19, x18, (x12)
bset x18, x15, x19
divu x19, x14, x19
srliw x20, x14, 30
c.nop
fleq.d x14, f19, f14
csrrs x20, fflags, x0
li x10, 2415919036
fsw f19, 4(x10)
csrrs x17, fflags, x0
mul x15, x18, x16
bclri x20, x13, 20
zext.h x13, x19
divw x14, x18, x20
sra x19, x15, x14
li x12, 2415919069
amoand.w.rl x19, x19, (x12)
add.uw x15, x18, x17
c.sub x13, x14
li x9, 2415919037
amomin.w x14, x14, (x9)
li x12, 2415919054
lb x15, 0(x12)
fcvt.d.lu f16, x15, dyn
csrrs x20, fflags, x0
c.andi x14, 29
li x8, 2415919033
amoand.d.aqrl x18, x16, (x8)
addw x20, x15, x15
feq.s x19, f16, f14
csrrs x19, fflags, x0
li x12, 2415919047
amominu.d.aq x17, x19, (x12)
li x8, 2415919043
sw x20, 16(x8)
li x9, 2415919059
sw x18, 6(x9)
li x8, 2415919038
amoadd.w x19, x18, (x8)
sh1add x13, x14, x15
mul x20, x18, x19
bext x20, x14, x16
li x11, 2415919038
amoor.w.aqrl x17, x17, (x11)
c.xor x14, x14
fcvt.wu.s x15, f14, rne
csrrs x14, fflags, x0
c.and x13, x13
fcvt.w.d x16, f20, rup
csrrs x20, fflags, x0
fence.i
mulw x18, x18, x20
li x12, 2415919061
ld x15, 5(x12)
fltq.s x13, f16, f18
csrrs x15, fflags, x0
flt.s x16, f14, f15
csrrs x13, fflags, x0
fence.tso
sh1add.uw x14, x15, x18
li x10, 2415919033
amomaxu.d x17, x15, (x10)
fcvt.w.s x18, f15, dyn
csrrs x17, fflags, x0
sh1add.uw x14, x16, x19
c.and x13, x15
c.srai x14, 63
fcvt.w.d x15, f20, rtz
csrrs x19, fflags, x0
clz x14, x19
divw x18, x18, x19
fmadd.d f20, f15, f14, f17, rtz
csrrs x15, fflags, x0
bseti x20, x19, 46
li x9, 2415919054
amoswap.w x17, x20, (x9)
c.nop
sraiw x17, x13, 31
sra x15, x16, x16
c.ebreak
fence.i
fcvt.s.d f19, f17, dyn
csrrs x15, fflags, x0
fle.d x18, f17, f17
csrrs x16, fflags, x0
fcvt.s.d f18, f16, rup
csrrs x17, fflags, x0
clzw x20, x15
fclass.d x17, f17
csrrs x14, fflags, x0
li x11, 2415919044
c.ld x14, 0(x11)
li x10, 2415919051
sw x19, 2(x10)
sraw x18, x19, x15
rem x16, x16, x17
sh1add x16, x18, x13
binvi x14, x17, 30
li x8, 2415919067
c.lw x13, 16(x8)
feq.d x14, f16, f16
csrrs x14, fflags, x0
li x12, 2415919072
amoor.w.rl x13, x14, (x12)
fmsub.s f20, f14, f18, f17, dyn
csrrs x17, fflags, x0
fleq.d x19, f16, f19
csrrs x16, fflags, x0
ctzw x16, x14
fence.i
li x11, 2415919060
flw f14, 0(x11)
csrrs x16, fflags, x0
sh2add.uw x16, x17, x16
li x10, 2415919070
amoand.d.aq x20, x16, (x10)
bseti x15, x20, 12
slliw x14, x15, 11
fcvt.w.s x15, f15, dyn
csrrs x19, fflags, x0
orc.b x20, x14
li x9, 2415919045
fld f18, 0(x9)
csrrs x18, fflags, x0
fcvt.s.l f16, x20, rdn
csrrs x17, fflags, x0
sh1add.uw x15, x16, x15
li x10, 2415919066
lw x17, 1(x10)
c.sub x14, x14
li x10, 2415919061
c.sd x13, 16(x10)
fcvt.d.w f19, x17
csrrs x14, fflags, x0
li x12, 2415919051
amoand.w.aqrl x18, x20, (x12)
c.subw x14, x14
li x10, 2415919059
amoor.w.rl x14, x17, (x10)
fcvt.s.w f13, x19, rdn
csrrs x14, fflags, x0
li x8, 2415919068
ld x14, 1(x8)
fmsub.s f13, f16, f15, f20, rmm
csrrs x17, fflags, x0
srl x18, x16, x17
fsqrt.s f19, f13, rdn
csrrs x18, fflags, x0
sllw x20, x16, x18
sext.b x14, x15
addiw x13, x13, -120
li x11, 2415919049
lb x17, 3(x11)
fence.i
minu x20, x19, x20
bclr x20, x15, x18
fmul.d f13, f15, f19, dyn
csrrs x20, fflags, x0
c.slli x15, 16
c.ebreak
feq.d x18, f18, f19
csrrs x14, fflags, x0
srai x19, x15, 16
c.addw x13, x13
fleq.d x19, f14, f16
csrrs x18, fflags, x0
sub x17, x13, x14
remw x17, x13, x14
li x8, 2415919049
sb x16, 6(x8)
li x9, 2415919039
sb x19, 16(x9)
fnmadd.d f17, f18, f13, f16, rne
csrrs x19, fflags, x0
mulw x19, x20, x14
sh2add x17, x16, x14
minu x16, x17, x13
fcvt.d.l f19, x19, rtz
csrrs x18, fflags, x0
li x11, 2415919061
flw f13, 8(x11)
csrrs x15, fflags, x0
add.uw x20, x17, x17
c.or x15, x13
fround.d f20, f15, rmm
csrrs x15, fflags, x0
c.nop
li x11, 2415919045
amoor.w.aq x19, x17, (x11)
fmax.s f19, f13, f16
csrrs x13, fflags, x0
li x2, 2415919032
c.sdsp x16, 0(sp)
li x2, 2415919053
c.swsp x14, 4(sp)
divuw x16, x19, x16
li x8, 2415919040
amomax.d.aqrl x16, x14, (x8)
c.ebreak
fcvt.w.d x13, f14, rne
csrrs x14, fflags, x0
fcvt.d.w f18, x16
csrrs x16, fflags, x0
fmadd.d f20, f14, f14, f15, dyn
csrrs x16, fflags, x0
fclass.d x16, f17
csrrs x14, fflags, x0
fcvt.d.lu f17, x19, rdn
csrrs x16, fflags, x0
li x10, 2415919051
amoadd.d.aq x17, x16, (x10)
li x8, 2415919042
c.ld x15, 8(x8)
fmsub.s f19, f15, f14, f20, dyn
csrrs x15, fflags, x0
li x9, 2415919052
amoand.d.rl x13, x18, (x9)
bexti x13, x16, 39
addw x16, x14, x20
fmul.d f17, f18, f15, rdn
csrrs x20, fflags, x0
li x2, 2415919061
c.ldsp x14, 8(sp)
fcvt.w.s x19, f20, rtz
csrrs x14, fflags, x0
and x16, x20, x15
fence.i
fsgnj.d f15, f19, f20
csrrs x19, fflags, x0
fcvt.s.w f16, x19, dyn
csrrs x19, fflags, x0
li x12, 2415919056
lwu x15, 3(x12)
li x12, 2415919039
lbu x14, 13(x12)
maxu x14, x14, x17
fcvt.l.d x18, f15, rup
csrrs x16, fflags, x0
fmax.d f20, f17, f18
csrrs x14, fflags, x0
fence.i
c.srli x13, 26
li x12, 2415919059
fld f19, 3(x12)
csrrs x19, fflags, x0
srl x19, x16, x18
clzw x20, x19
sh3add.uw x16, x15, x17
fmsub.d f17, f16, f16, f19, rdn
csrrs x14, fflags, x0
fcvt.s.d f16, f20, dyn
csrrs x15, fflags, x0
fcvt.d.w f19, x15
csrrs x19, fflags, x0
fmul.s f19, f13, f20, rne
csrrs x17, fflags, x0
rem x14, x18, x19
subw x19, x17, x14
sext.b x13, x15
li x10, 2415919050
sw x17, 11(x10)
li x8, 2415919052
fsd f19, 16(x8)
csrrs x17, fflags, x0
fsub.s f19, f20, f17, rtz
csrrs x19, fflags, x0
li x8, 2415919057
lw x20, 1(x8)
li x11, 2415919061
amoswap.d.aq x17, x14, (x11)
fsgnj.d f16, f19, f18
csrrs x18, fflags, x0
maxu x15, x13, x17
li x10, 2415919069
amomax.d.rl x17, x17, (x10)
slli.uw x19, x17, 45
remu x15, x17, x18
fmv.w.x f15, x15
csrrs x14, fflags, x0
c.srai x14, 20
li x11, 2415919051
sw x19, 14(x11)
li x8, 2415919063
amoand.d.aqrl x16, x15, (x8)
li x9, 2415919072
c.ld x14, 0(x9)
fround.d f18, f13, rmm
csrrs x15, fflags, x0
li x11, 2415919053
ld x13, 12(x11)
feq.s x15, f14, f18
csrrs x16, fflags, x0
bexti x18, x18, 25
fence.i
fcvt.d.s f18, f17
csrrs x14, fflags, x0
slliw x19, x18, 10
li x12, 2415919064
fsw f13, 7(x12)
csrrs x20, fflags, x0
c.srli x15, 61
li x10, 2415919038
lhu x18, 8(x10)
li x10, 2415919032
amoadd.w.aqrl x18, x16, (x10)
fmin.d f15, f13, f17
csrrs x16, fflags, x0
max x20, x20, x13
fli.d f17, 0.5
csrrs x17, fflags, x0
c.or x13, x14
li x9, 2415919057
lhu x17, 13(x9)
fdiv.s f16, f14, f19, dyn
csrrs x13, fflags, x0
fcvt.lu.d x14, f19, dyn
csrrs x20, fflags, x0
fcvt.s.wu f15, x20, rne
csrrs x16, fflags, x0
c.mv x13, x19
fsqrt.d f19, f17, dyn
csrrs x14, fflags, x0
fmsub.s f19, f14, f18, f16, rtz
csrrs x15, fflags, x0
li x10, 2415919045
lh x14, 7(x10)
subw x13, x15, x20
fence.tso
fclass.d x16, f13
csrrs x18, fflags, x0
sh2add.uw x13, x19, x14
fence.i
fmaxm.d f14, f19, f17
csrrs x17, fflags, x0
maxu x17, x16, x20
fsqrt.d f15, f17, rdn
csrrs x15, fflags, x0
sh3add.uw x20, x20, x19
binvi x18, x19, 25
c.add x18, x20
li x9, 2415919063
amoswap.d.aqrl x19, x14, (x9)
c.addw x13, x14
bext x19, x18, x18
fmadd.s f20, f14, f18, f14, dyn
csrrs x15, fflags, x0
slli x15, x17, 42
srai x14, x15, 25
fminm.s f14, f20, f15
csrrs x13, fflags, x0
fltq.s x14, f18, f15
csrrs x17, fflags, x0
sext.h x19, x18
fle.d x18, f15, f15
csrrs x16, fflags, x0
c.subw x13, x13
srliw x20, x17, 17
lui x15, 888832
fsgnj.d f15, f15, f18
csrrs x17, fflags, x0
fmadd.s f19, f15, f19, f17, dyn
csrrs x16, fflags, x0
sra x20, x19, x16
li x10, 2415919046
amoswap.d.rl x18, x20, (x10)
li x10, 2415919048
amominu.d x19, x16, (x10)
li x2, 2415919070
c.lwsp x20, 8(sp)
srliw x15, x17, 6
sh2add x16, x18, x16
c.xor x13, x15
fsgnj.s f20, f17, f13
csrrs x15, fflags, x0
c.add x13, x14
li x12, 2415919049
amoxor.d x16, x19, (x12)
mulhu x19, x17, x13
fclass.d x16, f16
csrrs x17, fflags, x0
slt x19, x19, x19
sub x20, x13, x13
zext.h x17, x19
c.subw x15, x13
fadd.s f20, f16, f16, rmm
csrrs x19, fflags, x0
xor x20, x13, x13
or x14, x17, x17
fence.i
fcvt.d.lu f15, x18, rup
csrrs x19, fflags, x0
mulh x17, x19, x19
li x9, 2415919067
fld f15, 9(x9)
csrrs x19, fflags, x0
sh1add x16, x17, x16
li x8, 2415919059
flw f17, 11(x8)
csrrs x15, fflags, x0
bclri x18, x18, 13
c.ebreak
csrrci x18, frm, 30
c.addi x13, -23
fsgnj.d f14, f15, f17
csrrs x15, fflags, x0
fcvt.s.lu f14, x16, dyn
csrrs x17, fflags, x0
fcvt.s.wu f15, x15, rdn
csrrs x19, fflags, x0
fround.d f15, f20, rmm
csrrs x14, fflags, x0
fsub.d f19, f19, f20, dyn
csrrs x13, fflags, x0
li x8, 2415919058
amomax.d x18, x14, (x8)
srlw x18, x17, x20
sext.h x13, x18
fmsub.s f19, f15, f20, f14, rdn
csrrs x14, fflags, x0
mulh x16, x13, x13
fmin.d f15, f17, f16
csrrs x17, fflags, x0
fadd.s f15, f20, f13, rne
csrrs x15, fflags, x0
fmv.x.w x18, f17
csrrs x15, fflags, x0
feq.s x18, f18, f19
csrrs x20, fflags, x0
mul x13, x13, x20
li x11, 2415919049
amomin.d.aqrl x16, x13, (x11)
binvi x16, x18, 36
fcvt.d.lu f16, x13, rdn
csrrs x16, fflags, x0
remuw x17, x13, x20
c.ebreak
c.and x14, x13
li x12, 2415919070
ld x13, 9(x12)
c.xor x14, x14
sll x16, x20, x19
fnmsub.s f20, f20, f15, f17, rdn
csrrs x17, fflags, x0
fmaxm.d f13, f16, f19
csrrs x20, fflags, x0
froundnx.s f19, f16, dyn
csrrs x13, fflags, x0
fence.i
sh2add.uw x16, x14, x15
c.addiw x16, 1
li x2, 2415919064
c.lwsp x15, 8(sp)
fsgnjx.d f16, f20, f13
csrrs x14, fflags, x0
max x20, x18, x20
fcvt.s.lu f19, x14, rdn
csrrs x17, fflags, x0
xor x19, x18, x14
ctz x20, x17
zext.h x13, x17
c.ebreak
sltiu x19, x14, 1059
bclri x20, x15, 1
li x9, 2415919072
amoxor.w x16, x18, (x9)
srl x15, x13, x14
csrrci x20, mscratch, 21
li x9, 2415919051
sb x20, 4(x9)
divw x19, x15, x16
li x10, 2415919068
lwu x14, 10(x10)
li x12, 2415919064
sw x15, 12(x12)
c.ebreak
fltq.s x19, f20, f16
csrrs x15, fflags, x0
li x2, 2415919032
c.sdsp x16, 0(sp)
or x16, x17, x19
fmin.s f17, f13, f14
csrrs x13, fflags, x0
flt.d x14, f13, f16
csrrs x15, fflags, x0
mulw x15, x14, x19
min x16, x16, x14
min x18, x14, x15
fminm.s f16, f14, f15
csrrs x18, fflags, x0
cpopw x17, x17
fmsub.d f17, f20, f18, f14, rtz
csrrs x18, fflags, x0
fmaxm.d f14, f19, f13
csrrs x20, fflags, x0
li x10, 2415919054
flw f17, 0(x10)
csrrs x16, fflags, x0
fmax.s f19, f15, f20
csrrs x18, fflags, x0
li x12, 2415919048
ld x15, 6(x12)
li x10, 2415919069
lh x14, 16(x10)
fcvt.d.l f18, x15, dyn
csrrs x19, fflags, x0
fsgnjx.s f20, f20, f20
csrrs x16, fflags, x0
min x14, x15, x20
fsgnj.s f17, f15, f17
csrrs x13, fflags, x0
c.addw x13, x13
froundnx.d f17, f18, dyn
csrrs x20, fflags, x0
li x12, 2415919048
amoor.w.aqrl x18, x17, (x12)
srl x13, x18, x13
fcvt.w.d x19, f19, dyn
csrrs x18, fflags, x0
li x9, 2415919046
c.lw x14, 12(x9)
fcvt.s.d f18, f16, rup
csrrs x14, fflags, x0
bclri x19, x18, 17
fence.i
fsgnjn.d f16, f17, f17
csrrs x18, fflags, x0
bclr x13, x16, x20
fround.s f20, f13, rtz
csrrs x17, fflags, x0
sub x17, x15, x13
bclr x15, x15, x17
fsub.s f14, f20, f20, dyn
csrrs x18, fflags, x0
fadd.d f13, f18, f18, dyn
csrrs x15, fflags, x0
mulh x16, x16, x18
addi x19, x16, -1735
froundnx.d f14, f13, rne
csrrs x18, fflags, x0
sraiw x18, x19, 31
c.li x16, 9
fsgnj.s f15, f17, f15
csrrs x15, fflags, x0
li x8, 2415919040
c.sd x13, 0(x8)
fcvt.d.wu f18, x20
csrrs x13, fflags, x0
li x11, 2415919045
c.sd x13, 8(x11)
fdiv.s f17, f16, f15, rmm
csrrs x19, fflags, x0
srliw x14, x15, 0
fcvt.l.d x16, f16, rdn
csrrs x15, fflags, x0
slli x20, x13, 45
fsgnjx.d f14, f19, f17
csrrs x13, fflags, x0
fcvt.d.lu f17, x14, dyn
csrrs x15, fflags, x0
fmadd.d f14, f14, f15, f14, dyn
csrrs x14, fflags, x0
fcvt.w.d x16, f15, rtz
csrrs x16, fflags, x0
li x8, 2415919068
c.sw x13, 4(x8)
slli x15, x13, 9
fnmsub.d f13, f18, f15, f19, rne
csrrs x16, fflags, x0
ori x19, x14, -1238
sltu x17, x18, x17
sh1add x20, x15, x17
li x10, 2415919051
amoand.d.aqrl x18, x20, (x10)
li x8, 2415919048
amoor.w.aq x17, x20, (x8)
bclri x17, x18, 55
fmv.w.x f16, x15
csrrs x19, fflags, x0
sll x20, x13, x17
addw x14, x20, x19
fsgnjn.s f15, f15, f18
csrrs x13, fflags, x0
subw x17, x15, x19
fsgnjx.d f14, f13, f13
csrrs x13, fflags, x0
fli.d f17, 0x1.0p-15
csrrs x15, fflags, x0
sltu x19, x13, x15
fence ow, i
li x10, 2415919068
amominu.d.aq x20, x18, (x10)
c.srli x13, 40
li x8, 2415919068
amomax.w.aqrl x17, x17, (x8)
mul x14, x14, x15
fcvt.d.w f14, x13
csrrs x15, fflags, x0
li x11, 2415919051
amominu.d.aq x18, x15, (x11)
c.ebreak
fminm.d f13, f16, f14
csrrs x13, fflags, x0
cpopw x16, x17
fmv.d.x f14, x17
csrrs x15, fflags, x0
li x12, 2415919037
c.sd x14, 8(x12)
sh3add x15, x17, x20
fmin.s f13, f14, f18
csrrs x18, fflags, x0
li x8, 2415919047
amominu.w.aqrl x17, x13, (x8)
feq.s x15, f19, f20
csrrs x19, fflags, x0
li x10, 2415919055
amomin.w.rl x16, x19, (x10)
fence irw, orw
sltiu x13, x20, 729
fround.s f17, f14, rtz
csrrs x17, fflags, x0
divw x20, x19, x17
sext.h x18, x16
fcvt.d.wu f18, x16
csrrs x13, fflags, x0
fcvtmod.w.d x15, f14, rtz
csrrs x19, fflags, x0
fnmadd.s f17, f17, f18, f20, dyn
csrrs x18, fflags, x0
li x8, 2415919057
amoand.d.rl x16, x14, (x8)
fsqrt.s f14, f19, dyn
csrrs x15, fflags, x0
li x11, 2415919058
lwu x20, 8(x11)
c.subw x14, x15
li x8, 2415919060
amominu.d x14, x19, (x8)
fle.d x20, f18, f16
csrrs x17, fflags, x0
fence.i
fmul.d f13, f16, f14, rmm
csrrs x17, fflags, x0
slliw x20, x16, 27
divw x19, x17, x17
fcvt.d.w f13, x20
csrrs x15, fflags, x0
fence rw, irw
fsgnjn.s f14, f16, f17
csrrs x14, fflags, x0
fence.tso
cpopw x14, x13
li x10, 2415919071
amoxor.w.rl x13, x16, (x10)
li x11, 2415919051
amoswap.w.rl x19, x18, (x11)
mulw x17, x19, x15
sll x13, x19, x18
li x8, 2415919059
ld x18, 13(x8)
cpopw x14, x13
li x9, 2415919062
c.sw x15, 16(x9)
mulh x15, x15, x16
fcvt.s.lu f18, x14, rup
csrrs x19, fflags, x0
sltu x15, x15, x16
li x10, 2415919053
sd x17, 9(x10)
fclass.s x18, f19
csrrs x13, fflags, x0
slt x18, x13, x16
fmin.d f17, f20, f13
csrrs x15, fflags, x0
sraw x15, x16, x19
fli.s f14, 1.5
csrrs x18, fflags, x0
fsgnj.s f16, f19, f18
csrrs x20, fflags, x0
fle.s x15, f15, f15
csrrs x16, fflags, x0
fence.i
sh3add.uw x17, x17, x20
slti x18, x13, 1091
fmaxm.d f17, f19, f16
csrrs x13, fflags, x0
div x17, x14, x13
min x20, x14, x13
li x8, 2415919064
sb x17, 9(x8)
li x8, 2415919055
lbu x17, 9(x8)
feq.s x20, f15, f16
csrrs x20, fflags, x0
fence.i
div x17, x16, x19
c.addiw x18, 12
fmaxm.d f13, f15, f18
csrrs x15, fflags, x0
li x8, 2415919035
amomax.w.aqrl x16, x15, (x8)
li x11, 2415919070
fsw f14, 2(x11)
csrrs x18, fflags, x0
maxu x17, x19, x13
addi x18, x19, 716
maxu x18, x19, x18
srai x15, x14, 30
li x2, 2415919061
c.ldsp x16, 16(sp)
subw x16, x17, x13
c.lui x16, 0xfffeb
li x12, 2415919051
lh x16, 8(x12)
srliw x18, x16, 3
fence.i
li x10, 2415919038
fsw f15, 12(x10)
csrrs x17, fflags, x0
fmv.w.x f16, x19
csrrs x15, fflags, x0
srli x17, x16, 24
c.addw x15, x15
sll x15, x13, x13
c.mv x15, x20
fmul.s f15, f17, f13, rup
csrrs x19, fflags, x0
max x13, x20, x20
c.subw x14, x14
fle.d x18, f19, f18
csrrs x16, fflags, x0
maxu x16, x13, x19
remuw x16, x13, x18
divw x13, x15, x13
rem x18, x15, x18
xor x19, x19, x13
fmin.d f18, f14, f17
csrrs x19, fflags, x0
c.sub x14, x13
fround.s f15, f15, rmm
csrrs x18, fflags, x0
fminm.d f18, f17, f14
csrrs x14, fflags, x0
fence.i
fleq.s x19, f20, f16
csrrs x18, fflags, x0
li x11, 2415919047
amoand.w x17, x13, (x11)
fmv.x.w x19, f17
csrrs x14, fflags, x0
fle.d x20, f14, f20
csrrs x15, fflags, x0
fcvt.wu.s x17, f14, rmm
csrrs x13, fflags, x0
fnmsub.s f13, f15, f17, f14, rne
csrrs x14, fflags, x0
addi x16, x18, -434
fsgnjx.d f18, f17, f19
csrrs x15, fflags, x0
li x8, 2415919061
c.ld x14, 0(x8)
fsgnj.d f19, f19, f20
csrrs x18, fflags, x0
fence.tso
binv x13, x16, x20
li x9, 2415919063
amoand.d.aqrl x15, x14, (x9)
fence.i
li x8, 2415919037
lbu x13, 2(x8)
fcvt.d.w f13, x19
csrrs x13, fflags, x0
slli x17, x14, 47
fsgnj.d f14, f19, f18
csrrs x20, fflags, x0
sraiw x19, x16, 19
slti x18, x14, 244
fence.i
c.ebreak
fround.s f20, f18, rtz
csrrs x18, fflags, x0
fltq.d x13, f14, f13
csrrs x20, fflags, x0
fcvt.wu.d x16, f19, rdn
csrrs x18, fflags, x0
fcvt.d.s f15, f15
csrrs x17, fflags, x0
fcvt.d.l f20, x20, dyn
csrrs x16, fflags, x0
fmax.s f18, f15, f17
csrrs x14, fflags, x0
fle.s x16, f18, f15
csrrs x19, fflags, x0
remw x15, x16, x18
fdiv.s f20, f15, f15, rup
csrrs x18, fflags, x0
srlw x16, x20, x18
fltq.d x16, f19, f13
csrrs x14, fflags, x0
fence.i
addw x16, x20, x19
add x18, x19, x19
fmv.d.x f18, x19
csrrs x20, fflags, x0
bexti x16, x18, 15
and x13, x18, x19
binv x19, x20, x19
sh1add.uw x18, x15, x18
li x10, 2415919066
amoadd.d.aq x19, x20, (x10)
fsqrt.s f16, f19, rup
csrrs x18, fflags, x0
li x12, 2415919063
amomaxu.d.aqrl x16, x15, (x12)
fcvt.s.d f20, f18, dyn
csrrs x17, fflags, x0
srl x15, x19, x19
min x14, x20, x14
fence.i
li x8, 2415919053
amomax.d x16, x20, (x8)
fclass.s x16, f14
csrrs x16, fflags, x0
fltq.d x15, f18, f17
csrrs x15, fflags, x0
froundnx.s f17, f20, dyn
csrrs x13, fflags, x0
fround.s f20, f15, dyn
csrrs x16, fflags, x0
li x10, 2415919070
amoxor.w.aq x18, x13, (x10)
fcvt.w.s x15, f19, dyn
csrrs x14, fflags, x0
fcvt.s.lu f19, x13, rne
csrrs x14, fflags, x0
fsgnjx.d f18, f19, f16
csrrs x19, fflags, x0
li x8, 2415919071
amomax.d x19, x13, (x8)
c.addiw x14, -32
sltu x16, x16, x19
c.mv x20, x18
fminm.s f16, f19, f18
csrrs x13, fflags, x0
or x18, x20, x18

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