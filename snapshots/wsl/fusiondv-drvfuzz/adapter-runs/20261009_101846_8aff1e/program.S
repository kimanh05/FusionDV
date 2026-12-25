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
li x13, 0x336830566188ff01
li x14, 0xb71cb6c37a1424df
li x15, 0x398df4f1ffe95166
li x16, 0xd333cf68729cca4
li x17, 0x467421e965377353
li x18, 0xd388cf5ff1f89de1
li x19, 0x7e430da6bd999de7
li x20, 0xc790640557bcfd1
li x8, 0xe06b2f33d94d3ac7
fmv.d.x f13, x8
li x8, 0xea43df2d02206d2b
fmv.d.x f14, x8
li x8, 0xe5875e9842cb2288
fmv.d.x f15, x8
li x8, 0xaebf35d691d50ba1
fmv.d.x f16, x8
li x8, 0x832d69e93533b3f4
fmv.d.x f17, x8
li x8, 0x55443f0b14df4023
fmv.d.x f18, x8
li x8, 0x77bbc8e883cb1729
fmv.d.x f19, x8
li x8, 0x5aef3526813c1ad9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6a4e3861db906108
sd x10, 0(x9)
li x10, 0xcfabface9f05acaf
sd x10, 8(x9)
li x10, 0xab9ddabdcd00e334
sd x10, 16(x9)
li x10, 0x8dfec79fad2e4f08
sd x10, 24(x9)
li x10, 0x2a28f19662db123f
sd x10, 32(x9)
li x10, 0xe98b9bfab4fb64e0
sd x10, 40(x9)
li x10, 0x57a929e7c1168151
sd x10, 48(x9)
li x10, 0x8e71e5de6af70b2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.l.d x14, f20, rmm
csrrs x19, fflags, x0
sext.b x20, x14
li x12, 2415919054
lw x18, 7(x12)
srlw x19, x17, x17
li x11, 2415919034
sh x16, 14(x11)
fltq.s x20, f20, f19
csrrs x19, fflags, x0
fclass.d x16, f20
csrrs x16, fflags, x0
slliw x16, x19, 13
fcvt.d.s f17, f15
csrrs x13, fflags, x0
li x10, 2415919045
amoor.d.aq x13, x20, (x10)
feq.s x13, f14, f13
csrrs x14, fflags, x0
li x19, 6064861722743512754
csrrc x20, cycle, x19
add.uw x13, x19, x20
c.srli x14, 58
li x12, 2415919062
amomaxu.w x13, x16, (x12)
li x12, 2415919046
amomin.w.aq x17, x14, (x12)
fsgnjx.d f18, f20, f19
csrrs x18, fflags, x0
fsqrt.s f14, f14, rdn
csrrs x17, fflags, x0
fle.s x17, f14, f18
csrrs x18, fflags, x0
or x13, x16, x17
li x19, 677543295076033594
csrrs x18, dscratch0, x19
fcvt.l.s x14, f20, rup
csrrs x17, fflags, x0
fcvt.d.wu f17, x15
csrrs x17, fflags, x0
fltq.d x13, f13, f14
csrrs x13, fflags, x0
fsgnjn.d f16, f18, f14
csrrs x17, fflags, x0
c.mv x18, x16
li x10, 2415919061
amominu.d.aq x19, x19, (x10)
bclr x16, x19, x14
fnmadd.s f20, f16, f20, f13, dyn
csrrs x14, fflags, x0
bset x18, x15, x14
c.add x18, x17
sh1add x17, x15, x19
mulh x14, x18, x18
fcvt.s.l f13, x15, rtz
csrrs x18, fflags, x0
fleq.s x16, f15, f20
csrrs x19, fflags, x0
li x2, 2415919061
c.swsp x18, 4(sp)
fltq.s x14, f17, f16
csrrs x13, fflags, x0
sext.h x16, x18
froundnx.d f20, f17, dyn
csrrs x13, fflags, x0
fmax.s f20, f14, f18
csrrs x18, fflags, x0
srliw x18, x19, 16
sext.h x15, x19
fmul.s f15, f14, f14, rne
csrrs x15, fflags, x0
froundnx.s f16, f13, dyn
csrrs x17, fflags, x0
rem x15, x16, x20
orc.b x18, x17
fcvt.s.l f17, x15, dyn
csrrs x19, fflags, x0
fence iow, irw
c.addi x20, -28
cpop x17, x19
mulhu x19, x18, x19
li x2, 2415919066
c.ldsp x13, 8(sp)
fleq.s x18, f15, f16
csrrs x17, fflags, x0
li x9, 2415919035
amomin.d.rl x18, x18, (x9)
sh1add x18, x17, x19
fcvt.s.lu f19, x20, rup
csrrs x19, fflags, x0
fltq.d x15, f15, f18
csrrs x14, fflags, x0
remuw x15, x16, x18
fround.s f13, f16, rdn
csrrs x18, fflags, x0
flt.d x15, f14, f13
csrrs x20, fflags, x0
fsqrt.s f15, f20, dyn
csrrs x17, fflags, x0
mulw x20, x16, x19
bseti x17, x20, 15
li x10, 2415919036
sb x14, 6(x10)
fcvt.d.l f15, x13, rdn
csrrs x17, fflags, x0
c.srli x15, 45
fcvt.s.w f20, x16, rmm
csrrs x17, fflags, x0
fcvt.d.w f13, x18
csrrs x13, fflags, x0
fnmsub.s f17, f17, f15, f13, rup
csrrs x20, fflags, x0
srliw x20, x14, 28
li x9, 2415919048
amoswap.w.aq x13, x15, (x9)
flt.s x20, f20, f18
csrrs x15, fflags, x0
li x10, 2415919070
amoswap.w.aq x19, x17, (x10)
divw x19, x16, x18
li x9, 2415919052
lwu x19, 0(x9)
maxu x15, x14, x20
bclr x19, x18, x18
divw x15, x19, x14
fcvt.d.s f14, f13
csrrs x13, fflags, x0
fsqrt.d f18, f19, dyn
csrrs x13, fflags, x0
li x10, 2415919067
amoor.d x17, x16, (x10)
li x10, 2415919067
amoor.d.rl x15, x18, (x10)
fclass.s x15, f18
csrrs x16, fflags, x0
c.addiw x20, 21
slli x13, x14, 50
addiw x15, x13, -1608
li x2, 2415919037
c.swsp x16, 16(sp)
fsgnjn.d f13, f16, f19
csrrs x19, fflags, x0
fle.s x20, f20, f17
csrrs x15, fflags, x0
c.or x14, x14
fence.i
fmin.s f16, f13, f20
csrrs x19, fflags, x0
orc.b x14, x16
li x2, 2415919071
c.ldsp x13, 0(sp)
sh1add x18, x15, x13
fmadd.d f14, f15, f17, f14, dyn
csrrs x20, fflags, x0
srai x15, x13, 37
fence.i
fdiv.d f13, f16, f15, rtz
csrrs x19, fflags, x0
c.subw x15, x13
cpop x20, x16
sllw x13, x19, x19
c.andi x14, -32
feq.d x18, f15, f18
csrrs x19, fflags, x0
srlw x17, x16, x13
slli.uw x17, x20, 7
mulw x19, x15, x14
slt x16, x20, x14
li x9, 2415919033
lwu x20, 0(x9)
ori x14, x18, 1513
or x19, x18, x15
li x14, 11
csrrs x17, fflags, x14
li x9, 2415919059
fsw f17, 12(x9)
csrrs x17, fflags, x0
fmsub.d f15, f15, f17, f13, rup
csrrs x18, fflags, x0
li x10, 2415919048
amominu.w.aq x13, x19, (x10)
li x9, 2415919047
amoswap.w.aqrl x19, x17, (x9)
bexti x15, x19, 38
fround.s f14, f18, rtz
csrrs x13, fflags, x0
li x8, 2415919050
c.sd x13, 8(x8)
and x14, x20, x19
fence.i
li x9, 2415919062
amominu.d x20, x17, (x9)
zext.h x14, x13
sraw x17, x15, x18
fcvt.d.lu f16, x15, dyn
csrrs x14, fflags, x0
c.add x14, x15
c.srli x15, 41
fence.tso
fmv.w.x f14, x20
csrrs x13, fflags, x0
fsub.s f17, f20, f15, rdn
csrrs x14, fflags, x0
slli x13, x20, 63
li x9, 2415919066
c.lw x13, 4(x9)
sh3add.uw x16, x16, x13
fround.d f18, f14, rtz
csrrs x19, fflags, x0
fcvt.lu.d x13, f13, dyn
csrrs x13, fflags, x0
c.subw x15, x14
li x10, 2415919067
amomax.d x18, x18, (x10)
fsqrt.d f15, f15, rne
csrrs x14, fflags, x0
li x10, 2415919048
c.sw x14, 0(x10)
subw x20, x17, x20
li x12, 2415919050
amomaxu.d.rl x15, x15, (x12)
c.add x20, x18
fcvt.w.s x18, f15, rmm
csrrs x15, fflags, x0
fcvt.s.lu f19, x15, dyn
csrrs x20, fflags, x0
fadd.d f14, f17, f19, dyn
csrrs x16, fflags, x0
slli x20, x14, 55
divuw x18, x14, x14
maxu x16, x15, x13
flt.d x13, f16, f16
csrrs x15, fflags, x0
bclri x14, x20, 2
add.uw x20, x17, x19
mulhu x15, x19, x16
fli.d f15, 0.75
csrrs x13, fflags, x0
fmul.d f20, f14, f13, rmm
csrrs x18, fflags, x0
c.and x13, x15
li x8, 2415919051
amoand.d.aqrl x13, x17, (x8)
srl x13, x20, x20
li x11, 2415919070
sh x15, 15(x11)
fmv.x.w x20, f13
csrrs x20, fflags, x0
srli x16, x18, 13
fdiv.s f13, f13, f13, rdn
csrrs x16, fflags, x0
remuw x17, x15, x14
zext.h x17, x19
li x2, 2415919048
c.swsp x18, 4(sp)
fcvt.wu.s x16, f20, rdn
csrrs x15, fflags, x0
li x12, 2415919050
amomax.w.aq x18, x19, (x12)
fmv.x.d x17, f16
csrrs x16, fflags, x0
and x13, x13, x18
li x9, 2415919057
amoxor.w.aq x18, x16, (x9)
li x8, 2415919061
amoadd.w.aq x15, x13, (x8)
sh1add.uw x16, x14, x18
sub x16, x18, x19
c.add x16, x17
sraiw x17, x15, 24
li x10, 2415919052
c.lw x15, 12(x10)
c.srai x15, 17
add.uw x19, x15, x16
addiw x13, x19, -1485
fcvt.d.s f17, f20
csrrs x13, fflags, x0
ori x14, x14, 1940
fence.i
sllw x19, x15, x16
fmsub.d f14, f19, f19, f16, rmm
csrrs x15, fflags, x0
li x10, 2415919044
lh x15, 8(x10)
fminm.s f20, f13, f18
csrrs x15, fflags, x0
bseti x18, x18, 52
subw x20, x15, x20
li x2, 2415919041
c.swsp x18, 16(sp)
sh3add.uw x18, x19, x20
fsqrt.s f13, f19, rmm
csrrs x14, fflags, x0
fcvt.l.s x13, f20, rup
csrrs x16, fflags, x0
li x11, 2415919055
amoadd.w.aqrl x19, x16, (x11)
fle.d x19, f17, f17
csrrs x18, fflags, x0
fcvt.s.wu f20, x15, dyn
csrrs x18, fflags, x0
fsqrt.s f18, f17, rmm
csrrs x20, fflags, x0
li x9, 2415919045
c.ld x14, 16(x9)
or x18, x16, x19
li x10, 2415919032
amoadd.w.aqrl x17, x17, (x10)
li x12, 2415919044
fld f20, 7(x12)
csrrs x15, fflags, x0
divu x14, x13, x15
c.andi x13, 31
c.ebreak
fence.i
xor x14, x16, x13
fmin.d f18, f16, f20
csrrs x15, fflags, x0
fadd.d f17, f14, f17, rmm
csrrs x15, fflags, x0
c.ebreak
fmv.w.x f16, x15
csrrs x15, fflags, x0
sltu x17, x15, x15
ctzw x14, x16
fmin.s f18, f16, f13
csrrs x17, fflags, x0
addw x13, x19, x13
li x11, 2415919069
c.ld x15, 16(x11)
li x8, 2415919052
lwu x20, 16(x8)
fclass.s x20, f13
csrrs x13, fflags, x0
fnmadd.s f16, f16, f15, f16, dyn
csrrs x18, fflags, x0
sh2add x16, x18, x20
fmsub.d f14, f16, f15, f20, dyn
csrrs x16, fflags, x0
feq.d x16, f20, f14
csrrs x17, fflags, x0
fclass.d x14, f20
csrrs x14, fflags, x0
li x9, 2415919072
sb x13, 10(x9)
fcvt.wu.d x13, f13, rne
csrrs x16, fflags, x0
fadd.s f15, f18, f18, dyn
csrrs x17, fflags, x0
c.addi16sp sp, 16
fminm.d f18, f16, f14
csrrs x18, fflags, x0
li x9, 2415919044
sw x14, 5(x9)
fmadd.s f15, f17, f14, f14, dyn
csrrs x14, fflags, x0
fence.i
fnmsub.d f17, f16, f14, f14, dyn
csrrs x17, fflags, x0
li x12, 2415919043
amoxor.d.aqrl x13, x14, (x12)
fcvt.w.s x16, f17, rup
csrrs x14, fflags, x0
divuw x15, x16, x16
li x12, 2415919055
amoor.d.aqrl x18, x15, (x12)
clzw x13, x19
fcvt.l.d x17, f16, rne
csrrs x14, fflags, x0
binvi x13, x19, 56
fence i, rw
sh3add.uw x20, x13, x18
c.nop
li x12, 2415919032
amoand.w.aqrl x17, x16, (x12)
fence.i
c.addiw x15, -10
orc.b x13, x18
slti x14, x19, -1028
sltiu x13, x15, -823
slli.uw x19, x14, 32
binv x18, x20, x20
srl x17, x20, x19
ori x16, x15, 607
andi x13, x17, -239
fcvtmod.w.d x18, f18, rtz
csrrs x18, fflags, x0
sh3add.uw x14, x14, x20
c.nop
fmadd.d f18, f19, f18, f14, rmm
csrrs x15, fflags, x0
li x8, 2415919045
amomin.w x16, x20, (x8)
li x13, -8553784493652426484
csrrs x17, dpc, x13
fmax.d f14, f16, f20
csrrs x16, fflags, x0
fmv.x.d x20, f18
csrrs x14, fflags, x0
li x9, 2415919036
lw x19, 1(x9)
li x11, 2415919064
fsw f17, 16(x11)
csrrs x19, fflags, x0
fnmsub.s f18, f18, f16, f15, rdn
csrrs x20, fflags, x0
fcvt.s.l f20, x14, rne
csrrs x14, fflags, x0
fnmsub.s f15, f19, f17, f16, dyn
csrrs x18, fflags, x0
maxu x17, x13, x14
orc.b x14, x17
fcvt.s.l f17, x19, dyn
csrrs x13, fflags, x0
fmv.d.x f18, x13
csrrs x16, fflags, x0
clz x13, x20
and x18, x14, x14
li x12, 2415919044
amomax.w.aq x19, x16, (x12)
c.addi x15, -12
fsgnj.d f13, f16, f20
csrrs x19, fflags, x0
sub x17, x17, x14
sh3add.uw x14, x18, x17
li x11, 2415919058
amoand.d.rl x19, x19, (x11)
li x12, 2415919071
amomax.w x14, x16, (x12)
li x9, 2415919044
amoxor.d.aqrl x14, x19, (x9)
fminm.d f19, f18, f17
csrrs x14, fflags, x0
fence.i
fcvt.lu.d x13, f19, rtz
csrrs x13, fflags, x0
and x13, x20, x13
add x13, x20, x17
add x13, x17, x16
fcvt.s.w f13, x15, rmm
csrrs x15, fflags, x0
li x2, 2415919051
c.sdsp x16, 0(sp)
fmv.x.w x20, f20
csrrs x20, fflags, x0
fsqrt.s f13, f18, rdn
csrrs x13, fflags, x0
li x11, 2415919036
lbu x14, 10(x11)
fsgnj.d f17, f19, f13
csrrs x19, fflags, x0
fround.d f14, f16, rdn
csrrs x18, fflags, x0
li x12, 2415919048
lbu x19, 5(x12)
mulh x15, x13, x15
fle.s x15, f13, f14
csrrs x15, fflags, x0
fnmsub.d f16, f18, f17, f19, rmm
csrrs x16, fflags, x0
li x8, 2415919033
fsd f13, 12(x8)
csrrs x16, fflags, x0
c.mv x20, x14
li x10, 2415919043
fsw f19, 5(x10)
csrrs x13, fflags, x0
fence.i
fclass.d x17, f14
csrrs x15, fflags, x0
c.sub x15, x15
fdiv.d f19, f20, f18, rmm
csrrs x19, fflags, x0
fmsub.s f18, f13, f18, f17, dyn
csrrs x18, fflags, x0
cpopw x16, x15
clzw x20, x13
sllw x20, x17, x20
c.addw x14, x13
mulw x15, x16, x16
fltq.d x17, f15, f13
csrrs x16, fflags, x0
fmin.s f18, f17, f18
csrrs x19, fflags, x0
li x8, 2415919050
lb x17, 1(x8)
sh1add.uw x15, x18, x17
fnmadd.s f20, f20, f15, f13, dyn
csrrs x15, fflags, x0
fsgnj.s f17, f18, f14
csrrs x15, fflags, x0
fmadd.d f15, f16, f19, f18, dyn
csrrs x18, fflags, x0
sh2add.uw x19, x20, x18
li x8, 2415919065
sb x15, 13(x8)
fadd.s f16, f13, f13, dyn
csrrs x19, fflags, x0
slti x18, x15, -1074
c.and x15, x15
fcvt.s.w f14, x20, rmm
csrrs x16, fflags, x0
slli.uw x17, x16, 33
fli.s f13, 8.0
csrrs x14, fflags, x0
srl x13, x17, x20
bclri x14, x18, 61
srlw x20, x16, x15
fcvt.w.d x19, f13, dyn
csrrs x15, fflags, x0
divuw x13, x15, x18
maxu x16, x18, x16
fcvt.s.d f14, f15, rtz
csrrs x14, fflags, x0
sext.h x17, x13
li x10, 2415919062
amomax.w.aq x18, x20, (x10)
fround.s f15, f16, dyn
csrrs x13, fflags, x0
fround.s f18, f20, rmm
csrrs x16, fflags, x0
ctz x16, x14
slti x17, x14, -1488
subw x15, x19, x20
fli.d f17, 0.4375
csrrs x18, fflags, x0
li x11, 2415919048
sh x20, 10(x11)
li x9, 2415919048
fsd f16, 6(x9)
csrrs x13, fflags, x0
li x2, 2415919051
c.lwsp x15, 4(sp)
xori x13, x13, -79
li x8, 2415919044
amomin.w.aqrl x13, x13, (x8)
bseti x19, x13, 57
fcvt.d.lu f14, x19, rtz
csrrs x18, fflags, x0
fmaxm.d f14, f15, f17
csrrs x20, fflags, x0
fmaxm.d f13, f16, f20
csrrs x15, fflags, x0
fcvt.lu.d x19, f20, rne
csrrs x18, fflags, x0
fdiv.s f20, f15, f19, rmm
csrrs x13, fflags, x0
fleq.s x18, f13, f18
csrrs x17, fflags, x0
or x17, x20, x20
li x12, 2415919040
amominu.w x14, x17, (x12)
fmaxm.s f19, f13, f19
csrrs x14, fflags, x0
fcvt.l.s x20, f16, rdn
csrrs x14, fflags, x0
fli.d f20, 16.0
csrrs x17, fflags, x0
fmv.w.x f17, x20
csrrs x18, fflags, x0
bext x20, x16, x15
c.addiw x19, 31
fence.tso
bset x17, x15, x19
fmadd.d f15, f20, f17, f18, rup
csrrs x15, fflags, x0
flt.d x15, f18, f16
csrrs x18, fflags, x0
li x10, 2415919037
lb x14, 15(x10)
fsub.d f16, f20, f16, rmm
csrrs x14, fflags, x0
li x12, 2415919069
sw x16, 14(x12)
li x11, 2415919057
lwu x15, 11(x11)
mulhsu x14, x15, x19
fence.i
fmin.s f14, f18, f16
csrrs x17, fflags, x0
fence.i
fnmsub.d f14, f16, f20, f20, dyn
csrrs x14, fflags, x0
c.lui x15, 0xffff4
divu x17, x20, x16
slt x19, x15, x19
fcvt.d.s f17, f19
csrrs x17, fflags, x0
fcvt.d.wu f14, x13
csrrs x18, fflags, x0
li x12, 2415919034
sb x16, 10(x12)
fnmsub.d f20, f13, f14, f16, rmm
csrrs x17, fflags, x0
fmin.d f13, f18, f14
csrrs x19, fflags, x0
fcvt.lu.d x17, f20, rdn
csrrs x16, fflags, x0
li x10, 2415919070
amomaxu.w.rl x18, x19, (x10)
fmaxm.s f16, f14, f17
csrrs x18, fflags, x0
fle.s x18, f18, f16
csrrs x16, fflags, x0
add.uw x14, x13, x15
mulw x18, x20, x14
fsgnj.d f15, f17, f13
csrrs x20, fflags, x0
sraw x19, x17, x13
orc.b x15, x13
max x14, x20, x15
sra x16, x16, x16
c.li x19, -28
fmadd.d f13, f18, f17, f18, rdn
csrrs x20, fflags, x0
add x17, x19, x15
sll x16, x13, x20
sext.h x13, x16
c.addw x15, x13
li x11, 2415919051
amomax.d.rl x15, x20, (x11)
fcvt.d.wu f15, x18
csrrs x15, fflags, x0
cpop x20, x19
li x12, 2415919042
amomaxu.d x18, x20, (x12)
fli.s f13, 65536.0
csrrs x17, fflags, x0
fdiv.s f19, f16, f13, dyn
csrrs x14, fflags, x0
binv x18, x13, x14
fleq.s x13, f15, f15
csrrs x16, fflags, x0
li x18, -7045823245645086395
csrrw x16, dscratch1, x18
li x17, 1141448128
csrrc x20, dcsr, x17
flt.s x19, f18, f13
csrrs x15, fflags, x0
flt.s x20, f14, f19
csrrs x15, fflags, x0
fround.s f15, f18, rup
csrrs x15, fflags, x0
fmax.d f14, f20, f17
csrrs x17, fflags, x0
fsgnjn.d f16, f19, f13
csrrs x13, fflags, x0
slt x14, x19, x20
fleq.d x20, f20, f14
csrrs x17, fflags, x0
fadd.d f17, f14, f15, rtz
csrrs x15, fflags, x0
c.srai x13, 28
fmv.x.w x19, f19
csrrs x13, fflags, x0
addi x15, x19, -1954
fli.s f19, 3.0
csrrs x16, fflags, x0
fmv.d.x f16, x14
csrrs x18, fflags, x0
li x8, 2415919066
amoxor.w.rl x18, x16, (x8)
fmin.s f16, f16, f19
csrrs x13, fflags, x0
mulw x19, x19, x18
fmv.d.x f20, x20
csrrs x19, fflags, x0
li x12, 2415919066
amoswap.w x17, x14, (x12)
zext.h x14, x18
li x10, 2415919067
amoand.d.aqrl x20, x20, (x10)
li x2, 2415919038
c.sdsp x15, 16(sp)
remuw x13, x20, x17
cpopw x18, x14
li x12, 2415919035
sb x16, 5(x12)
c.addi x18, 1
feq.s x18, f14, f13
csrrs x19, fflags, x0
mulhu x20, x17, x15
srlw x16, x13, x20
li x9, 2415919064
amoswap.w.aq x19, x20, (x9)
fadd.s f16, f19, f16, dyn
csrrs x14, fflags, x0
fmv.x.d x20, f19
csrrs x16, fflags, x0
fence.tso
fnmsub.s f16, f18, f18, f17, dyn
csrrs x18, fflags, x0
rem x20, x17, x16
fence.i
sltu x16, x16, x15
li x8, 2415919040
ld x15, 1(x8)
fence.i
cpop x20, x18
mulw x17, x19, x20
feq.d x20, f14, f16
csrrs x19, fflags, x0
slliw x14, x19, 3
fsqrt.s f16, f16, rtz
csrrs x19, fflags, x0
binv x19, x19, x20
c.slli x15, 41
remu x17, x19, x14
fence.tso
fcvt.lu.s x18, f20, rmm
csrrs x14, fflags, x0
c.lui x20, 0xffff2
fcvt.d.w f20, x15
csrrs x15, fflags, x0
fli.s f13, 1.5
csrrs x15, fflags, x0
cpop x16, x13
fsub.d f13, f19, f15, rne
csrrs x17, fflags, x0
remw x15, x15, x16
c.nop
slli.uw x16, x19, 49
c.addw x14, x15
li x10, 2415919061
c.lw x13, 12(x10)
sext.h x15, x19
c.addw x13, x14
fcvt.d.l f14, x19, dyn
csrrs x16, fflags, x0
feq.s x19, f13, f19
csrrs x16, fflags, x0
cpop x19, x19
li x12, 2415919070
amoadd.w x20, x14, (x12)
csrrwi x17, frm, 19
fnmadd.s f19, f18, f18, f14, dyn
csrrs x19, fflags, x0
ctzw x18, x14
li x8, 2415919044
lwu x16, 9(x8)
li x11, 2415919063
amoor.d.aq x14, x16, (x11)
slliw x18, x17, 7
c.subw x15, x13
fsgnjn.d f13, f16, f16
csrrs x18, fflags, x0
rem x13, x13, x13
li x8, 2415919036
amomaxu.w.aqrl x15, x14, (x8)
fmin.s f13, f17, f18
csrrs x19, fflags, x0
li x10, 2415919033
c.ld x13, 8(x10)
c.or x13, x15
fence.i
fcvt.d.wu f15, x18
csrrs x16, fflags, x0
slti x20, x20, -1425
bclr x15, x18, x16
li x11, 2415919057
amoand.w.rl x14, x15, (x11)
mulhsu x14, x17, x18
li x11, 2415919037
sw x20, 7(x11)
lui x20, 368640
or x17, x14, x20
slt x15, x16, x17
lui x16, 798720
fsgnj.s f17, f17, f17
csrrs x15, fflags, x0
li x2, 2415919042
c.swsp x14, 16(sp)
rem x17, x17, x16
sraw x18, x19, x13
fmv.x.d x15, f14
csrrs x17, fflags, x0
bext x14, x20, x19
li x10, 2415919070
sd x18, 1(x10)
li x12, 2415919068
fsd f17, 3(x12)
csrrs x19, fflags, x0
addiw x17, x14, 1645
fsqrt.d f18, f14, rdn
csrrs x20, fflags, x0
slli.uw x18, x15, 22
fmadd.d f19, f18, f14, f20, rup
csrrs x18, fflags, x0
c.and x15, x15
slt x14, x19, x17
li x19, 25
csrrs x17, fflags, x19
li x8, 2415919053
c.lw x14, 12(x8)
c.srli x14, 26
fcvt.s.w f16, x16, dyn
csrrs x19, fflags, x0
mulw x18, x19, x20
fence.i
fsgnj.s f17, f15, f14
csrrs x13, fflags, x0
andi x19, x19, -561
li x8, 2415919038
amoor.d x18, x19, (x8)
fminm.d f16, f17, f18
csrrs x18, fflags, x0
sh3add.uw x13, x20, x16
srliw x15, x16, 20
li x9, 2415919036
amominu.w x18, x14, (x9)
fcvt.w.s x18, f14, rne
csrrs x16, fflags, x0
clz x18, x14
li x12, 2415919067
sb x18, 3(x12)
froundnx.d f18, f19, dyn
csrrs x16, fflags, x0
li x9, 2415919044
c.ld x13, 8(x9)
slt x16, x13, x18
bclri x18, x18, 58
mulw x13, x20, x19
remw x19, x15, x16
min x14, x19, x16
remu x19, x20, x14
li x12, 2415919032
sd x15, 7(x12)
li x11, 2415919064
amoxor.d.rl x18, x19, (x11)
fli.s f13, 16.0
csrrs x17, fflags, x0
c.ebreak
fround.s f13, f20, dyn
csrrs x20, fflags, x0
li x10, 2415919045
amoswap.w x16, x18, (x10)
li x11, 2415919034
amominu.d.rl x17, x16, (x11)
fnmadd.d f15, f15, f15, f18, rup
csrrs x13, fflags, x0
c.sub x13, x15
fnmadd.d f19, f19, f15, f17, dyn
csrrs x18, fflags, x0
zext.h x18, x19
c.srli x15, 62
fcvt.l.d x18, f18, dyn
csrrs x14, fflags, x0
li x10, 2415919038
amomax.d.aq x20, x19, (x10)
addw x17, x17, x19
sllw x18, x14, x15
fence.i
mulhsu x13, x20, x17
mulw x19, x14, x17
and x13, x13, x20
fnmsub.d f20, f14, f19, f14, rdn
csrrs x13, fflags, x0
li x9, 2415919065
amomax.w.rl x17, x16, (x9)
slliw x20, x15, 25
ori x13, x20, -738
fround.s f19, f15, rdn
csrrs x15, fflags, x0
fcvt.s.d f16, f17, dyn
csrrs x14, fflags, x0
c.slli x13, 35
fle.s x13, f16, f16
csrrs x15, fflags, x0
fsgnjn.s f14, f18, f18
csrrs x16, fflags, x0
fence.tso
li x8, 2415919049
sw x15, 6(x8)
li x11, 2415919059
sh x13, 9(x11)
bclr x13, x17, x18
fsgnjn.s f14, f20, f18
csrrs x18, fflags, x0
fence.i
c.lui x18, 0xfffe1
fmaxm.d f15, f18, f16
csrrs x19, fflags, x0
li x2, 2415919046
c.sdsp x20, 16(sp)
fcvt.d.lu f19, x13, rmm
csrrs x20, fflags, x0
fcvt.s.wu f13, x15, rne
csrrs x18, fflags, x0
addiw x16, x18, 1418
sraw x20, x16, x19
li x11, 2415919060
c.sd x15, 16(x11)
remu x14, x19, x15
fadd.d f15, f14, f13, dyn
csrrs x14, fflags, x0
fcvt.l.s x16, f14, dyn
csrrs x14, fflags, x0
fcvt.wu.s x16, f19, rup
csrrs x14, fflags, x0
xori x19, x13, 1366
flt.d x14, f19, f18
csrrs x18, fflags, x0
slli x14, x13, 57
fdiv.s f13, f18, f19, dyn
csrrs x19, fflags, x0
fle.s x17, f20, f17
csrrs x19, fflags, x0
maxu x20, x16, x19
fleq.s x20, f19, f14
csrrs x18, fflags, x0
and x14, x19, x18
fence.i
fli.d f16, 65536.0
csrrs x16, fflags, x0
li x10, 2415919051
amoand.w.aq x17, x20, (x10)
fmin.d f17, f13, f14
csrrs x20, fflags, x0
fclass.d x17, f15
csrrs x17, fflags, x0
c.slli x20, 2
mulh x18, x19, x15
sll x19, x16, x16
sh3add.uw x13, x16, x15
froundnx.d f17, f15, rdn
csrrs x15, fflags, x0
fcvt.d.w f16, x14
csrrs x13, fflags, x0
li x9, 2415919063
amoxor.w.aq x18, x17, (x9)
fence.i
fcvt.d.s f18, f17
csrrs x17, fflags, x0
fsgnjn.s f13, f20, f18
csrrs x20, fflags, x0
fli.s f18, 4.0
csrrs x15, fflags, x0
fence.tso
srlw x13, x15, x14
divu x16, x20, x17
fcvt.wu.d x14, f16, rup
csrrs x20, fflags, x0
li x8, 2415919054
sb x16, 9(x8)
maxu x17, x17, x14
li x18, 4257497070065590589
csrrc x14, instret, x18
binv x17, x15, x16
fnmsub.s f18, f13, f19, f14, dyn
csrrs x18, fflags, x0
fcvt.s.d f18, f18, dyn
csrrs x18, fflags, x0
fcvt.l.d x13, f14, dyn
csrrs x20, fflags, x0
min x19, x16, x13
clz x20, x14
zext.h x15, x19
sll x20, x16, x15
bset x14, x18, x15
sll x15, x14, x18
fence.tso
fence.i
and x20, x17, x14
fcvt.s.w f18, x18, rmm
csrrs x18, fflags, x0
sh1add.uw x19, x13, x13
li x10, 2415919049
lwu x19, 8(x10)
li x12, 2415919060
amomin.w x19, x15, (x12)
binvi x19, x18, 46
c.sub x14, x13
fli.s f20, 32768.0
csrrs x20, fflags, x0
feq.d x17, f17, f17
csrrs x15, fflags, x0
li x12, 2415919047
amomin.w.aqrl x13, x17, (x12)
feq.d x13, f15, f15
csrrs x14, fflags, x0
sraw x20, x16, x16
fmul.d f16, f13, f13, rdn
csrrs x18, fflags, x0
c.ebreak
feq.d x18, f13, f16
csrrs x14, fflags, x0
fmv.w.x f15, x15
csrrs x17, fflags, x0
li x8, 2415919042
lb x18, 2(x8)
subw x13, x19, x20
li x11, 2415919052
c.lw x15, 16(x11)
srai x13, x13, 59
binvi x17, x14, 8
li x10, 2415919043
fsd f18, 14(x10)
csrrs x14, fflags, x0
binv x13, x13, x20
divu x20, x15, x20
sext.b x19, x13
li x9, 2415919062
amoxor.w x18, x14, (x9)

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