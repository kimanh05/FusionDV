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
li x13, 0xa71ee5da414ec2af
li x14, 0xd4c32348ab740352
li x15, 0x3e6decc92e682e3e
li x16, 0x231d7c435916cf9d
li x17, 0x47920045ec681cfb
li x18, 0xf877310ade4c01cf
li x19, 0xaf29776b2f9df270
li x20, 0x6e100e6390195856
li x8, 0x45d07bfb07c540
fmv.d.x f13, x8
li x8, 0x7a0dc4a3b988df61
fmv.d.x f14, x8
li x8, 0xde083c20f5be3368
fmv.d.x f15, x8
li x8, 0x81a41562ae2f71a1
fmv.d.x f16, x8
li x8, 0xb37609fc258452cf
fmv.d.x f17, x8
li x8, 0x765e5be08b1094e8
fmv.d.x f18, x8
li x8, 0x897494097e4e7a10
fmv.d.x f19, x8
li x8, 0x6b6843f2d70fefaa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xad104fa78d6e2dc6
sd x10, 0(x9)
li x10, 0xe91818f90be4ed1b
sd x10, 8(x9)
li x10, 0x77bc36c496955fb6
sd x10, 16(x9)
li x10, 0x8c0f35f33d3fbaf1
sd x10, 24(x9)
li x10, 0x75e11fb6da765037
sd x10, 32(x9)
li x10, 0x88bed5b42c128967
sd x10, 40(x9)
li x10, 0x40ee976a550b677b
sd x10, 48(x9)
li x10, 0xb7653c38cf218991
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.w.s x14, f19, rdn
csrrs x19, fflags, x0
slt x13, x16, x20
fcvt.l.d x19, f18, rmm
csrrs x18, fflags, x0
slliw x19, x18, 10
c.and x14, x15
fli.d f15, 0.25
csrrs x20, fflags, x0
li x8, 2415919043
sh x18, 16(x8)
fcvt.s.w f18, x17, rup
csrrs x20, fflags, x0
sraiw x20, x15, 29
fence.i
c.addi x14, -2
sh1add.uw x15, x18, x17
and x20, x13, x18
li x8, 2415919057
sb x19, 10(x8)
fcvtmod.w.d x18, f17, rtz
csrrs x20, fflags, x0
fcvt.w.s x18, f18, rup
csrrs x19, fflags, x0
li x11, 2415919060
amoand.d.rl x17, x15, (x11)
sh2add x15, x19, x17
fmadd.s f18, f18, f15, f13, rdn
csrrs x20, fflags, x0
fcvt.d.lu f15, x19, rup
csrrs x16, fflags, x0
fclass.s x16, f14
csrrs x17, fflags, x0
fleq.d x15, f20, f16
csrrs x18, fflags, x0
li x11, 2415919060
lw x15, 11(x11)
c.addiw x20, 30
div x16, x17, x15
fmaxm.d f19, f14, f16
csrrs x16, fflags, x0
fminm.d f16, f19, f17
csrrs x14, fflags, x0
cpopw x15, x14
fdiv.s f17, f17, f15, dyn
csrrs x15, fflags, x0
sub x13, x19, x13
froundnx.d f16, f13, rup
csrrs x18, fflags, x0
fsgnjx.d f13, f16, f13
csrrs x16, fflags, x0
fmadd.d f19, f14, f14, f16, rmm
csrrs x19, fflags, x0
csrrwi x19, dscratch0, 18
li x10, 2415919051
amoand.d.aq x18, x16, (x10)
fmadd.d f16, f18, f15, f20, rdn
csrrs x20, fflags, x0
li x11, 2415919039
amominu.w.rl x17, x13, (x11)
c.nop
li x11, 2415919035
amoswap.d.aq x18, x16, (x11)
bclr x14, x20, x16
c.and x14, x14
li x11, 2415919056
lbu x19, 3(x11)
fcvt.d.wu f19, x19
csrrs x18, fflags, x0
slli x19, x19, 35
ori x19, x15, -729
li x8, 2415919063
amomaxu.w.aqrl x17, x15, (x8)
rem x16, x14, x20
slli.uw x13, x18, 19
fround.d f16, f15, dyn
csrrs x16, fflags, x0
li x12, 2415919056
amoxor.w.rl x19, x14, (x12)
sh2add x19, x18, x17
divu x20, x15, x17
li x8, 2415919046
lw x20, 9(x8)
remu x13, x18, x15
li x10, 2415919068
amoand.d.aqrl x15, x15, (x10)
and x18, x19, x19
slti x19, x18, -1595
xor x18, x16, x19
flt.s x17, f15, f18
csrrs x16, fflags, x0
xor x15, x20, x15
bseti x15, x14, 50
addw x17, x15, x13
li x11, 2415919041
amoswap.d.rl x13, x18, (x11)
binvi x18, x17, 11
c.mv x18, x16
c.nop
c.addi x15, 9
c.and x15, x13
mulhu x20, x17, x15
ori x17, x19, 528
fcvt.w.s x17, f13, rup
csrrs x18, fflags, x0
li x8, 2415919045
lbu x14, 6(x8)
c.or x15, x13
li x8, 2415919047
sh x13, 14(x8)
sh2add.uw x16, x13, x16
fcvt.wu.d x19, f15, dyn
csrrs x19, fflags, x0
fdiv.d f17, f16, f15, dyn
csrrs x14, fflags, x0
addiw x19, x18, -155
c.addw x13, x15
addiw x13, x16, 2023
sltu x14, x19, x13
feq.d x17, f14, f15
csrrs x15, fflags, x0
li x12, 2415919062
c.sw x13, 8(x12)
li x2, 2415919061
c.swsp x19, 16(sp)
fence orw, r
bexti x17, x15, 5
mulw x20, x16, x17
froundnx.d f14, f15, rtz
csrrs x15, fflags, x0
fcvt.lu.s x20, f19, dyn
csrrs x16, fflags, x0
fence.i
subw x15, x17, x14
orc.b x14, x18
li x11, 2415919053
lb x16, 0(x11)
sraiw x17, x19, 23
divuw x16, x16, x19
li x10, 2415919047
flw f17, 1(x10)
csrrs x15, fflags, x0
li x8, 2415919048
fsd f20, 1(x8)
csrrs x16, fflags, x0
li x19, 8134184090440021992
csrrs x19, mtval2, x19
slli x16, x20, 57
fleq.d x18, f15, f17
csrrs x19, fflags, x0
fmv.w.x f14, x14
csrrs x20, fflags, x0
c.andi x14, 19
addw x15, x18, x19
li x11, 2415919047
lhu x14, 7(x11)
lui x13, 708608
fdiv.d f20, f14, f16, rdn
csrrs x17, fflags, x0
c.li x20, 26
fcvt.s.l f13, x14, rdn
csrrs x15, fflags, x0
sraw x14, x20, x14
li x8, 2415919044
amoxor.w.rl x20, x19, (x8)
bclri x19, x15, 35
rem x18, x18, x18
c.srai x15, 57
fdiv.d f14, f19, f19, dyn
csrrs x16, fflags, x0
bset x20, x15, x15
add.uw x14, x14, x14
c.nop
c.subw x15, x15
c.slli x18, 23
fsgnj.d f17, f19, f16
csrrs x13, fflags, x0
fround.s f20, f16, dyn
csrrs x13, fflags, x0
fcvt.s.l f20, x14, rtz
csrrs x18, fflags, x0
li x9, 2415919043
c.sd x15, 8(x9)
fnmsub.d f15, f15, f15, f16, dyn
csrrs x13, fflags, x0
srli x19, x13, 10
fcvt.wu.d x20, f19, rmm
csrrs x15, fflags, x0
sllw x18, x16, x18
fleq.s x14, f15, f15
csrrs x16, fflags, x0
fmaxm.s f13, f14, f19
csrrs x18, fflags, x0
froundnx.d f18, f18, rmm
csrrs x17, fflags, x0
fmax.d f20, f17, f19
csrrs x15, fflags, x0
li x10, 2415919043
c.ld x13, 8(x10)
bexti x14, x14, 18
csrrci x20, mtval, 6
fsgnj.s f19, f20, f13
csrrs x18, fflags, x0
fmin.s f14, f19, f17
csrrs x19, fflags, x0
bclri x14, x15, 43
fcvt.l.s x20, f16, dyn
csrrs x20, fflags, x0
fnmadd.d f13, f19, f14, f19, dyn
csrrs x16, fflags, x0
mulhu x19, x19, x19
fcvt.wu.s x19, f19, rdn
csrrs x19, fflags, x0
fmin.s f19, f17, f20
csrrs x20, fflags, x0
and x19, x15, x16
srai x20, x15, 52
sra x17, x16, x13
fmsub.s f16, f20, f13, f17, dyn
csrrs x13, fflags, x0
li x11, 2415919049
flw f15, 16(x11)
csrrs x14, fflags, x0
c.nop
remw x17, x20, x14
fcvt.s.l f19, x19, rtz
csrrs x20, fflags, x0
sll x13, x15, x14
fcvt.l.s x17, f18, rne
csrrs x18, fflags, x0
rem x17, x14, x17
sext.b x15, x13
c.mv x18, x18
c.and x15, x13
li x12, 2415919064
c.ld x13, 16(x12)
li x2, 2415919066
c.swsp x20, 12(sp)
remu x13, x15, x14
sll x19, x13, x20
slli x15, x16, 32
fmsub.s f14, f20, f19, f13, dyn
csrrs x17, fflags, x0
fence.i
div x19, x18, x19
addiw x17, x18, 1249
sraiw x13, x19, 12
fclass.d x20, f16
csrrs x13, fflags, x0
li x11, 2415919036
lhu x14, 7(x11)
fltq.d x14, f16, f15
csrrs x14, fflags, x0
fcvt.lu.s x20, f17, rne
csrrs x19, fflags, x0
slt x15, x13, x13
c.li x16, -1
zext.h x15, x16
fmadd.d f20, f15, f15, f13, rup
csrrs x16, fflags, x0
fcvt.s.l f20, x16, dyn
csrrs x14, fflags, x0
clzw x14, x19
li x11, 2415919068
sh x15, 12(x11)
c.slli x14, 45
mulw x20, x19, x18
fleq.d x18, f20, f18
csrrs x13, fflags, x0
fmv.x.d x13, f19
csrrs x14, fflags, x0
fence.i
fmadd.d f14, f14, f20, f20, dyn
csrrs x20, fflags, x0
li x11, 2415919038
sh x20, 7(x11)
fcvt.w.s x18, f19, dyn
csrrs x16, fflags, x0
srlw x17, x17, x18
li x8, 2415919048
c.sw x13, 0(x8)
fmax.s f20, f18, f14
csrrs x20, fflags, x0
fcvt.wu.s x16, f17, dyn
csrrs x14, fflags, x0
li x2, 2415919056
c.lwsp x15, 12(sp)
srai x19, x17, 16
fclass.d x20, f16
csrrs x17, fflags, x0
bclri x20, x17, 11
fle.d x17, f14, f14
csrrs x17, fflags, x0
fsgnjn.s f19, f13, f13
csrrs x17, fflags, x0
sltu x17, x13, x15
fcvt.w.s x19, f16, rup
csrrs x15, fflags, x0
bclri x19, x18, 27
cpopw x20, x19
fence.i
divw x20, x17, x17
sh2add.uw x17, x19, x15
c.add x15, x20
remw x20, x18, x19
sub x17, x17, x20
li x10, 2415919058
amoor.d x15, x13, (x10)
xor x14, x19, x18
fence.i
fnmadd.s f19, f14, f20, f17, dyn
csrrs x15, fflags, x0
li x9, 2415919070
amominu.w.aqrl x14, x20, (x9)
or x16, x14, x20
fnmsub.d f13, f16, f20, f14, dyn
csrrs x17, fflags, x0
min x15, x16, x17
feq.d x15, f20, f15
csrrs x14, fflags, x0
fcvt.s.lu f14, x17, dyn
csrrs x17, fflags, x0
mulh x17, x15, x19
fcvt.lu.d x13, f16, dyn
csrrs x20, fflags, x0
fcvt.d.s f18, f19
csrrs x17, fflags, x0
ctz x16, x20
fmv.d.x f20, x18
csrrs x19, fflags, x0
li x9, 2415919044
sb x19, 15(x9)
minu x13, x16, x14
fnmsub.d f17, f19, f19, f18, rdn
csrrs x18, fflags, x0
orc.b x18, x18
divuw x17, x18, x16
fmin.s f16, f15, f17
csrrs x14, fflags, x0
li x12, 2415919045
c.lw x13, 0(x12)
li x11, 2415919066
lbu x19, 1(x11)
fsgnjn.s f14, f15, f15
csrrs x13, fflags, x0
li x10, 2415919061
amomin.d.aq x18, x14, (x10)
fcvt.wu.d x14, f19, dyn
csrrs x18, fflags, x0
clzw x16, x20
bset x18, x18, x14
li x10, 2415919060
amominu.w.aq x16, x19, (x10)
fsgnjx.s f14, f14, f13
csrrs x19, fflags, x0
remuw x19, x14, x20
fcvt.s.wu f18, x15, dyn
csrrs x16, fflags, x0
cpopw x14, x19
c.lui x18, 0x18
fmax.s f18, f14, f13
csrrs x15, fflags, x0
fminm.d f15, f20, f13
csrrs x17, fflags, x0
sub x14, x16, x16
li x9, 2415919048
amoand.w x17, x15, (x9)
li x10, 2415919039
amoand.d x18, x15, (x10)
fence.tso
add.uw x13, x14, x17
fsgnjx.s f13, f15, f18
csrrs x20, fflags, x0
fsgnjx.s f15, f20, f18
csrrs x17, fflags, x0
li x9, 2415919037
amoor.d.aq x19, x16, (x9)
sra x20, x19, x17
fence.i
fadd.s f20, f16, f18, rup
csrrs x19, fflags, x0
li x11, 2415919064
amomaxu.w.rl x19, x20, (x11)
srlw x19, x18, x13
li x9, 2415919062
amoand.d x19, x18, (x9)
li x8, 2415919043
c.sw x14, 12(x8)
fmsub.d f13, f13, f13, f13, rmm
csrrs x17, fflags, x0
and x14, x19, x19
li x11, 2415919067
amoand.d.aq x16, x16, (x11)
li x12, 2415919063
amomaxu.w.aqrl x15, x20, (x12)
froundnx.s f17, f16, rdn
csrrs x17, fflags, x0
sh2add x14, x14, x15
fence or, iorw
clzw x19, x18
sllw x16, x13, x13
fle.d x19, f13, f17
csrrs x16, fflags, x0
c.xor x13, x13
fle.s x14, f18, f13
csrrs x20, fflags, x0
fmaxm.d f16, f13, f16
csrrs x15, fflags, x0
li x8, 2415919061
lb x13, 8(x8)
ctz x15, x20
fence.i
flt.d x15, f15, f20
csrrs x20, fflags, x0
srlw x20, x14, x19
fclass.s x20, f19
csrrs x13, fflags, x0
fcvt.d.s f18, f19
csrrs x13, fflags, x0
remw x18, x20, x18
fminm.s f13, f19, f17
csrrs x18, fflags, x0
li x11, 2415919045
amoand.w.aqrl x20, x17, (x11)
c.srli x15, 42
sltu x14, x13, x16
li x8, 2415919060
lhu x17, 13(x8)
li x9, 2415919046
c.ld x13, 8(x9)
li x11, 2415919050
flw f20, 5(x11)
csrrs x13, fflags, x0
fcvt.s.w f19, x20, rup
csrrs x16, fflags, x0
bset x20, x19, x19
fsub.s f15, f20, f15, rne
csrrs x14, fflags, x0
c.nop
fcvt.d.l f13, x14, rdn
csrrs x14, fflags, x0
srlw x20, x18, x16
rem x17, x20, x19
li x2, 2415919072
c.sdsp x18, 0(sp)
fcvt.s.d f14, f17, rdn
csrrs x14, fflags, x0
li x11, 2415919067
ld x15, 4(x11)
fence.i
li x8, 2415919033
fsw f17, 16(x8)
csrrs x15, fflags, x0
fcvt.lu.d x19, f18, rdn
csrrs x16, fflags, x0
fnmadd.d f14, f17, f16, f14, dyn
csrrs x19, fflags, x0
fadd.d f19, f19, f20, rup
csrrs x16, fflags, x0
li x8, 2415919069
sd x19, 15(x8)
div x18, x13, x20
sraw x17, x18, x18
div x20, x14, x19
c.lui x19, 0xffff6
li x10, 2415919044
amomin.d.aq x14, x14, (x10)
fcvt.s.wu f16, x18, dyn
csrrs x16, fflags, x0
srl x20, x13, x17
li x8, 2415919036
amoadd.d.aqrl x19, x14, (x8)
li x12, 2415919042
amoxor.w.rl x16, x20, (x12)
li x11, 2415919061
amomax.w x20, x20, (x11)
sh1add.uw x18, x13, x18
li x10, 2415919069
amoadd.w.aqrl x17, x17, (x10)
fnmadd.s f15, f17, f20, f16, rne
csrrs x16, fflags, x0
li x9, 2415919068
amoadd.w.rl x18, x19, (x9)
c.ebreak
slli x20, x20, 34
div x17, x13, x17
fmax.d f16, f15, f13
csrrs x18, fflags, x0
slt x18, x18, x19
divu x15, x18, x13
fcvt.l.d x17, f17, rmm
csrrs x15, fflags, x0
fsqrt.s f20, f16, dyn
csrrs x18, fflags, x0
clzw x13, x13
fmin.d f18, f14, f16
csrrs x13, fflags, x0
c.srli x13, 9
rem x16, x19, x13
li x9, 2415919044
sd x13, 15(x9)
minu x20, x18, x13
sext.h x15, x20
binvi x17, x19, 36
li x9, 2415919054
flw f15, 0(x9)
csrrs x18, fflags, x0
fcvt.lu.s x19, f13, rtz
csrrs x20, fflags, x0
fcvt.d.s f13, f14
csrrs x18, fflags, x0
li x10, 2415919043
amoand.w.aq x15, x19, (x10)
c.li x16, 18
li x9, 2415919037
sw x20, 0(x9)
min x13, x18, x19
li x12, 2415919064
c.sw x15, 12(x12)
fmax.d f17, f17, f16
csrrs x20, fflags, x0
li x9, 2415919040
amomaxu.d x17, x16, (x9)
fcvt.l.d x14, f19, dyn
csrrs x18, fflags, x0
li x12, 2415919040
amomin.d.rl x16, x16, (x12)
feq.d x13, f19, f19
csrrs x20, fflags, x0
minu x17, x16, x19
fcvt.s.l f20, x18, rmm
csrrs x18, fflags, x0
li x2, 2415919071
c.sdsp x15, 8(sp)
c.srai x14, 25
fmax.d f19, f14, f18
csrrs x16, fflags, x0
c.andi x15, -22
li x9, 2415919044
sb x16, 13(x9)
addw x15, x19, x14
clzw x13, x14
remuw x20, x17, x19
li x12, 2415919034
fld f19, 1(x12)
csrrs x17, fflags, x0
feq.s x20, f13, f18
csrrs x15, fflags, x0
c.li x15, -15
li x12, 2415919041
amoswap.d.aqrl x14, x13, (x12)
fcvt.lu.d x17, f13, rmm
csrrs x18, fflags, x0
ctzw x13, x18
andi x19, x20, -1507
c.addi x17, 23
c.andi x15, 22
fmv.d.x f14, x16
csrrs x19, fflags, x0
flt.s x17, f20, f13
csrrs x13, fflags, x0
fclass.d x19, f14
csrrs x15, fflags, x0
c.xor x15, x15
or x13, x13, x14
li x10, 2415919039
amomax.d.aqrl x19, x16, (x10)
c.slli x19, 50
flt.s x15, f15, f19
csrrs x16, fflags, x0
li x12, 2415919063
ld x14, 10(x12)
mul x17, x13, x18
clzw x15, x17
c.srai x15, 34
c.mv x17, x20
fmv.x.d x20, f20
csrrs x18, fflags, x0
fmsub.s f16, f15, f13, f20, rmm
csrrs x19, fflags, x0
fmadd.s f18, f14, f18, f19, dyn
csrrs x13, fflags, x0
sh3add x17, x13, x13
li x12, 2415919064
amomax.d.aq x16, x20, (x12)
clz x14, x17
fcvt.d.s f19, f19
csrrs x17, fflags, x0
li x12, 2415919055
amoswap.d x13, x13, (x12)
fltq.s x17, f17, f17
csrrs x20, fflags, x0
bext x17, x20, x20
sh2add x17, x20, x20
li x8, 2415919065
sd x14, 4(x8)
add.uw x16, x19, x15
flt.d x14, f15, f19
csrrs x20, fflags, x0
srlw x17, x14, x17
li x8, 2415919060
lh x19, 12(x8)
fsub.d f19, f13, f19, dyn
csrrs x18, fflags, x0
fadd.d f16, f14, f14, dyn
csrrs x18, fflags, x0
fnmsub.s f13, f19, f20, f20, rdn
csrrs x13, fflags, x0
fsgnj.s f13, f14, f19
csrrs x15, fflags, x0
div x13, x16, x16
divuw x16, x17, x19
bext x17, x16, x16
fmul.s f18, f19, f17, rdn
csrrs x17, fflags, x0
fmsub.s f15, f15, f20, f20, dyn
csrrs x17, fflags, x0
fsgnj.d f14, f15, f18
csrrs x20, fflags, x0
fmv.x.d x19, f18
csrrs x16, fflags, x0
fmsub.d f17, f13, f15, f16, rmm
csrrs x15, fflags, x0
li x12, 2415919033
lh x15, 7(x12)
fcvt.lu.d x18, f18, rtz
csrrs x17, fflags, x0
bset x17, x15, x17
fli.s f18, 0.625
csrrs x15, fflags, x0
li x10, 2415919043
flw f17, 1(x10)
csrrs x16, fflags, x0
fmv.w.x f19, x16
csrrs x19, fflags, x0
fcvt.d.l f18, x19, rtz
csrrs x15, fflags, x0
sh3add.uw x17, x14, x16
fmadd.s f15, f13, f16, f15, rmm
csrrs x20, fflags, x0
c.or x13, x14
slliw x20, x14, 10
li x9, 2415919064
amoxor.d x16, x17, (x9)
li x11, 2415919059
sh x14, 15(x11)
fmv.x.d x19, f20
csrrs x17, fflags, x0
fclass.d x20, f18
csrrs x15, fflags, x0
fsgnjx.d f18, f13, f16
csrrs x13, fflags, x0
fnmsub.d f14, f15, f16, f18, rdn
csrrs x13, fflags, x0
bclri x13, x15, 3
andi x14, x13, -1621
fmul.d f17, f19, f17, dyn
csrrs x17, fflags, x0
fmin.s f18, f15, f19
csrrs x17, fflags, x0
fmsub.s f16, f14, f14, f18, dyn
csrrs x20, fflags, x0
fle.s x18, f13, f20
csrrs x19, fflags, x0
li x9, 2415919040
amoadd.d x20, x14, (x9)
binv x19, x18, x19
fence.i
bext x14, x15, x19
li x2, 2415919056
c.sdsp x18, 16(sp)
c.srai x14, 31
fleq.d x13, f17, f16
csrrs x14, fflags, x0
bset x20, x13, x19
fmul.d f15, f18, f20, rmm
csrrs x19, fflags, x0
fsgnjn.d f16, f18, f14
csrrs x16, fflags, x0
srliw x15, x17, 31
c.li x13, -5
max x19, x13, x20
divu x18, x14, x19
fence.i
add.uw x20, x20, x17
fcvt.lu.s x20, f20, rne
csrrs x19, fflags, x0
fli.d f14, 1.25
csrrs x16, fflags, x0
divw x14, x18, x16
fence.i
andi x14, x16, 61
fence.i
fnmsub.s f20, f19, f16, f17, dyn
csrrs x20, fflags, x0
fcvt.l.s x18, f19, dyn
csrrs x14, fflags, x0
sext.b x19, x19
sh2add.uw x14, x18, x17
bclr x18, x13, x13
fminm.d f18, f18, f14
csrrs x15, fflags, x0
li x2, 2415919035
c.sdsp x19, 0(sp)
ctzw x14, x15
fmsub.s f19, f17, f19, f20, dyn
csrrs x20, fflags, x0
clzw x18, x17
binv x14, x19, x20
fsgnj.d f17, f13, f18
csrrs x15, fflags, x0
clz x19, x19
xori x19, x13, -1224
srli x18, x17, 54
fsub.d f20, f15, f13, rmm
csrrs x17, fflags, x0
fleq.d x13, f17, f15
csrrs x20, fflags, x0
fcvt.lu.d x20, f18, rmm
csrrs x18, fflags, x0
sltiu x13, x13, 1844
fmv.w.x f17, x15
csrrs x14, fflags, x0
remw x20, x19, x13
fcvt.s.d f19, f15, rmm
csrrs x16, fflags, x0
c.subw x14, x13
c.ebreak
li x2, 2415919048
c.ldsp x18, 8(sp)
li x8, 2415919041
lhu x15, 13(x8)
fence.i
fcvt.d.l f19, x15, rup
csrrs x18, fflags, x0
sra x19, x14, x16
li x9, 2415919032
amoxor.d.aqrl x16, x19, (x9)
clzw x19, x17
sext.h x19, x16
fcvtmod.w.d x19, f18, rtz
csrrs x18, fflags, x0
fmul.s f19, f16, f19, rmm
csrrs x20, fflags, x0
fmax.d f17, f18, f17
csrrs x13, fflags, x0
fnmsub.s f18, f19, f15, f19, rup
csrrs x18, fflags, x0
max x18, x16, x17
c.addw x14, x14
maxu x15, x18, x14
fcvt.s.wu f18, x15, rne
csrrs x15, fflags, x0
fmv.x.w x15, f16
csrrs x17, fflags, x0
c.ebreak
mulhsu x20, x17, x19
fcvt.wu.s x15, f13, rup
csrrs x16, fflags, x0
sext.h x13, x19
sh2add x20, x14, x15
fcvt.l.s x13, f17, rtz
csrrs x20, fflags, x0
li x12, 2415919039
lhu x18, 13(x12)
cpop x14, x13
mulhsu x17, x14, x15
fcvt.s.wu f16, x14, rup
csrrs x13, fflags, x0
li x12, 2415919034
fld f16, 12(x12)
csrrs x18, fflags, x0
li x9, 2415919038
c.ld x15, 0(x9)
fmsub.s f14, f13, f20, f20, rmm
csrrs x19, fflags, x0
c.addi x19, 23
sh2add.uw x14, x14, x16
fcvt.s.lu f20, x15, rup
csrrs x13, fflags, x0
fdiv.d f18, f16, f17, dyn
csrrs x16, fflags, x0
sub x13, x16, x18
bset x19, x13, x15
fsqrt.s f13, f19, rmm
csrrs x14, fflags, x0
fence.i
li x9, 2415919071
fsw f17, 10(x9)
csrrs x18, fflags, x0
li x10, 2415919050
sh x16, 11(x10)
fmax.s f20, f18, f17
csrrs x20, fflags, x0
li x8, 2415919061
flw f16, 6(x8)
csrrs x15, fflags, x0
li x10, 2415919040
amomaxu.w x19, x17, (x10)
sh1add x19, x17, x17
li x9, 2415919062
amomaxu.d.aq x19, x19, (x9)
fltq.d x13, f18, f17
csrrs x18, fflags, x0
fmadd.d f14, f16, f14, f20, rmm
csrrs x19, fflags, x0
c.srli x14, 54
fsgnjx.d f13, f17, f16
csrrs x15, fflags, x0
feq.s x19, f15, f18
csrrs x19, fflags, x0
ctz x15, x16
c.srai x14, 24
cpopw x20, x19
fcvt.s.wu f19, x17, dyn
csrrs x13, fflags, x0
divuw x18, x19, x18
froundnx.d f20, f20, rmm
csrrs x20, fflags, x0
li x8, 2415919044
c.sd x13, 8(x8)
li x9, 2415919052
amoadd.w x15, x15, (x9)
li x2, 2415919060
c.swsp x14, 16(sp)
sraw x15, x14, x14
flt.d x14, f20, f18
csrrs x17, fflags, x0
li x11, 2415919049
lh x17, 11(x11)
sraiw x16, x20, 14
fleq.d x16, f15, f20
csrrs x17, fflags, x0
maxu x19, x13, x18
fcvt.w.d x18, f14, rne
csrrs x16, fflags, x0
fnmsub.s f17, f17, f15, f16, rup
csrrs x17, fflags, x0
sltiu x20, x17, -2034
li x9, 2415919035
amomax.d x19, x14, (x9)
li x12, 2415919067
amominu.d.aqrl x13, x13, (x12)
fnmsub.d f16, f20, f17, f19, rup
csrrs x17, fflags, x0
li x12, 2415919065
sw x14, 9(x12)
fcvt.w.s x14, f17, rup
csrrs x19, fflags, x0
c.ebreak
fsgnj.d f20, f16, f14
csrrs x15, fflags, x0
subw x17, x14, x13
sra x17, x17, x13
li x9, 2415919066
lbu x19, 16(x9)
li x12, 2415919051
amomin.d.aq x14, x14, (x12)
sraiw x19, x18, 10
fmaxm.d f20, f17, f13
csrrs x15, fflags, x0
fnmadd.d f13, f13, f14, f16, dyn
csrrs x15, fflags, x0
fminm.d f19, f15, f14
csrrs x15, fflags, x0
sh1add.uw x20, x13, x20
sh1add x14, x17, x15
sext.h x17, x18
fsub.d f18, f14, f14, rup
csrrs x19, fflags, x0
mulhsu x19, x18, x17
sltu x14, x14, x13
fmaxm.s f18, f16, f15
csrrs x20, fflags, x0
feq.d x20, f18, f14
csrrs x19, fflags, x0
li x12, 2415919066
amoswap.d.aqrl x17, x14, (x12)
fli.s f14, min
csrrs x16, fflags, x0
li x12, 2415919047
amoxor.w.rl x16, x18, (x12)
srl x17, x14, x15
sltu x20, x13, x17
fsgnjx.s f14, f13, f17
csrrs x17, fflags, x0
li x9, 2415919039
lh x19, 2(x9)
fsgnj.s f18, f18, f20
csrrs x14, fflags, x0
li x9, 2415919032
sd x15, 1(x9)
slti x13, x20, 1795
c.lui x13, 0xffff4
fmul.d f18, f19, f17, dyn
csrrs x19, fflags, x0
sh3add.uw x14, x16, x17
feq.d x18, f18, f15
csrrs x14, fflags, x0
fence.i
sub x18, x14, x13
ctzw x15, x19
slti x18, x14, -229
fence.i
fcvt.s.wu f20, x16, dyn
csrrs x17, fflags, x0
fround.s f17, f14, rne
csrrs x16, fflags, x0
fli.d f19, 0x1.0p-15
csrrs x13, fflags, x0
fcvt.d.wu f13, x20
csrrs x19, fflags, x0
li x12, 2415919067
amoadd.w.rl x14, x20, (x12)
ctz x20, x16
li x9, 2415919061
fld f19, 2(x9)
csrrs x14, fflags, x0
c.addi x20, 4
fence.i
fsgnjx.s f16, f19, f14
csrrs x18, fflags, x0
xori x18, x16, -959
fmsub.s f14, f13, f20, f15, dyn
csrrs x18, fflags, x0
c.subw x15, x14
li x2, 2415919064
c.lwsp x14, 4(sp)
fround.s f18, f17, rmm
csrrs x15, fflags, x0
li x10, 2415919032
c.lw x13, 16(x10)
fence.i
fleq.s x19, f13, f15
csrrs x13, fflags, x0
li x10, 2415919046
amomax.w.aqrl x19, x13, (x10)
ori x18, x13, 694
maxu x17, x16, x18
fclass.s x15, f19
csrrs x16, fflags, x0
fcvt.w.d x13, f18, rtz
csrrs x17, fflags, x0
li x11, 2415919061
amominu.w.aqrl x15, x17, (x11)
sh3add.uw x17, x13, x14
li x11, 2415919035
amoand.d.rl x17, x20, (x11)
li x11, 2415919069
sd x16, 2(x11)
fmax.d f13, f13, f16
csrrs x15, fflags, x0
li x12, 2415919059
sb x15, 9(x12)
sh1add.uw x13, x14, x20
srli x14, x14, 7
fmaxm.s f14, f16, f16
csrrs x15, fflags, x0
fadd.s f13, f19, f20, rtz
csrrs x20, fflags, x0
fdiv.s f13, f17, f14, rtz
csrrs x13, fflags, x0
andi x18, x18, 2026
mulh x20, x17, x18
c.srai x15, 10
li x11, 2415919036
amomin.d x16, x15, (x11)
froundnx.d f15, f20, rdn
csrrs x14, fflags, x0
fleq.d x20, f18, f15
csrrs x18, fflags, x0
fsqrt.d f15, f15, rne
csrrs x13, fflags, x0
andi x13, x14, -386
li x10, 2415919068
amoxor.d.aq x17, x14, (x10)
li x2, 2415919054
c.sdsp x20, 16(sp)
xori x18, x16, -1224
fnmsub.d f18, f13, f17, f17, rdn
csrrs x20, fflags, x0
c.addiw x14, -26
li x10, 2415919042
amoadd.d.aq x19, x13, (x10)
c.addiw x18, 26
c.mv x16, x15
li x19, -8959885937584066066
csrrs x18, mscratch, x19
li x14, -2436047278774186144
csrrs x15, dpc, x14
divuw x14, x19, x16
li x12, 2415919065
c.ld x14, 0(x12)
c.addi16sp sp, 16
li x12, 2415919060
amoswap.w x20, x13, (x12)
bext x13, x16, x13
srl x15, x20, x19
li x12, 2415919040
amominu.d.rl x15, x14, (x12)
fence.i
c.srli x15, 12
clz x14, x18
srli x20, x19, 27
fmaxm.s f15, f17, f15
csrrs x18, fflags, x0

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