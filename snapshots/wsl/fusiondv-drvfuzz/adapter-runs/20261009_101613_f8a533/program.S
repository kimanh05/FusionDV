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
li x13, 0x2ac083257aafaa91
li x14, 0x67e56a62cb1d3f23
li x15, 0x60ae4f3d9e4eae55
li x16, 0x934a23a12d34f8e3
li x17, 0xc7fe79746773517f
li x18, 0xa48eccedb2b92ca3
li x19, 0xe59a8b189129f131
li x20, 0x12132abbfa20e4f2
li x8, 0xaadefce4eef2438f
fmv.d.x f13, x8
li x8, 0xa0e603716e9ff029
fmv.d.x f14, x8
li x8, 0xd3ad900beb3ffd7d
fmv.d.x f15, x8
li x8, 0x5d23356e9cf888b8
fmv.d.x f16, x8
li x8, 0xeb6423a519a51ef8
fmv.d.x f17, x8
li x8, 0x71e5ff83500e2ad4
fmv.d.x f18, x8
li x8, 0x3602e65e470e7a5a
fmv.d.x f19, x8
li x8, 0x94be423c6c93aac9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7248d5b59b92e8cb
sd x10, 0(x9)
li x10, 0x72c943df1e9944
sd x10, 8(x9)
li x10, 0xa534bd04bceb1278
sd x10, 16(x9)
li x10, 0x1fdcb4a7c94ef047
sd x10, 24(x9)
li x10, 0x4e892d290bb65aa9
sd x10, 32(x9)
li x10, 0xa4293c540155365a
sd x10, 40(x9)
li x10, 0xcc92df0dd4ed76b6
sd x10, 48(x9)
li x10, 0x8a54ca0d2fff8a1c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
sraw x14, x13, x18
c.srli x15, 17
fli.d f18, 0x1.0p-7
csrrs x16, fflags, x0
srai x16, x18, 51
remuw x18, x16, x14
fmul.s f20, f18, f16, rne
csrrs x15, fflags, x0
fmul.d f17, f14, f13, rup
csrrs x13, fflags, x0
mulw x13, x16, x15
li x11, 2415919049
amomin.w.aq x18, x18, (x11)
sltu x19, x15, x15
fmadd.s f16, f15, f13, f16, dyn
csrrs x14, fflags, x0
ori x19, x16, -571
fround.d f15, f14, dyn
csrrs x16, fflags, x0
c.andi x14, 14
div x13, x18, x16
fcvt.lu.d x18, f19, dyn
csrrs x20, fflags, x0
li x9, 2415919048
amoxor.d.aq x16, x18, (x9)
cpopw x19, x17
li x9, 2415919071
amominu.d.aq x20, x19, (x9)
bexti x20, x18, 62
sh2add.uw x16, x13, x15
c.add x20, x17
min x17, x17, x18
li x11, 2415919050
amomaxu.w.aq x18, x17, (x11)
fltq.d x14, f18, f19
csrrs x17, fflags, x0
ctzw x19, x20
mulhsu x20, x15, x19
clzw x14, x19
lui x19, 954368
li x11, 2415919035
flw f16, 4(x11)
csrrs x17, fflags, x0
fsqrt.s f18, f17, rup
csrrs x18, fflags, x0
li x9, 2415919048
amoadd.d.aq x15, x13, (x9)
slli x14, x13, 58
li x12, 2415919064
sw x18, 2(x12)
srli x14, x17, 3
li x9, 2415919048
amoadd.w.rl x13, x14, (x9)
li x9, 2415919043
lbu x14, 6(x9)
fsgnjx.s f15, f13, f14
csrrs x15, fflags, x0
fmv.x.d x17, f16
csrrs x18, fflags, x0
fadd.s f15, f17, f13, dyn
csrrs x19, fflags, x0
li x11, 2415919072
c.sw x13, 0(x11)
fcvt.d.w f17, x14
csrrs x15, fflags, x0
fround.d f17, f15, dyn
csrrs x18, fflags, x0
fdiv.d f19, f20, f13, rmm
csrrs x15, fflags, x0
sllw x14, x15, x15
rem x14, x19, x17
sext.h x15, x19
fcvt.d.w f15, x13
csrrs x20, fflags, x0
maxu x15, x18, x15
li x9, 2415919040
lbu x18, 13(x9)
addiw x15, x15, -953
li x10, 2415919071
lb x15, 11(x10)
li x9, 2415919059
lbu x16, 2(x9)
fcvt.s.lu f16, x17, rne
csrrs x13, fflags, x0
fmsub.d f13, f20, f18, f14, dyn
csrrs x19, fflags, x0
xori x20, x13, -590
c.and x13, x13
fcvt.s.d f13, f13, rne
csrrs x16, fflags, x0
fmaxm.s f19, f19, f19
csrrs x15, fflags, x0
li x9, 2415919057
sh x19, 7(x9)
fdiv.d f17, f19, f14, dyn
csrrs x18, fflags, x0
li x9, 2415919057
lb x16, 14(x9)
fmsub.s f19, f18, f20, f14, rup
csrrs x19, fflags, x0
fleq.d x17, f18, f13
csrrs x19, fflags, x0
li x13, 315372338975258832
csrrc x14, dpc, x13
li x18, 84
csrrc x19, fcsr, x18
li x10, 2415919040
amoor.d.rl x14, x19, (x10)
mulhu x17, x15, x16
sh2add.uw x17, x13, x18
li x13, -6219740174967595553
csrrw x14, instret, x13
li x10, 2415919054
amoadd.d.rl x17, x17, (x10)
li x11, 2415919059
c.ld x13, 0(x11)
fence.i
srl x20, x17, x18
froundnx.s f18, f14, dyn
csrrs x15, fflags, x0
fence.i
c.andi x13, 30
fdiv.s f18, f16, f16, rtz
csrrs x20, fflags, x0
mulhu x15, x19, x17
li x8, 2415919056
sd x20, 4(x8)
li x12, 2415919060
lw x19, 1(x12)
bexti x19, x17, 16
mul x16, x17, x13
fcvtmod.w.d x13, f17, rtz
csrrs x18, fflags, x0
bclri x16, x15, 55
li x8, 2415919063
c.sd x15, 8(x8)
slli.uw x13, x17, 55
fence.i
li x2, 2415919067
c.swsp x19, 12(sp)
sltu x14, x16, x14
li x8, 2415919071
amoor.d.aq x13, x18, (x8)
fsgnj.s f19, f15, f15
csrrs x18, fflags, x0
c.add x20, x15
c.srai x15, 31
fence.i
li x11, 2415919032
ld x17, 4(x11)
fli.d f17, 0x1.0p-15
csrrs x14, fflags, x0
remuw x17, x20, x19
or x14, x17, x15
sh1add x15, x18, x18
c.add x20, x19
binvi x13, x20, 3
sh2add x16, x14, x13
fsgnjn.s f14, f15, f14
csrrs x17, fflags, x0
sext.b x17, x16
li x11, 2415919049
fsw f16, 1(x11)
csrrs x15, fflags, x0
srlw x16, x16, x20
li x10, 2415919042
lhu x15, 2(x10)
fleq.s x17, f16, f16
csrrs x19, fflags, x0
sh2add.uw x14, x14, x19
fmsub.d f19, f18, f19, f17, rup
csrrs x20, fflags, x0
c.lui x15, 0xffffc
fence ir, o
c.mv x20, x20
maxu x20, x13, x13
clzw x13, x13
c.addi16sp sp, 16
fmsub.d f19, f15, f17, f18, rtz
csrrs x19, fflags, x0
c.andi x14, 24
c.addi16sp sp, 16
li x8, 2415919056
fsd f15, 16(x8)
csrrs x17, fflags, x0
fnmsub.s f18, f14, f16, f19, rup
csrrs x19, fflags, x0
addi x16, x17, -580
c.li x13, -8
li x2, 2415919048
c.swsp x19, 8(sp)
li x11, 2415919047
amomax.d x15, x18, (x11)
bclri x15, x20, 31
maxu x20, x18, x15
fleq.d x19, f17, f17
csrrs x17, fflags, x0
fli.s f16, 0.625
csrrs x14, fflags, x0
c.add x15, x14
li x10, 2415919051
ld x19, 0(x10)
fround.d f17, f17, dyn
csrrs x19, fflags, x0
c.ebreak
fadd.d f16, f18, f18, dyn
csrrs x18, fflags, x0
froundnx.s f14, f18, rup
csrrs x13, fflags, x0
fleq.s x16, f13, f17
csrrs x16, fflags, x0
mulw x20, x20, x17
fmin.d f13, f16, f14
csrrs x17, fflags, x0
addi x14, x16, -1801
li x12, 2415919037
amoor.d.aqrl x19, x15, (x12)
fround.d f20, f18, rdn
csrrs x13, fflags, x0
mulh x20, x19, x18
addw x18, x18, x20
c.and x13, x14
c.slli x16, 22
c.subw x13, x14
fround.s f18, f15, rtz
csrrs x14, fflags, x0
or x18, x17, x20
fcvtmod.w.d x17, f17, rtz
csrrs x14, fflags, x0
fmv.x.w x18, f18
csrrs x18, fflags, x0
fsgnjx.d f13, f20, f13
csrrs x17, fflags, x0
fmaxm.d f17, f18, f19
csrrs x13, fflags, x0
fclass.s x13, f17
csrrs x14, fflags, x0
li x11, 2415919040
fsw f18, 9(x11)
csrrs x19, fflags, x0
fsgnj.d f19, f15, f16
csrrs x17, fflags, x0
slt x15, x16, x13
c.xor x15, x14
bseti x13, x16, 8
add x16, x19, x14
li x9, 2415919070
fld f17, 4(x9)
csrrs x18, fflags, x0
li x11, 2415919042
fld f18, 4(x11)
csrrs x20, fflags, x0
fmax.d f16, f18, f17
csrrs x15, fflags, x0
sh1add.uw x16, x18, x17
fence.i
li x11, 2415919035
sw x16, 12(x11)
subw x16, x16, x17
fclass.s x17, f18
csrrs x20, fflags, x0
flt.s x15, f14, f13
csrrs x14, fflags, x0
srli x15, x18, 14
fence i, iow
ctzw x16, x16
c.ebreak
fmax.d f17, f15, f13
csrrs x20, fflags, x0
fmv.w.x f15, x16
csrrs x18, fflags, x0
fcvt.wu.s x16, f15, rmm
csrrs x13, fflags, x0
fsgnj.s f17, f20, f14
csrrs x13, fflags, x0
li x8, 2415919052
lbu x20, 15(x8)
fcvt.s.l f14, x15, rmm
csrrs x16, fflags, x0
fnmsub.d f18, f16, f20, f16, dyn
csrrs x16, fflags, x0
fcvt.wu.s x15, f18, dyn
csrrs x13, fflags, x0
slli.uw x18, x15, 55
remu x15, x17, x18
c.lui x19, 0xffff7
sext.h x20, x15
fsgnjx.s f14, f19, f15
csrrs x20, fflags, x0
ori x13, x19, -1393
li x2, 2415919036
c.swsp x19, 16(sp)
li x12, 2415919057
lwu x15, 13(x12)
fsqrt.s f19, f19, dyn
csrrs x15, fflags, x0
li x8, 2415919041
fsw f18, 9(x8)
csrrs x15, fflags, x0
slli x19, x17, 24
fli.d f15, 16.0
csrrs x16, fflags, x0
li x12, 2415919043
lb x14, 4(x12)
fcvt.lu.s x14, f14, rne
csrrs x14, fflags, x0
li x12, 2415919067
sw x20, 11(x12)
li x8, 2415919059
amoadd.w.rl x17, x20, (x8)
clzw x16, x14
li x9, 2415919049
amoadd.w.aqrl x18, x19, (x9)
div x15, x20, x20
fcvt.d.s f17, f15
csrrs x19, fflags, x0
fnmsub.d f16, f17, f13, f20, rup
csrrs x18, fflags, x0
li x8, 2415919033
amoswap.w.aqrl x19, x16, (x8)
fnmsub.d f16, f19, f15, f19, dyn
csrrs x20, fflags, x0
fle.d x18, f19, f17
csrrs x19, fflags, x0
fnmadd.s f15, f15, f20, f20, dyn
csrrs x16, fflags, x0
flt.s x16, f15, f14
csrrs x17, fflags, x0
cpop x20, x17
sraw x14, x14, x18
fadd.d f14, f16, f19, dyn
csrrs x19, fflags, x0
fsgnjx.d f19, f18, f20
csrrs x16, fflags, x0
and x20, x20, x17
li x12, 2415919049
amomaxu.d.rl x13, x17, (x12)
max x14, x20, x16
li x2, 2415919052
c.sdsp x16, 0(sp)
fminm.d f17, f14, f13
csrrs x19, fflags, x0
csrrwi x18, mcause, 4
srliw x20, x13, 27
c.sub x14, x14
rem x18, x13, x20
fli.d f19, 1.5
csrrs x19, fflags, x0
li x8, 2415919051
amomax.d.aq x17, x17, (x8)
fmv.x.d x18, f19
csrrs x17, fflags, x0
fence.i
mulhsu x15, x20, x15
li x9, 2415919066
amomaxu.w x14, x13, (x9)
li x11, 2415919063
amoand.w x16, x13, (x11)
li x10, 2415919062
amomaxu.d.aqrl x15, x20, (x10)
and x17, x18, x16
li x11, 2415919050
ld x15, 13(x11)
bexti x20, x17, 49
ori x13, x20, -569
c.mv x18, x13
fsgnjn.s f17, f18, f13
csrrs x18, fflags, x0
fence iw, io
li x12, 2415919055
amomaxu.w.aq x16, x19, (x12)
fcvt.d.lu f18, x13, rup
csrrs x14, fflags, x0
c.ebreak
fcvt.w.s x15, f15, dyn
csrrs x17, fflags, x0
li x10, 2415919040
amoor.w.rl x14, x17, (x10)
sh2add.uw x14, x15, x16
sub x15, x16, x17
mulw x20, x20, x18
li x17, 15
csrrs x18, fcsr, x17
sh2add x17, x16, x20
srai x14, x20, 38
fmv.x.w x13, f20
csrrs x18, fflags, x0
c.addi x19, -18
li x12, 2415919034
sb x19, 15(x12)
fcvt.w.s x13, f17, rdn
csrrs x18, fflags, x0
flt.d x18, f15, f19
csrrs x18, fflags, x0
fence.tso
sub x20, x18, x20
sh1add.uw x14, x15, x17
bext x17, x19, x20
li x10, 2415919040
amoswap.w.rl x13, x13, (x10)
fltq.s x17, f19, f13
csrrs x16, fflags, x0
orc.b x18, x20
li x8, 2415919062
amomaxu.d.aqrl x20, x19, (x8)
fcvt.l.d x20, f16, rmm
csrrs x14, fflags, x0
li x9, 2415919033
amomaxu.w.rl x14, x17, (x9)
fdiv.d f13, f16, f19, rmm
csrrs x14, fflags, x0
fdiv.s f15, f14, f19, rne
csrrs x19, fflags, x0
ori x18, x16, -245
li x8, 2415919038
fsd f17, 15(x8)
csrrs x19, fflags, x0
fsgnjn.d f15, f20, f18
csrrs x13, fflags, x0
li x8, 2415919041
amoor.w.rl x19, x16, (x8)
divw x18, x19, x17
fltq.d x16, f17, f13
csrrs x20, fflags, x0
sh2add x16, x16, x18
fsgnjn.d f19, f18, f18
csrrs x16, fflags, x0
sext.h x15, x16
fence.i
li x8, 2415919071
lbu x14, 7(x8)
srai x14, x17, 40
fltq.d x13, f14, f20
csrrs x16, fflags, x0
fcvt.w.s x18, f16, dyn
csrrs x19, fflags, x0
srliw x20, x14, 26
fcvt.wu.d x20, f18, dyn
csrrs x15, fflags, x0
fmv.w.x f17, x19
csrrs x19, fflags, x0
fle.d x17, f20, f19
csrrs x17, fflags, x0
c.mv x14, x13
sh2add x18, x15, x16
fnmadd.s f16, f17, f16, f19, dyn
csrrs x15, fflags, x0
li x9, 2415919050
fsd f15, 7(x9)
csrrs x18, fflags, x0
fence.i
li x8, 2415919041
sb x19, 2(x8)
fmv.d.x f19, x17
csrrs x19, fflags, x0
fround.d f17, f19, rne
csrrs x14, fflags, x0
ctz x17, x16
sh2add.uw x16, x19, x16
binvi x15, x14, 40
rem x18, x15, x16
c.add x19, x16
li x12, 2415919069
amomaxu.d.rl x16, x19, (x12)
ori x20, x20, 929
add x18, x15, x13
fclass.d x18, f14
csrrs x20, fflags, x0
flt.s x20, f17, f20
csrrs x20, fflags, x0
ori x13, x14, -171
sh1add.uw x14, x13, x20
li x10, 2415919064
amominu.d.rl x18, x15, (x10)
c.mv x14, x16
fleq.d x20, f19, f18
csrrs x17, fflags, x0
sext.b x18, x14
c.subw x14, x14
li x12, 2415919059
c.ld x13, 16(x12)
li x9, 2415919036
amominu.d x14, x17, (x9)
fsgnjx.d f15, f19, f18
csrrs x18, fflags, x0
sraiw x17, x20, 3
fcvt.wu.s x18, f18, rne
csrrs x16, fflags, x0
li x10, 2415919045
c.sd x15, 16(x10)
c.sub x13, x15
li x9, 2415919053
lh x17, 1(x9)
c.xor x15, x14
flt.d x20, f13, f16
csrrs x20, fflags, x0
clz x20, x14
li x10, 2415919052
amoadd.w.rl x17, x14, (x10)
fsgnjx.s f14, f17, f20
csrrs x15, fflags, x0
fsgnjx.d f15, f19, f18
csrrs x16, fflags, x0
fcvt.lu.s x20, f13, rtz
csrrs x14, fflags, x0
feq.s x17, f15, f15
csrrs x19, fflags, x0
fmin.s f13, f16, f18
csrrs x18, fflags, x0
remw x16, x20, x19
c.add x18, x13
fround.d f16, f16, dyn
csrrs x20, fflags, x0
fsgnjx.d f18, f14, f13
csrrs x17, fflags, x0
fence.i
fmax.d f16, f20, f18
csrrs x20, fflags, x0
li x10, 2415919051
ld x20, 13(x10)
fsub.s f13, f17, f20, dyn
csrrs x14, fflags, x0
srl x13, x15, x19
fnmadd.s f14, f16, f19, f20, dyn
csrrs x18, fflags, x0
fmsub.d f16, f13, f17, f19, dyn
csrrs x19, fflags, x0
sraw x18, x19, x16
bclri x15, x19, 23
mulh x16, x13, x19
slliw x18, x20, 18
fclass.s x17, f14
csrrs x18, fflags, x0
fmadd.s f17, f14, f20, f13, dyn
csrrs x13, fflags, x0
li x12, 2415919060
fsd f13, 0(x12)
csrrs x16, fflags, x0
add x14, x18, x17
fli.d f13, 32768.0
csrrs x16, fflags, x0
srai x20, x20, 23
c.mv x19, x15
fmaxm.d f15, f19, f17
csrrs x16, fflags, x0
li x10, 2415919072
amoxor.d.aq x20, x14, (x10)
fcvt.d.l f13, x13, dyn
csrrs x19, fflags, x0
feq.s x19, f16, f13
csrrs x14, fflags, x0
li x10, 2415919042
lh x18, 11(x10)
cpopw x19, x13
c.andi x15, 6
srl x17, x16, x19
c.or x13, x13
fcvt.l.d x19, f18, dyn
csrrs x18, fflags, x0
fence.i
fence.i
fence.i
fmin.d f19, f17, f13
csrrs x16, fflags, x0
sraiw x20, x13, 17
slli x17, x13, 27
c.addiw x16, -30
div x19, x15, x19
fleq.d x13, f15, f14
csrrs x19, fflags, x0
fcvt.d.w f18, x14
csrrs x15, fflags, x0
minu x16, x14, x16
c.nop
fmul.s f14, f16, f19, dyn
csrrs x17, fflags, x0
li x2, 2415919041
c.swsp x16, 4(sp)
li x9, 2415919034
amoxor.d.aqrl x16, x16, (x9)
feq.s x17, f15, f16
csrrs x18, fflags, x0
fltq.s x17, f14, f14
csrrs x13, fflags, x0
fcvt.d.wu f17, x15
csrrs x14, fflags, x0
fcvt.s.w f18, x15, rtz
csrrs x14, fflags, x0
sext.h x18, x19
c.or x15, x13
fle.d x15, f19, f15
csrrs x16, fflags, x0
sltu x19, x18, x16
c.add x13, x17
c.slli x20, 13
csrrci x19, mcause, 4
orc.b x19, x20
sraiw x14, x17, 18
fmul.s f13, f15, f15, rup
csrrs x20, fflags, x0
clzw x20, x18
xori x16, x14, 1095
fence.i
c.nop
fcvtmod.w.d x15, f20, rtz
csrrs x18, fflags, x0
cpopw x16, x18
fmv.w.x f15, x16
csrrs x13, fflags, x0
li x8, 2415919035
amomaxu.w.rl x19, x13, (x8)
li x12, 2415919057
amoand.w.rl x17, x18, (x12)
fnmadd.s f18, f17, f19, f16, rne
csrrs x20, fflags, x0
fsgnj.s f14, f15, f16
csrrs x18, fflags, x0
add x20, x19, x18
fltq.s x13, f14, f15
csrrs x13, fflags, x0
divw x18, x18, x15
sra x14, x19, x15
fminm.s f19, f19, f14
csrrs x19, fflags, x0
li x10, 2415919058
amomax.w x17, x13, (x10)
sra x15, x19, x19
slti x19, x17, 687
fcvt.wu.s x17, f14, rdn
csrrs x16, fflags, x0
csrrci x19, fcsr, 9
fmul.s f13, f18, f13, rne
csrrs x13, fflags, x0
csrrci x13, frm, 30
li x10, 2415919042
amomax.w.rl x14, x13, (x10)
fdiv.s f20, f15, f13, rtz
csrrs x18, fflags, x0
li x10, 2415919068
amoswap.d.aqrl x17, x16, (x10)
fli.d f14, 1.5
csrrs x20, fflags, x0
li x8, 2415919038
fsd f13, 16(x8)
csrrs x16, fflags, x0
fcvt.s.d f14, f19, dyn
csrrs x18, fflags, x0
fsgnjn.d f18, f13, f15
csrrs x16, fflags, x0
fmsub.s f15, f18, f18, f17, dyn
csrrs x15, fflags, x0
fence.i
fence.i
c.addw x13, x13
fli.d f20, 65536.0
csrrs x18, fflags, x0
flt.s x17, f18, f17
csrrs x15, fflags, x0
remu x14, x14, x18
li x11, 2415919066
c.ld x13, 8(x11)
fmul.s f18, f14, f20, dyn
csrrs x15, fflags, x0
fround.d f16, f17, rdn
csrrs x14, fflags, x0
remw x14, x14, x20
fmaxm.s f15, f17, f19
csrrs x19, fflags, x0
fcvt.l.s x18, f14, dyn
csrrs x18, fflags, x0
li x9, 2415919056
amomaxu.w.aqrl x19, x17, (x9)
fsgnjx.s f13, f16, f14
csrrs x13, fflags, x0
fmin.d f17, f16, f13
csrrs x18, fflags, x0
li x12, 2415919055
amominu.w.aq x19, x18, (x12)
li x8, 2415919066
amoand.d.aq x13, x17, (x8)
fsqrt.d f15, f19, rmm
csrrs x17, fflags, x0
fadd.s f14, f18, f18, rmm
csrrs x20, fflags, x0
srliw x13, x13, 10
li x10, 2415919065
c.lw x14, 0(x10)
fleq.s x16, f17, f14
csrrs x13, fflags, x0
flt.d x15, f16, f20
csrrs x17, fflags, x0
c.sub x14, x15
xor x15, x19, x13
c.or x14, x14
li x11, 2415919065
fsw f14, 2(x11)
csrrs x19, fflags, x0
fcvt.s.d f16, f19, dyn
csrrs x16, fflags, x0
bset x14, x17, x20
c.andi x14, -16
fminm.s f15, f18, f19
csrrs x15, fflags, x0
fdiv.d f17, f19, f15, rne
csrrs x15, fflags, x0
fminm.s f20, f17, f17
csrrs x16, fflags, x0
slli.uw x14, x14, 36
fclass.d x13, f14
csrrs x14, fflags, x0
addw x16, x20, x20
fminm.s f16, f19, f13
csrrs x16, fflags, x0
min x13, x17, x15
ctz x15, x18
bseti x19, x16, 16
addw x19, x13, x15
li x9, 2415919055
amoor.d.rl x20, x15, (x9)
fnmadd.s f13, f16, f19, f16, dyn
csrrs x15, fflags, x0
fleq.s x17, f20, f17
csrrs x19, fflags, x0
c.lui x17, 0xfffe4
fnmsub.d f19, f14, f14, f14, rdn
csrrs x16, fflags, x0
sub x15, x14, x15
add x16, x18, x15
fence.i
bclr x17, x17, x15
slli.uw x18, x13, 19
mulh x13, x15, x19
subw x18, x20, x20
bclri x20, x20, 42
li x10, 2415919036
sw x18, 8(x10)
flt.s x13, f16, f14
csrrs x16, fflags, x0
fle.d x17, f16, f20
csrrs x19, fflags, x0
fmsub.d f19, f14, f20, f18, dyn
csrrs x13, fflags, x0
addi x17, x19, 838
bexti x13, x19, 54
fcvt.d.w f18, x18
csrrs x17, fflags, x0
li x8, 2415919068
amomaxu.d.rl x17, x19, (x8)
slli.uw x15, x18, 38
fltq.d x13, f15, f15
csrrs x13, fflags, x0
li x17, 25
csrrc x14, mcause, x17
li x12, 2415919060
lh x13, 3(x12)
mulhsu x17, x14, x19
fence.i
clz x20, x13
mul x19, x17, x18
fnmadd.d f18, f17, f16, f19, rup
csrrs x17, fflags, x0
li x8, 2415919036
sd x16, 2(x8)
fmul.d f15, f15, f19, dyn
csrrs x13, fflags, x0
minu x15, x14, x16
remw x18, x18, x19
fround.s f18, f17, rne
csrrs x17, fflags, x0
fround.d f14, f15, dyn
csrrs x16, fflags, x0
sh3add.uw x15, x16, x20
li x10, 2415919063
lw x16, 1(x10)
li x8, 2415919046
c.sd x14, 8(x8)
or x13, x15, x16
bexti x14, x18, 58
c.mv x17, x20
sext.h x16, x18
bclri x20, x14, 7
li x10, 2415919034
amoxor.d.aq x15, x16, (x10)
bset x19, x20, x20
feq.s x14, f20, f17
csrrs x19, fflags, x0
fcvt.lu.s x18, f19, rup
csrrs x16, fflags, x0
fadd.d f15, f19, f18, dyn
csrrs x13, fflags, x0
fadd.d f19, f14, f13, rdn
csrrs x18, fflags, x0
fdiv.d f17, f14, f14, rne
csrrs x19, fflags, x0
c.srai x13, 40
fcvt.s.d f20, f18, dyn
csrrs x17, fflags, x0
fcvt.s.wu f17, x15, rne
csrrs x19, fflags, x0
li x8, 2415919061
amoand.d.aqrl x16, x20, (x8)
fleq.d x14, f15, f14
csrrs x20, fflags, x0
li x2, 2415919052
c.swsp x17, 8(sp)
fmaxm.d f15, f13, f14
csrrs x13, fflags, x0
fnmadd.d f14, f15, f18, f18, dyn
csrrs x20, fflags, x0
fltq.s x20, f16, f16
csrrs x19, fflags, x0
lui x16, 970752
li x2, 2415919035
c.swsp x17, 16(sp)
fclass.s x16, f14
csrrs x18, fflags, x0
bext x18, x19, x17
li x12, 2415919053
fsw f17, 8(x12)
csrrs x13, fflags, x0
sll x17, x20, x13
fdiv.d f15, f14, f14, rtz
csrrs x17, fflags, x0
slli x20, x13, 5
divw x15, x17, x13
fnmadd.s f16, f19, f18, f15, rne
csrrs x17, fflags, x0
srliw x17, x19, 17
c.addi16sp sp, 16
fence ior, irw
fleq.s x17, f14, f17
csrrs x14, fflags, x0
bseti x17, x16, 24
fmaxm.s f15, f18, f13
csrrs x15, fflags, x0
sext.h x20, x17
flt.s x15, f14, f18
csrrs x15, fflags, x0
fcvt.lu.s x14, f13, rup
csrrs x17, fflags, x0
fmv.x.d x14, f16
csrrs x20, fflags, x0
fence.i
slliw x16, x15, 19
fnmadd.s f13, f15, f14, f20, rtz
csrrs x17, fflags, x0
li x8, 2415919046
amominu.w.rl x13, x20, (x8)
li x11, 2415919033
sw x14, 3(x11)
divuw x14, x19, x13
divw x14, x15, x17
slli.uw x14, x17, 30
fence.tso
c.lui x19, 0x15
sltu x20, x15, x17
c.mv x20, x19
fmaxm.d f19, f15, f20
csrrs x16, fflags, x0
fsub.s f16, f16, f15, rne
csrrs x13, fflags, x0
li x11, 2415919040
amoand.w.aqrl x13, x15, (x11)
clz x18, x18
divuw x14, x16, x17
c.xor x13, x13
li x10, 2415919066
amominu.w.rl x14, x18, (x10)
maxu x14, x17, x17
remw x13, x20, x18
fsgnjx.d f18, f14, f15
csrrs x16, fflags, x0
fcvt.s.lu f18, x17, dyn
csrrs x19, fflags, x0
fcvt.s.d f14, f20, rdn
csrrs x19, fflags, x0
feq.d x16, f19, f14
csrrs x19, fflags, x0
fcvt.lu.d x17, f18, rmm
csrrs x18, fflags, x0
li x9, 2415919050
lwu x17, 12(x9)
fle.s x13, f18, f19
csrrs x13, fflags, x0
fadd.d f17, f15, f19, rup
csrrs x20, fflags, x0
fclass.s x16, f15
csrrs x15, fflags, x0
fmul.s f19, f15, f19, dyn
csrrs x13, fflags, x0
c.nop
li x8, 2415919069
amoadd.d.aq x14, x13, (x8)
li x9, 2415919069
amoand.w.aqrl x18, x13, (x9)
li x8, 2415919065
amomaxu.d x19, x15, (x8)
bclri x18, x16, 7
orc.b x18, x20
li x9, 2415919059
amominu.d.aqrl x16, x14, (x9)
fsgnjx.d f17, f14, f15
csrrs x17, fflags, x0
c.srli x13, 48
remu x20, x18, x14
min x19, x16, x16
sra x19, x19, x20
li x10, 2415919069
amomaxu.w.aqrl x15, x18, (x10)
div x17, x17, x16
sraw x18, x16, x20
fmv.d.x f14, x18
csrrs x13, fflags, x0
c.srli x15, 29
li x2, 2415919050
c.ldsp x15, 8(sp)
addiw x16, x20, 1659
li x10, 2415919050
amomax.d.aqrl x18, x19, (x10)
max x19, x17, x16
fle.d x13, f20, f15
csrrs x14, fflags, x0
fleq.s x18, f19, f13
csrrs x14, fflags, x0
minu x18, x14, x18
slli.uw x17, x13, 34
fence.i
fltq.s x18, f18, f14
csrrs x13, fflags, x0
li x10, 2415919071
ld x15, 8(x10)
bseti x20, x15, 58
c.addw x14, x14
c.nop
fsgnj.d f18, f14, f16
csrrs x17, fflags, x0
remw x13, x19, x13
fsub.s f20, f17, f15, rup
csrrs x20, fflags, x0
mulhu x16, x16, x19
remuw x15, x19, x20
li x10, 2415919053
sh x13, 2(x10)
srlw x18, x15, x17
sra x19, x13, x16
li x12, 2415919046
c.lw x15, 16(x12)
c.sub x13, x13
sraiw x20, x15, 27
c.li x13, -32
slli.uw x20, x16, 11
li x2, 2415919046
c.sdsp x18, 16(sp)
fle.s x18, f16, f14
csrrs x19, fflags, x0
bset x15, x18, x19
divuw x20, x15, x14
li x11, 2415919032
amomax.w x19, x19, (x11)
fmv.d.x f13, x17
csrrs x14, fflags, x0
addw x15, x15, x20
fence.i
fmaxm.s f16, f20, f17
csrrs x19, fflags, x0
sllw x17, x14, x15
c.or x13, x14
c.subw x15, x14
li x10, 2415919065
amomin.d x14, x15, (x10)
minu x20, x15, x16
li x2, 2415919063
c.sdsp x16, 8(sp)
addiw x15, x16, -1843
sraiw x13, x15, 11
li x9, 2415919069
ld x17, 1(x9)
ori x18, x20, 766
max x14, x14, x17
bclri x14, x18, 16
max x17, x15, x17
li x2, 2415919056
c.ldsp x19, 0(sp)
sll x18, x17, x15
li x8, 2415919070
fld f13, 15(x8)
csrrs x19, fflags, x0
fli.s f19, 0.75
csrrs x17, fflags, x0
fli.s f16, 0.25
csrrs x14, fflags, x0
sh1add.uw x16, x18, x20
sh1add.uw x19, x19, x17
flt.s x18, f14, f15
csrrs x15, fflags, x0
flt.s x14, f14, f18
csrrs x17, fflags, x0
fcvt.lu.d x15, f15, dyn
csrrs x19, fflags, x0
sext.b x15, x18
fcvt.d.lu f15, x18, rmm
csrrs x15, fflags, x0
c.srai x14, 56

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