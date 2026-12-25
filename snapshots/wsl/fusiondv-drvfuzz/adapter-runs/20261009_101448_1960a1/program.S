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
li x13, 0x831fa756e6e1cc55
li x14, 0x625e49ef22e414d0
li x15, 0x2f628e61649287d0
li x16, 0xe07d777ae8612c03
li x17, 0xddda5ceab807ea6b
li x18, 0xf567b8354b33cfc7
li x19, 0x66219d2ac62a4d8d
li x20, 0x18fb45b6e630571b
li x8, 0x6cba78c81bb6ee49
fmv.d.x f13, x8
li x8, 0x9f85f1c3ccef2674
fmv.d.x f14, x8
li x8, 0x5f89ff8168b76c93
fmv.d.x f15, x8
li x8, 0x2b686ae1479459d6
fmv.d.x f16, x8
li x8, 0xa413c6a9af06686b
fmv.d.x f17, x8
li x8, 0x453b876a6cc36b60
fmv.d.x f18, x8
li x8, 0x78c3af720624150
fmv.d.x f19, x8
li x8, 0x77da16c20dd45f25
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdc19331419c4553c
sd x10, 0(x9)
li x10, 0xdb3df93fa5eb06fd
sd x10, 8(x9)
li x10, 0x36e8cd7c7c5e0717
sd x10, 16(x9)
li x10, 0x43e363dfab5ce7a9
sd x10, 24(x9)
li x10, 0xc6f79c92c47f473
sd x10, 32(x9)
li x10, 0x8a16e635a8009be1
sd x10, 40(x9)
li x10, 0xb0fa002754c5d54e
sd x10, 48(x9)
li x10, 0xf19ea49ab804cb83
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srlw x14, x20, x20
mulw x14, x13, x15
clz x14, x15
li x11, 2415919044
flw f14, 5(x11)
csrrs x20, fflags, x0
li x10, 2415919035
ld x20, 16(x10)
sh3add x15, x17, x16
ori x17, x15, 1241
fence ior, iow
sh2add x17, x18, x15
li x10, 2415919043
lhu x16, 1(x10)
ctz x20, x14
remuw x15, x19, x15
li x11, 2415919060
amoand.d x16, x20, (x11)
mulh x19, x14, x19
fleq.d x18, f18, f20
csrrs x19, fflags, x0
sh3add x17, x20, x16
ctz x16, x14
li x11, 2415919058
amoand.w.aqrl x16, x19, (x11)
c.ebreak
sext.b x14, x18
fence.tso
c.slli x19, 8
sext.b x13, x19
li x12, 2415919048
c.sw x15, 4(x12)
li x9, 2415919062
c.ld x13, 16(x9)
andi x13, x15, 1975
fence.i
addiw x19, x17, 1927
fle.d x17, f19, f18
csrrs x20, fflags, x0
c.or x15, x15
feq.s x13, f13, f17
csrrs x16, fflags, x0
slti x17, x20, -1505
li x9, 2415919037
sw x20, 5(x9)
c.addi16sp sp, 16
li x12, 2415919071
amoswap.w.rl x13, x16, (x12)
li x8, 2415919038
amoand.w.aqrl x15, x19, (x8)
li x12, 2415919063
lhu x20, 6(x12)
fcvt.s.l f13, x19, dyn
csrrs x14, fflags, x0
div x18, x13, x20
li x9, 2415919035
sh x20, 8(x9)
xor x16, x14, x20
li x12, 2415919034
sw x20, 7(x12)
c.addi16sp sp, 16
fmaxm.s f14, f14, f20
csrrs x14, fflags, x0
fminm.s f17, f20, f18
csrrs x15, fflags, x0
li x10, 2415919064
amoadd.d x16, x15, (x10)
feq.s x16, f19, f13
csrrs x19, fflags, x0
fmv.x.w x16, f16
csrrs x20, fflags, x0
li x8, 2415919060
amoswap.w x17, x13, (x8)
sraiw x15, x19, 4
ctz x20, x14
rem x13, x13, x17
min x17, x17, x15
fltq.d x19, f14, f17
csrrs x14, fflags, x0
fcvt.s.d f20, f15, rup
csrrs x13, fflags, x0
fcvt.l.s x13, f13, dyn
csrrs x16, fflags, x0
fround.s f14, f14, rdn
csrrs x19, fflags, x0
clzw x20, x15
mulh x13, x16, x13
fmv.w.x f15, x16
csrrs x20, fflags, x0
fcvt.d.l f17, x20, rtz
csrrs x17, fflags, x0
li x12, 2415919042
sd x19, 1(x12)
li x10, 2415919068
amoxor.d x14, x14, (x10)
fmul.s f20, f17, f18, rtz
csrrs x19, fflags, x0
fence.tso
li x12, 2415919042
sd x13, 4(x12)
fli.d f20, 0x1.0p-15
csrrs x20, fflags, x0
fsgnj.s f19, f18, f16
csrrs x14, fflags, x0
li x10, 2415919046
sh x17, 8(x10)
rem x13, x14, x20
c.or x14, x14
c.lui x14, 0x1
remw x13, x15, x13
bext x20, x19, x13
sext.b x17, x13
fcvtmod.w.d x13, f13, rtz
csrrs x15, fflags, x0
sltiu x13, x18, 699
fcvt.s.d f14, f13, dyn
csrrs x14, fflags, x0
fnmadd.s f19, f18, f20, f15, rdn
csrrs x13, fflags, x0
sub x16, x19, x13
divw x19, x15, x16
fround.s f18, f17, rne
csrrs x16, fflags, x0
sh3add.uw x14, x14, x16
srlw x13, x16, x19
fmv.w.x f18, x13
csrrs x16, fflags, x0
fence.i
li x11, 2415919051
ld x15, 8(x11)
fence.i
xor x16, x13, x17
c.add x18, x20
rem x20, x16, x13
zext.h x17, x13
slli.uw x19, x13, 61
minu x15, x20, x18
bseti x16, x16, 1
addiw x14, x17, 137
slt x17, x14, x15
fminm.s f13, f15, f15
csrrs x18, fflags, x0
c.li x18, 16
li x9, 2415919043
fsw f14, 16(x9)
csrrs x14, fflags, x0
fcvt.d.lu f16, x18, rup
csrrs x20, fflags, x0
li x9, 2415919035
fsw f20, 16(x9)
csrrs x19, fflags, x0
sh3add x15, x20, x20
fcvt.d.lu f16, x19, rne
csrrs x17, fflags, x0
remw x20, x15, x13
li x10, 2415919032
lbu x17, 4(x10)
li x8, 2415919033
fsw f16, 5(x8)
csrrs x20, fflags, x0
lui x13, 274432
fcvt.l.s x20, f16, dyn
csrrs x18, fflags, x0
add x14, x14, x14
remu x18, x20, x13
li x12, 2415919034
amomaxu.d.rl x15, x15, (x12)
fnmadd.s f13, f20, f19, f18, rdn
csrrs x17, fflags, x0
addw x18, x18, x19
binvi x18, x14, 7
xor x16, x15, x14
fence.i
c.li x16, -24
add x14, x19, x19
bexti x18, x16, 62
c.srli x14, 32
li x10, 2415919072
fsd f13, 13(x10)
csrrs x18, fflags, x0
fleq.d x17, f16, f16
csrrs x19, fflags, x0
bclri x14, x17, 10
sltiu x15, x15, 592
c.srai x14, 12
srl x18, x13, x15
fmsub.d f20, f16, f17, f18, dyn
csrrs x19, fflags, x0
li x10, 2415919050
amominu.w x15, x17, (x10)
c.nop
c.addi x18, -14
c.nop
fsgnjx.d f20, f19, f17
csrrs x14, fflags, x0
li x10, 2415919053
amomaxu.d.aq x20, x17, (x10)
c.andi x14, -11
li x10, 2415919068
fsw f20, 5(x10)
csrrs x16, fflags, x0
fcvt.w.d x20, f16, rdn
csrrs x18, fflags, x0
fdiv.s f13, f18, f14, dyn
csrrs x13, fflags, x0
li x10, 2415919070
amomax.w.aqrl x13, x15, (x10)
c.li x18, -7
fmaxm.s f14, f16, f16
csrrs x13, fflags, x0
bext x16, x20, x19
li x11, 2415919062
amominu.d x13, x14, (x11)
bseti x14, x19, 11
li x8, 2415919043
flw f14, 14(x8)
csrrs x15, fflags, x0
fcvt.s.wu f13, x18, dyn
csrrs x13, fflags, x0
fmul.d f16, f18, f17, dyn
csrrs x13, fflags, x0
c.srai x14, 54
li x2, 2415919049
c.sdsp x18, 0(sp)
c.addw x14, x15
li x9, 2415919045
amoor.w.aq x18, x17, (x9)
li x2, 2415919041
c.sdsp x17, 0(sp)
ori x18, x13, -613
add.uw x13, x16, x19
li x12, 2415919061
amoxor.d.rl x15, x13, (x12)
rem x17, x15, x18
slli x14, x19, 42
bclr x14, x17, x19
c.srai x14, 35
ctz x19, x19
zext.h x16, x19
sh3add x19, x19, x14
froundnx.d f17, f18, dyn
csrrs x20, fflags, x0
clzw x17, x14
c.sub x15, x15
feq.s x18, f19, f17
csrrs x13, fflags, x0
fsqrt.d f13, f17, dyn
csrrs x15, fflags, x0
li x10, 2415919064
fsw f19, 9(x10)
csrrs x17, fflags, x0
fnmadd.d f17, f17, f20, f20, rup
csrrs x19, fflags, x0
max x19, x16, x14
fmv.w.x f17, x15
csrrs x16, fflags, x0
li x8, 2415919059
amomin.w.rl x17, x17, (x8)
fmv.w.x f20, x17
csrrs x19, fflags, x0
fence.i
fadd.d f16, f15, f19, rtz
csrrs x14, fflags, x0
fcvt.s.wu f15, x17, dyn
csrrs x15, fflags, x0
rem x19, x20, x18
fsgnjx.d f14, f20, f14
csrrs x20, fflags, x0
fmv.x.w x15, f15
csrrs x17, fflags, x0
sllw x14, x19, x19
sraw x15, x17, x16
sext.h x16, x15
c.addw x13, x13
fround.d f19, f20, dyn
csrrs x20, fflags, x0
fmin.d f17, f13, f15
csrrs x19, fflags, x0
bseti x15, x16, 30
fence.tso
c.and x15, x14
srai x19, x19, 43
c.ebreak
c.andi x14, -21
c.addiw x15, 20
li x12, 2415919041
amoxor.w.aqrl x16, x18, (x12)
andi x18, x20, -1177
fmv.x.d x19, f17
csrrs x19, fflags, x0
c.or x15, x13
li x11, 2415919033
amoand.d.aqrl x13, x17, (x11)
sltu x18, x15, x20
fmaxm.s f13, f18, f18
csrrs x20, fflags, x0
c.slli x17, 43
c.srli x13, 45
remu x15, x13, x19
li x12, 2415919064
amoswap.w.aqrl x17, x13, (x12)
li x9, 2415919035
amoswap.w.rl x16, x19, (x9)
c.sub x15, x15
bext x19, x17, x19
bext x18, x18, x16
li x12, 2415919035
c.ld x13, 8(x12)
fnmsub.d f14, f18, f18, f14, rdn
csrrs x16, fflags, x0
fmin.d f15, f20, f15
csrrs x20, fflags, x0
li x11, 2415919038
lw x19, 15(x11)
li x9, 2415919043
lb x17, 16(x9)
fcvt.s.wu f14, x14, dyn
csrrs x20, fflags, x0
bclri x19, x20, 48
or x16, x13, x14
max x13, x19, x15
li x8, 2415919048
fld f14, 1(x8)
csrrs x20, fflags, x0
fence.i
fclass.d x14, f18
csrrs x17, fflags, x0
li x10, 2415919045
c.ld x14, 16(x10)
zext.h x13, x13
li x2, 2415919052
c.swsp x18, 4(sp)
fmaxm.d f15, f15, f17
csrrs x16, fflags, x0
c.andi x15, 24
fnmadd.d f19, f16, f19, f14, rdn
csrrs x15, fflags, x0
remuw x15, x16, x14
zext.h x17, x17
mulhsu x17, x14, x19
li x12, 2415919045
fsw f17, 8(x12)
csrrs x16, fflags, x0
fnmadd.s f20, f15, f18, f17, rdn
csrrs x18, fflags, x0
fcvt.d.w f14, x19
csrrs x19, fflags, x0
li x2, 2415919052
c.swsp x16, 0(sp)
li x12, 2415919040
c.sw x15, 16(x12)
fsgnjn.s f15, f18, f20
csrrs x17, fflags, x0
c.add x18, x13
fcvtmod.w.d x14, f16, rtz
csrrs x17, fflags, x0
srl x14, x14, x18
fsub.s f16, f18, f20, dyn
csrrs x17, fflags, x0
clz x15, x15
li x9, 2415919043
lbu x13, 12(x9)
zext.h x20, x17
slt x14, x20, x16
fmin.s f18, f20, f13
csrrs x20, fflags, x0
min x18, x17, x13
li x11, 2415919049
lwu x16, 15(x11)
fcvt.l.s x18, f16, dyn
csrrs x13, fflags, x0
li x9, 2415919050
c.sw x13, 4(x9)
fsqrt.s f19, f19, rmm
csrrs x20, fflags, x0
subw x19, x13, x20
fsgnj.s f16, f15, f17
csrrs x20, fflags, x0
fence.i
li x11, 2415919040
lwu x16, 4(x11)
c.mv x16, x19
li x9, 2415919061
lb x19, 0(x9)
fminm.d f18, f13, f18
csrrs x17, fflags, x0
bext x16, x18, x15
mulhu x14, x18, x13
mulhsu x15, x16, x18
fleq.d x19, f16, f15
csrrs x16, fflags, x0
c.sub x15, x15
bseti x20, x18, 23
fcvt.s.l f13, x13, dyn
csrrs x19, fflags, x0
fsqrt.s f18, f15, rtz
csrrs x15, fflags, x0
divu x13, x15, x15
c.subw x13, x15
fadd.d f15, f16, f14, rtz
csrrs x16, fflags, x0
fmul.s f18, f16, f14, rdn
csrrs x13, fflags, x0
rem x14, x17, x13
slli x13, x14, 53
li x8, 2415919060
fsw f17, 5(x8)
csrrs x16, fflags, x0
c.mv x15, x16
fmul.s f15, f18, f19, rmm
csrrs x20, fflags, x0
fence irw, w
fleq.d x15, f19, f17
csrrs x18, fflags, x0
fadd.s f17, f14, f15, dyn
csrrs x19, fflags, x0
fence.i
slli.uw x14, x18, 15
li x8, 2415919040
amoswap.w x19, x18, (x8)
srlw x19, x13, x15
li x2, 2415919072
c.swsp x18, 16(sp)
fnmsub.s f13, f14, f14, f16, dyn
csrrs x19, fflags, x0
li x8, 2415919044
amoxor.d.rl x20, x20, (x8)
sraiw x14, x16, 18
binv x16, x20, x15
li x9, 2415919066
amoor.d x15, x16, (x9)
srlw x15, x19, x17
c.mv x15, x15
c.srai x13, 12
c.xor x14, x15
fsgnjn.s f19, f17, f15
csrrs x15, fflags, x0
csrrwi x17, time, 4
li x11, 2415919056
amomax.d.aqrl x15, x14, (x11)
li x11, 2415919044
amominu.d.aqrl x17, x16, (x11)
fnmadd.s f20, f14, f18, f20, rtz
csrrs x19, fflags, x0
c.subw x15, x15
li x11, 2415919062
amominu.w x15, x13, (x11)
fleq.s x20, f20, f17
csrrs x20, fflags, x0
fmul.s f20, f14, f18, dyn
csrrs x20, fflags, x0
fence.tso
fltq.d x16, f15, f14
csrrs x15, fflags, x0
li x9, 2415919062
amoand.d.aq x17, x13, (x9)
sh1add.uw x14, x20, x16
li x8, 2415919066
amominu.w x15, x15, (x8)
fsgnjx.d f13, f16, f13
csrrs x20, fflags, x0
c.addiw x13, 26
li x11, 2415919051
amoor.w.aq x15, x13, (x11)
sub x20, x20, x14
sub x19, x16, x18
zext.h x15, x13
fdiv.d f20, f14, f15, dyn
csrrs x13, fflags, x0
fsub.d f15, f15, f15, dyn
csrrs x16, fflags, x0
mulhsu x13, x16, x17
fmadd.s f18, f14, f18, f13, dyn
csrrs x14, fflags, x0
max x15, x13, x15
fcvt.l.d x15, f20, rup
csrrs x16, fflags, x0
fence.i
froundnx.d f17, f13, dyn
csrrs x15, fflags, x0
c.mv x17, x16
fmv.w.x f13, x15
csrrs x16, fflags, x0
li x11, 2415919046
amoxor.w x15, x17, (x11)
fmv.d.x f18, x14
csrrs x13, fflags, x0
fmv.w.x f16, x13
csrrs x17, fflags, x0
fli.s f19, 0x1.0p-7
csrrs x15, fflags, x0
fsgnj.s f13, f19, f14
csrrs x18, fflags, x0
fcvt.wu.d x14, f19, rne
csrrs x14, fflags, x0
fclass.s x13, f20
csrrs x18, fflags, x0
or x17, x18, x20
remuw x20, x20, x18
slti x13, x17, -385
li x8, 2415919068
sh x14, 1(x8)
fmaxm.s f16, f13, f18
csrrs x16, fflags, x0
li x9, 2415919072
sb x19, 12(x9)
fence.i
c.sub x14, x14
fcvt.d.w f18, x18
csrrs x16, fflags, x0
fmin.s f19, f13, f14
csrrs x15, fflags, x0
fsqrt.s f14, f20, rtz
csrrs x13, fflags, x0
sh3add x20, x15, x20
sllw x19, x16, x14
fsqrt.d f20, f15, rmm
csrrs x14, fflags, x0
mulh x19, x19, x18
fence.i
froundnx.d f16, f15, rtz
csrrs x20, fflags, x0
fclass.s x14, f16
csrrs x13, fflags, x0
srai x15, x14, 51
fnmsub.s f14, f19, f17, f16, dyn
csrrs x19, fflags, x0
fnmsub.d f16, f20, f17, f19, rup
csrrs x15, fflags, x0
fclass.d x17, f17
csrrs x13, fflags, x0
li x9, 2415919057
fsw f17, 13(x9)
csrrs x18, fflags, x0
li x10, 2415919061
amoor.w.aqrl x13, x14, (x10)
fmin.d f19, f17, f16
csrrs x17, fflags, x0
clz x18, x20
fcvt.d.l f13, x19, rdn
csrrs x18, fflags, x0
fadd.d f17, f15, f16, rup
csrrs x17, fflags, x0
fdiv.s f13, f17, f20, rup
csrrs x17, fflags, x0
fadd.s f13, f16, f14, rup
csrrs x17, fflags, x0
remw x15, x18, x17
fmax.s f17, f19, f20
csrrs x17, fflags, x0
froundnx.d f13, f16, rtz
csrrs x19, fflags, x0
fsqrt.s f15, f17, dyn
csrrs x20, fflags, x0
fnmsub.s f14, f13, f19, f19, rup
csrrs x13, fflags, x0
li x8, 2415919072
c.sd x15, 8(x8)
froundnx.s f15, f14, rup
csrrs x13, fflags, x0
c.ebreak
li x12, 2415919039
lh x18, 3(x12)
li x8, 2415919057
lb x13, 3(x8)
sub x18, x19, x20
cpopw x14, x18
maxu x18, x13, x14
flt.d x19, f19, f18
csrrs x20, fflags, x0
addw x19, x14, x19
c.addi16sp sp, 16
li x12, 2415919058
c.sw x14, 16(x12)
fcvt.d.lu f20, x17, rdn
csrrs x17, fflags, x0
fmin.d f19, f19, f19
csrrs x16, fflags, x0
fnmsub.s f14, f18, f16, f20, rtz
csrrs x20, fflags, x0
li x10, 2415919064
amoadd.d.aq x17, x20, (x10)
fcvt.s.w f20, x17, dyn
csrrs x20, fflags, x0
fnmadd.d f19, f19, f13, f20, rup
csrrs x14, fflags, x0
fmsub.s f13, f18, f19, f18, rup
csrrs x19, fflags, x0
sltiu x19, x15, -82
fnmadd.d f16, f19, f17, f19, rne
csrrs x18, fflags, x0
li x10, 2415919061
amomin.d x15, x13, (x10)
c.li x19, 11
fence.i
cpop x17, x17
and x17, x19, x19
li x11, 2415919057
flw f15, 1(x11)
csrrs x20, fflags, x0
fleq.d x17, f15, f16
csrrs x14, fflags, x0
li x11, 2415919050
ld x20, 12(x11)
li x17, 25
csrrs x19, fcsr, x17
sh1add.uw x18, x16, x14
mulh x14, x19, x13
clzw x18, x19
mulw x17, x14, x16
li x17, -5748505946639130503
csrrs x18, dscratch1, x17
add x15, x20, x13
li x10, 2415919062
amomaxu.d x19, x13, (x10)
fcvt.lu.s x19, f14, dyn
csrrs x14, fflags, x0
ctz x16, x20
li x11, 2415919070
amomax.d.aqrl x13, x20, (x11)
addiw x15, x18, 2026
sub x13, x15, x17
sltiu x19, x20, -901
fclass.d x18, f17
csrrs x14, fflags, x0
froundnx.d f17, f19, dyn
csrrs x14, fflags, x0
fdiv.d f18, f19, f17, dyn
csrrs x17, fflags, x0
li x9, 2415919060
amoxor.w.aqrl x16, x15, (x9)
fmv.x.d x15, f14
csrrs x20, fflags, x0
li x15, -4140968438602397461
csrrc x16, instret, x15
fminm.s f15, f16, f20
csrrs x17, fflags, x0
bext x13, x20, x18
fle.d x15, f18, f17
csrrs x13, fflags, x0
slli x14, x17, 6
fmsub.d f18, f19, f20, f19, rtz
csrrs x16, fflags, x0
slliw x13, x14, 27
fmv.w.x f20, x19
csrrs x14, fflags, x0
froundnx.d f15, f16, rne
csrrs x18, fflags, x0
fcvt.d.l f18, x20, rup
csrrs x16, fflags, x0
li x12, 2415919045
lhu x16, 3(x12)
slli.uw x18, x20, 48
fcvt.w.d x20, f16, rne
csrrs x17, fflags, x0
divu x14, x19, x15
fsgnj.s f18, f19, f13
csrrs x20, fflags, x0
srliw x16, x19, 27
fcvt.d.w f19, x20
csrrs x15, fflags, x0
fmv.x.d x14, f17
csrrs x20, fflags, x0
fcvt.w.s x16, f13, rdn
csrrs x16, fflags, x0
fsgnj.s f20, f16, f20
csrrs x17, fflags, x0
fcvt.s.l f19, x13, rup
csrrs x18, fflags, x0
c.addw x15, x15
fnmsub.d f18, f14, f16, f18, rne
csrrs x15, fflags, x0
fcvt.s.d f16, f17, dyn
csrrs x20, fflags, x0
li x10, 2415919071
amoxor.d x16, x20, (x10)
addw x19, x19, x19
feq.d x19, f14, f16
csrrs x19, fflags, x0
sra x15, x17, x16
c.sub x14, x14
fnmsub.s f16, f17, f20, f18, dyn
csrrs x19, fflags, x0
bclr x15, x18, x13
li x11, 2415919063
amoxor.d x14, x15, (x11)
fcvt.wu.d x14, f20, rne
csrrs x17, fflags, x0
fmv.d.x f16, x17
csrrs x19, fflags, x0
c.srai x14, 15
bclr x17, x16, x20
maxu x20, x19, x20
fmv.x.d x13, f14
csrrs x16, fflags, x0
c.addi x15, -3
c.and x13, x13
sraiw x18, x13, 24
c.subw x15, x14
binv x18, x17, x15
fround.d f17, f17, rup
csrrs x20, fflags, x0
srl x18, x17, x20
bclr x13, x16, x17
c.nop
li x2, 2415919059
c.ldsp x19, 8(sp)
fminm.d f15, f14, f13
csrrs x17, fflags, x0
li x11, 2415919059
lbu x20, 0(x11)
sll x14, x14, x20
fround.d f13, f18, rdn
csrrs x18, fflags, x0
sh2add x14, x16, x19
sh3add.uw x19, x14, x17
srlw x15, x17, x20
flt.s x14, f19, f15
csrrs x19, fflags, x0
fcvt.s.w f20, x18, rtz
csrrs x13, fflags, x0
srlw x19, x20, x15
li x11, 2415919068
ld x20, 12(x11)
fcvt.s.lu f14, x19, rdn
csrrs x16, fflags, x0
and x18, x17, x18
maxu x15, x18, x17
fence.i
fence.i
li x8, 2415919072
fld f20, 0(x8)
csrrs x16, fflags, x0
c.subw x15, x13
fli.d f15, 2.0
csrrs x18, fflags, x0
li x10, 2415919064
amoswap.w.aqrl x18, x13, (x10)
fcvt.s.d f20, f13, dyn
csrrs x18, fflags, x0
remuw x18, x20, x16
li x9, 2415919059
amomaxu.w.aq x13, x17, (x9)
li x12, 2415919036
amomax.w.aq x20, x18, (x12)
fsub.s f18, f16, f16, dyn
csrrs x19, fflags, x0
fence.tso
fcvt.l.d x20, f20, rne
csrrs x18, fflags, x0
mulhsu x16, x18, x18
fcvt.d.lu f18, x18, rdn
csrrs x17, fflags, x0
fsub.s f13, f20, f20, rmm
csrrs x16, fflags, x0
fsgnjx.s f19, f13, f20
csrrs x15, fflags, x0
c.add x19, x15
fcvt.wu.d x14, f13, dyn
csrrs x18, fflags, x0
fle.d x17, f13, f18
csrrs x20, fflags, x0
fence.i
c.ebreak
minu x14, x13, x19
feq.d x20, f20, f18
csrrs x14, fflags, x0
li x9, 2415919053
sd x16, 15(x9)
fadd.d f19, f17, f20, rmm
csrrs x20, fflags, x0
li x11, 2415919066
amominu.d.rl x16, x20, (x11)
fsub.d f15, f13, f14, dyn
csrrs x17, fflags, x0
li x12, 2415919053
lhu x18, 1(x12)
sh3add.uw x14, x19, x18
li x9, 2415919053
amomaxu.w.rl x18, x20, (x9)
fcvt.wu.d x18, f13, dyn
csrrs x17, fflags, x0
maxu x19, x17, x19
li x9, 2415919066
amomin.w.rl x15, x16, (x9)
fclass.d x16, f19
csrrs x17, fflags, x0
fclass.s x19, f19
csrrs x14, fflags, x0
fence.i
c.addw x13, x14
c.addw x13, x15
fcvt.lu.d x13, f18, rtz
csrrs x17, fflags, x0
fnmadd.s f16, f13, f15, f17, dyn
csrrs x13, fflags, x0
sh1add x17, x13, x14
fcvt.lu.s x19, f18, rne
csrrs x13, fflags, x0
fdiv.d f17, f18, f15, rmm
csrrs x14, fflags, x0
divuw x19, x15, x18
min x14, x15, x16
slti x17, x13, -1948
cpop x14, x17
li x9, 2415919072
amoand.w x16, x17, (x9)
li x11, 2415919033
ld x16, 11(x11)
fcvt.s.w f16, x18, dyn
csrrs x15, fflags, x0
c.sub x14, x15
srliw x19, x17, 1
fadd.s f14, f19, f20, rmm
csrrs x17, fflags, x0
remw x17, x16, x14
c.or x15, x13
flt.d x14, f17, f19
csrrs x13, fflags, x0
li x2, 2415919062
c.sdsp x17, 0(sp)
xori x17, x14, -264
fadd.s f14, f18, f17, rne
csrrs x20, fflags, x0
feq.s x14, f13, f16
csrrs x19, fflags, x0
li x9, 2415919066
amoswap.d.rl x19, x18, (x9)
li x8, 2415919070
c.sd x13, 8(x8)
li x10, 2415919052
flw f16, 1(x10)
csrrs x19, fflags, x0
li x8, 2415919059
ld x17, 11(x8)
li x9, 2415919032
amoadd.d x20, x13, (x9)
li x10, 2415919042
c.lw x13, 0(x10)
froundnx.d f20, f13, rne
csrrs x20, fflags, x0
fadd.s f14, f15, f20, dyn
csrrs x16, fflags, x0
c.ebreak
div x17, x13, x16
fmin.s f17, f16, f16
csrrs x20, fflags, x0
li x10, 2415919054
amoxor.d.rl x17, x19, (x10)
fence.i
fcvt.s.wu f14, x13, rdn
csrrs x20, fflags, x0
srai x14, x20, 21
li x11, 2415919041
sw x13, 9(x11)
li x12, 2415919053
amomin.d x15, x20, (x12)
fence.i
li x8, 2415919068
sd x15, 7(x8)
froundnx.s f14, f16, dyn
csrrs x13, fflags, x0
li x12, 2415919059
amoxor.d x18, x16, (x12)
fsgnjx.d f19, f17, f16
csrrs x18, fflags, x0
li x8, 2415919069
amoadd.w.rl x17, x14, (x8)
c.xor x15, x13
froundnx.d f17, f17, rup
csrrs x18, fflags, x0
fcvt.d.w f19, x13
csrrs x17, fflags, x0
fltq.s x14, f18, f19
csrrs x14, fflags, x0
c.andi x15, 4
bexti x14, x13, 1
li x9, 2415919071
amoor.d x17, x13, (x9)
sext.b x18, x19
li x2, 2415919059
c.ldsp x15, 0(sp)
li x8, 2415919040
lh x20, 8(x8)
feq.s x14, f14, f17
csrrs x15, fflags, x0
zext.h x15, x17
binvi x18, x17, 32
fmin.d f18, f18, f19
csrrs x13, fflags, x0
feq.d x17, f17, f13
csrrs x19, fflags, x0
li x12, 2415919071
lb x17, 13(x12)
add x17, x14, x15
ctz x18, x14
add.uw x14, x19, x19
binv x19, x13, x13
fmul.s f15, f15, f13, rmm
csrrs x15, fflags, x0
sh1add.uw x18, x18, x13
sh3add x14, x17, x14
addw x20, x19, x14
fcvt.wu.d x13, f15, rtz
csrrs x15, fflags, x0
div x17, x15, x18
mulw x16, x16, x17
li x9, 2415919045
amoswap.d.aqrl x13, x18, (x9)
li x8, 2415919063
lb x20, 0(x8)
zext.h x18, x17
subw x20, x17, x13
fli.d f13, 16.0
csrrs x15, fflags, x0
fminm.s f13, f13, f18
csrrs x14, fflags, x0
li x10, 2415919057
lwu x18, 7(x10)
li x9, 2415919040
sw x18, 16(x9)
fmaxm.d f16, f17, f16
csrrs x17, fflags, x0
slt x13, x16, x14
lui x13, 135168
c.addi x18, 24
xor x14, x15, x19
and x13, x19, x13
bseti x18, x20, 59
li x12, 2415919042
lb x16, 14(x12)
sraiw x13, x20, 15
lui x18, 471040
srli x17, x18, 53
fmsub.d f19, f14, f15, f16, rup
csrrs x16, fflags, x0
c.lui x13, 0x18
sh2add.uw x15, x19, x20
sltu x19, x14, x17
li x9, 2415919055
fld f15, 15(x9)
csrrs x18, fflags, x0
fadd.d f15, f17, f13, rdn
csrrs x16, fflags, x0
ctz x20, x17
fmadd.d f15, f20, f17, f19, dyn
csrrs x15, fflags, x0
li x12, 2415919046
amoand.w.aq x14, x18, (x12)
fence.i
li x10, 2415919064
fld f14, 15(x10)
csrrs x16, fflags, x0
fadd.d f14, f13, f19, rne
csrrs x19, fflags, x0
mulhsu x15, x18, x20
fmv.d.x f14, x18
csrrs x17, fflags, x0
csrrsi x16, fcsr, 7
fadd.s f18, f16, f20, dyn
csrrs x16, fflags, x0
mulhsu x20, x15, x17
fmv.w.x f13, x14
csrrs x16, fflags, x0
subw x17, x14, x20
fmul.d f16, f20, f14, rdn
csrrs x16, fflags, x0
fcvt.s.wu f19, x14, rtz
csrrs x19, fflags, x0
sh2add.uw x13, x20, x16
li x11, 2415919045
sd x19, 11(x11)
fli.d f14, 32768.0
csrrs x20, fflags, x0
fleq.d x19, f17, f20
csrrs x13, fflags, x0
fcvt.d.l f13, x20, rne
csrrs x19, fflags, x0
fmul.d f18, f18, f17, dyn
csrrs x14, fflags, x0
fsqrt.s f19, f15, rdn
csrrs x13, fflags, x0
li x8, 2415919067
amominu.d x20, x16, (x8)
fmaxm.s f20, f19, f14
csrrs x18, fflags, x0
sltu x16, x17, x14
li x8, 2415919046
lhu x13, 11(x8)
fence.i
slli.uw x14, x18, 29
sraw x15, x17, x16
li x12, 2415919042
sw x16, 13(x12)
csrrci x19, mcause, 22
fcvtmod.w.d x16, f16, rtz
csrrs x18, fflags, x0
fcvt.d.lu f20, x13, rne
csrrs x18, fflags, x0
fmul.d f14, f20, f14, rdn
csrrs x18, fflags, x0
sh2add.uw x18, x13, x18
cpopw x17, x17
li x12, 2415919047
c.ld x15, 8(x12)
c.and x13, x14
srl x20, x14, x14
fmax.d f17, f13, f16
csrrs x17, fflags, x0
li x10, 2415919049
ld x20, 5(x10)
li x11, 2415919059
lwu x18, 11(x11)
divuw x16, x18, x18
mulhsu x20, x15, x17
li x9, 2415919065
fsd f16, 14(x9)
csrrs x15, fflags, x0
fmin.s f18, f20, f14
csrrs x15, fflags, x0
and x18, x14, x18
csrrwi x13, frm, 31
ori x17, x17, -1719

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