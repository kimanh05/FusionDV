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
li x13, 0x525516a0c21c8785
li x14, 0x30d18aa36fec552
li x15, 0x7539169c7269ce68
li x16, 0x2f941c9ab5ee8b12
li x17, 0x9854bb42e7be1e90
li x18, 0xcd891b1dc59e84a4
li x19, 0x90dcac8e3b1d5b31
li x20, 0x8a0948f096be94a8
li x8, 0xebe1aa169ad8514b
fmv.d.x f13, x8
li x8, 0x1cb6fd095928842e
fmv.d.x f14, x8
li x8, 0xbb075db0bdb11a7a
fmv.d.x f15, x8
li x8, 0xacd7575bbfd39aa8
fmv.d.x f16, x8
li x8, 0x2c4dc837192d79b1
fmv.d.x f17, x8
li x8, 0xb36b68739e6f656d
fmv.d.x f18, x8
li x8, 0x3e1fc32e12d9eabd
fmv.d.x f19, x8
li x8, 0x38f2719b25281af0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x96bcc700ed2649bf
sd x10, 0(x9)
li x10, 0x5ed7cd3595779abf
sd x10, 8(x9)
li x10, 0x461d5ab449f3297a
sd x10, 16(x9)
li x10, 0xeaf72bf0b9aa612a
sd x10, 24(x9)
li x10, 0xf14d91053c6616eb
sd x10, 32(x9)
li x10, 0xaf0eb932959fbebf
sd x10, 40(x9)
li x10, 0xdcc4078c74120a27
sd x10, 48(x9)
li x10, 0x2747a0539b6c1670
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
slli x13, x19, 15
cpopw x14, x16
fcvt.d.lu f14, x14, rne
csrrs x16, fflags, x0
li x10, 2415919053
amoxor.w.aqrl x18, x19, (x10)
li x9, 2415919037
amoxor.w x14, x17, (x9)
fmul.s f13, f15, f14, rtz
csrrs x13, fflags, x0
fsub.d f13, f19, f19, rtz
csrrs x17, fflags, x0
li x12, 2415919060
fsd f18, 16(x12)
csrrs x17, fflags, x0
li x12, 2415919067
lwu x16, 6(x12)
c.add x16, x19
sraiw x20, x20, 12
li x8, 2415919064
c.sw x13, 4(x8)
froundnx.s f20, f18, dyn
csrrs x16, fflags, x0
fnmsub.d f13, f17, f18, f15, rdn
csrrs x14, fflags, x0
fence.i
fclass.d x20, f15
csrrs x17, fflags, x0
li x9, 2415919043
lh x15, 2(x9)
fmul.d f16, f15, f17, rup
csrrs x17, fflags, x0
flt.s x19, f18, f20
csrrs x18, fflags, x0
fminm.s f18, f15, f14
csrrs x14, fflags, x0
c.and x13, x14
li x9, 2415919046
amoadd.w.aqrl x18, x14, (x9)
mul x13, x17, x18
fcvt.d.s f17, f13
csrrs x20, fflags, x0
li x11, 2415919043
amoswap.d.rl x16, x15, (x11)
srliw x13, x16, 29
li x8, 2415919032
amoadd.w.aq x19, x14, (x8)
mulw x17, x14, x14
c.andi x15, -26
c.sub x14, x14
fmul.d f16, f19, f20, rmm
csrrs x13, fflags, x0
flt.s x19, f14, f19
csrrs x20, fflags, x0
fence.i
fdiv.s f13, f17, f17, rdn
csrrs x18, fflags, x0
fle.d x13, f17, f17
csrrs x18, fflags, x0
sext.h x20, x14
li x12, 2415919066
amomax.d.aq x13, x17, (x12)
fcvt.d.w f20, x17
csrrs x13, fflags, x0
fltq.d x16, f20, f19
csrrs x20, fflags, x0
clz x14, x20
fmadd.d f18, f16, f14, f16, dyn
csrrs x19, fflags, x0
fmaxm.s f15, f18, f18
csrrs x19, fflags, x0
c.or x13, x14
slli.uw x18, x16, 17
sraw x19, x19, x14
slli x19, x15, 18
fence.i
li x9, 2415919071
amoxor.w.aqrl x16, x13, (x9)
li x9, 2415919055
amoand.w.rl x16, x19, (x9)
fnmadd.s f13, f14, f20, f18, rdn
csrrs x16, fflags, x0
fleq.d x18, f17, f17
csrrs x18, fflags, x0
fli.s f18, 0x1.0p-16
csrrs x19, fflags, x0
fcvt.s.d f16, f16, dyn
csrrs x18, fflags, x0
fsub.s f19, f20, f17, rup
csrrs x17, fflags, x0
slli x15, x19, 32
fmv.x.w x19, f15
csrrs x14, fflags, x0
c.ebreak
fence.i
slti x15, x18, -23
sub x15, x13, x16
addiw x13, x18, 686
fmv.w.x f16, x16
csrrs x18, fflags, x0
sh2add.uw x16, x16, x15
fcvt.s.lu f13, x14, rmm
csrrs x20, fflags, x0
li x9, 2415919055
amomaxu.w.rl x20, x14, (x9)
li x12, 2415919069
sh x17, 15(x12)
fadd.d f18, f16, f14, dyn
csrrs x13, fflags, x0
srai x15, x18, 12
li x9, 2415919061
flw f13, 6(x9)
csrrs x13, fflags, x0
li x10, 2415919037
ld x14, 16(x10)
divw x14, x16, x19
fnmadd.d f13, f14, f14, f14, dyn
csrrs x17, fflags, x0
lui x18, 327680
feq.s x18, f15, f13
csrrs x13, fflags, x0
fence.i
li x9, 2415919054
amoor.d.aqrl x19, x13, (x9)
sra x15, x13, x15
c.addi16sp sp, 16
fdiv.d f18, f13, f18, dyn
csrrs x19, fflags, x0
li x10, 2415919036
amoxor.d.rl x20, x19, (x10)
min x18, x19, x13
srliw x20, x14, 8
addw x13, x14, x16
li x9, 2415919059
amoxor.w x16, x19, (x9)
sraiw x20, x15, 25
slli.uw x20, x15, 10
addi x16, x20, -249
fmsub.s f20, f18, f14, f17, dyn
csrrs x14, fflags, x0
binvi x17, x15, 2
mulhu x15, x18, x13
c.srli x13, 27
c.mv x19, x20
srlw x14, x20, x17
fmaxm.d f14, f18, f18
csrrs x20, fflags, x0
fsgnjn.d f19, f16, f20
csrrs x19, fflags, x0
fcvt.d.lu f15, x14, rup
csrrs x19, fflags, x0
fmaxm.s f15, f20, f14
csrrs x14, fflags, x0
fltq.s x16, f18, f20
csrrs x14, fflags, x0
fence.i
minu x15, x16, x19
li x11, 2415919045
amominu.d.rl x20, x19, (x11)
li x10, 2415919058
lwu x17, 6(x10)
c.add x19, x13
remuw x16, x17, x19
c.addi x16, 8
ori x13, x14, 377
fmv.x.d x18, f20
csrrs x14, fflags, x0
ctzw x14, x17
li x11, 2415919036
amomaxu.w.aqrl x13, x15, (x11)
c.slli x13, 49
srli x19, x20, 60
c.mv x16, x20
bset x17, x13, x15
fcvt.d.wu f13, x20
csrrs x18, fflags, x0
li x12, 2415919040
sw x19, 16(x12)
fnmsub.d f13, f16, f16, f16, rne
csrrs x17, fflags, x0
li x9, 2415919049
c.ld x15, 16(x9)
fmv.w.x f19, x18
csrrs x19, fflags, x0
subw x20, x17, x20
and x20, x15, x17
minu x13, x14, x16
fcvt.lu.d x13, f16, rne
csrrs x14, fflags, x0
bclri x13, x19, 2
fcvt.w.d x13, f15, dyn
csrrs x20, fflags, x0
mulhu x18, x14, x15
c.and x15, x13
fmv.x.w x13, f13
csrrs x20, fflags, x0
fltq.s x20, f17, f14
csrrs x16, fflags, x0
ori x16, x15, -1154
sraw x16, x14, x17
fleq.s x14, f16, f14
csrrs x15, fflags, x0
li x8, 2415919062
lwu x14, 4(x8)
li x2, 2415919044
c.lwsp x17, 8(sp)
fmin.d f18, f18, f14
csrrs x13, fflags, x0
fdiv.d f14, f15, f13, rne
csrrs x14, fflags, x0
li x8, 2415919061
c.sw x15, 8(x8)
sext.b x13, x13
srl x20, x17, x13
sh1add x14, x15, x13
fmul.d f20, f16, f15, dyn
csrrs x13, fflags, x0
csrrci x13, dscratch1, 22
li x9, 2415919043
amomaxu.d x19, x20, (x9)
sh1add x20, x20, x14
sra x17, x18, x17
fltq.s x15, f14, f14
csrrs x14, fflags, x0
clz x14, x15
fcvt.lu.d x14, f18, rne
csrrs x16, fflags, x0
slt x19, x17, x17
fsub.d f20, f18, f13, dyn
csrrs x19, fflags, x0
max x16, x19, x20
fle.d x13, f19, f17
csrrs x14, fflags, x0
li x9, 2415919047
amomaxu.d.aqrl x20, x18, (x9)
c.sub x13, x14
sltu x20, x16, x18
slliw x17, x18, 21
li x12, 2415919072
lw x16, 1(x12)
li x8, 2415919049
sb x16, 0(x8)
c.nop
fleq.d x15, f20, f15
csrrs x13, fflags, x0
fsgnj.d f15, f17, f13
csrrs x18, fflags, x0
sltu x19, x15, x16
fcvt.s.wu f20, x14, rtz
csrrs x14, fflags, x0
mulh x20, x20, x18
sh2add x15, x19, x18
srai x19, x16, 6
sext.h x19, x15
divu x13, x13, x17
fsqrt.d f20, f20, dyn
csrrs x18, fflags, x0
sltiu x13, x20, -2016
fmadd.s f13, f20, f18, f14, rmm
csrrs x17, fflags, x0
li x8, 2415919035
amoand.w.rl x17, x16, (x8)
fence.i
zext.h x19, x20
fence.tso
fcvt.lu.s x14, f13, rne
csrrs x16, fflags, x0
fmv.x.w x14, f19
csrrs x17, fflags, x0
li x14, 138
csrrc x20, fcsr, x14
bset x20, x16, x20
fle.d x20, f14, f19
csrrs x18, fflags, x0
fcvt.w.s x15, f14, rne
csrrs x17, fflags, x0
c.ebreak
fle.d x17, f20, f16
csrrs x16, fflags, x0
fltq.d x17, f14, f20
csrrs x16, fflags, x0
li x10, 2415919068
amomaxu.w.aq x17, x17, (x10)
srliw x16, x20, 7
divuw x13, x16, x14
sub x19, x17, x19
c.srli x13, 49
srliw x15, x20, 1
mulh x19, x20, x19
fli.s f16, -1.0
csrrs x17, fflags, x0
c.addi16sp sp, 16
rem x20, x16, x19
fcvt.s.w f14, x15, rtz
csrrs x20, fflags, x0
fsgnjn.s f14, f13, f16
csrrs x13, fflags, x0
li x12, 2415919056
lw x19, 5(x12)
c.ebreak
orc.b x13, x19
fsqrt.s f14, f13, dyn
csrrs x19, fflags, x0
andi x13, x19, 1392
li x8, 2415919060
c.ld x15, 16(x8)
and x18, x13, x20
li x11, 2415919040
fsd f15, 2(x11)
csrrs x19, fflags, x0
sllw x19, x16, x20
li x9, 2415919042
amoadd.d x14, x15, (x9)
froundnx.d f13, f18, rup
csrrs x20, fflags, x0
sraiw x17, x13, 26
c.addi x19, 11
binv x15, x19, x15
c.mv x13, x15
clzw x15, x14
add.uw x14, x19, x13
slli.uw x17, x17, 59
li x10, 2415919052
c.lw x13, 16(x10)
fcvt.lu.s x13, f19, rmm
csrrs x14, fflags, x0
flt.d x19, f15, f19
csrrs x13, fflags, x0
c.subw x15, x14
add x20, x16, x13
addw x14, x14, x13
slti x13, x18, 1563
fsgnjx.s f13, f18, f15
csrrs x19, fflags, x0
clz x16, x13
fmul.d f16, f18, f14, rmm
csrrs x13, fflags, x0
li x10, 2415919049
flw f18, 14(x10)
csrrs x19, fflags, x0
fle.s x13, f13, f14
csrrs x18, fflags, x0
remu x16, x17, x15
srl x17, x18, x20
fmsub.d f18, f15, f17, f20, rtz
csrrs x16, fflags, x0
fsqrt.s f18, f19, dyn
csrrs x15, fflags, x0
li x9, 2415919045
fsd f18, 11(x9)
csrrs x15, fflags, x0
divw x16, x16, x19
c.slli x14, 3
c.addi x14, 22
c.sub x14, x15
sltiu x13, x20, 1337
fnmadd.d f16, f20, f20, f20, dyn
csrrs x13, fflags, x0
orc.b x17, x18
divuw x18, x16, x19
andi x15, x18, -1675
sub x19, x14, x18
bexti x19, x14, 43
fmsub.d f17, f17, f18, f14, rtz
csrrs x17, fflags, x0
zext.h x16, x18
mulw x14, x13, x14
remw x17, x14, x17
c.addi16sp sp, 16
c.addi16sp sp, 16
fnmsub.d f19, f16, f15, f18, dyn
csrrs x20, fflags, x0
fnmsub.s f20, f18, f20, f14, dyn
csrrs x14, fflags, x0
c.add x20, x18
fsub.s f18, f13, f13, rmm
csrrs x17, fflags, x0
fmin.d f20, f14, f20
csrrs x16, fflags, x0
li x12, 2415919050
c.ld x13, 0(x12)
li x11, 2415919065
amoxor.d.aqrl x17, x16, (x11)
fcvt.lu.s x14, f20, dyn
csrrs x15, fflags, x0
li x9, 2415919037
fsd f17, 6(x9)
csrrs x15, fflags, x0
fmv.d.x f20, x18
csrrs x19, fflags, x0
clzw x18, x14
fsgnj.s f14, f19, f18
csrrs x14, fflags, x0
c.add x20, x18
addiw x17, x19, 573
fsub.s f18, f18, f20, rtz
csrrs x16, fflags, x0
fsgnj.s f19, f20, f14
csrrs x18, fflags, x0
fdiv.d f16, f13, f13, rdn
csrrs x14, fflags, x0
flt.s x13, f19, f15
csrrs x20, fflags, x0
bset x13, x13, x19
c.andi x15, 28
li x12, 2415919070
amoor.w x13, x19, (x12)
sext.b x18, x17
slli x13, x17, 49
sh3add.uw x16, x16, x15
li x12, 2415919054
c.lw x15, 16(x12)
fdiv.s f13, f13, f14, dyn
csrrs x18, fflags, x0
fnmsub.s f13, f16, f13, f14, dyn
csrrs x13, fflags, x0
fence r, or
fadd.d f20, f20, f15, rdn
csrrs x14, fflags, x0
fcvt.s.l f15, x14, dyn
csrrs x18, fflags, x0
li x9, 2415919052
lb x17, 1(x9)
li x11, 2415919049
amomin.d.rl x19, x15, (x11)
lui x19, 167936
fnmsub.d f15, f18, f16, f16, rdn
csrrs x18, fflags, x0
subw x20, x20, x19
li x12, 2415919040
amomax.d x17, x15, (x12)
li x12, 2415919068
amoand.d.rl x17, x16, (x12)
binvi x20, x13, 29
li x9, 2415919067
amoadd.d.aqrl x15, x14, (x9)
minu x15, x19, x17
sh2add x19, x16, x18
clzw x18, x13
li x12, 2415919049
sh x15, 0(x12)
slt x13, x14, x19
li x19, 5
csrrw x19, fflags, x19
minu x15, x19, x15
fsub.d f20, f18, f20, rtz
csrrs x20, fflags, x0
fle.d x18, f19, f19
csrrs x16, fflags, x0
fminm.s f15, f18, f19
csrrs x15, fflags, x0
csrrwi x18, mtval2, 11
fli.d f15, 1.25
csrrs x15, fflags, x0
slli x14, x19, 42
fmadd.s f14, f14, f17, f20, dyn
csrrs x19, fflags, x0
fround.d f19, f18, rne
csrrs x17, fflags, x0
fcvt.s.wu f13, x17, rmm
csrrs x16, fflags, x0
fsub.s f15, f16, f15, dyn
csrrs x13, fflags, x0
csrrwi x13, instret, 12
sub x15, x18, x17
feq.d x20, f20, f16
csrrs x17, fflags, x0
fsqrt.s f16, f16, rtz
csrrs x13, fflags, x0
sext.h x14, x17
fclass.d x17, f20
csrrs x13, fflags, x0
c.slli x15, 35
fmv.x.d x13, f17
csrrs x14, fflags, x0
li x10, 2415919069
amoand.d.aqrl x14, x16, (x10)
fcvt.d.wu f20, x16
csrrs x14, fflags, x0
sh3add x18, x13, x16
andi x13, x15, 881
fle.s x17, f16, f20
csrrs x15, fflags, x0
fmin.s f19, f20, f14
csrrs x18, fflags, x0
li x11, 2415919042
lhu x15, 9(x11)
fence.i
li x10, 2415919034
amoor.d.rl x15, x18, (x10)
addi x13, x20, -320
mul x14, x18, x17
fmin.s f14, f18, f17
csrrs x15, fflags, x0
fmul.d f15, f20, f20, rne
csrrs x15, fflags, x0
c.ebreak
srlw x18, x16, x14
fmaxm.s f16, f15, f13
csrrs x13, fflags, x0
fnmadd.s f13, f17, f14, f17, rmm
csrrs x15, fflags, x0
fcvt.s.lu f15, x20, rtz
csrrs x19, fflags, x0
li x12, 2415919051
amomaxu.d.aq x15, x18, (x12)
fli.d f18, 2.0
csrrs x14, fflags, x0
fmsub.s f18, f14, f20, f17, dyn
csrrs x19, fflags, x0
fcvt.l.s x19, f18, dyn
csrrs x19, fflags, x0
c.slli x14, 2
sllw x19, x20, x16
fcvt.d.wu f15, x18
csrrs x18, fflags, x0
c.srli x15, 13
c.lui x18, 0xffff0
c.slli x18, 58
add x16, x13, x17
fcvt.d.lu f18, x13, rtz
csrrs x13, fflags, x0
fmul.d f18, f16, f13, dyn
csrrs x20, fflags, x0
fltq.s x15, f15, f16
csrrs x19, fflags, x0
fence.tso
li x11, 2415919054
c.sd x14, 0(x11)
li x8, 2415919050
lb x15, 8(x8)
sltu x19, x20, x16
maxu x16, x17, x19
li x11, 2415919043
lh x17, 0(x11)
fcvt.s.wu f17, x17, dyn
csrrs x14, fflags, x0
li x8, 2415919050
c.sw x15, 12(x8)
sub x17, x19, x19
froundnx.s f20, f16, dyn
csrrs x19, fflags, x0
cpopw x13, x16
fence.i
cpop x17, x15
fmax.d f16, f17, f14
csrrs x14, fflags, x0
li x11, 2415919064
amomax.d.rl x18, x20, (x11)
li x8, 2415919050
amomin.d.rl x13, x15, (x8)
li x15, -9223372036854775801
csrrs x17, mcause, x15
mul x15, x15, x16
fadd.s f14, f16, f17, rtz
csrrs x16, fflags, x0
fence.i
fcvt.s.d f20, f14, rmm
csrrs x13, fflags, x0
li x12, 2415919054
amoswap.w x14, x17, (x12)
bclri x17, x15, 13
c.add x16, x15
fcvt.s.wu f19, x18, rne
csrrs x20, fflags, x0
c.ebreak
froundnx.d f15, f13, rdn
csrrs x19, fflags, x0
fnmadd.d f16, f19, f14, f16, rmm
csrrs x18, fflags, x0
orc.b x16, x14
mulhsu x14, x16, x14
flt.s x16, f19, f15
csrrs x13, fflags, x0
li x14, -7285750476712165613
csrrs x16, dscratch0, x14
li x10, 2415919066
amoadd.w.aqrl x16, x16, (x10)
c.ebreak
li x11, 2415919047
amoor.d x17, x19, (x11)
mulhu x13, x16, x19
fcvt.s.l f15, x13, rmm
csrrs x20, fflags, x0
fmul.d f15, f17, f17, dyn
csrrs x18, fflags, x0
sllw x18, x14, x14
froundnx.d f15, f16, rne
csrrs x19, fflags, x0
mulhsu x20, x20, x13
sub x18, x19, x13
li x12, 2415919066
amoxor.d x15, x15, (x12)
fnmsub.s f15, f15, f14, f14, dyn
csrrs x14, fflags, x0
fcvt.lu.d x18, f13, dyn
csrrs x16, fflags, x0
csrrci x15, mscratch, 28
li x2, 2415919060
c.swsp x15, 0(sp)
fcvt.wu.s x20, f14, rtz
csrrs x17, fflags, x0
li x9, 2415919038
fsw f13, 12(x9)
csrrs x15, fflags, x0
div x17, x17, x19
li x8, 2415919069
amomax.d.rl x20, x19, (x8)
li x8, 2415919052
sb x13, 6(x8)
fsub.d f20, f18, f14, rtz
csrrs x16, fflags, x0
fli.s f15, 0.75
csrrs x16, fflags, x0
mulw x19, x17, x15
remuw x14, x14, x18
bseti x15, x13, 1
fmadd.d f16, f16, f19, f18, dyn
csrrs x17, fflags, x0
sltiu x19, x14, 329
fence.i
fmaxm.s f18, f18, f19
csrrs x13, fflags, x0
fsgnjn.s f13, f13, f13
csrrs x17, fflags, x0
div x17, x19, x19
clzw x13, x18
fsgnj.s f18, f19, f17
csrrs x18, fflags, x0
fcvt.d.l f13, x17, rmm
csrrs x14, fflags, x0
fence orw, iorw
addw x20, x18, x16
srlw x13, x15, x17
mulw x16, x20, x20
binv x13, x16, x16
li x8, 2415919041
amomax.d.aq x18, x15, (x8)
c.ebreak
ctzw x14, x13
xori x14, x17, -570
li x12, 2415919052
lb x19, 16(x12)
c.addw x14, x14
sra x17, x13, x17
mulh x14, x15, x14
c.and x15, x13
li x8, 2415919042
amoor.w x20, x16, (x8)
fcvtmod.w.d x20, f19, rtz
csrrs x19, fflags, x0
li x9, 2415919039
amominu.w.aqrl x20, x15, (x9)
fmax.s f16, f15, f19
csrrs x15, fflags, x0
fmsub.d f13, f15, f13, f15, rtz
csrrs x20, fflags, x0
cpop x13, x15
li x10, 2415919059
lb x14, 16(x10)
zext.h x20, x16
fsgnjn.s f14, f15, f20
csrrs x18, fflags, x0
fminm.d f18, f14, f19
csrrs x16, fflags, x0
c.addi16sp sp, 16
fmsub.d f16, f15, f19, f20, dyn
csrrs x13, fflags, x0
fmsub.s f13, f18, f14, f19, rmm
csrrs x14, fflags, x0
sext.b x19, x20
c.lui x17, 0x14
ctz x16, x20
fcvt.s.lu f14, x16, rtz
csrrs x18, fflags, x0
fsub.s f20, f18, f14, rup
csrrs x15, fflags, x0
sh2add.uw x20, x17, x19
fmax.d f15, f15, f19
csrrs x14, fflags, x0
li x12, 2415919069
amoand.d x18, x20, (x12)
fnmadd.d f14, f18, f14, f19, rdn
csrrs x19, fflags, x0
fsgnjx.s f20, f19, f20
csrrs x13, fflags, x0
c.and x14, x13
sext.b x18, x16
li x11, 2415919032
amoand.w x19, x18, (x11)
li x12, 2415919032
lbu x13, 1(x12)
sltu x17, x18, x16
csrrwi x14, dscratch1, 31
li x12, 2415919038
c.sd x13, 0(x12)
xor x15, x13, x14
li x11, 2415919041
lhu x13, 5(x11)
fmul.s f16, f18, f13, rtz
csrrs x20, fflags, x0
li x12, 2415919047
amomax.d.aqrl x15, x20, (x12)
fmv.x.w x14, f19
csrrs x17, fflags, x0
or x18, x13, x13
bexti x20, x19, 48
clzw x19, x13
li x11, 2415919048
c.lw x15, 4(x11)
add.uw x15, x13, x14
fcvt.wu.s x13, f17, rdn
csrrs x16, fflags, x0
li x8, 2415919055
amoor.d.aqrl x19, x16, (x8)
fminm.s f17, f14, f13
csrrs x17, fflags, x0
fli.s f18, min
csrrs x13, fflags, x0
fence.i
fnmsub.s f15, f18, f18, f18, rdn
csrrs x17, fflags, x0
add x19, x14, x14
fminm.d f18, f16, f17
csrrs x20, fflags, x0
sllw x19, x18, x15
li x10, 2415919062
amoand.w.aq x15, x18, (x10)
sh3add.uw x13, x15, x16
fround.d f13, f20, dyn
csrrs x15, fflags, x0
or x13, x18, x16
fcvt.lu.d x15, f14, dyn
csrrs x18, fflags, x0
li x12, 2415919068
c.ld x13, 8(x12)
mul x15, x14, x18
zext.h x17, x17
froundnx.d f15, f17, rtz
csrrs x16, fflags, x0
fence.tso
addw x17, x18, x16
sltu x20, x13, x20
sh2add x20, x19, x19
li x12, 2415919033
lwu x19, 2(x12)
li x11, 2415919040
c.sd x14, 16(x11)
fleq.s x16, f17, f13
csrrs x15, fflags, x0
sraiw x14, x14, 2
bclri x15, x16, 55
fence.i
sh3add x18, x13, x14
fence.tso
remuw x16, x19, x18
fmv.d.x f13, x16
csrrs x20, fflags, x0
maxu x14, x16, x17
sraw x17, x16, x19
c.or x14, x15
sltiu x20, x15, -349
li x2, 2415919070
c.lwsp x14, 16(sp)
li x11, 2415919043
lw x19, 13(x11)
fence.i
fsgnj.d f15, f14, f18
csrrs x17, fflags, x0
c.sub x14, x15
slli x19, x20, 50
slli x20, x20, 42
feq.s x16, f19, f20
csrrs x17, fflags, x0
bexti x19, x20, 22
andi x17, x19, 1911
srlw x18, x13, x18
binv x14, x17, x15
fmax.d f15, f19, f19
csrrs x13, fflags, x0
fleq.d x20, f16, f16
csrrs x19, fflags, x0
li x12, 2415919069
fld f16, 10(x12)
csrrs x13, fflags, x0
fsgnjx.s f14, f14, f14
csrrs x19, fflags, x0
li x8, 2415919066
lbu x17, 7(x8)
fclass.d x13, f19
csrrs x20, fflags, x0
li x11, 2415919044
amomax.w.aqrl x17, x18, (x11)
fsub.s f13, f20, f14, dyn
csrrs x17, fflags, x0
srli x17, x16, 0
cpop x14, x19
fmax.d f17, f19, f14
csrrs x13, fflags, x0
fmadd.s f19, f18, f19, f13, dyn
csrrs x20, fflags, x0
fsub.s f13, f19, f15, dyn
csrrs x20, fflags, x0
divw x15, x20, x14
bext x13, x16, x16
c.ebreak
fsgnjx.d f14, f20, f16
csrrs x17, fflags, x0
c.subw x15, x14
divuw x19, x20, x20
sub x19, x13, x19
add x17, x16, x14
li x12, 2415919053
amoxor.d.aq x13, x17, (x12)
remw x13, x16, x15
fmv.w.x f19, x17
csrrs x19, fflags, x0
bset x19, x19, x18
fnmadd.s f20, f20, f16, f17, dyn
csrrs x13, fflags, x0
sltiu x14, x18, 674
li x11, 2415919034
amoand.w x16, x14, (x11)
ctzw x14, x17
fmsub.s f20, f20, f19, f14, rne
csrrs x18, fflags, x0
fsgnjx.d f19, f17, f17
csrrs x16, fflags, x0
binvi x17, x14, 28
fsgnjx.s f17, f17, f18
csrrs x16, fflags, x0
fmin.d f15, f19, f16
csrrs x18, fflags, x0
fdiv.d f14, f20, f18, dyn
csrrs x19, fflags, x0
div x16, x19, x16
li x9, 2415919045
amomax.w.aqrl x20, x16, (x9)
mulhu x18, x13, x15
fmsub.d f19, f19, f18, f13, rmm
csrrs x20, fflags, x0
remu x20, x20, x13
sh3add x17, x19, x14
c.andi x15, -17
fcvt.s.lu f15, x18, rmm
csrrs x19, fflags, x0
li x10, 2415919058
amoand.w.aqrl x17, x20, (x10)
li x10, 2415919052
amoor.w.aq x14, x19, (x10)
fsgnjx.d f16, f14, f13
csrrs x15, fflags, x0
li x12, 2415919059
amomax.d.aqrl x15, x18, (x12)
fdiv.s f14, f14, f13, rmm
csrrs x15, fflags, x0
slti x17, x14, -413
fsgnjx.s f14, f14, f14
csrrs x17, fflags, x0
fcvt.d.l f16, x19, dyn
csrrs x16, fflags, x0
li x12, 2415919064
c.sd x15, 0(x12)
and x13, x15, x14
fclass.d x14, f17
csrrs x18, fflags, x0
sltu x16, x20, x20
slliw x19, x16, 15
fence.i
fsgnj.s f19, f15, f19
csrrs x13, fflags, x0
c.mv x17, x18
fminm.d f13, f13, f13
csrrs x15, fflags, x0
addi x16, x13, -1670
binvi x15, x14, 32
srli x15, x19, 6
fminm.s f18, f13, f15
csrrs x16, fflags, x0
fcvtmod.w.d x19, f14, rtz
csrrs x15, fflags, x0
zext.h x16, x20
fclass.d x16, f20
csrrs x17, fflags, x0
li x8, 2415919044
amoxor.d x18, x17, (x8)
remuw x16, x15, x16
c.add x13, x17
sh1add.uw x17, x13, x15
fence.i
fcvt.s.l f20, x18, dyn
csrrs x14, fflags, x0
c.subw x15, x14
fence.i
c.addi16sp sp, 16
li x11, 2415919051
fsd f16, 11(x11)
csrrs x14, fflags, x0
sh3add.uw x15, x15, x13
c.nop
fle.d x17, f13, f13
csrrs x17, fflags, x0
li x12, 2415919044
c.sd x14, 16(x12)
rem x14, x20, x20
fmaxm.d f15, f19, f19
csrrs x16, fflags, x0
bseti x16, x18, 35
fcvt.wu.d x20, f17, rdn
csrrs x16, fflags, x0
c.addi16sp sp, 16
divuw x14, x19, x13
fsgnjx.d f18, f13, f20
csrrs x18, fflags, x0
binv x18, x16, x15
fminm.d f16, f19, f20
csrrs x20, fflags, x0
li x9, 2415919065
amomin.d x20, x13, (x9)
binvi x14, x19, 47
fltq.s x16, f13, f16
csrrs x17, fflags, x0
li x12, 2415919033
c.ld x15, 0(x12)
andi x19, x18, -278
fence.i
orc.b x17, x20
fence.i
fli.s f13, 1.0
csrrs x14, fflags, x0
li x8, 2415919063
lb x15, 10(x8)
li x12, 2415919065
lb x14, 0(x12)
li x12, 2415919065
fsw f17, 3(x12)
csrrs x20, fflags, x0
fadd.d f16, f14, f20, dyn
csrrs x18, fflags, x0
fmul.s f13, f15, f17, dyn
csrrs x16, fflags, x0
c.and x15, x13
divuw x15, x15, x16
feq.d x17, f17, f16
csrrs x19, fflags, x0
fcvt.s.l f17, x16, dyn
csrrs x14, fflags, x0
c.add x17, x16
li x10, 2415919039
amominu.d x18, x19, (x10)
fence.i
li x10, 2415919042
amoxor.d.rl x13, x18, (x10)
sh2add x20, x14, x20
andi x17, x16, 1838
fltq.s x20, f20, f19
csrrs x19, fflags, x0
zext.h x13, x15
c.addiw x19, -1
binv x17, x17, x17
sh3add x13, x20, x16
c.srai x15, 30
fsqrt.d f14, f18, rtz
csrrs x20, fflags, x0
sh2add.uw x17, x15, x20
c.nop
fcvt.w.s x14, f13, rup
csrrs x20, fflags, x0
fcvt.d.lu f20, x15, rup
csrrs x16, fflags, x0
sraw x20, x15, x16
fnmsub.d f19, f18, f17, f20, rup
csrrs x16, fflags, x0
fcvt.lu.d x19, f15, rup
csrrs x13, fflags, x0
fnmadd.d f19, f16, f20, f18, dyn
csrrs x18, fflags, x0
fclass.s x14, f13
csrrs x19, fflags, x0
sll x13, x17, x13
srli x15, x19, 31
fnmadd.d f19, f16, f13, f17, rmm
csrrs x15, fflags, x0
fcvt.l.s x14, f17, rne
csrrs x20, fflags, x0
fdiv.d f17, f14, f17, dyn
csrrs x18, fflags, x0
bset x14, x13, x17
sh1add.uw x17, x17, x20
fli.d f19, 256.0
csrrs x17, fflags, x0
sh2add.uw x17, x17, x15
li x12, 2415919035
fld f20, 6(x12)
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