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
li x13, 0x1cff8359928144f4
li x14, 0xb30eeb9ba895f250
li x15, 0x60459f587e979ba9
li x16, 0x586e0a5ba707f8dd
li x17, 0x2ba0d8f8cb0fce64
li x18, 0x53bb9727703f304e
li x19, 0x611382165353cf1
li x20, 0x98ebd9c5e87b3f97
li x8, 0x8799cee5a35e84b1
fmv.d.x f13, x8
li x8, 0xd8fb7291a7238762
fmv.d.x f14, x8
li x8, 0x337d68fd3d7d2e41
fmv.d.x f15, x8
li x8, 0xb68abeb4081155cb
fmv.d.x f16, x8
li x8, 0x919c98c3a9d6e916
fmv.d.x f17, x8
li x8, 0x340e561b6af1b206
fmv.d.x f18, x8
li x8, 0x32760db71bf9bb38
fmv.d.x f19, x8
li x8, 0x9f805ecc8814ba1d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa566752c3c254dcb
sd x10, 0(x9)
li x10, 0x6bb35cc9f44d6ca5
sd x10, 8(x9)
li x10, 0x553b484aca70e285
sd x10, 16(x9)
li x10, 0xb37643b16abe0e6c
sd x10, 24(x9)
li x10, 0x1879586b0e9b7a12
sd x10, 32(x9)
li x10, 0xc7eea095519bc2d
sd x10, 40(x9)
li x10, 0x1a23588fbf350498
sd x10, 48(x9)
li x10, 0x1acf069ee4e9877e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.w.x f14, x13
csrrs x15, fflags, x0
fminm.d f18, f17, f13
csrrs x18, fflags, x0
li x9, 2415919045
flw f18, 13(x9)
csrrs x20, fflags, x0
c.nop
li x10, 2415919062
lw x20, 1(x10)
sh2add x14, x20, x16
fcvt.d.l f13, x19, dyn
csrrs x18, fflags, x0
ctz x13, x15
remu x16, x18, x13
slli x17, x15, 40
fcvt.wu.s x20, f14, rmm
csrrs x16, fflags, x0
bseti x20, x15, 3
c.mv x20, x18
srli x16, x19, 12
orc.b x18, x13
divu x14, x16, x19
fnmadd.d f14, f17, f17, f14, dyn
csrrs x16, fflags, x0
c.or x15, x13
froundnx.d f18, f16, dyn
csrrs x14, fflags, x0
li x12, 2415919048
lh x14, 9(x12)
addi x19, x13, -260
fcvt.d.s f14, f15
csrrs x17, fflags, x0
fminm.d f19, f13, f16
csrrs x13, fflags, x0
li x12, 2415919057
sd x20, 13(x12)
mulw x16, x20, x13
li x8, 2415919067
c.sd x15, 0(x8)
fsgnjn.s f15, f19, f16
csrrs x19, fflags, x0
fcvt.s.wu f18, x17, dyn
csrrs x18, fflags, x0
feq.d x19, f19, f17
csrrs x17, fflags, x0
zext.h x18, x15
li x9, 2415919038
amomin.d x20, x20, (x9)
c.and x14, x14
cpop x18, x20
fmaxm.d f17, f17, f18
csrrs x15, fflags, x0
bseti x13, x15, 47
li x11, 2415919045
c.ld x15, 8(x11)
fltq.s x17, f17, f17
csrrs x14, fflags, x0
xor x13, x16, x19
li x2, 2415919063
c.sdsp x18, 0(sp)
csrrci x14, mtval, 30
srai x14, x13, 52
minu x20, x16, x13
bseti x14, x14, 13
srai x18, x20, 15
li x9, 2415919040
amoadd.w.aqrl x20, x18, (x9)
and x20, x13, x16
fmax.s f15, f16, f17
csrrs x18, fflags, x0
fadd.s f16, f13, f14, dyn
csrrs x17, fflags, x0
fmin.d f14, f13, f19
csrrs x18, fflags, x0
fleq.d x14, f16, f14
csrrs x15, fflags, x0
divu x18, x14, x19
fsub.s f19, f17, f13, dyn
csrrs x14, fflags, x0
li x10, 2415919056
amoor.w.rl x15, x18, (x10)
fltq.d x18, f15, f20
csrrs x20, fflags, x0
fmv.w.x f17, x18
csrrs x16, fflags, x0
c.xor x15, x13
fcvt.wu.d x14, f15, dyn
csrrs x17, fflags, x0
fence.i
fcvt.d.wu f20, x14
csrrs x18, fflags, x0
fsqrt.s f16, f14, dyn
csrrs x17, fflags, x0
fmv.x.d x19, f16
csrrs x14, fflags, x0
fcvt.s.d f13, f20, rdn
csrrs x18, fflags, x0
c.nop
srai x17, x20, 15
c.slli x18, 29
fcvtmod.w.d x13, f19, rtz
csrrs x17, fflags, x0
li x9, 2415919067
fsw f14, 15(x9)
csrrs x17, fflags, x0
li x11, 2415919056
amoand.w.aq x14, x20, (x11)
li x12, 2415919067
sd x14, 10(x12)
sraiw x14, x15, 18
li x2, 2415919035
c.lwsp x17, 16(sp)
li x10, 2415919060
amomax.w x17, x14, (x10)
mulhsu x17, x14, x15
fmv.x.w x17, f18
csrrs x13, fflags, x0
slt x14, x18, x18
fcvt.d.wu f13, x14
csrrs x15, fflags, x0
fmsub.d f15, f14, f20, f20, rtz
csrrs x14, fflags, x0
srlw x17, x18, x19
slliw x19, x16, 6
fmsub.s f19, f18, f14, f18, dyn
csrrs x18, fflags, x0
li x11, 2415919055
amomaxu.w x15, x16, (x11)
c.and x13, x13
addw x20, x13, x18
froundnx.d f15, f14, rdn
csrrs x18, fflags, x0
fdiv.d f19, f20, f15, rup
csrrs x20, fflags, x0
fltq.d x15, f15, f13
csrrs x13, fflags, x0
fsgnjx.s f18, f17, f18
csrrs x14, fflags, x0
li x9, 2415919064
amoadd.w.aqrl x15, x17, (x9)
bext x17, x18, x18
fcvt.s.d f16, f14, rne
csrrs x14, fflags, x0
fcvt.d.s f18, f19
csrrs x17, fflags, x0
li x9, 2415919048
c.lw x13, 4(x9)
fence.i
fadd.s f13, f14, f14, rdn
csrrs x15, fflags, x0
remw x19, x14, x16
remw x20, x13, x15
zext.h x18, x17
add x20, x17, x16
li x9, 2415919033
amomin.w.aq x18, x20, (x9)
remu x13, x13, x20
fmsub.d f13, f14, f20, f16, rtz
csrrs x20, fflags, x0
fli.d f15, 1.0
csrrs x13, fflags, x0
xor x18, x15, x16
flt.d x13, f17, f15
csrrs x19, fflags, x0
fleq.d x13, f20, f20
csrrs x14, fflags, x0
sh2add.uw x20, x16, x17
fence.tso
and x20, x13, x17
subw x14, x16, x20
fcvt.s.l f16, x13, rdn
csrrs x19, fflags, x0
rem x18, x15, x13
max x18, x14, x15
sltiu x13, x20, 426
sh3add x15, x18, x16
fcvt.s.w f18, x20, dyn
csrrs x19, fflags, x0
fsqrt.d f17, f16, rdn
csrrs x20, fflags, x0
fsgnjx.s f16, f17, f19
csrrs x17, fflags, x0
froundnx.s f18, f14, dyn
csrrs x15, fflags, x0
orc.b x17, x14
fmv.w.x f14, x20
csrrs x19, fflags, x0
fcvt.s.l f14, x16, dyn
csrrs x20, fflags, x0
fle.d x13, f19, f16
csrrs x15, fflags, x0
sltiu x16, x19, -1359
li x12, 2415919066
sb x19, 2(x12)
fle.d x16, f13, f19
csrrs x17, fflags, x0
fence.i
li x10, 2415919069
amoswap.w x18, x14, (x10)
li x12, 2415919037
sb x15, 8(x12)
c.addi x15, 14
li x12, 2415919041
fsd f16, 5(x12)
csrrs x16, fflags, x0
ctz x19, x17
li x20, 2255704847202587237
csrrs x16, instret, x20
sext.h x17, x17
srl x15, x14, x15
c.xor x13, x14
cpopw x15, x18
fcvt.wu.s x20, f16, dyn
csrrs x17, fflags, x0
fmaxm.d f15, f14, f17
csrrs x13, fflags, x0
c.srli x15, 23
c.lui x14, 0x5
fcvt.lu.s x20, f19, dyn
csrrs x16, fflags, x0
li x9, 2415919065
amoadd.d.rl x15, x15, (x9)
c.slli x13, 60
or x20, x17, x15
sext.h x14, x13
li x9, 2415919067
amoswap.w x14, x16, (x9)
xor x13, x19, x14
c.slli x14, 30
ctz x18, x16
li x9, 2415919032
amomin.w.aq x20, x15, (x9)
binv x18, x19, x13
c.mv x16, x17
fle.s x15, f17, f14
csrrs x17, fflags, x0
fadd.d f19, f18, f18, rup
csrrs x17, fflags, x0
fmaxm.d f20, f15, f16
csrrs x16, fflags, x0
bclri x17, x13, 23
li x2, 2415919035
c.ldsp x18, 0(sp)
sra x15, x16, x17
csrrci x20, mcause, 23
minu x16, x16, x16
fmaxm.s f17, f19, f15
csrrs x17, fflags, x0
div x13, x19, x15
ori x16, x17, 1905
fltq.d x18, f16, f13
csrrs x14, fflags, x0
sh2add x16, x17, x15
fclass.s x19, f16
csrrs x20, fflags, x0
fcvtmod.w.d x20, f19, rtz
csrrs x16, fflags, x0
li x8, 2415919065
amoswap.d.aqrl x20, x17, (x8)
clz x13, x13
li x8, 2415919038
amomaxu.w x15, x16, (x8)
ori x18, x18, -1773
xori x19, x19, -900
li x11, 2415919061
fsd f15, 2(x11)
csrrs x19, fflags, x0
sra x15, x18, x13
li x11, 2415919058
amomaxu.w x15, x13, (x11)
fcvt.d.lu f16, x18, rup
csrrs x14, fflags, x0
bext x13, x17, x20
li x11, 2415919051
sd x15, 15(x11)
li x16, 1124777920
csrrc x17, dcsr, x16
li x10, 2415919051
amoxor.d.rl x18, x17, (x10)
fleq.d x19, f18, f13
csrrs x15, fflags, x0
fence.i
c.mv x18, x14
li x8, 2415919046
amomin.d.rl x14, x16, (x8)
li x8, 2415919045
lw x15, 9(x8)
addi x16, x13, -164
addi x14, x17, 1528
fsgnj.s f15, f20, f20
csrrs x15, fflags, x0
sh2add.uw x20, x15, x15
fcvt.s.w f20, x17, rdn
csrrs x17, fflags, x0
fcvt.l.d x17, f14, rne
csrrs x17, fflags, x0
c.srli x15, 7
fleq.s x17, f19, f15
csrrs x13, fflags, x0
c.ebreak
c.add x20, x16
li x10, 2415919057
fld f13, 2(x10)
csrrs x16, fflags, x0
fmv.x.d x15, f13
csrrs x15, fflags, x0
c.addi x20, 27
fcvt.d.wu f18, x18
csrrs x16, fflags, x0
fence.tso
binvi x13, x15, 49
c.mv x20, x15
clz x15, x18
li x10, 2415919069
amoor.d.rl x18, x19, (x10)
li x9, 2415919043
sh x15, 1(x9)
cpop x14, x18
fround.d f18, f18, dyn
csrrs x17, fflags, x0
bclri x18, x13, 14
srai x20, x16, 0
slti x14, x13, -1139
maxu x17, x18, x19
addi x13, x13, 1513
mul x15, x18, x14
slti x15, x19, 814
remw x20, x18, x13
bset x13, x18, x17
li x9, 2415919062
fld f20, 9(x9)
csrrs x16, fflags, x0
sext.b x17, x14
fltq.s x15, f18, f17
csrrs x15, fflags, x0
srl x18, x15, x14
fcvt.w.s x14, f18, rtz
csrrs x14, fflags, x0
slliw x17, x15, 10
fcvt.w.s x16, f17, dyn
csrrs x16, fflags, x0
sh1add.uw x15, x14, x18
addiw x14, x16, -1471
c.nop
srl x19, x19, x14
li x12, 2415919035
amoadd.w.aq x14, x19, (x12)
rem x18, x20, x19
fle.s x16, f16, f13
csrrs x18, fflags, x0
slli x18, x13, 5
fcvt.d.lu f19, x16, rup
csrrs x17, fflags, x0
li x10, 2415919043
fld f18, 11(x10)
csrrs x19, fflags, x0
bclri x20, x19, 13
fadd.s f14, f14, f20, dyn
csrrs x17, fflags, x0
fence.i
li x8, 2415919033
c.ld x14, 0(x8)
li x9, 2415919063
lb x13, 13(x9)
li x8, 2415919071
c.sd x14, 0(x8)
fence.i
c.subw x15, x15
c.addi16sp sp, 16
fmv.x.w x13, f20
csrrs x17, fflags, x0
c.and x13, x13
mulw x18, x18, x20
addw x16, x15, x13
srlw x14, x18, x17
fcvt.s.lu f17, x20, rne
csrrs x15, fflags, x0
li x11, 2415919046
sb x20, 13(x11)
fmin.d f19, f17, f14
csrrs x19, fflags, x0
fclass.s x19, f19
csrrs x17, fflags, x0
ori x17, x16, -1391
c.lui x18, 0x6
li x9, 2415919072
amoadd.d.aq x14, x13, (x9)
fltq.s x14, f17, f14
csrrs x16, fflags, x0
li x2, 2415919040
c.lwsp x13, 8(sp)
sh1add x20, x19, x17
fleq.s x19, f14, f18
csrrs x13, fflags, x0
fleq.s x13, f17, f19
csrrs x17, fflags, x0
fence.tso
fmin.d f20, f20, f20
csrrs x16, fflags, x0
li x11, 2415919064
amoswap.d x19, x15, (x11)
sllw x15, x17, x20
li x12, 2415919068
lb x16, 6(x12)
li x11, 2415919059
lb x16, 5(x11)
fcvt.w.s x17, f13, rtz
csrrs x17, fflags, x0
c.andi x15, 4
fsqrt.d f19, f18, rdn
csrrs x18, fflags, x0
and x18, x20, x15
fmaxm.s f14, f16, f14
csrrs x16, fflags, x0
addiw x20, x13, -148
fcvt.s.wu f13, x19, dyn
csrrs x15, fflags, x0
feq.d x14, f19, f14
csrrs x15, fflags, x0
li x19, 29
csrrs x15, fflags, x19
max x13, x18, x18
sub x18, x16, x18
fence.i
fcvt.w.d x14, f20, rup
csrrs x14, fflags, x0
froundnx.s f13, f14, rup
csrrs x18, fflags, x0
fclass.s x20, f14
csrrs x18, fflags, x0
fltq.d x16, f18, f16
csrrs x17, fflags, x0
mulw x14, x19, x14
fence.i
bexti x20, x20, 2
ctz x16, x18
fsgnjx.s f14, f17, f14
csrrs x20, fflags, x0
maxu x20, x20, x20
li x2, 2415919063
c.swsp x14, 16(sp)
bclr x17, x20, x17
sext.h x15, x18
fence.i
bext x13, x20, x14
bseti x14, x15, 1
c.srli x15, 59
fcvt.wu.d x16, f13, rne
csrrs x19, fflags, x0
fnmadd.s f13, f14, f14, f15, rmm
csrrs x14, fflags, x0
c.addw x14, x14
li x8, 2415919066
lh x16, 4(x8)
fmul.s f15, f16, f14, rmm
csrrs x15, fflags, x0
li x9, 2415919032
c.sd x13, 8(x9)
sra x15, x19, x16
li x11, 2415919051
amomax.d x15, x13, (x11)
fli.d f15, 0.375
csrrs x19, fflags, x0
sh1add x19, x16, x14
c.addi16sp sp, 16
fmv.x.d x15, f19
csrrs x19, fflags, x0
fmv.w.x f15, x16
csrrs x15, fflags, x0
binv x18, x16, x18
fmadd.s f19, f13, f17, f13, rdn
csrrs x15, fflags, x0
sraw x15, x16, x13
feq.s x13, f13, f17
csrrs x14, fflags, x0
fcvt.s.d f18, f19, rup
csrrs x16, fflags, x0
mulh x16, x19, x14
csrrwi x16, dscratch1, 29
fadd.s f14, f20, f13, dyn
csrrs x14, fflags, x0
c.srai x15, 13
andi x18, x15, 177
fcvt.w.s x18, f15, rtz
csrrs x20, fflags, x0
fmax.d f13, f15, f13
csrrs x16, fflags, x0
c.addiw x20, -15
sext.b x18, x18
fmax.s f14, f15, f15
csrrs x18, fflags, x0
li x9, 2415919053
sb x18, 7(x9)
li x8, 2415919052
amoxor.w x14, x20, (x8)
c.add x20, x20
srai x19, x20, 60
minu x14, x19, x20
fence.i
slliw x20, x14, 14
fltq.s x19, f14, f14
csrrs x17, fflags, x0
orc.b x16, x19
fcvt.lu.s x20, f15, rdn
csrrs x16, fflags, x0
and x13, x19, x19
subw x13, x13, x20
li x10, 2415919052
ld x15, 6(x10)
li x11, 2415919067
amomaxu.w.rl x17, x19, (x11)
c.addiw x13, 20
sh3add x20, x17, x18
srliw x16, x13, 20
fnmsub.s f18, f19, f19, f14, dyn
csrrs x14, fflags, x0
fltq.d x19, f13, f17
csrrs x13, fflags, x0
li x8, 2415919058
amomaxu.w.rl x16, x19, (x8)
fcvt.lu.d x19, f17, rmm
csrrs x19, fflags, x0
andi x14, x18, 1562
fnmadd.s f15, f18, f14, f13, rup
csrrs x13, fflags, x0
fcvt.wu.s x17, f19, rne
csrrs x14, fflags, x0
fmv.x.d x19, f14
csrrs x16, fflags, x0
sext.h x16, x15
fnmsub.s f14, f19, f17, f18, rup
csrrs x15, fflags, x0
rem x13, x14, x19
fadd.d f13, f19, f17, dyn
csrrs x14, fflags, x0
fleq.d x14, f18, f13
csrrs x16, fflags, x0
fmsub.s f15, f20, f20, f18, rne
csrrs x19, fflags, x0
sllw x16, x14, x16
c.xor x13, x13
li x11, 2415919059
c.sw x15, 12(x11)
zext.h x13, x18
c.addiw x18, 30
sra x14, x18, x13
fcvt.s.w f13, x20, dyn
csrrs x20, fflags, x0
fence.i
maxu x19, x17, x17
sext.b x14, x18
li x2, 2415919053
c.ldsp x14, 8(sp)
fmadd.s f13, f13, f14, f17, rmm
csrrs x19, fflags, x0
fmaxm.d f14, f19, f18
csrrs x15, fflags, x0
srai x14, x16, 15
srai x14, x19, 15
c.slli x15, 4
fcvt.w.s x16, f19, rup
csrrs x19, fflags, x0
c.srai x14, 53
fcvt.l.d x16, f14, dyn
csrrs x19, fflags, x0
li x12, 2415919062
sh x16, 16(x12)
li x9, 2415919037
fsd f18, 1(x9)
csrrs x15, fflags, x0
zext.h x19, x16
rem x19, x18, x18
fcvt.s.wu f20, x18, rne
csrrs x17, fflags, x0
fmadd.s f20, f13, f18, f15, dyn
csrrs x20, fflags, x0
minu x13, x20, x20
fmaxm.d f13, f20, f20
csrrs x14, fflags, x0
li x12, 2415919039
sh x14, 16(x12)
sh2add x18, x20, x16
fmv.w.x f13, x17
csrrs x16, fflags, x0
fcvt.d.w f15, x16
csrrs x18, fflags, x0
fltq.s x19, f16, f18
csrrs x19, fflags, x0
c.and x15, x14
fmsub.s f19, f18, f13, f17, rmm
csrrs x13, fflags, x0
fnmsub.s f17, f18, f14, f20, dyn
csrrs x16, fflags, x0
sll x15, x16, x17
fmadd.s f20, f14, f19, f18, dyn
csrrs x14, fflags, x0
sraiw x13, x14, 20
feq.d x18, f17, f19
csrrs x15, fflags, x0
li x10, 2415919053
amoor.w.aqrl x17, x19, (x10)
fminm.s f20, f18, f16
csrrs x18, fflags, x0
fcvt.d.lu f15, x20, rdn
csrrs x18, fflags, x0
mulhsu x13, x13, x16
fnmsub.d f17, f18, f15, f16, dyn
csrrs x18, fflags, x0
c.mv x17, x16
c.slli x17, 28
li x8, 2415919038
amoadd.w x15, x16, (x8)
li x12, 2415919038
amoadd.w.aq x13, x20, (x12)
li x11, 2415919038
amoand.w.rl x17, x19, (x11)
remu x17, x17, x19
add.uw x19, x16, x20
fmaxm.d f20, f15, f18
csrrs x17, fflags, x0
fsub.s f19, f14, f20, rne
csrrs x20, fflags, x0
fcvt.w.s x20, f13, dyn
csrrs x19, fflags, x0
sh3add x13, x15, x18
csrrsi x16, dpc, 10
fence.i
fmin.s f16, f17, f18
csrrs x19, fflags, x0
fmaxm.s f17, f16, f19
csrrs x13, fflags, x0
fcvt.w.s x13, f16, dyn
csrrs x17, fflags, x0
fence.i
fsgnj.d f18, f13, f19
csrrs x18, fflags, x0
remw x20, x14, x14
fence.i
max x13, x18, x18
li x9, 2415919049
amomin.w.rl x13, x15, (x9)
fmsub.d f16, f17, f16, f16, rtz
csrrs x16, fflags, x0
c.ebreak
li x11, 2415919059
lh x14, 1(x11)
li x9, 2415919062
amominu.d.rl x19, x15, (x9)
li x10, 2415919049
sh x19, 14(x10)
fnmsub.d f19, f15, f19, f19, rdn
csrrs x20, fflags, x0
mul x17, x17, x18
slli.uw x15, x18, 45
ctzw x15, x18
fmv.w.x f15, x18
csrrs x17, fflags, x0
li x9, 2415919060
sw x18, 14(x9)
sh2add.uw x18, x20, x14
bset x15, x15, x13
csrrwi x19, fcsr, 20
fminm.s f15, f17, f14
csrrs x14, fflags, x0
fence.i
srl x20, x13, x13
slli.uw x18, x17, 40
addi x14, x20, -1511
li x8, 2415919032
amoand.d.aq x19, x15, (x8)
li x10, 2415919033
amoadd.w.aqrl x17, x13, (x10)
fence.tso
fround.d f16, f14, rdn
csrrs x19, fflags, x0
fminm.s f18, f17, f19
csrrs x14, fflags, x0
slli x18, x19, 6
li x10, 2415919055
amoxor.w.aqrl x20, x14, (x10)
li x8, 2415919060
amomax.w.aq x18, x19, (x8)
slli x14, x20, 62
fleq.s x16, f18, f17
csrrs x15, fflags, x0
li x2, 2415919047
c.swsp x18, 4(sp)
fdiv.s f17, f19, f18, rtz
csrrs x18, fflags, x0
fadd.d f15, f16, f13, rmm
csrrs x13, fflags, x0
c.subw x13, x15
li x10, 2415919033
lwu x14, 7(x10)
mulhsu x18, x20, x15
fence ior, iorw
slliw x14, x13, 28
slli.uw x20, x17, 62
fcvt.d.l f20, x13, rmm
csrrs x14, fflags, x0
fmaxm.d f15, f18, f18
csrrs x16, fflags, x0
fsub.d f13, f15, f18, rtz
csrrs x17, fflags, x0
srai x13, x13, 29
lui x15, 647168
and x14, x15, x19
cpopw x16, x17
fmul.s f16, f15, f19, dyn
csrrs x17, fflags, x0
li x10, 2415919035
amoadd.d.rl x13, x13, (x10)
fcvt.s.d f17, f19, rdn
csrrs x19, fflags, x0
fmul.s f15, f14, f16, rne
csrrs x16, fflags, x0
li x9, 2415919046
amomin.w x15, x14, (x9)
srai x13, x13, 38
fcvt.l.s x13, f18, rdn
csrrs x15, fflags, x0
fmsub.d f16, f14, f13, f18, rmm
csrrs x16, fflags, x0
fadd.d f16, f18, f15, rmm
csrrs x17, fflags, x0
sll x20, x16, x17
fmul.s f13, f20, f18, dyn
csrrs x19, fflags, x0
li x11, 2415919055
amoadd.w.aqrl x13, x20, (x11)
fcvt.s.wu f20, x20, rtz
csrrs x19, fflags, x0
divuw x19, x13, x20
divuw x19, x17, x20
fence.i
fence.i
slli.uw x14, x20, 59
fence.i
li x11, 2415919062
amoadd.d x17, x19, (x11)
xor x13, x15, x17
mulh x13, x20, x20
fcvt.l.d x18, f16, dyn
csrrs x14, fflags, x0
fcvt.wu.s x14, f17, rup
csrrs x19, fflags, x0
c.and x15, x14
bseti x20, x13, 60
fcvt.s.l f18, x14, dyn
csrrs x15, fflags, x0
fsgnjx.d f19, f15, f17
csrrs x17, fflags, x0
fltq.d x15, f17, f18
csrrs x19, fflags, x0
fsqrt.d f14, f17, rne
csrrs x16, fflags, x0
li x12, 2415919050
lb x14, 10(x12)
li x9, 2415919062
amoswap.w.rl x16, x13, (x9)
lui x14, 827392
ctzw x17, x14
li x11, 2415919043
amoxor.d.aqrl x16, x16, (x11)
fmadd.s f13, f14, f13, f13, dyn
csrrs x19, fflags, x0
c.and x13, x15
sll x16, x18, x17
sh3add x14, x19, x17
fcvt.s.d f19, f16, dyn
csrrs x17, fflags, x0
fmv.w.x f16, x16
csrrs x18, fflags, x0
fsub.d f16, f13, f13, dyn
csrrs x13, fflags, x0
divw x14, x19, x16
slt x14, x15, x15
c.lui x14, 0x1
or x18, x14, x14
li x12, 2415919070
amoswap.w.rl x13, x17, (x12)
sraw x15, x17, x17
li x11, 2415919049
c.sw x14, 12(x11)
sllw x16, x20, x13
li x12, 2415919061
fsd f20, 15(x12)
csrrs x17, fflags, x0
mulhu x18, x18, x14
li x11, 2415919036
amoxor.w.aqrl x19, x13, (x11)
divu x16, x13, x16
c.add x15, x13
li x10, 2415919066
lb x13, 9(x10)
bext x18, x15, x18
fsgnjn.s f15, f20, f20
csrrs x20, fflags, x0
remu x16, x19, x18
fsgnjn.d f13, f20, f14
csrrs x14, fflags, x0
fli.d f16, 1.25
csrrs x20, fflags, x0
fdiv.d f16, f17, f13, rmm
csrrs x13, fflags, x0
fcvt.wu.d x16, f16, rne
csrrs x14, fflags, x0
mul x18, x17, x15
fsgnjx.d f13, f20, f13
csrrs x18, fflags, x0
li x11, 2415919055
lbu x17, 4(x11)
c.subw x14, x14
slli x17, x15, 45
c.slli x20, 6
fcvt.w.s x14, f16, dyn
csrrs x15, fflags, x0
maxu x15, x20, x17
sext.h x19, x18
remw x16, x17, x15
fnmadd.s f17, f20, f14, f20, dyn
csrrs x19, fflags, x0
fmv.d.x f15, x17
csrrs x13, fflags, x0
fsgnjx.s f20, f15, f20
csrrs x16, fflags, x0
c.addiw x17, -16
fence iorw, iw
fcvt.wu.d x14, f15, dyn
csrrs x16, fflags, x0
mulh x17, x19, x19
or x17, x16, x13
fence orw, iorw
sraw x16, x19, x15
c.slli x20, 46
slt x19, x14, x16
bext x14, x18, x15
fmax.d f20, f13, f15
csrrs x13, fflags, x0
divw x14, x14, x15
li x10, 2415919066
amomaxu.w.aqrl x20, x19, (x10)
fli.d f20, 1.25
csrrs x17, fflags, x0
mulhsu x19, x16, x18
bseti x17, x16, 24
fsqrt.d f17, f19, rup
csrrs x19, fflags, x0
li x2, 2415919037
c.sdsp x16, 8(sp)
sh1add x20, x16, x13
li x8, 2415919072
amoxor.d.rl x19, x20, (x8)
fmv.w.x f20, x15
csrrs x15, fflags, x0
divuw x15, x15, x18
c.addi16sp sp, 16
fnmadd.d f15, f20, f14, f17, rup
csrrs x16, fflags, x0
fsgnjx.d f20, f16, f16
csrrs x19, fflags, x0
li x9, 2415919042
amomaxu.w.rl x19, x15, (x9)
fcvt.s.d f15, f18, rne
csrrs x17, fflags, x0
li x10, 2415919063
lw x20, 13(x10)
li x8, 2415919046
amoor.d.rl x20, x18, (x8)
fleq.d x14, f16, f17
csrrs x16, fflags, x0
bset x18, x17, x20
sh2add x19, x15, x20
li x8, 2415919065
amomaxu.d.aqrl x13, x19, (x8)
maxu x16, x19, x18
fcvt.s.w f20, x19, rtz
csrrs x19, fflags, x0
li x12, 2415919065
amoswap.d.aqrl x15, x19, (x12)
li x2, 2415919036
c.ldsp x15, 16(sp)
c.lui x17, 0xffff4
sraiw x18, x16, 15
feq.s x15, f18, f13
csrrs x16, fflags, x0
li x10, 2415919062
lw x14, 0(x10)
fcvt.l.d x14, f15, dyn
csrrs x19, fflags, x0
sh2add x15, x17, x15
li x11, 2415919070
fld f16, 5(x11)
csrrs x15, fflags, x0
sh1add.uw x14, x17, x13
slliw x13, x17, 1
fclass.d x17, f14
csrrs x18, fflags, x0
sltiu x20, x16, 1468
li x10, 2415919037
amomaxu.d x17, x20, (x10)
fdiv.s f18, f20, f18, rup
csrrs x14, fflags, x0
ori x19, x14, 1097
li x9, 2415919056
amomaxu.d.aqrl x20, x15, (x9)
fle.s x15, f14, f15
csrrs x18, fflags, x0
sub x18, x19, x16
li x10, 2415919032
amomaxu.w.rl x19, x18, (x10)
li x2, 2415919035
c.sdsp x16, 16(sp)
fle.d x20, f13, f17
csrrs x16, fflags, x0
divw x15, x16, x19
fence.i
fmv.x.d x17, f17
csrrs x19, fflags, x0
slli x17, x18, 42
div x20, x16, x16
sraiw x20, x20, 24
li x10, 2415919062
c.sw x13, 12(x10)
c.andi x13, 16
fsub.s f18, f19, f13, rup
csrrs x20, fflags, x0
fence.i
andi x19, x15, -1210
li x8, 2415919050
lwu x13, 2(x8)
fsgnjx.s f16, f13, f18
csrrs x18, fflags, x0
fli.s f16, 256.0
csrrs x18, fflags, x0
li x9, 2415919065
lhu x20, 2(x9)
fnmadd.s f17, f13, f16, f20, rup
csrrs x16, fflags, x0
fclass.d x16, f14
csrrs x20, fflags, x0
fcvt.w.d x14, f16, dyn
csrrs x20, fflags, x0
srl x18, x16, x20
fcvt.wu.d x16, f13, dyn
csrrs x16, fflags, x0
li x10, 2415919044
fsd f15, 9(x10)
csrrs x20, fflags, x0
fmv.x.d x13, f20
csrrs x18, fflags, x0
c.addw x14, x14
slli.uw x17, x13, 18
fmax.d f14, f15, f17
csrrs x19, fflags, x0
min x17, x13, x14
fnmsub.s f13, f15, f19, f18, dyn
csrrs x17, fflags, x0
bext x18, x15, x20
fmadd.d f18, f16, f17, f16, rup
csrrs x19, fflags, x0
li x2, 2415919067
c.sdsp x19, 0(sp)
bset x16, x18, x20
flt.s x20, f14, f13
csrrs x15, fflags, x0
c.addw x14, x13
srli x15, x19, 45
cpopw x20, x14
li x11, 2415919044
fsw f19, 10(x11)
csrrs x13, fflags, x0
fround.d f19, f18, rmm
csrrs x17, fflags, x0
fadd.d f13, f16, f20, rup
csrrs x14, fflags, x0
li x9, 2415919037
amoadd.w.aqrl x14, x17, (x9)
ori x14, x19, -1442
fsgnjn.d f13, f17, f16
csrrs x14, fflags, x0
addw x17, x20, x17
fsgnj.s f19, f19, f20
csrrs x17, fflags, x0
fmaxm.s f17, f15, f14
csrrs x13, fflags, x0
fmul.d f18, f16, f17, dyn
csrrs x15, fflags, x0
mulhsu x19, x18, x19
add x15, x13, x14
max x14, x18, x18
fltq.s x20, f18, f15
csrrs x16, fflags, x0
li x12, 2415919054
amoadd.w.aq x14, x16, (x12)
andi x20, x13, -517
add.uw x15, x13, x19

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