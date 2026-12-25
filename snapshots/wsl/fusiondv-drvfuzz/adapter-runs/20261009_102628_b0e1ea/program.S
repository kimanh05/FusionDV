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
li x13, 0xd380953bbf8a2798
li x14, 0x333556f80a1847a
li x15, 0xd2efe428046d2636
li x16, 0x32331d989f559dd6
li x17, 0x5d15dac4a66e3981
li x18, 0x74660c24afccd790
li x19, 0x4a708b8be44a6079
li x20, 0x6a2c2d8be5fb3678
li x8, 0x2d8c01f51529e07a
fmv.d.x f13, x8
li x8, 0x88a109461adb7f40
fmv.d.x f14, x8
li x8, 0xf654a2b8ce42470c
fmv.d.x f15, x8
li x8, 0xa821e6e240ff04aa
fmv.d.x f16, x8
li x8, 0x6a2370492999aec9
fmv.d.x f17, x8
li x8, 0xbdfa8e64e828928a
fmv.d.x f18, x8
li x8, 0x810cc99b4a55e466
fmv.d.x f19, x8
li x8, 0x96c07ca600318841
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4fbe83a1a0d61aa
sd x10, 0(x9)
li x10, 0x67ebbfa2c12b7f19
sd x10, 8(x9)
li x10, 0xd05e4decf8859b8e
sd x10, 16(x9)
li x10, 0x3de98dbd7bbeb6ed
sd x10, 24(x9)
li x10, 0x5770cbdb6dc350f6
sd x10, 32(x9)
li x10, 0xfa1bd334f37bd1d4
sd x10, 40(x9)
li x10, 0xb0c007c86fea63d
sd x10, 48(x9)
li x10, 0x9174a510c4d8cbee
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
bexti x17, x20, 8
fclass.s x14, f17
csrrs x18, fflags, x0
fround.s f19, f14, rne
csrrs x15, fflags, x0
li x12, 2415919041
amominu.d x18, x19, (x12)
li x8, 2415919049
c.ld x14, 0(x8)
fleq.s x15, f19, f14
csrrs x14, fflags, x0
sraw x15, x17, x20
fsqrt.s f15, f15, rmm
csrrs x18, fflags, x0
sext.b x14, x14
feq.d x15, f16, f13
csrrs x16, fflags, x0
orc.b x19, x16
c.or x14, x15
li x2, 2415919058
c.ldsp x16, 16(sp)
addw x15, x16, x14
li x11, 2415919064
amominu.d.rl x18, x17, (x11)
fle.s x19, f17, f17
csrrs x13, fflags, x0
fmaxm.d f15, f19, f17
csrrs x19, fflags, x0
fadd.d f20, f19, f16, dyn
csrrs x18, fflags, x0
clz x18, x15
c.addw x15, x15
xor x19, x19, x20
li x10, 2415919072
sd x18, 4(x10)
srlw x19, x14, x16
fle.s x16, f13, f17
csrrs x20, fflags, x0
c.mv x14, x16
c.srai x15, 8
c.xor x13, x14
slliw x13, x14, 24
srai x20, x18, 8
fmadd.s f15, f18, f19, f15, rtz
csrrs x15, fflags, x0
c.li x16, -17
fnmadd.d f18, f19, f13, f20, rmm
csrrs x18, fflags, x0
fence.i
c.addw x14, x13
fsqrt.s f13, f13, rtz
csrrs x19, fflags, x0
fmv.w.x f15, x17
csrrs x13, fflags, x0
fminm.s f14, f14, f17
csrrs x17, fflags, x0
srai x16, x20, 45
fcvt.s.l f20, x16, dyn
csrrs x19, fflags, x0
sllw x14, x13, x17
ori x13, x14, 131
fmin.s f19, f13, f14
csrrs x18, fflags, x0
li x12, 2415919041
c.sw x15, 4(x12)
fmsub.d f16, f19, f18, f20, rtz
csrrs x16, fflags, x0
fcvt.s.wu f19, x15, dyn
csrrs x17, fflags, x0
li x12, 2415919068
amoor.w.aq x16, x15, (x12)
li x10, 2415919061
fsw f17, 1(x10)
csrrs x13, fflags, x0
fmv.w.x f14, x15
csrrs x13, fflags, x0
srliw x18, x17, 20
max x18, x15, x18
li x9, 2415919038
lhu x15, 6(x9)
c.sub x15, x15
c.add x18, x14
fcvt.l.s x20, f13, rtz
csrrs x19, fflags, x0
sh1add.uw x19, x13, x19
fcvtmod.w.d x16, f13, rtz
csrrs x15, fflags, x0
fadd.s f16, f14, f19, rtz
csrrs x20, fflags, x0
fcvt.s.d f13, f15, dyn
csrrs x13, fflags, x0
bclri x19, x13, 55
xori x14, x20, 129
fsgnjn.s f16, f18, f18
csrrs x19, fflags, x0
fmadd.s f17, f17, f18, f16, rne
csrrs x19, fflags, x0
divw x17, x19, x17
li x2, 2415919071
c.lwsp x20, 12(sp)
fsqrt.d f15, f18, dyn
csrrs x18, fflags, x0
li x17, 2
csrrs x15, frm, x17
fnmadd.s f15, f14, f18, f18, rne
csrrs x14, fflags, x0
fmul.s f19, f19, f20, rne
csrrs x18, fflags, x0
c.li x20, 4
fsub.d f13, f18, f20, rup
csrrs x19, fflags, x0
li x8, 2415919061
lw x17, 13(x8)
li x11, 2415919045
sh x18, 1(x11)
sll x15, x13, x17
slliw x19, x14, 3
fmv.w.x f14, x18
csrrs x19, fflags, x0
fmadd.s f14, f15, f16, f17, dyn
csrrs x15, fflags, x0
fltq.d x19, f17, f15
csrrs x15, fflags, x0
c.nop
rem x14, x16, x13
fence.i
binvi x18, x19, 14
remu x20, x16, x19
li x11, 2415919061
amoswap.w.aq x17, x19, (x11)
c.mv x18, x16
fence i, w
fnmadd.d f17, f20, f17, f14, dyn
csrrs x15, fflags, x0
addw x19, x20, x18
c.and x13, x15
fnmadd.d f18, f19, f17, f20, rtz
csrrs x18, fflags, x0
cpopw x15, x13
fsqrt.d f20, f20, rup
csrrs x15, fflags, x0
froundnx.s f20, f19, dyn
csrrs x13, fflags, x0
min x20, x16, x13
slli.uw x15, x18, 41
li x13, 3513554946268246103
csrrs x20, cycle, x13
lui x18, 1036288
andi x20, x16, -1694
fmv.d.x f15, x19
csrrs x14, fflags, x0
li x11, 2415919072
ld x17, 0(x11)
sext.b x16, x17
li x8, 2415919050
lh x15, 4(x8)
fcvt.s.l f18, x19, rtz
csrrs x13, fflags, x0
li x12, 2415919062
amominu.d.rl x16, x18, (x12)
li x12, 2415919052
lb x14, 9(x12)
fence.i
sh3add.uw x16, x17, x16
lui x15, 8192
fmaxm.s f18, f13, f14
csrrs x16, fflags, x0
flt.d x20, f20, f17
csrrs x16, fflags, x0
addw x17, x15, x14
li x9, 2415919070
amoxor.w.aqrl x18, x15, (x9)
fdiv.s f15, f14, f13, rne
csrrs x16, fflags, x0
li x10, 2415919070
sb x19, 9(x10)
fcvtmod.w.d x20, f20, rtz
csrrs x14, fflags, x0
fmsub.d f17, f14, f17, f15, dyn
csrrs x20, fflags, x0
froundnx.d f18, f13, rtz
csrrs x16, fflags, x0
c.xor x15, x15
fli.d f17, 128.0
csrrs x13, fflags, x0
c.subw x13, x13
li x2, 2415919053
c.swsp x17, 0(sp)
c.mv x19, x13
li x12, 2415919036
amoand.w.aqrl x15, x18, (x12)
fence.i
c.ebreak
addiw x15, x19, -1253
mulw x15, x19, x15
li x8, 2415919071
fsd f14, 12(x8)
csrrs x20, fflags, x0
li x12, 2415919050
lwu x17, 11(x12)
c.srli x13, 62
csrrci x19, dscratch1, 18
fcvt.d.w f19, x20
csrrs x18, fflags, x0
mulhsu x16, x17, x19
sh2add x13, x16, x17
remu x15, x20, x20
li x12, 2415919070
c.sd x15, 16(x12)
mulhu x19, x14, x15
c.xor x15, x15
li x11, 2415919056
amomaxu.w.aq x15, x18, (x11)
li x8, 2415919045
amoor.d x20, x14, (x8)
li x11, 2415919035
amoand.d.rl x14, x20, (x11)
remuw x17, x15, x16
fadd.d f15, f13, f19, rne
csrrs x16, fflags, x0
li x11, 2415919042
amominu.d.aqrl x15, x16, (x11)
li x11, 2415919060
amominu.w.aqrl x19, x16, (x11)
divuw x19, x13, x18
fence.tso
li x9, 2415919054
amomaxu.d.aq x16, x20, (x9)
li x12, 2415919057
amomin.w x19, x18, (x12)
fcvt.w.d x15, f15, rtz
csrrs x20, fflags, x0
li x11, 2415919072
lb x20, 14(x11)
ctz x15, x15
fdiv.d f14, f18, f13, dyn
csrrs x20, fflags, x0
div x17, x13, x18
fcvt.d.l f15, x15, dyn
csrrs x16, fflags, x0
fround.s f20, f13, rmm
csrrs x14, fflags, x0
fence.i
remuw x16, x16, x14
fcvt.wu.d x16, f13, dyn
csrrs x19, fflags, x0
fsgnj.s f17, f15, f15
csrrs x20, fflags, x0
li x11, 2415919041
amoand.w.rl x19, x16, (x11)
froundnx.s f14, f17, dyn
csrrs x18, fflags, x0
remu x19, x20, x14
li x10, 2415919062
fld f15, 2(x10)
csrrs x17, fflags, x0
subw x20, x15, x18
binvi x18, x20, 35
min x14, x17, x18
fcvtmod.w.d x13, f18, rtz
csrrs x16, fflags, x0
mul x20, x18, x16
fence.i
feq.s x18, f20, f19
csrrs x13, fflags, x0
fcvt.wu.d x13, f20, rtz
csrrs x14, fflags, x0
fnmsub.s f14, f13, f13, f15, rmm
csrrs x14, fflags, x0
divu x17, x20, x16
fsub.s f14, f14, f13, rup
csrrs x17, fflags, x0
addi x15, x15, -1520
sh2add.uw x16, x13, x17
ori x15, x17, -557
fminm.d f14, f20, f20
csrrs x13, fflags, x0
ctz x13, x17
addi x14, x20, -1654
fround.s f13, f15, dyn
csrrs x19, fflags, x0
li x11, 2415919060
lw x16, 1(x11)
feq.d x15, f15, f19
csrrs x20, fflags, x0
sh1add.uw x18, x15, x14
sh3add.uw x18, x15, x18
div x14, x15, x16
fnmsub.d f18, f20, f18, f20, rtz
csrrs x14, fflags, x0
fcvt.d.w f15, x17
csrrs x15, fflags, x0
fence.i
sllw x14, x19, x20
li x10, 2415919058
amoadd.d.rl x14, x16, (x10)
bext x19, x19, x15
fcvt.l.d x19, f13, rmm
csrrs x18, fflags, x0
or x16, x14, x18
fsgnjx.s f18, f16, f15
csrrs x20, fflags, x0
sub x16, x18, x20
c.and x14, x13
li x12, 2415919065
amoadd.w.aqrl x19, x18, (x12)
li x11, 2415919035
amomin.d x20, x13, (x11)
fadd.d f16, f19, f15, rdn
csrrs x20, fflags, x0
fli.d f15, 0.375
csrrs x19, fflags, x0
min x19, x15, x17
li x9, 2415919048
amoswap.w.aq x14, x19, (x9)
fnmadd.d f17, f13, f19, f18, dyn
csrrs x20, fflags, x0
fleq.d x19, f17, f14
csrrs x15, fflags, x0
zext.h x14, x16
fnmadd.s f14, f19, f19, f20, rup
csrrs x19, fflags, x0
bclr x15, x14, x19
mulhu x13, x16, x13
sh2add x18, x15, x14
fadd.s f15, f14, f13, rup
csrrs x17, fflags, x0
ori x15, x13, -1601
li x11, 2415919035
c.sw x14, 16(x11)
fsgnjx.s f17, f19, f19
csrrs x15, fflags, x0
li x12, 2415919062
amomaxu.w.aq x15, x17, (x12)
sh2add x14, x15, x16
li x9, 2415919034
amomaxu.w.aq x19, x19, (x9)
fcvt.wu.s x16, f20, rtz
csrrs x19, fflags, x0
fdiv.d f17, f14, f13, rup
csrrs x17, fflags, x0
srli x19, x18, 28
li x10, 2415919043
amoswap.d x17, x20, (x10)
fclass.d x16, f17
csrrs x13, fflags, x0
li x8, 2415919061
amoadd.w.rl x20, x19, (x8)
feq.d x20, f13, f20
csrrs x20, fflags, x0
slli x13, x15, 59
fcvt.s.w f13, x20, rup
csrrs x14, fflags, x0
sh3add.uw x19, x15, x16
li x11, 2415919060
lb x16, 13(x11)
fleq.s x15, f15, f14
csrrs x18, fflags, x0
fsgnj.s f14, f17, f16
csrrs x16, fflags, x0
addiw x20, x17, 712
fdiv.d f13, f13, f16, rtz
csrrs x14, fflags, x0
fdiv.d f20, f16, f18, rmm
csrrs x15, fflags, x0
fltq.d x16, f13, f15
csrrs x14, fflags, x0
fcvt.lu.d x20, f16, dyn
csrrs x17, fflags, x0
fle.s x19, f20, f13
csrrs x13, fflags, x0
li x8, 2415919064
sw x16, 12(x8)
fsgnjn.s f20, f13, f18
csrrs x16, fflags, x0
min x18, x20, x19
li x12, 2415919041
sd x18, 0(x12)
fcvtmod.w.d x20, f15, rtz
csrrs x17, fflags, x0
fence.i
fsgnj.d f18, f19, f20
csrrs x20, fflags, x0
fmaxm.s f20, f19, f18
csrrs x20, fflags, x0
addi x16, x13, 1305
li x12, 2415919041
amoand.w.aqrl x13, x20, (x12)
fcvt.w.s x14, f14, dyn
csrrs x14, fflags, x0
fclass.s x18, f15
csrrs x16, fflags, x0
srai x17, x18, 18
fcvt.l.s x17, f18, rdn
csrrs x17, fflags, x0
li x9, 2415919058
c.sw x15, 12(x9)
li x9, 2415919059
amoand.w.rl x14, x13, (x9)
addiw x13, x19, 1791
fcvt.s.w f15, x20, dyn
csrrs x17, fflags, x0
fltq.s x18, f16, f13
csrrs x16, fflags, x0
li x9, 2415919047
flw f20, 6(x9)
csrrs x13, fflags, x0
li x18, 5459941709735943188
csrrs x14, time, x18
srlw x20, x20, x15
fsgnjn.d f18, f14, f20
csrrs x19, fflags, x0
li x11, 2415919039
c.sd x13, 8(x11)
flt.d x16, f20, f13
csrrs x15, fflags, x0
c.srai x13, 42
slli.uw x15, x14, 3
li x11, 2415919060
c.ld x14, 16(x11)
fadd.s f18, f17, f20, rup
csrrs x18, fflags, x0
li x2, 2415919064
c.sdsp x15, 8(sp)
li x2, 2415919041
c.ldsp x14, 8(sp)
srli x18, x14, 10
froundnx.s f15, f13, dyn
csrrs x17, fflags, x0
fadd.d f14, f14, f15, dyn
csrrs x20, fflags, x0
fmax.d f19, f13, f16
csrrs x17, fflags, x0
fnmadd.s f13, f18, f15, f16, rmm
csrrs x20, fflags, x0
csrrci x20, fcsr, 20
fmv.d.x f20, x13
csrrs x16, fflags, x0
c.ebreak
zext.h x19, x16
sub x20, x19, x15
fcvt.d.s f16, f15
csrrs x14, fflags, x0
fence.i
fcvt.s.d f19, f14, rmm
csrrs x15, fflags, x0
fsgnj.s f13, f17, f19
csrrs x15, fflags, x0
fround.s f15, f15, rne
csrrs x19, fflags, x0
fmax.s f19, f16, f13
csrrs x15, fflags, x0
li x10, 2415919071
ld x19, 16(x10)
clzw x17, x13
fsqrt.s f13, f13, rne
csrrs x16, fflags, x0
li x12, 2415919047
fsw f13, 13(x12)
csrrs x15, fflags, x0
fence i, ior
bset x16, x13, x16
li x10, 2415919060
lw x13, 0(x10)
li x8, 2415919048
c.lw x14, 4(x8)
remuw x20, x20, x18
cpopw x16, x17
c.srli x13, 35
sh1add x16, x20, x17
froundnx.d f13, f17, rdn
csrrs x20, fflags, x0
mulhsu x18, x14, x14
rem x13, x18, x15
fli.d f15, 0.4375
csrrs x18, fflags, x0
fsub.d f19, f17, f14, rdn
csrrs x19, fflags, x0
fence.i
fsgnjn.s f13, f19, f20
csrrs x18, fflags, x0
bclr x15, x19, x15
li x11, 2415919062
c.sw x14, 4(x11)
fmsub.s f18, f14, f15, f18, dyn
csrrs x16, fflags, x0
zext.h x13, x19
bexti x13, x14, 52
fdiv.d f18, f17, f14, rne
csrrs x17, fflags, x0
sh1add x19, x19, x14
srlw x20, x15, x16
c.addiw x16, -12
li x9, 2415919056
amoxor.d.aq x14, x15, (x9)
fsqrt.d f14, f20, rne
csrrs x15, fflags, x0
li x10, 2415919034
sw x19, 12(x10)
fmadd.d f16, f18, f20, f14, rup
csrrs x15, fflags, x0
srliw x14, x20, 2
fence ir, or
li x9, 2415919034
amominu.w.aqrl x14, x17, (x9)
remuw x19, x14, x18
add x16, x13, x15
fround.s f19, f14, rmm
csrrs x17, fflags, x0
li x12, 2415919042
lbu x18, 6(x12)
fle.d x20, f16, f18
csrrs x17, fflags, x0
fminm.s f17, f19, f16
csrrs x18, fflags, x0
or x18, x13, x16
sub x13, x16, x16
or x16, x13, x19
c.li x15, 1
bclri x20, x20, 58
ctz x17, x16
li x19, 5138224511007098178
csrrw x18, time, x19
li x12, 2415919060
amomax.w.aqrl x17, x18, (x12)
fmsub.d f20, f14, f20, f17, rmm
csrrs x13, fflags, x0
srliw x14, x19, 12
fence.i
feq.d x20, f13, f14
csrrs x18, fflags, x0
fcvt.w.d x20, f14, rup
csrrs x17, fflags, x0
fminm.d f20, f17, f20
csrrs x20, fflags, x0
slliw x20, x13, 4
sh2add.uw x20, x18, x15
maxu x20, x14, x15
fcvt.d.lu f16, x16, rne
csrrs x18, fflags, x0
sh1add x18, x20, x20
andi x14, x19, -581
fmsub.s f19, f19, f15, f19, dyn
csrrs x16, fflags, x0
li x9, 2415919063
amoor.d.aqrl x18, x20, (x9)
fmv.x.w x16, f18
csrrs x19, fflags, x0
slti x13, x19, -2004
flt.d x17, f15, f17
csrrs x20, fflags, x0
li x9, 2415919071
amomax.w x17, x19, (x9)
maxu x14, x14, x17
li x10, 2415919039
lw x19, 8(x10)
fence.tso
min x17, x19, x19
sraiw x20, x17, 13
sraiw x17, x16, 11
fround.s f13, f16, rdn
csrrs x15, fflags, x0
slt x17, x16, x20
bset x17, x16, x20
li x9, 2415919045
fld f15, 0(x9)
csrrs x18, fflags, x0
fnmsub.s f14, f20, f16, f14, rmm
csrrs x18, fflags, x0
c.addiw x17, 14
srli x19, x16, 6
li x11, 2415919064
amomaxu.w.aq x13, x14, (x11)
fmadd.d f17, f16, f17, f19, dyn
csrrs x17, fflags, x0
feq.d x18, f17, f14
csrrs x14, fflags, x0
fleq.d x13, f17, f16
csrrs x20, fflags, x0
flt.d x14, f20, f20
csrrs x16, fflags, x0
bexti x14, x19, 50
li x12, 2415919037
sw x14, 11(x12)
li x11, 2415919062
lwu x13, 7(x11)
divu x16, x16, x15
fcvt.d.w f18, x20
csrrs x18, fflags, x0
andi x19, x13, -74
fnmadd.d f14, f20, f19, f15, dyn
csrrs x18, fflags, x0
fcvt.w.s x16, f15, rup
csrrs x20, fflags, x0
li x9, 2415919038
amoand.w.aqrl x14, x13, (x9)
fence r, r
c.mv x14, x13
li x9, 2415919034
amomax.d x15, x15, (x9)
mulhsu x20, x16, x15
fmsub.d f14, f19, f14, f16, dyn
csrrs x16, fflags, x0
fmadd.d f13, f17, f16, f20, rmm
csrrs x18, fflags, x0
li x8, 2415919071
amominu.d.rl x19, x16, (x8)
li x11, 2415919072
lb x18, 3(x11)
clz x15, x16
li x12, 2415919046
fld f13, 3(x12)
csrrs x18, fflags, x0
fence.i
fminm.s f17, f18, f13
csrrs x17, fflags, x0
li x11, 2415919071
amomax.d.aqrl x13, x16, (x11)
c.nop
li x8, 2415919060
lwu x15, 0(x8)
li x8, 2415919067
lhu x15, 3(x8)
srlw x18, x18, x19
addw x17, x20, x15
fmsub.d f17, f15, f19, f19, dyn
csrrs x19, fflags, x0
csrrci x14, cycle, 4
c.slli x19, 17
cpopw x19, x18
div x19, x20, x13
c.mv x19, x18
fcvt.s.lu f19, x17, dyn
csrrs x15, fflags, x0
slliw x15, x18, 27
fsgnjn.s f17, f13, f18
csrrs x20, fflags, x0
fmadd.s f16, f13, f19, f14, rdn
csrrs x16, fflags, x0
fle.s x14, f15, f15
csrrs x14, fflags, x0
fmadd.s f16, f15, f19, f19, rne
csrrs x17, fflags, x0
li x12, 2415919067
amoxor.d.rl x19, x17, (x12)
fltq.d x20, f19, f19
csrrs x14, fflags, x0
sh2add.uw x17, x16, x19
froundnx.s f15, f14, rtz
csrrs x20, fflags, x0
fcvt.l.d x17, f14, rmm
csrrs x17, fflags, x0
fsub.s f16, f15, f13, rtz
csrrs x13, fflags, x0
sraiw x13, x15, 15
c.nop
li x8, 2415919049
amomin.w x19, x20, (x8)
li x8, 2415919070
amoand.w.aq x17, x17, (x8)
li x9, 2415919067
amoxor.d x13, x13, (x9)
fdiv.s f20, f13, f20, rdn
csrrs x16, fflags, x0
li x12, 2415919046
amominu.w x15, x14, (x12)
feq.d x19, f19, f16
csrrs x18, fflags, x0
fmin.s f19, f14, f18
csrrs x16, fflags, x0
divuw x16, x18, x15
li x12, 2415919037
lw x20, 12(x12)
srai x15, x14, 58
c.addiw x17, 19
c.nop
fltq.s x16, f14, f16
csrrs x13, fflags, x0
li x2, 2415919036
c.sdsp x14, 16(sp)
li x2, 2415919049
c.sdsp x15, 8(sp)
fle.s x19, f15, f17
csrrs x13, fflags, x0
li x11, 2415919054
ld x16, 3(x11)
fclass.s x13, f19
csrrs x19, fflags, x0
fmin.d f13, f16, f17
csrrs x17, fflags, x0
c.nop
c.sub x13, x13
froundnx.s f15, f20, rmm
csrrs x17, fflags, x0
li x8, 2415919049
c.sd x14, 0(x8)
fsub.s f15, f16, f15, dyn
csrrs x16, fflags, x0
li x10, 2415919046
ld x18, 10(x10)
fsub.d f15, f15, f13, dyn
csrrs x17, fflags, x0
srl x17, x15, x19
c.addiw x14, 30
li x11, 2415919053
amominu.w x18, x19, (x11)
and x19, x20, x18
li x2, 2415919065
c.swsp x20, 0(sp)
fclass.s x18, f14
csrrs x17, fflags, x0
fcvt.wu.d x19, f14, dyn
csrrs x20, fflags, x0
bseti x17, x19, 48
c.sub x13, x13
rem x20, x15, x13
li x2, 2415919047
c.sdsp x20, 16(sp)
fmsub.d f20, f13, f19, f16, dyn
csrrs x17, fflags, x0
srli x18, x17, 43
c.and x13, x13
fmin.d f15, f19, f15
csrrs x18, fflags, x0
clzw x17, x14
sraiw x20, x20, 21
li x9, 2415919049
flw f14, 10(x9)
csrrs x16, fflags, x0
li x9, 2415919069
sd x19, 0(x9)
fcvt.s.d f15, f16, rdn
csrrs x13, fflags, x0
sext.b x18, x20
binvi x18, x19, 23
addiw x14, x16, 1225
cpopw x16, x20
fmin.d f20, f16, f14
csrrs x13, fflags, x0
li x8, 2415919046
lhu x18, 15(x8)
li x8, 2415919053
amoadd.w.aqrl x20, x19, (x8)
fcvt.wu.s x13, f20, rup
csrrs x13, fflags, x0
li x12, 2415919053
amominu.w x20, x13, (x12)
rem x18, x18, x14
fmadd.d f16, f17, f17, f20, rtz
csrrs x14, fflags, x0
fsgnj.s f13, f19, f18
csrrs x15, fflags, x0
flt.d x18, f15, f13
csrrs x18, fflags, x0
lui x18, 417792
feq.d x15, f16, f17
csrrs x18, fflags, x0
li x10, 2415919038
sw x20, 13(x10)
csrrwi x17, dcsr, 23
sra x14, x20, x20
li x10, 2415919068
amoswap.w.aqrl x14, x17, (x10)
c.add x20, x13
mulw x13, x18, x13
c.add x15, x17
and x14, x18, x17
li x8, 2415919065
amominu.d.rl x15, x16, (x8)
div x16, x20, x19
fsgnj.d f16, f17, f15
csrrs x20, fflags, x0
fleq.d x14, f18, f13
csrrs x14, fflags, x0
fsqrt.s f16, f20, rup
csrrs x17, fflags, x0
bclri x13, x15, 27
li x10, 2415919072
amoadd.w.aqrl x16, x17, (x10)
fcvt.l.s x19, f16, rdn
csrrs x13, fflags, x0
fcvt.s.wu f19, x14, rne
csrrs x14, fflags, x0
fence.i
li x11, 2415919060
sh x19, 16(x11)
c.srli x13, 14
fsgnj.d f19, f17, f13
csrrs x17, fflags, x0
cpopw x13, x17
fminm.d f17, f18, f14
csrrs x16, fflags, x0
bexti x13, x15, 41
sh1add.uw x17, x20, x17
cpop x16, x20
srliw x18, x17, 4
fcvt.s.wu f17, x13, rne
csrrs x19, fflags, x0
fmul.d f17, f13, f14, rmm
csrrs x20, fflags, x0
bset x13, x18, x15
c.slli x20, 61
fsub.s f14, f15, f19, dyn
csrrs x19, fflags, x0
fcvt.l.d x16, f20, rne
csrrs x20, fflags, x0
li x8, 2415919052
amominu.w.aq x15, x15, (x8)
c.and x14, x14
li x9, 2415919053
amomaxu.w.aqrl x16, x19, (x9)
clz x15, x14
slti x20, x16, 682
slli.uw x15, x18, 19
fle.s x14, f16, f16
csrrs x20, fflags, x0
slti x15, x13, 1202
divw x18, x18, x15
srliw x14, x16, 8
li x8, 2415919042
fsd f18, 12(x8)
csrrs x18, fflags, x0
xori x20, x20, 1641
c.andi x14, 10
li x11, 2415919071
amoxor.w x17, x20, (x11)
fcvt.w.d x16, f20, dyn
csrrs x19, fflags, x0
fle.d x20, f17, f18
csrrs x14, fflags, x0
orc.b x19, x18
fcvt.w.d x13, f18, rup
csrrs x16, fflags, x0
c.xor x13, x14
fmsub.s f16, f14, f17, f20, rmm
csrrs x13, fflags, x0
fcvtmod.w.d x19, f19, rtz
csrrs x16, fflags, x0
fence.i
lui x14, 995328
fadd.s f14, f18, f18, rtz
csrrs x16, fflags, x0
fence.i
orc.b x20, x16
mulw x14, x15, x17
li x8, 2415919049
lhu x15, 12(x8)
cpop x19, x17
bext x19, x20, x18
fle.d x19, f16, f20
csrrs x17, fflags, x0
fnmadd.s f19, f13, f19, f13, rne
csrrs x18, fflags, x0
and x15, x15, x15
li x11, 2415919043
lhu x13, 11(x11)
cpopw x19, x16
li x9, 2415919049
lw x18, 14(x9)
fence.i
fsqrt.s f18, f13, rtz
csrrs x17, fflags, x0
li x11, 2415919058
lh x19, 4(x11)
c.subw x13, x13
fltq.d x19, f17, f17
csrrs x19, fflags, x0
or x18, x13, x14
fsub.s f18, f15, f16, dyn
csrrs x20, fflags, x0
fence.i
c.sub x13, x15
li x9, 2415919032
amoand.w.rl x17, x13, (x9)
fcvt.d.s f20, f15
csrrs x13, fflags, x0
fsqrt.s f15, f15, dyn
csrrs x15, fflags, x0
fadd.s f16, f13, f20, rdn
csrrs x15, fflags, x0
orc.b x14, x20
li x12, 2415919062
amoadd.w x15, x16, (x12)
li x16, 119
csrrs x15, fcsr, x16
c.and x15, x13
sltiu x18, x13, 1456
fmv.w.x f20, x14
csrrs x14, fflags, x0
slt x16, x13, x18
slt x14, x15, x15
fminm.d f15, f17, f19
csrrs x18, fflags, x0
ctzw x18, x13
sh2add x19, x16, x19
addiw x20, x13, 34
li x9, 2415919043
amominu.d.aq x20, x15, (x9)
sh3add x19, x18, x15
sh3add.uw x15, x17, x14
slti x18, x17, -1847
fcvt.w.d x19, f16, dyn
csrrs x14, fflags, x0
fleq.s x17, f15, f16
csrrs x18, fflags, x0
sh2add x14, x19, x13
slliw x13, x19, 8
andi x20, x15, -691
fmaxm.s f14, f20, f14
csrrs x13, fflags, x0
fmaxm.d f15, f14, f18
csrrs x14, fflags, x0
clzw x13, x15
fcvt.wu.s x14, f19, dyn
csrrs x15, fflags, x0
c.or x13, x15
c.subw x13, x15
c.andi x15, 21
or x19, x19, x20
fence.i
bext x17, x14, x20
mulhu x19, x17, x16
cpop x14, x15
li x9, 2415919037
sh x18, 10(x9)
c.mv x15, x19
bext x20, x18, x16
li x10, 2415919064
sb x14, 9(x10)
fmax.d f17, f17, f13
csrrs x14, fflags, x0
srlw x17, x18, x15
li x8, 2415919068
fsw f13, 15(x8)
csrrs x16, fflags, x0
fadd.d f13, f13, f18, dyn
csrrs x14, fflags, x0
fltq.d x14, f19, f13
csrrs x15, fflags, x0
c.andi x14, -23
c.nop
binv x13, x20, x19
bext x13, x16, x18
li x10, 2415919063
sd x14, 15(x10)
xor x17, x17, x16
sraw x13, x15, x20
fence.i
li x12, 2415919057
c.sd x13, 8(x12)
slt x20, x18, x13
c.addiw x17, 22
fence.i
fli.s f15, 0x1.0p-3
csrrs x13, fflags, x0
fsgnjx.d f13, f15, f16
csrrs x18, fflags, x0
fleq.s x20, f20, f20
csrrs x17, fflags, x0
fli.d f14, -1.0
csrrs x18, fflags, x0
divuw x13, x17, x17
fcvt.d.l f16, x20, dyn
csrrs x16, fflags, x0
c.addi x13, -11
cpopw x17, x13
li x12, 2415919040
c.ld x13, 8(x12)
srliw x20, x16, 4
sub x18, x16, x14
ctzw x20, x14
bseti x20, x17, 18
remuw x15, x18, x17
mulhsu x16, x16, x18
fcvt.d.lu f13, x17, rdn
csrrs x16, fflags, x0
csrrsi x15, cycle, 10
li x12, 2415919040
amominu.w.aq x17, x16, (x12)
fclass.s x16, f13
csrrs x16, fflags, x0
fnmadd.s f16, f17, f18, f18, dyn
csrrs x15, fflags, x0
li x11, 2415919054
ld x19, 8(x11)
sh1add.uw x15, x14, x17
fclass.d x13, f19
csrrs x15, fflags, x0
fmax.s f19, f17, f17
csrrs x13, fflags, x0
div x17, x14, x15
xori x14, x20, 1645
li x11, 2415919069
c.ld x14, 8(x11)
li x18, 7327451475403427375
csrrs x17, instret, x18
li x9, 2415919064
amoand.d.aq x18, x14, (x9)
clzw x18, x14
li x10, 2415919072
c.sw x13, 16(x10)
fcvt.d.w f14, x18
csrrs x19, fflags, x0
li x2, 2415919047
c.lwsp x19, 12(sp)
clz x14, x15
fsgnj.d f18, f15, f13
csrrs x15, fflags, x0
srliw x18, x15, 25
sh1add.uw x20, x17, x13
mulhsu x19, x14, x15
c.and x14, x15
li x2, 2415919045
c.lwsp x20, 0(sp)
c.add x14, x14
li x12, 2415919057
lbu x13, 13(x12)
sext.h x18, x20
mulw x17, x20, x15
remuw x14, x17, x20
flt.d x13, f13, f14
csrrs x13, fflags, x0
bseti x17, x18, 20
divuw x13, x15, x16
fmadd.s f19, f20, f18, f15, rup
csrrs x20, fflags, x0
subw x15, x13, x20
fnmsub.d f19, f13, f18, f20, dyn
csrrs x16, fflags, x0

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