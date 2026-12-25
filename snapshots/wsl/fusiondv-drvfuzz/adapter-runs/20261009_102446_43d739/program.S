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
li x13, 0xc2158da26dacc0ec
li x14, 0x137bd5a42f58bf90
li x15, 0xf03f4af56531348
li x16, 0x60b300964cacbf6a
li x17, 0x7cc9a6a25a1b327c
li x18, 0xa418cec052ca2ab1
li x19, 0x2538f48bd45aa23c
li x20, 0x14abf4bda28f03b3
li x8, 0x7e49ddd9d8a59584
fmv.d.x f13, x8
li x8, 0xb47d016de320ac8d
fmv.d.x f14, x8
li x8, 0x2bf7385a69a1327e
fmv.d.x f15, x8
li x8, 0x6d62d2e9143bbd71
fmv.d.x f16, x8
li x8, 0x3c658a481e5d2b5
fmv.d.x f17, x8
li x8, 0x112e3ff8100a5bb4
fmv.d.x f18, x8
li x8, 0xfc7c9ddb337b0d96
fmv.d.x f19, x8
li x8, 0x7a47e7e8fafce57d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf405efe98873bed
sd x10, 0(x9)
li x10, 0xb994a35699e6f4a6
sd x10, 8(x9)
li x10, 0xe527b2b7dd10df21
sd x10, 16(x9)
li x10, 0xf98423d5285b8069
sd x10, 24(x9)
li x10, 0xe78ec5836fbe849b
sd x10, 32(x9)
li x10, 0xbeb367def23f944d
sd x10, 40(x9)
li x10, 0xb237dd35a7b8f60
sd x10, 48(x9)
li x10, 0x91a2662d3ab885a4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.and x14, x15
fsqrt.d f17, f16, dyn
csrrs x19, fflags, x0
flt.s x15, f17, f19
csrrs x17, fflags, x0
sext.b x17, x20
zext.h x14, x13
feq.d x20, f18, f17
csrrs x16, fflags, x0
fli.d f15, 65536.0
csrrs x18, fflags, x0
fsqrt.d f20, f19, dyn
csrrs x17, fflags, x0
fmsub.d f13, f20, f20, f19, rmm
csrrs x16, fflags, x0
srl x15, x13, x20
sub x13, x17, x13
c.li x20, 23
bseti x14, x16, 31
minu x18, x14, x17
fmaxm.s f13, f14, f18
csrrs x20, fflags, x0
li x9, 2415919062
c.sd x15, 8(x9)
bseti x18, x14, 30
clzw x17, x13
sext.h x15, x15
sh3add x16, x16, x17
sext.b x13, x18
fcvt.s.wu f17, x14, rne
csrrs x18, fflags, x0
sh3add x18, x19, x16
li x9, 2415919069
amomax.d.aq x16, x14, (x9)
sltiu x14, x15, 1262
fmin.d f19, f18, f14
csrrs x15, fflags, x0
fmv.w.x f17, x14
csrrs x15, fflags, x0
divu x15, x16, x19
li x11, 2415919048
sb x16, 6(x11)
slli.uw x16, x20, 1
li x10, 2415919069
lwu x18, 6(x10)
add x14, x15, x17
c.sub x15, x15
remuw x15, x20, x17
li x8, 2415919041
amoswap.d.aqrl x15, x14, (x8)
andi x18, x16, -1572
li x12, 2415919048
lw x14, 8(x12)
froundnx.d f19, f18, rmm
csrrs x19, fflags, x0
slli.uw x19, x14, 61
fltq.s x18, f14, f13
csrrs x20, fflags, x0
li x8, 2415919055
amoand.w.aqrl x13, x17, (x8)
min x17, x19, x15
mulw x14, x14, x16
li x8, 2415919033
amomin.d.aqrl x19, x18, (x8)
fmax.s f16, f15, f17
csrrs x17, fflags, x0
maxu x19, x15, x18
fmv.x.d x13, f19
csrrs x17, fflags, x0
c.slli x17, 11
flt.s x18, f16, f17
csrrs x17, fflags, x0
li x9, 2415919039
ld x18, 10(x9)
c.addiw x15, 4
srl x19, x17, x20
mulw x14, x13, x19
min x20, x14, x20
sraw x15, x18, x14
li x2, 2415919067
c.lwsp x17, 4(sp)
li x12, 2415919042
sb x13, 16(x12)
ori x13, x19, -574
li x12, 2415919040
lwu x17, 14(x12)
ori x16, x19, 646
fsgnjn.d f15, f19, f19
csrrs x19, fflags, x0
fsgnjx.d f13, f15, f14
csrrs x16, fflags, x0
c.addiw x20, 27
li x10, 2415919058
c.ld x13, 16(x10)
froundnx.d f20, f18, dyn
csrrs x15, fflags, x0
bset x18, x20, x16
fmaxm.d f16, f20, f15
csrrs x15, fflags, x0
sh1add.uw x17, x14, x15
fcvt.s.wu f19, x18, rmm
csrrs x15, fflags, x0
binv x14, x14, x14
subw x17, x17, x16
fcvtmod.w.d x19, f14, rtz
csrrs x19, fflags, x0
zext.h x15, x14
fence.i
fcvt.d.w f15, x16
csrrs x19, fflags, x0
li x12, 2415919052
lh x13, 14(x12)
sll x14, x19, x14
fadd.s f19, f16, f16, rne
csrrs x14, fflags, x0
slti x15, x20, -147
c.and x15, x14
fmul.s f20, f20, f20, rmm
csrrs x13, fflags, x0
fltq.s x17, f17, f15
csrrs x18, fflags, x0
li x2, 2415919052
c.ldsp x19, 16(sp)
fsub.s f14, f17, f16, rtz
csrrs x13, fflags, x0
fmin.s f16, f18, f17
csrrs x17, fflags, x0
sh3add x19, x14, x13
li x10, 2415919052
fld f13, 9(x10)
csrrs x17, fflags, x0
bseti x15, x14, 17
c.nop
sh2add x20, x15, x16
c.andi x13, 7
fltq.s x20, f19, f19
csrrs x20, fflags, x0
fminm.d f18, f15, f17
csrrs x17, fflags, x0
slt x19, x16, x17
li x8, 2415919044
amoswap.w.rl x17, x19, (x8)
c.add x17, x20
li x12, 2415919049
amoadd.d x14, x13, (x12)
fsgnjx.s f15, f14, f16
csrrs x16, fflags, x0
orc.b x16, x15
fadd.d f16, f20, f15, rup
csrrs x15, fflags, x0
add x17, x19, x17
c.and x14, x13
cpopw x19, x13
fle.s x14, f15, f19
csrrs x13, fflags, x0
c.addw x13, x14
srlw x19, x17, x20
bclr x15, x20, x18
c.and x15, x15
fltq.d x16, f20, f14
csrrs x16, fflags, x0
fmsub.d f17, f13, f18, f16, rmm
csrrs x14, fflags, x0
li x8, 2415919066
sh x19, 8(x8)
c.nop
add x15, x15, x14
fleq.d x16, f19, f19
csrrs x17, fflags, x0
fcvt.s.w f19, x15, dyn
csrrs x20, fflags, x0
c.srli x14, 4
mulhsu x14, x18, x20
lui x17, 471040
c.and x13, x14
minu x14, x19, x13
sh2add x13, x13, x18
li x10, 2415919054
c.sw x15, 0(x10)
fcvt.wu.d x16, f16, rdn
csrrs x19, fflags, x0
fcvtmod.w.d x18, f18, rtz
csrrs x19, fflags, x0
orc.b x13, x15
sh1add.uw x16, x16, x16
fli.s f20, 2.0
csrrs x18, fflags, x0
c.andi x15, -30
li x11, 2415919045
amoand.d x15, x18, (x11)
sltiu x18, x17, 678
sh2add x13, x18, x19
maxu x18, x13, x19
cpopw x17, x13
li x12, 2415919055
amoadd.d.aq x19, x19, (x12)
flt.d x20, f18, f18
csrrs x14, fflags, x0
remuw x14, x17, x18
mul x20, x18, x17
c.ebreak
sext.h x18, x16
c.addi x14, 1
li x10, 2415919042
amomaxu.w.rl x17, x17, (x10)
fadd.s f14, f15, f19, rtz
csrrs x15, fflags, x0
c.add x18, x14
fmax.d f19, f15, f14
csrrs x19, fflags, x0
li x12, 2415919052
flw f16, 2(x12)
csrrs x17, fflags, x0
add x19, x19, x15
mulw x18, x19, x13
fli.d f19, 0.625
csrrs x19, fflags, x0
fleq.d x17, f13, f16
csrrs x19, fflags, x0
fsgnj.s f15, f14, f14
csrrs x16, fflags, x0
add.uw x20, x16, x17
fence.i
fnmadd.d f16, f13, f16, f17, rne
csrrs x17, fflags, x0
fmin.d f20, f15, f17
csrrs x19, fflags, x0
zext.h x20, x17
li x8, 2415919071
sh x15, 9(x8)
li x9, 2415919052
amoadd.w x20, x20, (x9)
fsub.d f17, f14, f13, rup
csrrs x20, fflags, x0
fmadd.s f20, f19, f18, f14, rne
csrrs x13, fflags, x0
fclass.s x17, f17
csrrs x18, fflags, x0
li x8, 2415919058
flw f14, 14(x8)
csrrs x17, fflags, x0
fsgnjn.d f20, f16, f20
csrrs x15, fflags, x0
fsqrt.d f19, f18, dyn
csrrs x17, fflags, x0
mul x19, x18, x16
min x13, x15, x17
fsub.s f14, f20, f18, dyn
csrrs x13, fflags, x0
li x9, 2415919047
amoxor.w.rl x19, x13, (x9)
slti x18, x18, -1245
c.lui x13, 0xfffeb
sh3add x19, x16, x18
li x9, 2415919068
lbu x18, 5(x9)
slliw x20, x13, 23
add.uw x18, x16, x18
li x12, 2415919060
lb x20, 8(x12)
fsqrt.d f19, f15, rup
csrrs x14, fflags, x0
fmul.s f13, f17, f14, rup
csrrs x17, fflags, x0
flt.d x20, f13, f13
csrrs x17, fflags, x0
li x8, 2415919058
amomin.d.rl x13, x17, (x8)
li x2, 2415919062
c.lwsp x19, 12(sp)
fsgnj.s f14, f18, f17
csrrs x20, fflags, x0
fmax.d f14, f19, f18
csrrs x19, fflags, x0
feq.s x20, f20, f17
csrrs x14, fflags, x0
flt.d x13, f18, f20
csrrs x18, fflags, x0
sll x20, x18, x18
minu x14, x18, x15
maxu x19, x20, x18
sllw x13, x13, x14
fround.s f20, f16, rup
csrrs x20, fflags, x0
lui x15, 126976
remw x19, x15, x18
fmv.d.x f13, x20
csrrs x19, fflags, x0
fsqrt.d f15, f14, dyn
csrrs x18, fflags, x0
li x2, 2415919033
c.lwsp x20, 16(sp)
li x11, 2415919053
c.sd x15, 8(x11)
srliw x19, x17, 12
bset x15, x18, x13
li x11, 2415919062
flw f14, 4(x11)
csrrs x18, fflags, x0
mulw x13, x18, x19
fli.s f18, 0x1.0p-7
csrrs x17, fflags, x0
lui x17, 872448
c.or x13, x14
fmsub.d f20, f18, f18, f15, dyn
csrrs x19, fflags, x0
li x9, 2415919050
amoand.d x16, x19, (x9)
srliw x13, x16, 10
andi x14, x16, -1355
divw x18, x15, x14
slti x17, x14, -980
slli x16, x16, 3
fleq.d x18, f14, f15
csrrs x18, fflags, x0
fcvt.d.lu f18, x20, dyn
csrrs x19, fflags, x0
li x11, 2415919067
c.lw x13, 4(x11)
sllw x19, x17, x20
fnmadd.d f14, f15, f14, f13, dyn
csrrs x17, fflags, x0
flt.s x15, f18, f18
csrrs x19, fflags, x0
sub x18, x15, x18
srl x15, x20, x20
li x15, 5039224829991311775
csrrs x17, instret, x15
bclri x18, x17, 47
fli.d f16, 0.5
csrrs x15, fflags, x0
flt.s x14, f20, f18
csrrs x17, fflags, x0
feq.d x17, f16, f16
csrrs x20, fflags, x0
fence.i
slti x16, x14, 732
li x8, 2415919059
amomin.d x16, x16, (x8)
li x10, 2415919044
fld f14, 5(x10)
csrrs x16, fflags, x0
c.slli x17, 47
li x9, 2415919070
amomax.d.aq x17, x17, (x9)
sllw x19, x14, x20
c.ebreak
li x10, 2415919059
amominu.d.aq x16, x18, (x10)
binvi x17, x15, 36
fround.d f14, f18, rdn
csrrs x18, fflags, x0
sll x13, x20, x18
xor x19, x20, x16
li x9, 2415919046
amoand.d.rl x14, x18, (x9)
fmul.d f19, f16, f19, dyn
csrrs x18, fflags, x0
sraw x17, x18, x13
c.addi16sp sp, 16
fence.i
li x12, 2415919060
amoxor.d x19, x15, (x12)
bseti x15, x20, 8
clzw x19, x17
fmadd.s f16, f17, f16, f16, rdn
csrrs x15, fflags, x0
rem x17, x19, x13
c.addi x15, -13
ctz x19, x13
fleq.d x14, f13, f16
csrrs x15, fflags, x0
fmaxm.s f20, f19, f19
csrrs x15, fflags, x0
fround.s f19, f15, rdn
csrrs x18, fflags, x0
fround.s f20, f17, rtz
csrrs x19, fflags, x0
bexti x16, x17, 25
fcvt.w.s x17, f13, rtz
csrrs x14, fflags, x0
li x2, 2415919040
c.lwsp x13, 12(sp)
li x12, 2415919060
lbu x19, 16(x12)
fcvt.d.s f17, f16
csrrs x16, fflags, x0
fnmadd.d f18, f18, f13, f13, dyn
csrrs x20, fflags, x0
li x9, 2415919054
fsw f18, 9(x9)
csrrs x18, fflags, x0
fsub.s f20, f19, f19, rup
csrrs x19, fflags, x0
sra x19, x18, x20
li x8, 2415919034
amomin.w.rl x13, x16, (x8)
fence.i
fsgnjn.s f13, f15, f20
csrrs x13, fflags, x0
binvi x13, x18, 11
minu x20, x19, x17
li x9, 2415919047
amominu.w x13, x16, (x9)
fence.i
divw x18, x15, x16
li x9, 2415919040
amomaxu.w x13, x13, (x9)
li x9, 2415919051
amoand.d x18, x20, (x9)
fnmsub.s f19, f16, f20, f16, dyn
csrrs x13, fflags, x0
li x12, 2415919033
amomaxu.d.aq x16, x15, (x12)
c.subw x13, x15
fadd.s f14, f18, f15, dyn
csrrs x15, fflags, x0
c.or x15, x14
fence.i
binv x20, x16, x19
fence.i
mulh x14, x13, x14
fcvt.d.wu f20, x18
csrrs x14, fflags, x0
fcvt.d.s f18, f20
csrrs x18, fflags, x0
li x9, 2415919062
flw f16, 13(x9)
csrrs x20, fflags, x0
mulw x15, x16, x19
fmv.d.x f16, x14
csrrs x20, fflags, x0
c.srli x14, 60
mulhsu x19, x13, x18
mulw x16, x13, x17
li x11, 2415919061
amoxor.w.rl x16, x19, (x11)
li x2, 2415919053
c.lwsp x19, 12(sp)
sraw x18, x20, x19
fdiv.s f18, f16, f16, rdn
csrrs x16, fflags, x0
li x12, 2415919033
amomax.d.aqrl x14, x16, (x12)
li x13, 6891606545708669118
csrrc x19, cycle, x13
fmax.d f20, f17, f16
csrrs x19, fflags, x0
or x14, x18, x14
fence.i
bclr x20, x19, x19
fcvt.d.w f19, x20
csrrs x14, fflags, x0
c.mv x14, x17
li x10, 2415919036
amoadd.w.aq x14, x20, (x10)
fsub.s f18, f16, f15, rdn
csrrs x18, fflags, x0
li x12, 2415919046
c.lw x15, 0(x12)
binv x17, x16, x16
sh2add.uw x17, x16, x13
divuw x13, x16, x20
sh3add x17, x20, x13
fsub.s f16, f18, f15, dyn
csrrs x18, fflags, x0
fsqrt.d f13, f18, dyn
csrrs x17, fflags, x0
orc.b x19, x16
fmul.s f20, f20, f17, rup
csrrs x14, fflags, x0
fcvt.d.s f14, f15
csrrs x15, fflags, x0
mulh x15, x14, x20
fence i, i
li x8, 2415919033
sb x16, 3(x8)
li x11, 2415919069
amoxor.d.rl x14, x16, (x11)
sraiw x18, x17, 26
remu x20, x19, x13
sraiw x14, x14, 27
bclr x19, x17, x18
subw x19, x18, x18
fsgnj.s f14, f19, f15
csrrs x13, fflags, x0
li x12, 2415919057
c.sw x13, 16(x12)
c.and x13, x15
fence.i
li x12, 2415919049
amoxor.w.rl x18, x16, (x12)
li x9, 2415919039
amoadd.w.aqrl x14, x15, (x9)
subw x13, x13, x15
c.lui x14, 0x11
ctz x20, x15
c.xor x15, x14
fle.d x13, f20, f17
csrrs x18, fflags, x0
fdiv.d f20, f17, f19, rtz
csrrs x16, fflags, x0
lui x14, 733184
c.ebreak
li x2, 2415919055
c.sdsp x17, 16(sp)
li x11, 2415919056
lbu x17, 8(x11)
c.xor x13, x15
li x2, 2415919045
c.sdsp x20, 16(sp)
li x11, 2415919068
amoswap.w.rl x20, x17, (x11)
c.sub x15, x15
fcvt.s.l f13, x13, rne
csrrs x16, fflags, x0
fence.i
cpopw x18, x16
li x9, 2415919046
amoswap.w.aq x15, x14, (x9)
rem x14, x17, x17
fcvt.s.d f13, f20, dyn
csrrs x16, fflags, x0
li x9, 2415919033
amoand.w.rl x13, x17, (x9)
slliw x16, x20, 3
fsub.d f15, f20, f20, rtz
csrrs x19, fflags, x0
mul x18, x13, x14
fle.s x19, f16, f16
csrrs x18, fflags, x0
addw x18, x13, x20
fli.s f13, 0.75
csrrs x20, fflags, x0
li x10, 2415919038
amoadd.d.aq x14, x15, (x10)
fsgnjx.d f14, f16, f19
csrrs x14, fflags, x0
srliw x17, x18, 24
fadd.d f14, f13, f20, rup
csrrs x20, fflags, x0
sh1add.uw x13, x19, x20
fcvt.d.s f15, f16
csrrs x15, fflags, x0
bset x18, x17, x15
fli.s f13, 2.0
csrrs x13, fflags, x0
sltu x16, x14, x15
fdiv.s f14, f16, f13, rne
csrrs x17, fflags, x0
fleq.d x19, f16, f15
csrrs x17, fflags, x0
slli x13, x13, 20
fmv.w.x f20, x15
csrrs x15, fflags, x0
li x9, 2415919035
amomaxu.w x18, x16, (x9)
li x18, 501487349907238375
csrrs x14, mscratch, x18
fmaxm.s f19, f18, f18
csrrs x16, fflags, x0
li x9, 2415919050
amoadd.d x20, x14, (x9)
li x20, -9223372036854775798
csrrs x15, mcause, x20
fcvt.l.s x17, f20, dyn
csrrs x13, fflags, x0
or x15, x16, x13
slt x15, x16, x13
sltu x19, x20, x18
xor x19, x16, x16
fnmsub.d f13, f18, f13, f20, dyn
csrrs x18, fflags, x0
fcvt.l.s x15, f13, rtz
csrrs x15, fflags, x0
li x12, 2415919053
amomax.d.rl x17, x19, (x12)
fsgnjn.s f18, f20, f20
csrrs x16, fflags, x0
fsgnjx.s f13, f14, f20
csrrs x18, fflags, x0
c.srli x14, 29
fclass.s x19, f18
csrrs x15, fflags, x0
slti x17, x17, -1577
remu x18, x18, x16
li x8, 2415919066
fsd f16, 1(x8)
csrrs x16, fflags, x0
fdiv.s f17, f18, f19, rdn
csrrs x15, fflags, x0
froundnx.d f17, f14, dyn
csrrs x18, fflags, x0
li x11, 2415919070
lh x17, 3(x11)
fnmsub.d f18, f17, f15, f19, dyn
csrrs x17, fflags, x0
srlw x14, x20, x16
div x16, x19, x16
fcvt.wu.d x13, f15, rne
csrrs x19, fflags, x0
sllw x19, x13, x13
or x13, x13, x19
fsqrt.s f15, f14, rmm
csrrs x18, fflags, x0
xori x18, x19, -1605
fnmadd.d f14, f17, f14, f17, dyn
csrrs x19, fflags, x0
c.addi16sp sp, 16
fcvt.d.lu f15, x19, rdn
csrrs x15, fflags, x0
fadd.d f14, f20, f14, dyn
csrrs x15, fflags, x0
binvi x19, x18, 63
li x8, 2415919060
lb x13, 11(x8)
fle.d x19, f13, f20
csrrs x20, fflags, x0
c.sub x15, x14
fnmadd.s f14, f15, f13, f13, rmm
csrrs x19, fflags, x0
addi x13, x19, 1621
li x11, 2415919039
amomin.w.aq x15, x17, (x11)
ori x19, x13, -195
fence.i
fnmadd.d f18, f16, f17, f18, rdn
csrrs x18, fflags, x0
sraw x13, x15, x18
srlw x18, x17, x14
c.sub x14, x13
rem x19, x18, x15
addiw x20, x18, 1982
li x8, 2415919047
amomax.w.aq x18, x15, (x8)
slt x15, x20, x20
ctz x16, x19
li x10, 2415919065
lbu x20, 2(x10)
li x2, 2415919035
c.swsp x19, 8(sp)
li x12, 2415919071
amomaxu.d x14, x14, (x12)
mulw x14, x15, x18
fmaxm.s f20, f16, f19
csrrs x14, fflags, x0
fcvt.s.w f16, x15, dyn
csrrs x19, fflags, x0
fsub.d f19, f19, f18, dyn
csrrs x15, fflags, x0
cpop x14, x13
c.srli x14, 27
fle.s x20, f18, f13
csrrs x14, fflags, x0
fcvt.wu.d x17, f20, rup
csrrs x17, fflags, x0
fence.i
slli.uw x20, x13, 14
li x12, 2415919045
amoadd.w.aq x15, x17, (x12)
fence.i
li x12, 2415919063
fsd f20, 9(x12)
csrrs x17, fflags, x0
binv x14, x18, x20
andi x18, x19, -1299
fence.i
li x8, 2415919055
sw x15, 10(x8)
fltq.s x20, f19, f16
csrrs x20, fflags, x0
c.addw x15, x15
li x9, 2415919048
amoor.w x13, x17, (x9)
fli.s f17, 2.5
csrrs x18, fflags, x0
fmv.w.x f16, x19
csrrs x20, fflags, x0
fmsub.s f15, f16, f17, f20, rne
csrrs x19, fflags, x0
fleq.s x17, f16, f18
csrrs x16, fflags, x0
srliw x18, x14, 25
fsgnj.s f18, f13, f15
csrrs x13, fflags, x0
sraw x17, x20, x14
fsgnj.d f20, f20, f18
csrrs x20, fflags, x0
fence.i
c.and x15, x14
ori x14, x16, -608
li x11, 2415919039
amominu.w x17, x17, (x11)
fclass.d x14, f20
csrrs x19, fflags, x0
li x10, 2415919052
amomin.w.aqrl x18, x20, (x10)
li x11, 2415919049
amomaxu.d x13, x20, (x11)
mulhu x19, x13, x20
fadd.s f19, f15, f15, rtz
csrrs x15, fflags, x0
fdiv.d f17, f17, f13, dyn
csrrs x13, fflags, x0
fsgnjx.s f17, f16, f17
csrrs x18, fflags, x0
sub x20, x15, x18
sh1add.uw x14, x19, x14
andi x13, x17, 1162
fcvt.d.w f17, x13
csrrs x15, fflags, x0
mul x16, x18, x16
fmul.d f16, f16, f14, dyn
csrrs x13, fflags, x0
li x8, 2415919039
amoxor.w.aqrl x16, x15, (x8)
clzw x17, x17
fsgnj.d f13, f19, f16
csrrs x18, fflags, x0
fleq.s x20, f20, f14
csrrs x15, fflags, x0
fleq.d x13, f13, f17
csrrs x20, fflags, x0
bseti x17, x15, 0
remuw x18, x14, x13
c.sub x14, x13
li x11, 2415919042
sh x18, 15(x11)
fence.i
fsgnj.s f18, f15, f17
csrrs x18, fflags, x0
c.add x18, x15
fsgnj.d f16, f14, f14
csrrs x20, fflags, x0
li x11, 2415919045
lhu x15, 12(x11)
c.andi x13, 17
fcvt.wu.s x18, f19, rdn
csrrs x13, fflags, x0
c.xor x13, x14
divu x15, x13, x20
mulh x14, x20, x16
fmadd.d f18, f16, f14, f19, rtz
csrrs x13, fflags, x0
froundnx.d f19, f19, rup
csrrs x20, fflags, x0
li x9, 2415919054
lw x19, 7(x9)
fminm.s f18, f15, f16
csrrs x17, fflags, x0
fmv.d.x f19, x15
csrrs x20, fflags, x0
li x11, 2415919036
fsd f15, 15(x11)
csrrs x16, fflags, x0
c.nop
c.andi x15, 31
sh1add x19, x16, x13
sext.b x17, x16
srai x20, x20, 42
fmul.d f14, f15, f18, dyn
csrrs x14, fflags, x0
bext x16, x20, x14
fmsub.s f16, f19, f15, f16, dyn
csrrs x19, fflags, x0
fence.i
li x9, 2415919057
amominu.d x18, x20, (x9)
addiw x17, x20, -191
fnmadd.s f17, f19, f13, f15, rmm
csrrs x20, fflags, x0
c.xor x14, x14
fclass.d x19, f16
csrrs x19, fflags, x0
maxu x18, x18, x18
min x17, x13, x20
c.andi x15, -18
li x10, 2415919046
fld f13, 2(x10)
csrrs x16, fflags, x0
fmv.w.x f15, x19
csrrs x18, fflags, x0
sraiw x14, x13, 27
li x2, 2415919065
c.sdsp x15, 8(sp)
li x9, 2415919042
sw x19, 14(x9)
add.uw x16, x17, x15
fcvt.w.s x18, f15, rup
csrrs x14, fflags, x0
fadd.d f14, f17, f14, rne
csrrs x14, fflags, x0
fdiv.d f14, f19, f13, rmm
csrrs x16, fflags, x0
addi x17, x18, -635
fmadd.d f13, f20, f14, f15, rmm
csrrs x19, fflags, x0
bclri x17, x19, 25
fcvt.wu.s x19, f18, rup
csrrs x19, fflags, x0
fnmadd.s f16, f17, f13, f16, rmm
csrrs x15, fflags, x0
fmaxm.d f16, f19, f20
csrrs x15, fflags, x0
and x19, x16, x13
li x12, 2415919032
amomaxu.w x17, x17, (x12)
fsub.d f13, f19, f19, dyn
csrrs x17, fflags, x0
andi x20, x16, -472
c.nop
fminm.s f13, f15, f13
csrrs x20, fflags, x0
c.lui x17, 0xfffec
fmv.x.d x16, f14
csrrs x20, fflags, x0
c.srli x15, 51
fclass.d x17, f20
csrrs x20, fflags, x0
addw x17, x17, x13
fmv.x.d x20, f20
csrrs x15, fflags, x0
feq.d x18, f14, f16
csrrs x13, fflags, x0
fround.s f19, f16, rup
csrrs x18, fflags, x0
fdiv.d f19, f16, f18, rtz
csrrs x13, fflags, x0
cpop x19, x18
remuw x19, x13, x13
li x19, -8149635595287283817
csrrc x18, dscratch0, x19
fsgnj.s f13, f14, f13
csrrs x20, fflags, x0
c.addw x14, x15
fmaxm.d f15, f19, f18
csrrs x13, fflags, x0
li x10, 2415919041
amomax.w.aq x20, x15, (x10)
froundnx.s f19, f19, rmm
csrrs x17, fflags, x0
orc.b x14, x16
sh1add x19, x18, x20
sext.h x18, x16
li x12, 2415919057
amomax.w.aq x17, x15, (x12)
fcvt.lu.d x19, f19, dyn
csrrs x15, fflags, x0
li x9, 2415919032
amoxor.w.aq x13, x14, (x9)
add.uw x14, x14, x19
flt.s x19, f15, f13
csrrs x14, fflags, x0
feq.s x19, f16, f13
csrrs x13, fflags, x0
fleq.d x19, f15, f19
csrrs x14, fflags, x0
fcvt.s.wu f19, x13, rup
csrrs x18, fflags, x0
flt.s x15, f14, f19
csrrs x20, fflags, x0
fminm.s f18, f18, f19
csrrs x19, fflags, x0
feq.d x17, f14, f13
csrrs x14, fflags, x0
fnmadd.d f16, f18, f14, f15, dyn
csrrs x17, fflags, x0
feq.d x14, f14, f15
csrrs x14, fflags, x0
fsgnj.s f19, f15, f14
csrrs x19, fflags, x0
fcvt.wu.d x14, f20, rdn
csrrs x15, fflags, x0
fmax.d f15, f20, f16
csrrs x17, fflags, x0
orc.b x19, x18
li x11, 2415919048
lwu x15, 13(x11)
li x11, 2415919059
fsd f17, 2(x11)
csrrs x17, fflags, x0
li x8, 2415919036
lhu x15, 7(x8)
fsgnj.s f20, f17, f17
csrrs x17, fflags, x0
clz x15, x19
fmul.d f15, f18, f15, rup
csrrs x17, fflags, x0
add x18, x19, x15
fcvt.s.w f13, x14, rne
csrrs x14, fflags, x0
li x2, 2415919046
c.lwsp x18, 0(sp)
li x10, 2415919043
sw x19, 6(x10)
c.xor x15, x15
slt x15, x15, x20
fmin.s f14, f20, f17
csrrs x18, fflags, x0
li x9, 2415919047
sh x15, 0(x9)
cpopw x16, x13
li x8, 2415919042
amomin.w.aqrl x13, x19, (x8)
remuw x15, x14, x14
c.xor x15, x13
li x10, 2415919048
sb x17, 3(x10)
li x11, 2415919064
fsw f15, 1(x11)
csrrs x17, fflags, x0
li x2, 2415919054
c.lwsp x15, 8(sp)
li x8, 2415919072
sh x18, 8(x8)
c.addi16sp sp, 16
addw x14, x14, x18
li x10, 2415919041
fsw f20, 5(x10)
csrrs x18, fflags, x0
fsgnj.s f19, f16, f20
csrrs x18, fflags, x0
divuw x18, x18, x15
li x11, 2415919042
amoxor.d x20, x20, (x11)
fsgnjn.s f19, f20, f13
csrrs x18, fflags, x0
sra x14, x15, x16
fli.d f13, 0x1.0p-16
csrrs x16, fflags, x0
div x15, x16, x19
maxu x20, x13, x15
bclri x20, x19, 30
srl x14, x13, x18
slliw x13, x15, 16
fcvt.s.w f19, x16, rtz
csrrs x18, fflags, x0
slti x14, x20, -139
ctz x18, x20
sltiu x13, x15, -1295
li x9, 2415919060
fsd f17, 6(x9)
csrrs x16, fflags, x0
li x8, 2415919045
c.ld x13, 8(x8)
li x12, 2415919062
lb x13, 3(x12)
fcvt.s.d f14, f20, rdn
csrrs x19, fflags, x0
li x8, 2415919057
amoadd.w.aqrl x20, x17, (x8)
fmin.s f16, f18, f17
csrrs x15, fflags, x0
fmsub.s f16, f18, f13, f17, rmm
csrrs x18, fflags, x0
fle.d x20, f18, f20
csrrs x17, fflags, x0
add.uw x15, x20, x17
mulhsu x17, x18, x19
fsub.s f20, f20, f17, rmm
csrrs x18, fflags, x0
feq.s x13, f15, f16
csrrs x20, fflags, x0
fcvtmod.w.d x20, f17, rtz
csrrs x19, fflags, x0
c.addiw x15, 5
sh3add x13, x14, x13
sllw x15, x17, x15
li x10, 2415919042
lb x20, 4(x10)
max x15, x17, x16
div x13, x15, x15
c.subw x13, x15
fclass.s x13, f18
csrrs x16, fflags, x0
srli x13, x17, 31
li x12, 2415919069
c.sd x14, 8(x12)
li x10, 2415919047
lh x16, 11(x10)
li x9, 2415919052
fsd f17, 13(x9)
csrrs x14, fflags, x0
fence.i
fence.i
fmax.s f19, f18, f15
csrrs x14, fflags, x0
mulw x14, x14, x17
fsqrt.d f16, f14, dyn
csrrs x20, fflags, x0
fcvt.s.w f16, x13, rmm
csrrs x20, fflags, x0
feq.s x19, f16, f14
csrrs x14, fflags, x0
fsgnjx.d f15, f19, f13
csrrs x17, fflags, x0
bclri x13, x17, 4
li x10, 2415919048
amoadd.d.aq x19, x18, (x10)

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