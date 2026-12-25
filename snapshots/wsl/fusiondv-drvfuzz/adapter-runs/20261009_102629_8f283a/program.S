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
li x13, 0x41c623747bb23dbe
li x14, 0xea29dc3f7a9a3de7
li x15, 0x750354f83702288f
li x16, 0x8672449c6533e96e
li x17, 0xb3146d2a99ccff5c
li x18, 0x8a3bf1ba278670b2
li x19, 0x7d7a86a9c1c9f77a
li x20, 0xc2bfd7f6e00029a5
li x8, 0xbd8a1ff445bb20b4
fmv.d.x f13, x8
li x8, 0xbf781e5cbac3d5b4
fmv.d.x f14, x8
li x8, 0x6fc57c9428cb1e66
fmv.d.x f15, x8
li x8, 0x62917c34e3fd680f
fmv.d.x f16, x8
li x8, 0xb376d70e6014668a
fmv.d.x f17, x8
li x8, 0xc2236bafc3465974
fmv.d.x f18, x8
li x8, 0xa3a5501cc9dd5ce7
fmv.d.x f19, x8
li x8, 0x7c2ffc7293122d33
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x459bbf33999f7c95
sd x10, 0(x9)
li x10, 0xcad0bb857c66f22f
sd x10, 8(x9)
li x10, 0x705a66b0c51c2d6c
sd x10, 16(x9)
li x10, 0x1a9d829887d7e04e
sd x10, 24(x9)
li x10, 0xd43f3f1d9df1f213
sd x10, 32(x9)
li x10, 0x70ce0beb736f8f7f
sd x10, 40(x9)
li x10, 0x83d3c0da8bbf3202
sd x10, 48(x9)
li x10, 0xccc147a78d9af7b9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.srai x14, 32
srlw x20, x15, x16
slliw x19, x19, 22
li x12, 2415919051
c.sd x15, 0(x12)
fsub.d f19, f18, f16, rdn
csrrs x16, fflags, x0
srli x19, x13, 49
fcvtmod.w.d x13, f17, rtz
csrrs x13, fflags, x0
sh2add.uw x14, x15, x17
sllw x20, x19, x14
slli x17, x20, 43
csrrsi x16, mscratch, 2
fcvt.lu.d x18, f13, dyn
csrrs x19, fflags, x0
fsub.s f20, f18, f15, rtz
csrrs x19, fflags, x0
fcvt.w.d x16, f17, rmm
csrrs x16, fflags, x0
li x2, 2415919060
c.lwsp x16, 12(sp)
fround.s f13, f14, rup
csrrs x19, fflags, x0
xori x20, x13, 1713
slli x18, x19, 57
fence.i
fence.i
subw x18, x13, x18
fmadd.s f20, f17, f13, f16, dyn
csrrs x19, fflags, x0
li x11, 2415919040
amoswap.d x18, x16, (x11)
srlw x16, x18, x16
divw x13, x20, x17
feq.s x19, f16, f16
csrrs x20, fflags, x0
fnmsub.d f20, f18, f20, f18, dyn
csrrs x18, fflags, x0
c.subw x14, x15
fcvt.d.lu f14, x19, rmm
csrrs x16, fflags, x0
fmul.s f16, f17, f14, dyn
csrrs x19, fflags, x0
c.ebreak
li x8, 2415919058
amominu.d x13, x18, (x8)
li x2, 2415919057
c.swsp x19, 4(sp)
bseti x17, x15, 18
srli x18, x16, 11
sh1add.uw x14, x16, x16
fence.tso
li x8, 2415919062
lhu x14, 10(x8)
fleq.d x18, f13, f20
csrrs x19, fflags, x0
cpopw x16, x15
li x2, 2415919046
c.sdsp x13, 0(sp)
slliw x16, x14, 18
fcvt.s.lu f17, x13, dyn
csrrs x14, fflags, x0
li x12, 2415919039
ld x15, 8(x12)
max x16, x18, x15
fcvt.d.l f17, x19, dyn
csrrs x14, fflags, x0
fcvt.d.lu f20, x18, rtz
csrrs x14, fflags, x0
orc.b x19, x16
li x8, 2415919052
amomin.d.aqrl x15, x17, (x8)
sllw x17, x14, x17
addiw x15, x13, -1773
fcvt.d.s f13, f19
csrrs x20, fflags, x0
mulhsu x17, x18, x17
sll x17, x15, x17
minu x16, x18, x16
ctz x13, x20
flt.d x13, f15, f15
csrrs x13, fflags, x0
fclass.d x19, f16
csrrs x20, fflags, x0
fli.d f20, -1.0
csrrs x16, fflags, x0
fcvt.s.l f19, x15, rdn
csrrs x20, fflags, x0
fcvt.s.wu f20, x19, rup
csrrs x14, fflags, x0
fltq.d x13, f19, f16
csrrs x15, fflags, x0
li x9, 2415919067
sh x14, 1(x9)
fmin.d f13, f16, f15
csrrs x20, fflags, x0
fsqrt.s f20, f19, rdn
csrrs x14, fflags, x0
add.uw x16, x13, x15
bext x14, x14, x14
li x11, 2415919068
fsd f20, 15(x11)
csrrs x17, fflags, x0
srl x19, x18, x14
c.srli x13, 35
feq.s x13, f19, f18
csrrs x19, fflags, x0
li x12, 2415919033
flw f20, 13(x12)
csrrs x19, fflags, x0
feq.d x13, f18, f18
csrrs x16, fflags, x0
fltq.s x16, f18, f15
csrrs x18, fflags, x0
c.addw x14, x14
fcvt.s.lu f13, x20, dyn
csrrs x15, fflags, x0
sll x13, x20, x18
max x18, x18, x16
fsqrt.s f19, f18, dyn
csrrs x20, fflags, x0
fence.i
li x9, 2415919045
amoswap.w x13, x16, (x9)
fsgnjx.s f16, f16, f13
csrrs x15, fflags, x0
sh1add.uw x15, x17, x15
bseti x15, x16, 25
bclr x15, x13, x15
slt x19, x15, x14
sub x18, x20, x13
divw x15, x14, x20
sh2add.uw x13, x13, x16
fmadd.d f16, f19, f19, f16, dyn
csrrs x18, fflags, x0
andi x20, x19, -1940
addiw x15, x17, 868
fcvt.l.s x19, f19, dyn
csrrs x14, fflags, x0
li x10, 2415919055
sb x15, 1(x10)
fdiv.d f20, f16, f13, rmm
csrrs x17, fflags, x0
li x8, 2415919039
amoand.d.rl x13, x15, (x8)
c.li x14, 19
fcvt.wu.s x16, f13, dyn
csrrs x17, fflags, x0
fence.i
addiw x14, x14, 1299
fsgnjx.d f13, f20, f13
csrrs x17, fflags, x0
fsgnjn.s f13, f15, f20
csrrs x13, fflags, x0
divu x18, x15, x15
li x2, 2415919070
c.swsp x16, 16(sp)
sllw x15, x18, x17
li x8, 2415919060
amoand.d.rl x15, x13, (x8)
bext x14, x17, x20
remu x14, x15, x14
fsgnjn.s f14, f18, f15
csrrs x20, fflags, x0
fadd.d f17, f20, f16, rmm
csrrs x15, fflags, x0
froundnx.s f17, f14, rne
csrrs x14, fflags, x0
mul x20, x19, x14
fltq.s x17, f16, f17
csrrs x13, fflags, x0
fcvt.s.d f17, f18, dyn
csrrs x20, fflags, x0
c.sub x13, x14
flt.d x18, f16, f20
csrrs x15, fflags, x0
li x9, 2415919042
fld f18, 12(x9)
csrrs x13, fflags, x0
li x9, 2415919062
amoor.w.aqrl x13, x13, (x9)
fcvt.wu.s x20, f18, dyn
csrrs x13, fflags, x0
fence.i
fnmsub.d f17, f16, f17, f16, dyn
csrrs x17, fflags, x0
fmv.x.d x16, f15
csrrs x14, fflags, x0
fle.s x16, f13, f15
csrrs x14, fflags, x0
fmin.d f19, f15, f19
csrrs x19, fflags, x0
li x8, 2415919062
amomaxu.w.aq x14, x19, (x8)
fmax.s f13, f20, f15
csrrs x18, fflags, x0
li x8, 2415919048
amominu.w x19, x15, (x8)
fcvt.d.w f18, x19
csrrs x20, fflags, x0
flt.s x18, f16, f13
csrrs x14, fflags, x0
li x9, 2415919056
c.sw x13, 16(x9)
sh1add.uw x19, x14, x14
li x8, 2415919068
amoadd.d.aqrl x20, x13, (x8)
add x17, x19, x17
fclass.d x20, f20
csrrs x13, fflags, x0
flt.d x20, f16, f16
csrrs x19, fflags, x0
li x9, 2415919067
flw f13, 9(x9)
csrrs x20, fflags, x0
fli.d f16, 0.5
csrrs x20, fflags, x0
sh1add.uw x17, x16, x18
c.andi x15, -14
fcvt.lu.d x16, f15, dyn
csrrs x15, fflags, x0
fcvt.wu.d x18, f15, rdn
csrrs x14, fflags, x0
srliw x15, x18, 21
c.srli x14, 48
sh3add x15, x18, x15
sltiu x13, x19, -417
li x10, 2415919036
amoswap.d.aqrl x15, x15, (x10)
c.li x13, -29
li x12, 2415919045
fsd f16, 1(x12)
csrrs x15, fflags, x0
mulhu x15, x13, x18
subw x15, x19, x18
fmin.d f14, f17, f18
csrrs x16, fflags, x0
divw x19, x18, x19
cpopw x14, x14
sext.h x13, x14
mulhu x18, x16, x17
srli x19, x19, 9
flt.s x16, f18, f15
csrrs x20, fflags, x0
feq.s x15, f16, f19
csrrs x19, fflags, x0
li x10, 2415919052
fsw f13, 9(x10)
csrrs x17, fflags, x0
fsgnjn.d f13, f19, f15
csrrs x14, fflags, x0
li x2, 2415919033
c.sdsp x13, 16(sp)
sraiw x20, x19, 5
csrrwi x15, mcause, 20
mulhsu x20, x18, x20
sltu x14, x18, x14
andi x17, x19, 74
cpopw x14, x17
flt.s x14, f16, f20
csrrs x13, fflags, x0
li x9, 2415919046
fsd f16, 6(x9)
csrrs x17, fflags, x0
binv x17, x20, x14
fcvt.s.lu f16, x20, rup
csrrs x13, fflags, x0
fdiv.s f14, f15, f17, rne
csrrs x19, fflags, x0
c.andi x13, 29
slti x13, x14, -1113
c.mv x14, x14
c.andi x13, 27
fence.i
sltu x19, x17, x18
li x9, 2415919044
amoswap.d x13, x13, (x9)
fsgnjn.s f16, f19, f19
csrrs x15, fflags, x0
mul x13, x17, x16
li x8, 2415919056
amomax.w x16, x14, (x8)
li x9, 2415919061
fld f20, 11(x9)
csrrs x18, fflags, x0
li x9, 2415919067
amomin.w.aq x19, x16, (x9)
li x12, 2415919054
amominu.w x13, x19, (x12)
li x2, 2415919065
c.sdsp x17, 8(sp)
remw x13, x15, x19
li x8, 2415919039
amoxor.d.aqrl x16, x14, (x8)
li x12, 2415919041
amomaxu.d x16, x14, (x12)
li x10, 2415919052
lh x19, 0(x10)
divuw x18, x14, x16
mul x20, x18, x15
remuw x19, x18, x16
sra x18, x13, x20
fsgnjx.s f19, f15, f16
csrrs x16, fflags, x0
fle.d x15, f20, f17
csrrs x19, fflags, x0
add x13, x15, x15
mulhu x19, x20, x13
fdiv.d f14, f14, f20, rtz
csrrs x16, fflags, x0
feq.s x20, f16, f18
csrrs x16, fflags, x0
fsgnjx.d f13, f13, f19
csrrs x15, fflags, x0
fdiv.s f13, f16, f15, rup
csrrs x15, fflags, x0
fsgnj.s f16, f19, f14
csrrs x20, fflags, x0
fcvt.s.l f20, x14, rdn
csrrs x20, fflags, x0
fcvtmod.w.d x13, f15, rtz
csrrs x17, fflags, x0
fcvt.w.s x18, f17, dyn
csrrs x14, fflags, x0
div x17, x20, x18
sh2add.uw x17, x13, x20
froundnx.d f16, f15, rtz
csrrs x20, fflags, x0
ctzw x16, x17
c.or x15, x13
froundnx.d f16, f15, dyn
csrrs x13, fflags, x0
fmax.s f16, f13, f20
csrrs x14, fflags, x0
c.ebreak
li x12, 2415919042
c.ld x15, 8(x12)
fcvt.w.s x19, f14, dyn
csrrs x15, fflags, x0
fsqrt.d f18, f18, dyn
csrrs x20, fflags, x0
froundnx.d f19, f18, dyn
csrrs x15, fflags, x0
fnmsub.d f13, f15, f16, f17, rdn
csrrs x17, fflags, x0
andi x13, x16, 1633
fnmadd.d f14, f14, f14, f20, dyn
csrrs x14, fflags, x0
xori x15, x16, 1882
flt.s x16, f17, f15
csrrs x17, fflags, x0
fminm.s f18, f20, f16
csrrs x18, fflags, x0
li x11, 2415919050
lb x18, 3(x11)
subw x13, x16, x13
c.addiw x13, -7
fsgnjx.d f19, f14, f17
csrrs x14, fflags, x0
fence.i
bext x17, x20, x19
li x12, 2415919069
amoor.w x16, x16, (x12)
sh3add x15, x18, x14
li x9, 2415919037
fld f20, 7(x9)
csrrs x16, fflags, x0
froundnx.d f14, f13, rtz
csrrs x20, fflags, x0
li x2, 2415919072
c.sdsp x19, 0(sp)
fdiv.d f16, f19, f13, rmm
csrrs x19, fflags, x0
flt.s x15, f14, f14
csrrs x19, fflags, x0
and x16, x14, x16
sh2add x18, x14, x18
sext.h x13, x17
remu x17, x16, x20
fround.d f16, f19, rdn
csrrs x18, fflags, x0
fence irw, ir
fence.i
sh2add.uw x18, x17, x13
fcvt.d.s f14, f16
csrrs x15, fflags, x0
li x9, 2415919063
lh x14, 12(x9)
li x11, 2415919038
lbu x16, 11(x11)
fltq.d x14, f18, f13
csrrs x14, fflags, x0
c.andi x15, -9
slliw x14, x19, 0
c.lui x18, 0xffff0
addw x18, x13, x14
fminm.s f17, f16, f17
csrrs x13, fflags, x0
sh1add.uw x18, x18, x15
feq.s x20, f13, f13
csrrs x18, fflags, x0
fmin.d f18, f14, f15
csrrs x17, fflags, x0
fsgnjx.s f14, f13, f17
csrrs x16, fflags, x0
divu x14, x17, x17
zext.h x20, x18
divuw x16, x15, x16
li x12, 2415919043
c.sd x15, 16(x12)
or x20, x18, x15
add x17, x18, x17
divu x14, x17, x14
li x11, 2415919033
amoswap.w.rl x14, x20, (x11)
fadd.d f19, f14, f20, rtz
csrrs x17, fflags, x0
li x11, 2415919037
sb x16, 15(x11)
fsub.s f17, f13, f15, dyn
csrrs x17, fflags, x0
li x11, 2415919053
amomax.d x15, x19, (x11)
li x10, 2415919058
amominu.w.rl x17, x18, (x10)
feq.d x13, f20, f15
csrrs x13, fflags, x0
c.addi x14, -8
c.addiw x13, 6
li x11, 2415919043
amoor.d.aq x14, x19, (x11)
sltu x19, x13, x19
fcvt.d.w f18, x19
csrrs x18, fflags, x0
froundnx.d f17, f17, dyn
csrrs x20, fflags, x0
sll x17, x20, x13
flt.d x19, f16, f15
csrrs x18, fflags, x0
li x2, 2415919065
c.sdsp x19, 0(sp)
c.add x14, x19
sext.h x16, x19
fcvt.lu.s x15, f16, rdn
csrrs x15, fflags, x0
c.andi x15, 25
srli x20, x16, 15
fence.i
mulhu x13, x18, x18
c.li x17, -32
or x20, x18, x16
slt x20, x13, x14
fmul.s f16, f19, f13, dyn
csrrs x14, fflags, x0
fnmadd.s f15, f20, f18, f20, rmm
csrrs x15, fflags, x0
fence.tso
c.slli x17, 34
fcvt.wu.s x13, f13, rtz
csrrs x15, fflags, x0
slli x15, x14, 14
binvi x19, x13, 61
slliw x15, x20, 22
li x11, 2415919066
amoadd.d x20, x16, (x11)
mulhsu x16, x20, x19
fence.i
addiw x13, x19, -514
li x12, 2415919065
amoswap.d.rl x14, x13, (x12)
bseti x20, x16, 55
sltu x14, x13, x17
orc.b x20, x14
fdiv.s f18, f20, f13, rup
csrrs x18, fflags, x0
sltiu x13, x15, -1946
li x8, 2415919067
amoor.d.rl x16, x15, (x8)
lui x19, 823296
li x11, 2415919063
ld x20, 14(x11)
c.nop
fence.i
fcvt.w.s x15, f20, rdn
csrrs x15, fflags, x0
fmin.d f13, f13, f13
csrrs x20, fflags, x0
fcvt.lu.d x14, f18, rdn
csrrs x16, fflags, x0
srli x13, x15, 2
fsgnj.s f17, f20, f14
csrrs x13, fflags, x0
froundnx.s f16, f16, rdn
csrrs x14, fflags, x0
li x9, 2415919055
amomin.w x19, x13, (x9)
mulhsu x14, x20, x20
li x12, 2415919050
amoor.d.aqrl x16, x17, (x12)
flt.d x16, f13, f18
csrrs x16, fflags, x0
fmaxm.d f18, f13, f17
csrrs x20, fflags, x0
fadd.s f13, f16, f15, rtz
csrrs x17, fflags, x0
li x11, 2415919041
lw x20, 11(x11)
fcvt.d.lu f16, x20, dyn
csrrs x18, fflags, x0
fcvt.l.s x19, f18, dyn
csrrs x13, fflags, x0
fsub.s f14, f20, f17, dyn
csrrs x19, fflags, x0
and x19, x20, x16
li x11, 2415919042
lh x17, 4(x11)
fsqrt.s f18, f15, rdn
csrrs x18, fflags, x0
li x8, 2415919039
amoor.w x19, x19, (x8)
fmul.d f19, f13, f14, dyn
csrrs x14, fflags, x0
fltq.s x19, f15, f13
csrrs x13, fflags, x0
ori x17, x19, 1934
xori x19, x18, 987
li x2, 2415919045
c.sdsp x15, 0(sp)
clzw x18, x16
ctz x15, x19
sraw x19, x18, x15
li x8, 2415919070
lw x14, 3(x8)
fnmadd.d f14, f14, f16, f19, dyn
csrrs x19, fflags, x0
divw x16, x15, x20
fsqrt.s f14, f14, rtz
csrrs x13, fflags, x0
c.mv x15, x15
fli.s f20, 16.0
csrrs x20, fflags, x0
fsgnjn.d f16, f16, f16
csrrs x14, fflags, x0
fcvt.s.l f16, x14, rtz
csrrs x19, fflags, x0
fcvt.s.l f18, x19, rne
csrrs x15, fflags, x0
li x8, 2415919071
amomax.w.rl x14, x19, (x8)
binv x20, x17, x20
li x2, 2415919068
c.ldsp x17, 16(sp)
subw x20, x16, x19
fsgnjn.d f18, f14, f17
csrrs x13, fflags, x0
li x10, 2415919070
lbu x15, 0(x10)
c.addw x14, x15
li x9, 2415919037
amoand.d.aq x15, x15, (x9)
li x2, 2415919038
c.lwsp x18, 0(sp)
sh2add x20, x14, x15
li x9, 2415919061
amomax.w x14, x17, (x9)
fsgnjx.s f15, f16, f16
csrrs x15, fflags, x0
sh2add x13, x15, x13
remw x20, x14, x14
fence.i
feq.d x14, f20, f17
csrrs x16, fflags, x0
feq.d x16, f18, f17
csrrs x15, fflags, x0
li x10, 2415919045
lhu x19, 11(x10)
fle.d x15, f20, f13
csrrs x16, fflags, x0
and x16, x15, x18
subw x17, x20, x15
froundnx.d f16, f18, dyn
csrrs x13, fflags, x0
fcvt.s.l f13, x19, dyn
csrrs x18, fflags, x0
li x8, 2415919065
amoor.d.rl x20, x20, (x8)
maxu x16, x18, x19
maxu x19, x20, x20
binv x16, x14, x20
li x12, 2415919056
amoand.w.aqrl x13, x14, (x12)
bexti x17, x17, 17
and x14, x18, x16
sltu x17, x20, x19
sh2add.uw x19, x13, x16
fmul.d f17, f17, f18, rmm
csrrs x13, fflags, x0
fsgnjx.s f19, f13, f14
csrrs x15, fflags, x0
li x11, 2415919042
amoor.d.aqrl x14, x17, (x11)
sh2add x20, x18, x17
c.nop
bclr x17, x19, x15
fdiv.d f16, f20, f16, rdn
csrrs x16, fflags, x0
c.sub x14, x15
fsub.s f13, f15, f19, rdn
csrrs x20, fflags, x0
fdiv.s f13, f17, f19, dyn
csrrs x15, fflags, x0
orc.b x17, x19
c.addiw x17, 24
min x18, x13, x17
fence.i
zext.h x15, x13
addw x13, x20, x17
c.or x14, x14
fence.i
slti x14, x19, -882
li x2, 2415919065
c.swsp x16, 4(sp)
li x12, 2415919048
lhu x14, 3(x12)
srai x17, x17, 53
fence.i
c.addi16sp sp, 16
bclr x14, x13, x17
c.addi x19, 22
fmul.d f16, f20, f20, dyn
csrrs x18, fflags, x0
fle.d x13, f17, f15
csrrs x13, fflags, x0
li x12, 2415919046
amomin.d.aqrl x16, x16, (x12)
remu x19, x16, x14
fmsub.d f20, f20, f13, f15, dyn
csrrs x14, fflags, x0
fround.s f16, f16, rtz
csrrs x14, fflags, x0
bclri x19, x17, 11
fmv.x.d x20, f20
csrrs x19, fflags, x0
sll x13, x13, x18
and x20, x20, x16
fnmsub.s f20, f14, f19, f13, dyn
csrrs x13, fflags, x0
fmv.x.d x13, f14
csrrs x19, fflags, x0
fmv.w.x f15, x20
csrrs x19, fflags, x0
li x12, 2415919038
c.lw x14, 8(x12)
fcvtmod.w.d x17, f19, rtz
csrrs x16, fflags, x0
fminm.s f19, f16, f16
csrrs x20, fflags, x0
fle.s x18, f20, f13
csrrs x16, fflags, x0
c.addiw x14, 16
fence.i
li x12, 2415919050
flw f19, 6(x12)
csrrs x13, fflags, x0
li x2, 2415919056
c.lwsp x17, 16(sp)
c.subw x15, x13
slt x20, x19, x20
bclr x20, x17, x13
ctzw x20, x16
remu x13, x13, x18
sra x19, x15, x13
fmadd.s f18, f14, f17, f18, dyn
csrrs x14, fflags, x0
c.mv x19, x14
remuw x17, x19, x13
fcvt.lu.d x17, f13, rtz
csrrs x17, fflags, x0
sh1add x15, x19, x14
li x10, 2415919049
ld x17, 7(x10)
fcvtmod.w.d x14, f13, rtz
csrrs x13, fflags, x0
srl x16, x15, x16
srlw x15, x19, x20
c.and x15, x13
ctzw x14, x18
c.addw x15, x14
csrrsi x18, instret, 2
li x10, 2415919071
amomin.d.aqrl x16, x20, (x10)
li x12, 2415919051
amominu.d.rl x19, x17, (x12)
maxu x15, x19, x20
li x12, 2415919045
amominu.w.rl x16, x15, (x12)
fltq.s x13, f18, f14
csrrs x16, fflags, x0
li x9, 2415919054
fsw f20, 16(x9)
csrrs x13, fflags, x0
li x12, 2415919051
amomaxu.d.rl x14, x18, (x12)
fcvt.d.l f18, x17, rne
csrrs x19, fflags, x0
fcvt.d.s f15, f18
csrrs x14, fflags, x0
fleq.s x16, f14, f17
csrrs x16, fflags, x0
slti x15, x20, -618
li x11, 2415919039
amoand.w x15, x15, (x11)
li x2, 2415919055
c.sdsp x18, 0(sp)
min x14, x14, x13
li x12, 2415919041
amomax.d.aqrl x20, x20, (x12)
li x9, 2415919063
lh x15, 10(x9)
fcvt.s.l f13, x14, dyn
csrrs x14, fflags, x0
fcvt.d.w f17, x15
csrrs x19, fflags, x0
fcvt.s.lu f18, x15, dyn
csrrs x17, fflags, x0
fsqrt.d f15, f18, dyn
csrrs x13, fflags, x0
remuw x18, x13, x18
c.sub x15, x13
fltq.s x16, f18, f15
csrrs x14, fflags, x0
fmsub.d f16, f20, f16, f14, rtz
csrrs x14, fflags, x0
li x8, 2415919032
sh x18, 0(x8)
li x11, 2415919043
sh x13, 5(x11)
c.sub x14, x13
sh1add.uw x14, x18, x16
fmv.x.w x15, f15
csrrs x14, fflags, x0
c.lui x18, 0xffff6
clzw x19, x17
fsgnjn.d f19, f17, f15
csrrs x14, fflags, x0
c.ebreak
li x10, 2415919041
sd x13, 5(x10)
fcvt.d.s f13, f20
csrrs x17, fflags, x0
li x10, 2415919054
amominu.d.rl x20, x14, (x10)
li x12, 2415919068
amominu.d.aq x16, x20, (x12)
fmsub.d f17, f17, f19, f18, rdn
csrrs x17, fflags, x0
c.nop
max x15, x16, x20
fence ow, ir
fcvt.s.wu f17, x13, rup
csrrs x19, fflags, x0
bext x13, x19, x18
c.mv x18, x19
fcvt.s.d f17, f13, rup
csrrs x13, fflags, x0
andi x14, x16, 65
feq.s x19, f20, f16
csrrs x17, fflags, x0
li x8, 2415919046
c.sd x15, 8(x8)
feq.s x19, f18, f19
csrrs x15, fflags, x0
fnmsub.s f17, f20, f14, f17, rup
csrrs x17, fflags, x0
c.add x13, x15
lui x14, 290816
froundnx.s f19, f14, rdn
csrrs x19, fflags, x0
li x11, 2415919049
amominu.d.rl x17, x15, (x11)
sra x16, x19, x16
fcvt.wu.d x14, f18, dyn
csrrs x15, fflags, x0
c.addw x13, x13
flt.d x14, f13, f13
csrrs x16, fflags, x0
srai x19, x13, 47
froundnx.d f15, f17, dyn
csrrs x16, fflags, x0
srl x19, x19, x16
li x12, 2415919048
amoxor.w x15, x15, (x12)
sub x18, x14, x17
fmin.d f18, f15, f17
csrrs x14, fflags, x0
li x12, 2415919034
amomaxu.w.aq x18, x19, (x12)
mulhsu x14, x16, x14
c.li x16, -28
fcvt.d.l f19, x16, dyn
csrrs x19, fflags, x0
fnmadd.s f13, f17, f15, f16, dyn
csrrs x15, fflags, x0
fle.d x18, f13, f16
csrrs x19, fflags, x0
li x11, 2415919050
lhu x15, 4(x11)
maxu x18, x18, x14
fleq.d x14, f17, f15
csrrs x19, fflags, x0
fmax.d f19, f19, f18
csrrs x14, fflags, x0
slt x17, x19, x14
fmax.d f19, f16, f20
csrrs x13, fflags, x0
divu x15, x17, x20
fdiv.d f15, f20, f16, rtz
csrrs x18, fflags, x0
fmin.d f13, f15, f14
csrrs x20, fflags, x0
li x10, 2415919069
amoswap.w.aqrl x17, x14, (x10)
div x15, x14, x16
li x11, 2415919037
lb x16, 3(x11)
fltq.s x17, f20, f15
csrrs x17, fflags, x0
binvi x17, x16, 7
fence.i
fence.i
bext x16, x14, x15
fcvt.wu.d x18, f15, rmm
csrrs x16, fflags, x0
slt x15, x14, x13
fmul.s f14, f17, f15, rup
csrrs x20, fflags, x0
fcvt.d.wu f13, x15
csrrs x14, fflags, x0
li x2, 2415919032
c.swsp x13, 0(sp)
c.sub x14, x14
slti x20, x20, -191
fcvt.l.d x17, f20, rdn
csrrs x19, fflags, x0
add x14, x20, x18
or x15, x20, x16
sltiu x17, x13, 650
c.addi x13, 29
li x2, 2415919034
c.swsp x13, 16(sp)
srli x13, x16, 29
fcvt.s.lu f15, x20, dyn
csrrs x14, fflags, x0
sll x14, x17, x15
slli.uw x15, x20, 18
cpopw x18, x15
ctz x14, x15
csrrwi x20, frm, 27
fround.s f13, f13, rmm
csrrs x17, fflags, x0
li x10, 2415919055
c.sw x14, 8(x10)
li x12, 2415919038
amoadd.d.aq x18, x15, (x12)
li x2, 2415919040
c.sdsp x14, 0(sp)
max x19, x15, x19
cpopw x20, x17
mulw x14, x20, x15
bseti x20, x17, 51
li x13, 29
csrrs x18, fflags, x13
li x9, 2415919035
lhu x18, 6(x9)
rem x18, x17, x18
flt.s x16, f13, f18
csrrs x18, fflags, x0
flt.d x17, f19, f16
csrrs x17, fflags, x0
remw x16, x13, x14
fltq.s x16, f13, f13
csrrs x15, fflags, x0
ctz x17, x14
fadd.s f14, f14, f14, rdn
csrrs x17, fflags, x0
li x10, 2415919068
amoswap.w x13, x15, (x10)
max x16, x14, x16
fmul.d f15, f14, f16, rne
csrrs x13, fflags, x0
fcvt.s.l f14, x20, dyn
csrrs x19, fflags, x0
cpopw x15, x14
maxu x15, x17, x16
fmul.s f18, f20, f14, rtz
csrrs x20, fflags, x0
li x12, 2415919062
amominu.d.rl x17, x19, (x12)
fcvtmod.w.d x19, f17, rtz
csrrs x20, fflags, x0
c.sub x15, x13
rem x17, x17, x14
fclass.s x14, f18
csrrs x15, fflags, x0
fence.i
fmax.d f19, f15, f16
csrrs x15, fflags, x0
sh2add.uw x20, x16, x13
sh3add x19, x16, x13
fsgnjn.d f20, f18, f18
csrrs x19, fflags, x0
or x18, x18, x18
bclr x15, x18, x16
fcvt.d.lu f17, x16, rup
csrrs x16, fflags, x0
fcvt.d.lu f15, x19, dyn
csrrs x15, fflags, x0
bclri x17, x13, 34
fsgnjn.d f15, f19, f15
csrrs x19, fflags, x0
c.andi x13, -20
li x11, 2415919041
fsw f19, 10(x11)
csrrs x16, fflags, x0
fcvt.s.l f19, x18, rmm
csrrs x13, fflags, x0
ori x18, x15, 113
li x2, 2415919035
c.lwsp x15, 8(sp)
sra x18, x20, x20
li x10, 2415919050
amoand.w.rl x16, x15, (x10)
c.subw x15, x14
li x10, 2415919056
c.sd x13, 16(x10)
fcvt.s.w f19, x19, dyn
csrrs x18, fflags, x0
fmul.d f20, f19, f18, rtz
csrrs x16, fflags, x0
fsgnjn.s f15, f13, f20
csrrs x20, fflags, x0
xori x15, x14, -1214
c.ebreak
fmax.d f16, f17, f19
csrrs x19, fflags, x0
slti x19, x20, 1602
minu x20, x16, x17
fclass.d x18, f17
csrrs x20, fflags, x0
fmaxm.s f20, f20, f16
csrrs x13, fflags, x0
remu x14, x15, x13
li x9, 2415919062
amomax.d.aqrl x16, x16, (x9)
fcvt.s.w f16, x16, dyn
csrrs x20, fflags, x0
c.subw x13, x15
addiw x19, x17, -1690
ctz x19, x15
fence.i
ctz x18, x14
sltiu x17, x17, 71
mulh x20, x18, x18
li x8, 2415919066
amoand.w.aqrl x18, x16, (x8)
clzw x14, x14
xori x13, x18, 1829
froundnx.s f14, f13, rne
csrrs x14, fflags, x0
bexti x20, x19, 9
sh1add x17, x17, x13
fli.s f19, 32768.0
csrrs x15, fflags, x0
li x10, 2415919071
amomax.d.aq x19, x15, (x10)
li x2, 2415919062
c.ldsp x18, 8(sp)
fcvt.s.w f18, x15, rdn
csrrs x18, fflags, x0
clzw x15, x17
add x14, x20, x18
orc.b x20, x14
fcvt.w.d x13, f16, rup
csrrs x15, fflags, x0
li x13, 4
csrrs x15, frm, x13
fround.s f20, f15, dyn
csrrs x13, fflags, x0
andi x13, x19, -1883
sllw x13, x18, x15
bclr x19, x19, x13
li x9, 2415919058
lbu x13, 14(x9)
fleq.d x19, f19, f16
csrrs x19, fflags, x0
sraw x14, x18, x19
li x10, 2415919069
c.sw x14, 12(x10)
sh2add x20, x14, x20
fmsub.s f15, f14, f17, f17, rdn
csrrs x19, fflags, x0
li x8, 2415919046
sh x19, 11(x8)
li x11, 2415919042
sd x18, 14(x11)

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