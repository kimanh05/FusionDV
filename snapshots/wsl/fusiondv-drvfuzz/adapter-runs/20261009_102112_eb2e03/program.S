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
li x13, 0x54415e8a78b5856
li x14, 0xc092cfeba0302ab1
li x15, 0x2b5f80158890b396
li x16, 0xe28a799b550ad19a
li x17, 0xe28220310685868
li x18, 0xf4886d40eaf5a21
li x19, 0xb514e8a6682d8927
li x20, 0x82f02196642d6992
li x8, 0x4aea2625558064da
fmv.d.x f13, x8
li x8, 0x3a4fb941b973b1f7
fmv.d.x f14, x8
li x8, 0x24f4a2abd0068aba
fmv.d.x f15, x8
li x8, 0xc3870fe9fd05fce6
fmv.d.x f16, x8
li x8, 0xf545f668499093df
fmv.d.x f17, x8
li x8, 0x960dd02fe0a823b0
fmv.d.x f18, x8
li x8, 0xab787215f1a0220d
fmv.d.x f19, x8
li x8, 0xa96d7a81d077d52b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc6ad3a84b4ae20f0
sd x10, 0(x9)
li x10, 0xf05c7147ecf998fb
sd x10, 8(x9)
li x10, 0x7acb14aef6c573fb
sd x10, 16(x9)
li x10, 0xba0188df1e8438f3
sd x10, 24(x9)
li x10, 0x95b080ba88b4454
sd x10, 32(x9)
li x10, 0xa8b09b83da8876a9
sd x10, 40(x9)
li x10, 0x2333d1193ea5da9a
sd x10, 48(x9)
li x10, 0xc87b242f48ea0ab2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919065
fld f13, 12(x9)
csrrs x19, fflags, x0
fmul.d f19, f18, f17, rne
csrrs x14, fflags, x0
fnmadd.s f14, f18, f16, f14, dyn
csrrs x14, fflags, x0
sh3add x13, x16, x16
bclri x20, x14, 26
add x17, x13, x17
fcvt.w.s x18, f14, rmm
csrrs x18, fflags, x0
c.addw x13, x15
min x16, x16, x16
bclri x20, x17, 51
li x11, 2415919071
amomaxu.d x16, x19, (x11)
c.lui x20, 0xffff4
sraw x17, x18, x18
c.add x17, x14
binvi x15, x18, 29
fmul.d f14, f17, f16, rmm
csrrs x17, fflags, x0
mulh x15, x20, x15
li x9, 2415919047
lw x19, 13(x9)
sllw x13, x20, x15
c.xor x15, x14
c.addiw x19, 26
div x18, x13, x19
fence.tso
lui x17, 987136
fadd.d f16, f13, f17, dyn
csrrs x13, fflags, x0
fltq.s x20, f18, f17
csrrs x16, fflags, x0
fmaxm.s f18, f14, f18
csrrs x17, fflags, x0
li x9, 2415919040
amoand.w.aqrl x17, x20, (x9)
sext.b x14, x16
ctz x15, x13
fcvt.lu.d x17, f15, rup
csrrs x18, fflags, x0
fmaxm.d f14, f17, f14
csrrs x13, fflags, x0
fnmadd.s f13, f13, f16, f16, rdn
csrrs x19, fflags, x0
mul x17, x20, x16
li x9, 2415919068
ld x18, 5(x9)
sext.h x18, x18
fround.s f13, f16, dyn
csrrs x15, fflags, x0
sext.b x20, x13
fcvt.s.lu f14, x17, rtz
csrrs x13, fflags, x0
fround.d f19, f20, rne
csrrs x13, fflags, x0
mulw x17, x14, x17
fcvt.d.l f15, x17, dyn
csrrs x17, fflags, x0
li x12, 2415919067
c.sd x13, 0(x12)
c.add x17, x14
c.srai x15, 17
fmin.d f17, f14, f14
csrrs x17, fflags, x0
add.uw x19, x14, x13
fmul.d f20, f16, f13, rne
csrrs x18, fflags, x0
sext.h x14, x13
flt.s x15, f13, f13
csrrs x14, fflags, x0
fnmadd.s f18, f14, f19, f13, rmm
csrrs x13, fflags, x0
fadd.d f14, f13, f16, dyn
csrrs x17, fflags, x0
ctzw x17, x13
rem x19, x18, x16
fmax.s f13, f13, f13
csrrs x15, fflags, x0
li x9, 2415919041
c.ld x15, 8(x9)
slt x19, x16, x18
li x10, 2415919063
amomaxu.w x18, x13, (x10)
fsgnj.d f13, f16, f19
csrrs x19, fflags, x0
fmul.d f19, f17, f17, dyn
csrrs x17, fflags, x0
slli.uw x15, x19, 60
li x12, 2415919047
amoswap.w.aq x14, x16, (x12)
and x17, x20, x18
fsgnj.d f20, f19, f19
csrrs x14, fflags, x0
fsgnj.d f19, f15, f19
csrrs x13, fflags, x0
add.uw x19, x18, x16
fadd.s f15, f18, f17, dyn
csrrs x14, fflags, x0
froundnx.s f19, f13, rne
csrrs x13, fflags, x0
fli.d f14, 1.75
csrrs x13, fflags, x0
li x8, 2415919036
fsd f14, 15(x8)
csrrs x14, fflags, x0
fcvt.l.s x13, f14, dyn
csrrs x15, fflags, x0
ori x19, x17, 736
mulh x15, x16, x17
srliw x14, x16, 4
addiw x16, x17, 526
sh3add.uw x18, x17, x13
fsub.d f15, f14, f16, rne
csrrs x15, fflags, x0
fcvt.s.lu f14, x15, rup
csrrs x20, fflags, x0
fence.i
c.srai x13, 39
li x9, 2415919058
amomax.d.aqrl x15, x13, (x9)
add x15, x18, x16
fleq.s x16, f13, f13
csrrs x18, fflags, x0
slli.uw x14, x13, 27
fence.i
fmin.s f14, f20, f16
csrrs x18, fflags, x0
fcvt.d.l f17, x13, dyn
csrrs x15, fflags, x0
fsqrt.d f15, f17, dyn
csrrs x18, fflags, x0
sllw x20, x15, x15
sh3add x17, x16, x20
fclass.s x13, f17
csrrs x15, fflags, x0
fadd.d f14, f16, f18, rne
csrrs x15, fflags, x0
li x9, 2415919045
fld f13, 2(x9)
csrrs x16, fflags, x0
c.or x13, x15
fcvt.d.lu f17, x17, rdn
csrrs x16, fflags, x0
ori x13, x19, -323
sraiw x13, x13, 23
slt x16, x15, x18
sltu x14, x17, x16
li x12, 2415919071
amominu.w.aqrl x18, x19, (x12)
li x10, 2415919062
lb x14, 2(x10)
li x2, 2415919063
c.sdsp x19, 0(sp)
clz x17, x17
fminm.s f19, f19, f19
csrrs x17, fflags, x0
min x14, x19, x19
fmsub.s f16, f14, f14, f19, rup
csrrs x13, fflags, x0
li x8, 2415919048
amominu.d.aqrl x18, x18, (x8)
fnmsub.s f17, f19, f15, f18, rtz
csrrs x16, fflags, x0
srlw x13, x17, x20
fnmadd.s f20, f14, f15, f15, dyn
csrrs x13, fflags, x0
flt.d x17, f18, f17
csrrs x13, fflags, x0
fmadd.d f13, f20, f15, f18, rmm
csrrs x19, fflags, x0
fmul.d f13, f20, f19, dyn
csrrs x17, fflags, x0
fleq.s x14, f19, f14
csrrs x16, fflags, x0
sra x14, x20, x15
xor x16, x19, x15
li x11, 2415919049
amomin.w.rl x18, x16, (x11)
li x11, 2415919032
amoswap.d.aq x16, x18, (x11)
fdiv.s f20, f13, f17, rup
csrrs x20, fflags, x0
fround.d f18, f19, rne
csrrs x15, fflags, x0
fclass.d x14, f19
csrrs x17, fflags, x0
fsub.d f14, f16, f15, rup
csrrs x17, fflags, x0
li x11, 2415919065
ld x13, 3(x11)
c.add x14, x17
fmaxm.d f17, f18, f20
csrrs x15, fflags, x0
froundnx.d f17, f20, rdn
csrrs x14, fflags, x0
li x10, 2415919046
amoor.d.aqrl x19, x14, (x10)
feq.d x18, f13, f19
csrrs x17, fflags, x0
sllw x20, x20, x18
li x11, 2415919070
fsw f17, 9(x11)
csrrs x18, fflags, x0
ctzw x18, x15
fsgnj.s f17, f16, f17
csrrs x17, fflags, x0
li x10, 2415919038
c.sw x13, 0(x10)
xori x15, x13, 351
c.addi x15, 1
li x8, 2415919059
c.sd x14, 8(x8)
srlw x18, x18, x18
ori x16, x16, 1261
fli.d f15, 8.0
csrrs x15, fflags, x0
li x10, 2415919050
amoxor.d.rl x15, x13, (x10)
li x12, 2415919038
c.ld x15, 0(x12)
fcvt.s.l f14, x17, rdn
csrrs x16, fflags, x0
fcvt.s.d f16, f15, rmm
csrrs x18, fflags, x0
fcvtmod.w.d x17, f13, rtz
csrrs x14, fflags, x0
li x8, 2415919046
amoor.d x19, x16, (x8)
c.addiw x18, 10
sltu x16, x19, x17
fround.d f18, f19, dyn
csrrs x16, fflags, x0
fence.i
li x10, 2415919058
ld x15, 2(x10)
fmadd.d f15, f16, f20, f19, rmm
csrrs x18, fflags, x0
li x9, 2415919042
sh x14, 2(x9)
and x19, x17, x16
fcvt.d.s f17, f19
csrrs x20, fflags, x0
fadd.d f15, f19, f15, rmm
csrrs x15, fflags, x0
c.andi x15, -15
lui x15, 643072
fle.s x13, f19, f19
csrrs x18, fflags, x0
c.slli x18, 34
fmadd.d f15, f17, f20, f14, rne
csrrs x20, fflags, x0
froundnx.s f19, f13, rmm
csrrs x15, fflags, x0
slli x14, x19, 63
divuw x19, x14, x15
max x15, x18, x16
fcvt.s.l f20, x19, rup
csrrs x13, fflags, x0
li x10, 2415919035
sd x19, 6(x10)
li x8, 2415919056
lb x17, 0(x8)
li x12, 2415919051
lw x13, 10(x12)
fence.i
add.uw x20, x20, x13
c.xor x13, x14
fcvt.s.wu f14, x15, rup
csrrs x15, fflags, x0
c.addi16sp sp, 16
fmin.d f18, f19, f15
csrrs x19, fflags, x0
fence.i
andi x15, x17, 1686
li x11, 2415919054
lw x20, 9(x11)
sh2add.uw x15, x13, x14
li x8, 2415919040
amominu.d.aq x20, x17, (x8)
li x2, 2415919068
c.lwsp x17, 12(sp)
sh2add x18, x17, x15
li x11, 2415919044
sw x13, 6(x11)
cpopw x17, x18
mul x19, x17, x13
max x15, x18, x14
fdiv.d f14, f14, f16, dyn
csrrs x20, fflags, x0
fnmadd.d f16, f14, f17, f13, rne
csrrs x16, fflags, x0
fround.s f15, f17, rtz
csrrs x17, fflags, x0
froundnx.s f20, f20, rdn
csrrs x16, fflags, x0
c.xor x14, x13
li x12, 2415919036
amomaxu.d.aqrl x17, x13, (x12)
slli x17, x17, 23
mulh x17, x16, x18
li x2, 2415919072
c.ldsp x14, 0(sp)
li x14, 2
csrrc x13, frm, x14
feq.s x17, f16, f18
csrrs x14, fflags, x0
froundnx.s f16, f20, dyn
csrrs x18, fflags, x0
fsgnj.d f17, f14, f13
csrrs x18, fflags, x0
froundnx.s f13, f19, rne
csrrs x20, fflags, x0
fcvt.s.d f16, f17, dyn
csrrs x16, fflags, x0
li x12, 2415919058
amoswap.w.rl x16, x16, (x12)
sh1add x20, x17, x14
fclass.d x17, f13
csrrs x18, fflags, x0
fsgnjn.s f16, f13, f15
csrrs x13, fflags, x0
sltu x14, x20, x17
li x12, 2415919032
amoor.d.aq x15, x15, (x12)
sraw x17, x19, x19
li x11, 2415919036
amomaxu.d x18, x19, (x11)
bexti x20, x20, 42
srli x14, x13, 33
bset x18, x13, x20
ctzw x20, x15
fmv.x.d x20, f16
csrrs x19, fflags, x0
li x2, 2415919032
c.swsp x15, 4(sp)
c.subw x14, x15
cpopw x14, x13
fcvt.s.l f15, x13, dyn
csrrs x13, fflags, x0
srli x14, x15, 49
sext.h x17, x14
mulh x17, x19, x16
cpop x20, x20
fli.s f19, nan
csrrs x13, fflags, x0
bseti x20, x20, 42
fleq.s x18, f16, f15
csrrs x20, fflags, x0
fmv.x.w x17, f15
csrrs x13, fflags, x0
bclri x15, x17, 43
li x8, 2415919053
amoadd.d x17, x13, (x8)
mulw x19, x17, x19
bclr x19, x18, x17
sraiw x16, x18, 17
li x8, 2415919064
amomax.w x16, x18, (x8)
binvi x14, x17, 17
bext x18, x16, x15
sltu x14, x19, x13
fence.i
li x8, 2415919072
c.lw x15, 16(x8)
li x11, 2415919067
c.ld x15, 16(x11)
li x9, 2415919053
amoxor.w.aqrl x16, x19, (x9)
li x9, 2415919039
ld x14, 10(x9)
c.addiw x19, 25
fsqrt.d f17, f16, rdn
csrrs x17, fflags, x0
li x12, 2415919034
amoor.d x16, x20, (x12)
li x11, 2415919069
amoadd.d x20, x14, (x11)
mulw x19, x15, x15
srlw x20, x20, x13
li x12, 2415919071
sh x15, 1(x12)
fmaxm.d f17, f15, f15
csrrs x17, fflags, x0
slli.uw x18, x17, 6
fle.d x14, f20, f17
csrrs x19, fflags, x0
max x20, x17, x13
c.lui x14, 0xffffc
c.addi x16, -11
fcvt.s.lu f20, x13, rne
csrrs x14, fflags, x0
c.xor x14, x14
sltiu x13, x17, 940
fsgnjn.d f18, f19, f14
csrrs x19, fflags, x0
fcvt.d.s f20, f17
csrrs x14, fflags, x0
li x11, 2415919071
amoadd.d.aqrl x19, x13, (x11)
fli.s f20, inf
csrrs x20, fflags, x0
binv x15, x18, x20
lui x15, 888832
flt.s x13, f13, f14
csrrs x13, fflags, x0
fmaxm.s f14, f16, f20
csrrs x14, fflags, x0
li x11, 2415919068
amoadd.w x15, x18, (x11)
c.slli x19, 27
li x9, 2415919033
lh x16, 12(x9)
c.nop
subw x16, x19, x19
feq.s x14, f16, f20
csrrs x13, fflags, x0
fmv.w.x f13, x13
csrrs x14, fflags, x0
sh1add.uw x16, x16, x19
slli.uw x13, x13, 59
min x18, x16, x19
fcvt.d.lu f19, x15, rup
csrrs x15, fflags, x0
bseti x18, x13, 57
ori x20, x17, 827
sext.b x16, x14
li x11, 2415919067
amoswap.d x13, x15, (x11)
srliw x14, x15, 2
fcvt.s.l f13, x15, dyn
csrrs x17, fflags, x0
fcvt.lu.d x18, f18, rdn
csrrs x16, fflags, x0
li x11, 2415919068
amoadd.w x13, x16, (x11)
fsgnjx.s f18, f18, f13
csrrs x15, fflags, x0
bseti x14, x20, 16
and x16, x19, x20
fli.s f15, 1.0
csrrs x16, fflags, x0
fmul.s f14, f16, f20, rtz
csrrs x17, fflags, x0
sltu x18, x15, x19
fsub.d f14, f13, f15, dyn
csrrs x19, fflags, x0
slli x16, x14, 31
orc.b x16, x17
fdiv.s f17, f14, f17, rdn
csrrs x14, fflags, x0
sext.b x17, x20
mulh x19, x14, x20
ctz x18, x13
fleq.d x16, f14, f14
csrrs x14, fflags, x0
li x9, 2415919033
c.sd x13, 8(x9)
fli.s f19, 0x1.0p-8
csrrs x20, fflags, x0
fence.i
li x9, 2415919065
amominu.w.rl x19, x13, (x9)
fcvt.wu.s x13, f18, dyn
csrrs x17, fflags, x0
fence.i
fsqrt.s f16, f16, dyn
csrrs x17, fflags, x0
fsub.s f15, f18, f15, dyn
csrrs x19, fflags, x0
fence.i
fcvt.l.d x16, f14, dyn
csrrs x20, fflags, x0
fclass.s x14, f17
csrrs x13, fflags, x0
slliw x18, x18, 23
mulhu x16, x13, x14
srli x16, x17, 26
fcvt.s.wu f19, x18, rtz
csrrs x15, fflags, x0
fcvt.d.l f16, x17, dyn
csrrs x17, fflags, x0
fsub.s f15, f19, f15, dyn
csrrs x14, fflags, x0
c.addw x13, x13
srl x15, x17, x15
srli x16, x17, 24
fsgnj.s f20, f13, f20
csrrs x16, fflags, x0
li x2, 2415919054
c.swsp x13, 16(sp)
froundnx.d f13, f14, dyn
csrrs x13, fflags, x0
feq.d x20, f14, f18
csrrs x18, fflags, x0
mulh x15, x18, x15
srl x13, x14, x17
fle.d x18, f20, f16
csrrs x13, fflags, x0
fnmadd.d f18, f14, f15, f16, rdn
csrrs x13, fflags, x0
fmsub.s f17, f14, f14, f17, rtz
csrrs x13, fflags, x0
slliw x17, x15, 29
li x10, 2415919067
sh x20, 12(x10)
fcvt.d.w f15, x16
csrrs x13, fflags, x0
li x2, 2415919059
c.ldsp x18, 0(sp)
srai x15, x20, 42
li x9, 2415919050
c.sw x15, 8(x9)
fcvt.l.s x14, f16, rmm
csrrs x14, fflags, x0
sext.h x16, x16
sllw x14, x13, x17
fminm.d f20, f16, f17
csrrs x16, fflags, x0
fmax.s f14, f20, f15
csrrs x17, fflags, x0
fsqrt.d f17, f20, dyn
csrrs x15, fflags, x0
srliw x17, x20, 8
li x8, 2415919036
amoand.w.rl x16, x17, (x8)
c.or x14, x15
li x12, 2415919055
amoand.d.rl x16, x19, (x12)
divw x16, x17, x18
li x8, 2415919053
sw x13, 11(x8)
srli x16, x15, 30
sh3add x17, x15, x19
li x2, 2415919043
c.sdsp x18, 0(sp)
fmin.s f19, f15, f19
csrrs x18, fflags, x0
fmaxm.s f17, f13, f20
csrrs x17, fflags, x0
orc.b x15, x17
csrrci x14, mtval2, 14
srl x13, x18, x16
li x10, 2415919049
amominu.d x17, x17, (x10)
c.addi16sp sp, 16
sh3add.uw x19, x13, x17
fmadd.s f15, f15, f19, f16, dyn
csrrs x18, fflags, x0
li x12, 2415919050
lhu x17, 11(x12)
fsgnjx.s f17, f18, f14
csrrs x18, fflags, x0
fsqrt.d f15, f15, rtz
csrrs x20, fflags, x0
fcvt.wu.d x20, f18, dyn
csrrs x19, fflags, x0
fence.i
bset x14, x20, x20
div x13, x15, x18
c.srai x13, 32
fmsub.d f20, f17, f16, f14, dyn
csrrs x16, fflags, x0
fmadd.s f18, f16, f14, f19, rne
csrrs x18, fflags, x0
divuw x20, x17, x18
mulhsu x16, x16, x19
fence.i
li x11, 2415919067
sb x17, 2(x11)
c.sub x14, x13
li x9, 2415919048
amoxor.w.rl x14, x15, (x9)
sltu x15, x15, x20
fmsub.d f20, f14, f13, f16, rup
csrrs x18, fflags, x0
xor x20, x13, x17
fcvt.d.wu f20, x15
csrrs x15, fflags, x0
c.andi x13, -14
remuw x20, x15, x16
c.li x14, -21
fcvt.w.d x20, f20, dyn
csrrs x17, fflags, x0
fnmadd.d f15, f15, f15, f14, dyn
csrrs x20, fflags, x0
bexti x15, x19, 27
sraw x18, x14, x19
feq.d x19, f20, f18
csrrs x13, fflags, x0
srlw x14, x15, x19
fleq.s x18, f13, f19
csrrs x16, fflags, x0
mulh x19, x13, x14
fsqrt.d f15, f20, dyn
csrrs x17, fflags, x0
li x8, 2415919056
amomax.d.aq x20, x17, (x8)
fmsub.d f15, f14, f20, f20, dyn
csrrs x17, fflags, x0
fcvt.d.wu f19, x20
csrrs x20, fflags, x0
li x8, 2415919071
amoor.d.aqrl x15, x16, (x8)
bseti x13, x13, 28
sraiw x15, x18, 25
remu x17, x18, x15
fsqrt.d f15, f18, rne
csrrs x19, fflags, x0
c.subw x13, x14
bclr x20, x18, x20
c.addi x15, 21
fcvt.lu.s x18, f15, rdn
csrrs x17, fflags, x0
fmaxm.s f13, f14, f19
csrrs x17, fflags, x0
fence.tso
div x17, x16, x17
c.addiw x18, 12
sh2add.uw x16, x16, x18
sllw x13, x16, x17
fnmsub.d f16, f13, f18, f14, rup
csrrs x17, fflags, x0
fmv.d.x f19, x20
csrrs x13, fflags, x0
fmv.w.x f19, x19
csrrs x18, fflags, x0
sltu x20, x19, x17
fdiv.d f20, f20, f17, dyn
csrrs x13, fflags, x0
fcvt.d.l f13, x14, dyn
csrrs x17, fflags, x0
fcvtmod.w.d x15, f18, rtz
csrrs x13, fflags, x0
li x12, 2415919046
amoxor.d x17, x20, (x12)
fcvt.w.s x18, f14, rtz
csrrs x16, fflags, x0
fcvt.l.s x18, f14, dyn
csrrs x16, fflags, x0
sltiu x14, x15, -150
slt x19, x13, x13
fdiv.d f17, f13, f14, rtz
csrrs x16, fflags, x0
li x8, 2415919033
amoand.d.aqrl x19, x18, (x8)
addiw x15, x16, 1036
fcvt.d.lu f13, x17, rtz
csrrs x17, fflags, x0
zext.h x16, x16
sh2add x18, x17, x18
srl x15, x20, x19
li x10, 2415919050
amoadd.d x19, x18, (x10)
sraiw x17, x15, 9
li x11, 2415919042
c.sd x14, 16(x11)
fence.i
c.xor x13, x13
feq.d x15, f13, f15
csrrs x19, fflags, x0
c.addiw x14, 3
fence.i
fdiv.s f17, f15, f18, dyn
csrrs x16, fflags, x0
fence ir, iw
li x12, 2415919064
amomaxu.d.aq x17, x17, (x12)
fcvt.lu.d x19, f14, rmm
csrrs x17, fflags, x0
fcvt.wu.s x17, f19, dyn
csrrs x18, fflags, x0
sext.b x18, x18
fcvtmod.w.d x17, f15, rtz
csrrs x18, fflags, x0
c.subw x14, x15
li x11, 2415919054
amomin.d x17, x14, (x11)
c.and x14, x15
fli.d f18, 65536.0
csrrs x16, fflags, x0
fmv.d.x f17, x18
csrrs x14, fflags, x0
slliw x15, x15, 0
fltq.s x13, f17, f17
csrrs x18, fflags, x0
minu x19, x15, x16
divw x13, x14, x15
fnmadd.d f20, f16, f19, f16, rne
csrrs x16, fflags, x0
sub x13, x16, x16
divw x14, x18, x20
fle.s x16, f14, f19
csrrs x20, fflags, x0
binvi x19, x14, 5
fmax.s f19, f18, f15
csrrs x16, fflags, x0
li x10, 2415919071
ld x13, 9(x10)
fcvtmod.w.d x17, f14, rtz
csrrs x15, fflags, x0
c.lui x20, 0x9
froundnx.s f18, f20, rtz
csrrs x20, fflags, x0
fmul.s f15, f19, f17, dyn
csrrs x13, fflags, x0
li x12, 2415919063
c.sd x14, 0(x12)
bexti x14, x13, 15
fle.d x14, f20, f19
csrrs x14, fflags, x0
li x9, 2415919042
fsw f17, 5(x9)
csrrs x20, fflags, x0
fmsub.s f13, f16, f18, f15, rup
csrrs x13, fflags, x0
sh2add.uw x13, x20, x19
sltu x16, x14, x15
c.srai x14, 41
fround.d f14, f19, rne
csrrs x19, fflags, x0
fcvt.d.wu f14, x13
csrrs x15, fflags, x0
remw x13, x15, x15
fmax.d f16, f16, f17
csrrs x19, fflags, x0
fnmsub.s f14, f13, f17, f14, rne
csrrs x15, fflags, x0
li x11, 2415919056
amomax.w.aq x13, x13, (x11)
fleq.d x13, f16, f18
csrrs x20, fflags, x0
froundnx.s f13, f14, dyn
csrrs x19, fflags, x0
froundnx.s f17, f15, rmm
csrrs x15, fflags, x0
c.subw x14, x13
slli x19, x17, 26
li x11, 2415919057
c.sw x15, 8(x11)
li x12, 2415919042
amoadd.d.aq x20, x15, (x12)
addw x18, x18, x20
fleq.s x20, f16, f18
csrrs x14, fflags, x0
sub x17, x20, x15
fence.i
xori x18, x13, -1133
clz x18, x20
c.addi16sp sp, 16
li x9, 2415919065
sh x15, 14(x9)
binv x17, x16, x18
li x8, 2415919052
amoor.w.aqrl x20, x19, (x8)
fence.i
sh3add x15, x15, x16
bexti x19, x18, 43
ctzw x16, x20
fdiv.s f20, f19, f16, rup
csrrs x19, fflags, x0
froundnx.s f14, f14, rup
csrrs x16, fflags, x0
divu x18, x20, x20
cpopw x14, x16
remuw x19, x20, x15
srai x19, x13, 22
li x10, 2415919069
amomax.w x13, x20, (x10)
orc.b x18, x20
fence.i
fence ir, ow
li x10, 2415919036
amoswap.d x15, x14, (x10)
c.addw x14, x14
fcvt.wu.s x20, f18, dyn
csrrs x19, fflags, x0
cpopw x15, x14
fcvt.s.l f20, x16, dyn
csrrs x20, fflags, x0
fence.tso
li x12, 2415919034
c.sw x14, 12(x12)
fltq.s x18, f14, f17
csrrs x19, fflags, x0
fcvt.lu.d x17, f15, rne
csrrs x20, fflags, x0
bexti x20, x18, 49
srl x20, x19, x20
li x9, 2415919062
lh x13, 8(x9)
mul x18, x13, x13
fnmadd.s f15, f18, f18, f15, rup
csrrs x17, fflags, x0
li x8, 2415919043
amominu.d.aq x16, x16, (x8)
li x12, 2415919036
amomin.d.aqrl x13, x16, (x12)
fsqrt.d f13, f13, rup
csrrs x18, fflags, x0
fence.tso
li x11, 2415919047
c.lw x14, 4(x11)
fcvt.lu.s x13, f13, rmm
csrrs x18, fflags, x0
c.sub x13, x15
remu x20, x17, x17
li x10, 2415919062
sh x14, 7(x10)
fence.i
sh2add x19, x18, x16
fcvt.s.l f19, x20, dyn
csrrs x17, fflags, x0
fsgnjx.s f18, f16, f16
csrrs x18, fflags, x0
remu x17, x14, x18
fsub.s f20, f15, f16, dyn
csrrs x16, fflags, x0
fsqrt.s f13, f17, rup
csrrs x19, fflags, x0
li x2, 2415919059
c.ldsp x16, 16(sp)
minu x17, x18, x19
divu x20, x15, x17
fsgnjx.d f14, f15, f20
csrrs x16, fflags, x0
fsgnjn.d f14, f18, f20
csrrs x13, fflags, x0
c.or x14, x14
sh3add.uw x14, x14, x13
mulhsu x20, x14, x17
c.slli x19, 18
fround.d f17, f19, dyn
csrrs x19, fflags, x0
c.addi x14, -8
min x15, x18, x20
fmul.s f19, f13, f17, dyn
csrrs x20, fflags, x0
fcvt.lu.s x13, f13, rup
csrrs x18, fflags, x0
remw x13, x17, x15
c.addiw x18, 26
fli.s f13, 4.0
csrrs x14, fflags, x0
li x12, 2415919039
amoswap.d.aq x20, x20, (x12)
ctz x13, x18
c.xor x14, x15
fnmadd.s f19, f17, f19, f20, rup
csrrs x18, fflags, x0
srl x18, x19, x18
ori x19, x19, -975
srli x18, x18, 6
c.srli x14, 40
zext.h x20, x15
fli.d f14, 0x1.0p-3
csrrs x13, fflags, x0
sext.b x19, x14
fcvt.s.lu f13, x16, rdn
csrrs x13, fflags, x0
fli.d f15, 65536.0
csrrs x19, fflags, x0
remw x14, x14, x15
li x11, 2415919051
amomaxu.w x13, x16, (x11)
feq.d x15, f13, f15
csrrs x15, fflags, x0
remw x16, x15, x17
div x19, x20, x20
fnmadd.s f16, f15, f14, f15, rup
csrrs x19, fflags, x0
and x17, x13, x19
slliw x16, x13, 11
add.uw x14, x13, x13
flt.d x17, f13, f13
csrrs x14, fflags, x0
clzw x15, x18
c.lui x14, 0xfffe2
li x9, 2415919053
c.sd x15, 8(x9)
addiw x14, x20, -167
c.sub x14, x13
fmin.d f16, f19, f15
csrrs x19, fflags, x0
li x12, 2415919045
sd x18, 7(x12)
fsqrt.d f16, f14, dyn
csrrs x16, fflags, x0
li x9, 2415919040
ld x18, 10(x9)
fence.i
xori x16, x19, 1810
sltiu x19, x17, -355
li x10, 2415919070
lbu x19, 5(x10)
fcvt.w.s x19, f16, dyn
csrrs x19, fflags, x0
fsgnjx.d f14, f20, f14
csrrs x16, fflags, x0
fnmsub.s f17, f17, f17, f15, rtz
csrrs x14, fflags, x0
fcvt.d.wu f18, x19
csrrs x17, fflags, x0
csrrsi x17, fflags, 22
srl x18, x18, x13
srlw x13, x20, x19
remu x15, x15, x14
c.subw x15, x15
fcvt.lu.d x19, f13, rup
csrrs x14, fflags, x0
slli.uw x13, x20, 23
fcvt.l.d x19, f14, dyn
csrrs x14, fflags, x0
li x10, 2415919048
amoxor.d.rl x13, x18, (x10)
divu x15, x13, x16
c.mv x15, x14
max x14, x18, x17
li x8, 2415919072
amoswap.w x18, x20, (x8)
fnmadd.s f20, f13, f16, f13, rtz
csrrs x17, fflags, x0
bclri x16, x16, 30
li x8, 2415919045
amoadd.d.aqrl x19, x19, (x8)
sll x17, x20, x15
li x12, 2415919065
lw x16, 6(x12)
fround.s f20, f20, dyn
csrrs x19, fflags, x0
c.nop
ori x19, x18, 826
li x8, 2415919049
fsw f15, 11(x8)
csrrs x15, fflags, x0
li x11, 2415919060
lh x16, 4(x11)
li x10, 2415919051
amoadd.w x16, x18, (x10)
ori x17, x18, -540
or x14, x17, x13
fcvt.d.l f19, x14, rup
csrrs x14, fflags, x0
fleq.d x16, f19, f14
csrrs x14, fflags, x0
ctz x17, x14
fmax.d f18, f19, f19
csrrs x13, fflags, x0
fleq.d x16, f14, f17
csrrs x13, fflags, x0
bclr x16, x20, x17
c.or x13, x14
li x2, 2415919044
c.lwsp x17, 12(sp)
and x13, x16, x17
addiw x16, x18, -1420
c.subw x14, x15
li x10, 2415919063
amoadd.w.aq x17, x20, (x10)
li x8, 2415919047
fld f15, 14(x8)
csrrs x14, fflags, x0
flt.d x20, f16, f15
csrrs x13, fflags, x0
li x12, 2415919042
amomaxu.d.aq x15, x14, (x12)
fmadd.d f19, f18, f19, f18, dyn
csrrs x15, fflags, x0
fence.i
c.addw x14, x13
fmaxm.d f17, f18, f15
csrrs x15, fflags, x0
fdiv.s f14, f19, f19, rmm
csrrs x15, fflags, x0
min x16, x18, x14
c.subw x13, x15
li x8, 2415919059
ld x16, 15(x8)
fcvt.s.l f14, x20, dyn
csrrs x20, fflags, x0
li x8, 2415919041
amoswap.w.aqrl x18, x14, (x8)
slt x16, x19, x14
fence.i
fmaxm.d f19, f14, f15
csrrs x13, fflags, x0
fnmadd.s f20, f17, f17, f13, rne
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