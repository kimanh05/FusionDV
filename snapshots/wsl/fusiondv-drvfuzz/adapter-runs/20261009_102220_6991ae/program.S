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
li x13, 0x84cba062a2c0ed0e
li x14, 0xf8b0b1f98dcffd36
li x15, 0x3b849bb7e8726606
li x16, 0x96d0c4d23657a45d
li x17, 0x5b43cc1e7b3d4d2d
li x18, 0x9ac268bf81df71a6
li x19, 0xd6ebd39d9665e205
li x20, 0xe9a3b70fd6dca96f
li x8, 0x11cb86e0949fef15
fmv.d.x f13, x8
li x8, 0x351b1900dbf7f0cc
fmv.d.x f14, x8
li x8, 0xf54c7af61b4c0ac3
fmv.d.x f15, x8
li x8, 0x8f1532a109b2bfac
fmv.d.x f16, x8
li x8, 0x710f59637fd18c59
fmv.d.x f17, x8
li x8, 0x10af403087bf49e0
fmv.d.x f18, x8
li x8, 0x8b8e4c7b68b0fc6e
fmv.d.x f19, x8
li x8, 0x7d37ce1b4d874046
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c2dc9c0106972cf
sd x10, 0(x9)
li x10, 0x357de6299e4674dc
sd x10, 8(x9)
li x10, 0x20f3ebe372196664
sd x10, 16(x9)
li x10, 0xc06c03e4756b83df
sd x10, 24(x9)
li x10, 0xbe8261d41e7bcdc
sd x10, 32(x9)
li x10, 0xb6265caf1323727e
sd x10, 40(x9)
li x10, 0x3e7973bf6b9d93e
sd x10, 48(x9)
li x10, 0x5848b9f6f0de02cd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmin.d f18, f16, f13
csrrs x16, fflags, x0
fsgnj.s f14, f14, f17
csrrs x18, fflags, x0
fcvt.d.w f19, x16
csrrs x13, fflags, x0
li x8, 2415919066
c.sw x15, 4(x8)
li x9, 2415919043
amoand.d x20, x16, (x9)
fcvt.d.wu f16, x13
csrrs x15, fflags, x0
add.uw x18, x13, x16
lui x16, 913408
sext.b x16, x13
sraiw x19, x14, 4
li x9, 2415919058
c.lw x14, 0(x9)
mulh x16, x15, x19
li x9, 2415919037
sd x17, 10(x9)
fleq.s x16, f18, f19
csrrs x15, fflags, x0
clz x13, x13
li x11, 2415919041
amoswap.d.rl x13, x14, (x11)
add.uw x18, x13, x16
fltq.s x17, f19, f20
csrrs x15, fflags, x0
li x2, 2415919065
c.ldsp x14, 0(sp)
fence.i
sext.h x20, x16
fclass.d x19, f14
csrrs x13, fflags, x0
fcvt.s.l f20, x15, dyn
csrrs x17, fflags, x0
li x10, 2415919072
sb x15, 9(x10)
fmsub.d f19, f19, f16, f17, rmm
csrrs x20, fflags, x0
bext x17, x20, x14
c.andi x14, -10
fence.i
fence.i
li x2, 2415919048
c.lwsp x19, 0(sp)
c.add x15, x13
bexti x14, x15, 34
li x10, 2415919037
ld x16, 2(x10)
li x11, 2415919044
amoxor.d x19, x14, (x11)
li x8, 2415919048
amoadd.w x18, x14, (x8)
fcvt.wu.d x17, f13, dyn
csrrs x18, fflags, x0
mulhu x13, x16, x15
bseti x20, x16, 34
sh2add x14, x14, x16
c.or x15, x14
li x11, 2415919072
amoadd.d x20, x17, (x11)
fsgnjn.d f15, f14, f20
csrrs x19, fflags, x0
li x10, 2415919036
lw x15, 11(x10)
fence.i
divw x19, x19, x15
c.and x15, x15
clzw x18, x18
fcvt.s.lu f20, x20, rdn
csrrs x19, fflags, x0
c.nop
li x9, 2415919034
lb x20, 12(x9)
fsgnjn.d f16, f15, f13
csrrs x16, fflags, x0
fence.i
srliw x13, x17, 11
fmadd.s f14, f20, f17, f14, dyn
csrrs x13, fflags, x0
fsub.s f18, f19, f20, rne
csrrs x17, fflags, x0
fcvt.d.w f19, x18
csrrs x18, fflags, x0
binv x16, x18, x16
subw x15, x16, x16
fdiv.d f15, f20, f14, rdn
csrrs x14, fflags, x0
fmin.d f16, f18, f18
csrrs x14, fflags, x0
addiw x20, x16, 313
remw x13, x19, x13
c.lui x16, 0xffff6
froundnx.s f14, f19, rne
csrrs x15, fflags, x0
fmadd.s f16, f17, f17, f19, rup
csrrs x16, fflags, x0
fnmadd.s f20, f14, f16, f15, rup
csrrs x15, fflags, x0
li x12, 2415919053
amoand.w.rl x20, x14, (x12)
fcvt.d.w f15, x17
csrrs x14, fflags, x0
fsgnj.s f16, f14, f19
csrrs x14, fflags, x0
slliw x15, x17, 1
fsgnjn.d f16, f19, f13
csrrs x17, fflags, x0
fcvt.wu.d x16, f13, rne
csrrs x20, fflags, x0
sh2add x15, x16, x18
fcvt.s.d f18, f17, dyn
csrrs x19, fflags, x0
slli x15, x13, 32
fle.s x20, f19, f16
csrrs x15, fflags, x0
and x20, x16, x17
fcvt.d.l f18, x20, dyn
csrrs x17, fflags, x0
c.mv x19, x13
binv x20, x20, x13
divu x17, x18, x15
li x11, 2415919060
amomax.d.aqrl x17, x13, (x11)
mulh x19, x19, x18
clz x18, x20
li x10, 2415919051
amoadd.d.aqrl x17, x20, (x10)
c.lui x14, 0xfffe7
sh3add.uw x18, x14, x14
li x12, 2415919047
amoswap.w.aqrl x14, x20, (x12)
and x18, x19, x17
clzw x17, x16
fltq.s x16, f18, f19
csrrs x17, fflags, x0
fsub.d f16, f15, f17, rup
csrrs x16, fflags, x0
addiw x17, x20, 273
fnmadd.s f15, f14, f14, f16, rmm
csrrs x16, fflags, x0
ctz x15, x13
fcvt.wu.s x13, f16, dyn
csrrs x19, fflags, x0
fmv.w.x f18, x14
csrrs x14, fflags, x0
li x8, 2415919059
amoand.w x13, x14, (x8)
li x8, 2415919059
amoxor.d.aqrl x14, x16, (x8)
add.uw x17, x15, x15
li x9, 2415919072
amomax.w.aqrl x20, x14, (x9)
li x12, 2415919052
amoor.d.aqrl x17, x15, (x12)
addw x14, x20, x17
minu x15, x20, x17
slliw x20, x20, 21
c.ebreak
li x12, 2415919042
fsw f19, 6(x12)
csrrs x18, fflags, x0
fli.d f16, 0x1.0p-8
csrrs x15, fflags, x0
fmin.s f15, f18, f14
csrrs x18, fflags, x0
sraw x13, x14, x14
bseti x14, x13, 37
c.srli x14, 46
remuw x18, x20, x17
fmul.d f19, f20, f18, rtz
csrrs x15, fflags, x0
li x9, 2415919055
amoand.w.rl x18, x18, (x9)
fmv.w.x f16, x15
csrrs x13, fflags, x0
sllw x18, x20, x19
li x10, 2415919062
amomax.d.aq x14, x16, (x10)
li x2, 2415919072
c.lwsp x19, 16(sp)
bexti x17, x13, 31
bseti x14, x15, 36
fclass.d x17, f20
csrrs x19, fflags, x0
fleq.s x17, f20, f17
csrrs x13, fflags, x0
orc.b x16, x16
c.addi x19, -6
fli.s f13, 4.0
csrrs x20, fflags, x0
li x9, 2415919047
c.sw x14, 8(x9)
addi x19, x20, 1670
fmadd.s f17, f16, f18, f15, dyn
csrrs x20, fflags, x0
fcvt.l.d x15, f20, dyn
csrrs x13, fflags, x0
add.uw x16, x20, x14
feq.s x18, f13, f20
csrrs x17, fflags, x0
li x9, 2415919042
sh x15, 15(x9)
fcvt.s.wu f16, x16, dyn
csrrs x20, fflags, x0
li x9, 2415919037
amomaxu.d x13, x16, (x9)
fround.s f17, f19, rmm
csrrs x20, fflags, x0
ctz x19, x14
add x19, x14, x20
bext x16, x14, x15
fdiv.d f13, f16, f19, rne
csrrs x16, fflags, x0
fclass.d x18, f18
csrrs x13, fflags, x0
srlw x19, x17, x13
max x19, x18, x16
fround.s f16, f15, dyn
csrrs x20, fflags, x0
fmadd.d f14, f17, f19, f18, rmm
csrrs x19, fflags, x0
fmaxm.s f19, f18, f17
csrrs x18, fflags, x0
sh3add x18, x17, x16
li x9, 2415919057
sh x17, 10(x9)
sh2add.uw x20, x15, x19
srai x20, x13, 32
fence.i
bexti x15, x14, 6
li x2, 2415919033
c.ldsp x13, 0(sp)
or x16, x18, x16
fcvt.s.l f16, x15, dyn
csrrs x16, fflags, x0
sh1add.uw x18, x18, x16
slt x18, x13, x13
li x9, 2415919048
sd x20, 7(x9)
li x11, 2415919053
amoor.w x18, x17, (x11)
divuw x18, x14, x19
fle.d x13, f13, f16
csrrs x18, fflags, x0
froundnx.d f15, f20, rdn
csrrs x16, fflags, x0
fminm.d f13, f19, f15
csrrs x16, fflags, x0
li x12, 2415919032
amoswap.d.aqrl x16, x17, (x12)
fsgnj.d f19, f13, f14
csrrs x17, fflags, x0
c.addi x16, 17
li x11, 2415919072
fld f13, 5(x11)
csrrs x19, fflags, x0
fdiv.d f16, f18, f18, rup
csrrs x17, fflags, x0
fsub.s f20, f18, f15, rmm
csrrs x18, fflags, x0
li x12, 2415919045
c.lw x15, 0(x12)
c.srai x13, 17
cpopw x18, x19
fcvt.d.l f15, x14, rtz
csrrs x17, fflags, x0
li x9, 2415919066
lbu x14, 0(x9)
li x15, -1013021577576591126
csrrc x19, dscratch0, x15
li x2, 2415919035
c.swsp x16, 0(sp)
li x11, 2415919036
amominu.d.aqrl x13, x13, (x11)
li x11, 2415919049
sb x20, 13(x11)
sra x16, x15, x13
fcvt.lu.d x13, f16, rtz
csrrs x19, fflags, x0
li x11, 2415919047
amoand.w.aqrl x17, x18, (x11)
fcvt.w.s x18, f15, rup
csrrs x13, fflags, x0
li x9, 2415919050
amoadd.d x13, x17, (x9)
li x9, 2415919047
amominu.w.rl x17, x18, (x9)
clzw x18, x16
li x12, 2415919041
ld x20, 6(x12)
li x8, 2415919045
lw x16, 6(x8)
li x8, 2415919061
amomax.d.aq x16, x17, (x8)
add x14, x19, x18
fsqrt.s f15, f14, dyn
csrrs x16, fflags, x0
fsgnj.s f19, f20, f17
csrrs x20, fflags, x0
mulhu x16, x13, x16
fclass.s x18, f20
csrrs x15, fflags, x0
fsub.d f14, f17, f14, rdn
csrrs x13, fflags, x0
fli.s f19, 2.0
csrrs x17, fflags, x0
fence.i
maxu x19, x18, x16
c.addi16sp sp, 16
fadd.d f16, f20, f14, dyn
csrrs x15, fflags, x0
sllw x17, x14, x15
li x9, 2415919070
amomaxu.w.rl x13, x16, (x9)
fmax.s f14, f16, f16
csrrs x17, fflags, x0
c.addi16sp sp, 16
li x8, 2415919060
sd x15, 5(x8)
fmadd.s f13, f18, f17, f14, dyn
csrrs x20, fflags, x0
fcvt.d.lu f17, x20, dyn
csrrs x17, fflags, x0
li x10, 2415919059
sw x18, 2(x10)
fnmadd.s f13, f18, f19, f16, rmm
csrrs x19, fflags, x0
li x12, 2415919069
lb x20, 11(x12)
fsgnjx.s f18, f17, f20
csrrs x20, fflags, x0
c.ebreak
fmadd.s f14, f17, f20, f17, rup
csrrs x17, fflags, x0
fltq.d x18, f16, f14
csrrs x18, fflags, x0
fcvt.w.d x18, f15, rdn
csrrs x19, fflags, x0
orc.b x19, x19
fmv.x.d x15, f19
csrrs x16, fflags, x0
addw x13, x20, x13
sltiu x13, x15, 1177
fnmadd.s f19, f20, f17, f18, rtz
csrrs x14, fflags, x0
bclr x17, x15, x15
fsgnj.s f18, f13, f16
csrrs x18, fflags, x0
c.nop
remw x17, x20, x19
sllw x18, x16, x15
li x9, 2415919049
amoadd.d.rl x16, x13, (x9)
fence.i
li x9, 2415919057
c.ld x15, 8(x9)
srli x14, x14, 35
li x12, 2415919055
amomax.w.aqrl x13, x19, (x12)
li x8, 2415919066
amoor.w.aqrl x15, x15, (x8)
li x8, 2415919061
c.sw x15, 8(x8)
c.andi x13, 25
xor x18, x20, x17
li x9, 2415919065
amoand.d.aqrl x16, x18, (x9)
fsub.s f18, f19, f17, rmm
csrrs x20, fflags, x0
fence.i
c.slli x13, 8
fnmadd.d f20, f14, f14, f15, dyn
csrrs x17, fflags, x0
fcvt.d.w f13, x13
csrrs x13, fflags, x0
li x11, 2415919047
amoand.d.rl x17, x13, (x11)
fmin.d f15, f15, f13
csrrs x17, fflags, x0
froundnx.s f14, f20, dyn
csrrs x14, fflags, x0
c.or x14, x13
max x16, x17, x17
slliw x14, x20, 23
li x10, 2415919071
amoxor.d.aqrl x15, x17, (x10)
fnmadd.d f20, f13, f14, f17, dyn
csrrs x19, fflags, x0
li x9, 2415919050
lw x15, 11(x9)
slli x14, x19, 8
li x2, 2415919043
c.sdsp x14, 16(sp)
fmin.d f13, f16, f16
csrrs x16, fflags, x0
clz x18, x13
sext.h x18, x20
c.and x14, x14
fmin.d f17, f17, f14
csrrs x14, fflags, x0
clz x17, x16
fcvt.s.w f17, x19, rtz
csrrs x17, fflags, x0
li x2, 2415919033
c.lwsp x13, 4(sp)
bext x13, x13, x20
fcvt.l.d x18, f17, dyn
csrrs x14, fflags, x0
li x12, 2415919070
amomaxu.w x13, x17, (x12)
fmax.d f16, f18, f14
csrrs x20, fflags, x0
fleq.d x15, f13, f13
csrrs x13, fflags, x0
fltq.d x20, f14, f17
csrrs x18, fflags, x0
li x11, 2415919066
amomax.d.aq x17, x17, (x11)
fsqrt.s f13, f16, rdn
csrrs x18, fflags, x0
fsub.d f19, f14, f16, rup
csrrs x18, fflags, x0
li x9, 2415919057
lh x16, 4(x9)
sub x18, x19, x16
li x10, 2415919036
flw f16, 14(x10)
csrrs x13, fflags, x0
xor x17, x18, x16
ori x20, x20, -1524
li x11, 2415919060
flw f20, 10(x11)
csrrs x20, fflags, x0
fdiv.s f15, f17, f15, rmm
csrrs x19, fflags, x0
bclri x16, x19, 24
rem x17, x18, x16
li x8, 2415919037
c.ld x13, 8(x8)
li x9, 2415919045
c.sd x13, 16(x9)
fsqrt.d f19, f19, dyn
csrrs x13, fflags, x0
li x8, 2415919038
amoswap.d.aqrl x19, x17, (x8)
fence.i
fcvt.d.w f17, x13
csrrs x14, fflags, x0
li x8, 2415919053
sh x16, 8(x8)
c.srli x14, 5
divw x18, x15, x17
fleq.s x16, f16, f16
csrrs x16, fflags, x0
divw x14, x17, x17
fmv.x.d x17, f16
csrrs x14, fflags, x0
c.srli x14, 8
subw x18, x17, x16
xor x15, x18, x13
fence iw, o
ctz x14, x14
fli.s f15, 2.0
csrrs x13, fflags, x0
li x2, 2415919037
c.lwsp x14, 12(sp)
remuw x14, x15, x14
bseti x19, x13, 7
fcvt.s.lu f18, x15, rup
csrrs x14, fflags, x0
mul x18, x16, x14
li x12, 2415919051
c.lw x14, 8(x12)
fround.d f15, f14, dyn
csrrs x14, fflags, x0
remuw x15, x17, x13
fence.i
divuw x13, x14, x15
li x11, 2415919069
amoswap.d.aqrl x13, x20, (x11)
li x8, 2415919052
amomaxu.w.rl x17, x17, (x8)
mulhsu x17, x16, x18
fle.d x16, f14, f15
csrrs x13, fflags, x0
li x20, 7790999691073491060
csrrw x20, time, x20
sh3add x15, x17, x13
li x14, -941934288825339871
csrrc x15, instret, x14
fcvt.s.w f14, x20, rne
csrrs x17, fflags, x0
srai x17, x13, 33
fence.i
fcvt.wu.d x15, f14, rdn
csrrs x14, fflags, x0
fcvt.d.l f16, x15, dyn
csrrs x15, fflags, x0
slli x15, x16, 15
c.andi x13, 19
fcvt.lu.d x18, f16, rtz
csrrs x16, fflags, x0
ori x19, x16, 1953
li x9, 2415919049
flw f13, 5(x9)
csrrs x16, fflags, x0
sh2add.uw x13, x14, x17
c.lui x20, 0xfffe9
li x11, 2415919047
fsd f13, 11(x11)
csrrs x14, fflags, x0
fence.i
li x8, 2415919065
lw x16, 15(x8)
fsgnjx.s f13, f20, f17
csrrs x16, fflags, x0
fsgnjn.s f18, f20, f18
csrrs x17, fflags, x0
fence.i
fdiv.s f13, f16, f16, rtz
csrrs x15, fflags, x0
li x9, 2415919046
c.sw x13, 8(x9)
mulw x15, x13, x14
fdiv.d f18, f16, f20, dyn
csrrs x17, fflags, x0
flt.d x15, f18, f13
csrrs x15, fflags, x0
li x10, 2415919057
amoor.w.aqrl x15, x18, (x10)
xor x18, x19, x14
c.srli x15, 4
fmin.d f20, f20, f13
csrrs x17, fflags, x0
c.xor x15, x14
li x10, 2415919032
fsw f16, 2(x10)
csrrs x13, fflags, x0
froundnx.s f13, f15, dyn
csrrs x16, fflags, x0
c.andi x14, 19
fnmsub.s f15, f17, f16, f13, dyn
csrrs x17, fflags, x0
min x19, x13, x20
c.lui x19, 0x4
sh1add x14, x16, x20
mulh x16, x15, x16
li x10, 2415919065
lh x17, 11(x10)
maxu x16, x19, x20
fmv.x.w x14, f15
csrrs x15, fflags, x0
li x10, 2415919055
amoadd.d.rl x20, x13, (x10)
orc.b x19, x18
fltq.d x20, f17, f15
csrrs x20, fflags, x0
fcvt.s.l f15, x16, dyn
csrrs x18, fflags, x0
fcvt.d.s f20, f19
csrrs x17, fflags, x0
li x9, 2415919044
fld f18, 0(x9)
csrrs x14, fflags, x0
or x19, x16, x19
froundnx.d f19, f18, rtz
csrrs x17, fflags, x0
fround.d f15, f19, rne
csrrs x15, fflags, x0
li x10, 2415919035
c.lw x13, 4(x10)
c.addi x19, -17
fence.i
li x8, 2415919070
sh x13, 16(x8)
sh1add x15, x20, x17
fcvt.d.lu f18, x20, dyn
csrrs x20, fflags, x0
li x12, 2415919037
amoand.w x13, x19, (x12)
fence irw, iorw
li x2, 2415919035
c.lwsp x20, 0(sp)
fmax.d f13, f19, f13
csrrs x14, fflags, x0
fence.tso
c.xor x13, x13
fence.i
c.mv x13, x14
addiw x19, x14, 1412
mulhsu x15, x15, x15
li x12, 2415919047
lh x15, 7(x12)
fadd.s f17, f17, f13, rne
csrrs x17, fflags, x0
fmin.s f15, f14, f15
csrrs x14, fflags, x0
sub x13, x18, x13
fmv.d.x f14, x13
csrrs x18, fflags, x0
fmadd.d f13, f16, f15, f14, rmm
csrrs x15, fflags, x0
li x11, 2415919063
fsd f15, 9(x11)
csrrs x19, fflags, x0
fence.i
fmsub.s f17, f14, f13, f13, rup
csrrs x20, fflags, x0
fence irw, w
sllw x16, x19, x15
fmsub.s f18, f17, f18, f19, rdn
csrrs x19, fflags, x0
slt x14, x14, x16
li x8, 2415919033
sw x20, 13(x8)
fnmsub.s f13, f17, f13, f15, rne
csrrs x17, fflags, x0
c.li x14, -32
fle.s x20, f13, f18
csrrs x15, fflags, x0
fmv.x.d x14, f18
csrrs x16, fflags, x0
li x12, 2415919048
c.ld x14, 16(x12)
fround.s f16, f14, rmm
csrrs x20, fflags, x0
fmaxm.d f16, f19, f16
csrrs x15, fflags, x0
cpop x18, x19
li x8, 2415919041
sd x19, 12(x8)
froundnx.d f20, f17, dyn
csrrs x18, fflags, x0
slli x13, x15, 3
li x12, 2415919069
ld x13, 13(x12)
li x11, 2415919037
amomaxu.w.aqrl x13, x15, (x11)
fsgnjx.s f16, f18, f19
csrrs x16, fflags, x0
li x8, 2415919044
sb x16, 0(x8)
rem x14, x18, x14
flt.s x17, f19, f13
csrrs x14, fflags, x0
li x10, 2415919039
lw x13, 4(x10)
slliw x17, x19, 27
slli.uw x15, x20, 6
sh1add.uw x17, x15, x19
fcvt.wu.d x15, f16, rtz
csrrs x20, fflags, x0
sh2add x20, x13, x20
fcvt.l.d x19, f13, dyn
csrrs x19, fflags, x0
max x14, x15, x14
srliw x15, x14, 20
bseti x16, x17, 58
addw x19, x15, x20
fltq.d x14, f17, f19
csrrs x13, fflags, x0
li x2, 2415919038
c.swsp x15, 0(sp)
slli.uw x17, x13, 59
fclass.d x20, f13
csrrs x17, fflags, x0
div x14, x20, x15
li x12, 2415919045
amoxor.w.aq x14, x13, (x12)
binvi x14, x13, 59
bclri x19, x19, 50
flt.d x14, f15, f19
csrrs x13, fflags, x0
mulh x14, x15, x13
fmsub.s f20, f17, f19, f13, rup
csrrs x17, fflags, x0
divw x17, x17, x13
fadd.d f15, f16, f15, dyn
csrrs x13, fflags, x0
c.slli x16, 61
fcvt.s.w f19, x14, rtz
csrrs x15, fflags, x0
li x2, 2415919042
c.ldsp x20, 16(sp)
fcvt.l.s x17, f18, dyn
csrrs x17, fflags, x0
sra x20, x13, x20
cpop x13, x14
andi x13, x19, -1737
maxu x13, x20, x15
fcvt.wu.s x15, f13, rup
csrrs x13, fflags, x0
sraiw x16, x15, 22
fcvt.d.wu f18, x18
csrrs x20, fflags, x0
li x10, 2415919040
amoxor.d x13, x19, (x10)
bclri x17, x17, 11
fcvt.d.l f20, x15, rdn
csrrs x17, fflags, x0
sh2add x18, x20, x17
maxu x18, x17, x16
fnmadd.s f19, f15, f20, f15, dyn
csrrs x16, fflags, x0
cpopw x13, x19
fclass.d x16, f18
csrrs x15, fflags, x0
li x12, 2415919071
ld x20, 2(x12)
fcvt.d.s f15, f19
csrrs x20, fflags, x0
add x15, x16, x14
li x11, 2415919056
amoand.w.rl x16, x14, (x11)
fmadd.s f18, f18, f20, f13, rup
csrrs x15, fflags, x0
fli.d f15, 0.75
csrrs x19, fflags, x0
fcvt.s.lu f14, x13, dyn
csrrs x19, fflags, x0
fcvt.wu.s x16, f15, rup
csrrs x17, fflags, x0
fnmsub.s f20, f17, f17, f19, rup
csrrs x16, fflags, x0
fnmsub.d f18, f16, f14, f19, rmm
csrrs x20, fflags, x0
fcvt.l.s x16, f19, rup
csrrs x16, fflags, x0
li x8, 2415919067
lwu x13, 11(x8)
li x2, 2415919050
c.swsp x20, 16(sp)
addw x16, x17, x16
addi x14, x16, 807
fmax.s f17, f15, f14
csrrs x16, fflags, x0
fclass.d x18, f19
csrrs x14, fflags, x0
fcvt.w.s x17, f20, rne
csrrs x17, fflags, x0
bclr x15, x14, x17
li x10, 2415919044
c.lw x15, 0(x10)
sraw x17, x14, x14
c.lui x16, 0x15
fdiv.d f14, f16, f14, dyn
csrrs x15, fflags, x0
rem x20, x15, x15
c.addiw x16, -32
froundnx.d f19, f20, dyn
csrrs x13, fflags, x0
srai x18, x16, 55
fsgnj.d f15, f18, f20
csrrs x18, fflags, x0
clzw x13, x20
maxu x14, x13, x16
fcvt.lu.d x14, f20, dyn
csrrs x16, fflags, x0
srliw x20, x17, 9
c.li x13, 11
sext.b x13, x19
rem x20, x16, x16
li x11, 2415919033
amomin.d.aq x14, x16, (x11)
fence r, o
fence.i
fcvt.l.d x15, f18, rtz
csrrs x20, fflags, x0
fcvt.d.s f14, f18
csrrs x15, fflags, x0
fclass.s x16, f15
csrrs x17, fflags, x0
sll x19, x14, x19
fclass.d x16, f20
csrrs x14, fflags, x0
sh1add.uw x16, x20, x16
mulhsu x17, x15, x18
sh2add x15, x18, x17
cpop x18, x19
fadd.s f15, f15, f16, dyn
csrrs x14, fflags, x0
minu x20, x14, x15
ori x15, x20, -1602
fnmsub.d f15, f19, f20, f16, rtz
csrrs x15, fflags, x0
sll x18, x20, x17
fltq.d x18, f13, f18
csrrs x18, fflags, x0
li x12, 2415919042
amomaxu.w.aq x14, x18, (x12)
fmv.d.x f19, x17
csrrs x20, fflags, x0
li x12, 2415919039
amomaxu.d x15, x18, (x12)
csrrci x17, dscratch0, 14
fcvt.s.d f18, f13, dyn
csrrs x14, fflags, x0
froundnx.d f15, f15, rtz
csrrs x13, fflags, x0
bclri x17, x14, 7
c.sub x14, x13
addw x18, x16, x15
bset x13, x16, x14
mulh x20, x13, x20
fadd.s f14, f13, f20, rmm
csrrs x16, fflags, x0
srlw x18, x19, x20
mul x20, x15, x16
li x8, 2415919045
amomaxu.d.aq x13, x18, (x8)
fnmsub.s f17, f19, f16, f13, rne
csrrs x16, fflags, x0
fcvt.w.s x20, f16, dyn
csrrs x13, fflags, x0
cpop x17, x14
li x10, 2415919043
amoand.d.aq x18, x17, (x10)
fround.d f19, f19, dyn
csrrs x17, fflags, x0
cpopw x17, x16
fcvtmod.w.d x15, f18, rtz
csrrs x20, fflags, x0
fadd.d f19, f18, f17, dyn
csrrs x16, fflags, x0
div x17, x20, x14
li x12, 2415919063
flw f20, 15(x12)
csrrs x13, fflags, x0
fmv.x.d x19, f17
csrrs x17, fflags, x0
c.slli x19, 21
sext.b x15, x14
fsgnjx.s f20, f17, f13
csrrs x13, fflags, x0
fsub.s f15, f13, f13, dyn
csrrs x17, fflags, x0
maxu x17, x17, x18
srliw x15, x19, 27
li x10, 2415919053
amomax.d.aqrl x15, x17, (x10)
srli x19, x19, 13
min x16, x13, x17
li x9, 2415919044
amomin.w.aqrl x15, x17, (x9)
sh2add x14, x16, x17
fcvt.s.l f17, x13, dyn
csrrs x18, fflags, x0
feq.d x13, f16, f16
csrrs x18, fflags, x0
li x12, 2415919056
fsw f19, 2(x12)
csrrs x14, fflags, x0
bseti x15, x16, 27
li x12, 2415919062
lwu x14, 5(x12)
fclass.s x16, f20
csrrs x15, fflags, x0
rem x20, x13, x16
fence.i
minu x17, x13, x14
fmul.s f17, f13, f15, rdn
csrrs x20, fflags, x0
fcvt.lu.d x20, f13, dyn
csrrs x19, fflags, x0
fmsub.s f15, f15, f17, f20, rup
csrrs x17, fflags, x0
remw x20, x14, x15
fmax.d f20, f18, f15
csrrs x17, fflags, x0
fround.s f15, f13, rmm
csrrs x17, fflags, x0
li x11, 2415919064
lhu x14, 2(x11)
maxu x18, x17, x13
fminm.s f14, f15, f18
csrrs x15, fflags, x0
sllw x17, x20, x19
c.addiw x13, -24
li x11, 2415919042
lhu x16, 12(x11)
divu x13, x16, x20
c.addiw x13, 21
c.nop
li x11, 2415919051
ld x18, 16(x11)
li x12, 2415919042
c.ld x14, 8(x12)
mul x18, x18, x14
fmsub.d f20, f15, f18, f20, rne
csrrs x14, fflags, x0
li x11, 2415919071
amomin.w x13, x18, (x11)
fence.i
slli x17, x14, 45
fsgnjx.d f16, f19, f16
csrrs x15, fflags, x0
c.and x13, x13
c.add x20, x19
mul x16, x17, x16
fli.d f14, 65536.0
csrrs x13, fflags, x0
c.add x16, x18
fclass.s x18, f16
csrrs x18, fflags, x0
li x11, 2415919047
c.sw x15, 12(x11)
fnmsub.d f18, f19, f15, f20, dyn
csrrs x18, fflags, x0
sext.b x15, x13
li x11, 2415919058
c.sw x15, 12(x11)
bext x16, x18, x17
li x8, 2415919040
amoxor.d x16, x16, (x8)
froundnx.d f15, f14, dyn
csrrs x16, fflags, x0
sub x20, x16, x13
c.or x13, x15
fcvt.w.s x16, f17, dyn
csrrs x16, fflags, x0
fmul.s f15, f13, f19, dyn
csrrs x20, fflags, x0
sraw x13, x19, x17
fcvt.wu.s x19, f16, rdn
csrrs x15, fflags, x0
fmsub.s f19, f15, f20, f18, dyn
csrrs x13, fflags, x0
lui x16, 20480
li x8, 2415919067
sd x18, 9(x8)
fsqrt.s f20, f19, rtz
csrrs x15, fflags, x0
fcvt.d.l f16, x18, dyn
csrrs x18, fflags, x0
c.sub x13, x14
c.andi x13, 31
c.addiw x16, 2
li x9, 2415919034
lb x13, 7(x9)
fcvt.wu.s x14, f18, dyn
csrrs x16, fflags, x0
srl x19, x17, x15
divw x17, x20, x15
fcvt.s.w f18, x14, rne
csrrs x18, fflags, x0
c.or x14, x13
add x13, x18, x19
li x9, 2415919036
amomin.d.aq x15, x18, (x9)
fltq.s x15, f13, f17
csrrs x18, fflags, x0
fcvt.l.s x18, f17, rtz
csrrs x17, fflags, x0
fltq.d x18, f14, f20
csrrs x13, fflags, x0
li x8, 2415919067
sh x14, 3(x8)
csrrwi x16, mtval2, 22
c.addi16sp sp, 16
slli.uw x20, x14, 22
li x10, 2415919045
ld x16, 1(x10)
xor x18, x20, x17
froundnx.d f17, f18, dyn
csrrs x19, fflags, x0
addiw x18, x16, -1546
fcvt.d.l f13, x18, rup
csrrs x20, fflags, x0
mulh x16, x13, x20
fsub.d f14, f20, f20, rtz
csrrs x19, fflags, x0
bseti x15, x20, 62
c.addiw x17, 25
fnmadd.s f17, f13, f16, f20, rtz
csrrs x20, fflags, x0
c.add x13, x13
subw x19, x20, x17
sh1add.uw x15, x20, x20
fcvt.w.d x19, f16, rup
csrrs x14, fflags, x0
feq.s x13, f20, f14
csrrs x15, fflags, x0
li x11, 2415919068
amominu.d.rl x16, x20, (x11)
li x9, 2415919049
fsd f17, 6(x9)
csrrs x19, fflags, x0
li x10, 2415919037
amomax.d.aq x20, x20, (x10)
froundnx.s f14, f14, rdn
csrrs x13, fflags, x0
fsub.d f13, f19, f17, dyn
csrrs x14, fflags, x0
c.addiw x20, -14
fsgnjx.d f14, f17, f17
csrrs x19, fflags, x0
csrrci x18, frm, 13
li x2, 2415919035
c.sdsp x19, 16(sp)
li x12, 2415919042
flw f19, 16(x12)
csrrs x13, fflags, x0
divw x15, x17, x14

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