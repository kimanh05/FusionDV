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
li x13, 0xdbf608698a23621e
li x14, 0xb3d96990f75d8b0a
li x15, 0x73ae4b0c99de2c23
li x16, 0xdb43c5f3feff256c
li x17, 0xc6bd8fd115196c57
li x18, 0x989a66d75937a6d
li x19, 0x1a8fed5e0358cb1d
li x20, 0xc9cdffbd35adaef4
li x8, 0x9d558443cf4d930d
fmv.d.x f13, x8
li x8, 0xdc40576f84872644
fmv.d.x f14, x8
li x8, 0x40198cd9f1a0fbd5
fmv.d.x f15, x8
li x8, 0x6f2ac0a45691336d
fmv.d.x f16, x8
li x8, 0xeff669aa2ae39bc5
fmv.d.x f17, x8
li x8, 0x7092c34f28b155b2
fmv.d.x f18, x8
li x8, 0x2bd41ca77dd2dbd1
fmv.d.x f19, x8
li x8, 0x9bb4cda8f337be64
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f3d1e008ede9421
sd x10, 0(x9)
li x10, 0xbb4b51036971faae
sd x10, 8(x9)
li x10, 0x41826929316d8ac7
sd x10, 16(x9)
li x10, 0xd7185e21ce560513
sd x10, 24(x9)
li x10, 0xe89d6cb400a58592
sd x10, 32(x9)
li x10, 0xafdca165a70c8857
sd x10, 40(x9)
li x10, 0x7d5d323ae5915b5c
sd x10, 48(x9)
li x10, 0x24a5dfcd2b26701d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919041
c.ld x15, 8(x11)
cpop x17, x16
srl x15, x18, x16
li x12, 2415919072
flw f17, 16(x12)
csrrs x15, fflags, x0
fcvt.s.d f14, f14, dyn
csrrs x16, fflags, x0
c.xor x14, x15
c.addi x18, 4
fclass.d x16, f17
csrrs x18, fflags, x0
min x15, x20, x13
c.nop
fmv.x.d x18, f17
csrrs x13, fflags, x0
fmadd.s f15, f15, f15, f15, rdn
csrrs x17, fflags, x0
fmsub.d f20, f15, f13, f13, rup
csrrs x18, fflags, x0
fclass.s x20, f20
csrrs x20, fflags, x0
ori x18, x15, -1926
fence.i
fcvtmod.w.d x17, f15, rtz
csrrs x17, fflags, x0
and x18, x18, x19
addi x20, x19, 1068
remuw x14, x14, x16
orc.b x19, x17
zext.h x18, x20
fmv.d.x f18, x14
csrrs x15, fflags, x0
c.addi x18, 10
mulhu x17, x20, x15
sll x18, x17, x15
c.slli x17, 44
slt x17, x14, x14
fcvt.d.lu f19, x14, dyn
csrrs x19, fflags, x0
srlw x14, x18, x15
sh2add.uw x16, x17, x17
fsgnj.s f18, f18, f20
csrrs x17, fflags, x0
c.mv x17, x17
binvi x19, x17, 8
li x10, 2415919037
amoadd.d x14, x17, (x10)
addw x17, x20, x14
fcvt.d.l f19, x15, rtz
csrrs x13, fflags, x0
sub x14, x15, x16
fli.d f15, 0.5
csrrs x15, fflags, x0
fsgnj.s f17, f14, f15
csrrs x17, fflags, x0
c.andi x14, 3
sh2add x19, x20, x15
c.or x15, x14
fence.i
fmsub.s f16, f18, f14, f14, dyn
csrrs x13, fflags, x0
li x10, 2415919057
ld x14, 7(x10)
li x12, 2415919049
amomax.w.rl x19, x13, (x12)
and x16, x14, x17
fle.d x20, f17, f20
csrrs x19, fflags, x0
fsgnjn.d f20, f14, f18
csrrs x20, fflags, x0
fsqrt.s f13, f20, rtz
csrrs x15, fflags, x0
fleq.d x16, f20, f17
csrrs x14, fflags, x0
fnmadd.s f16, f17, f18, f19, dyn
csrrs x20, fflags, x0
c.addw x14, x13
andi x19, x17, -858
add x15, x13, x15
fence.i
li x8, 2415919036
amominu.d.aqrl x18, x16, (x8)
feq.s x18, f19, f17
csrrs x14, fflags, x0
fence.tso
li x10, 2415919049
fsd f13, 16(x10)
csrrs x20, fflags, x0
fnmadd.s f18, f15, f18, f13, dyn
csrrs x15, fflags, x0
fmv.x.d x17, f16
csrrs x17, fflags, x0
fmsub.s f14, f13, f15, f17, rtz
csrrs x17, fflags, x0
add.uw x19, x18, x18
fmul.d f13, f19, f15, rmm
csrrs x16, fflags, x0
li x9, 2415919032
flw f20, 11(x9)
csrrs x20, fflags, x0
fle.d x17, f14, f13
csrrs x19, fflags, x0
fclass.s x15, f14
csrrs x18, fflags, x0
sh3add.uw x13, x13, x18
li x11, 2415919037
amoand.d.aqrl x19, x13, (x11)
c.addi16sp sp, 16
li x12, 2415919042
ld x19, 15(x12)
orc.b x16, x19
li x12, 2415919047
ld x13, 6(x12)
li x10, 2415919042
sd x18, 0(x10)
froundnx.d f14, f17, dyn
csrrs x16, fflags, x0
fence.i
sh1add x18, x19, x19
fltq.s x15, f14, f14
csrrs x17, fflags, x0
fcvt.d.lu f13, x20, rup
csrrs x13, fflags, x0
fcvt.d.w f18, x18
csrrs x15, fflags, x0
sext.b x13, x14
fsgnjn.d f18, f20, f18
csrrs x13, fflags, x0
fcvtmod.w.d x15, f17, rtz
csrrs x17, fflags, x0
sh1add x15, x13, x13
maxu x18, x17, x16
mulh x17, x20, x20
fmv.x.w x14, f14
csrrs x15, fflags, x0
c.andi x14, 6
fclass.d x17, f14
csrrs x17, fflags, x0
li x10, 2415919056
amomaxu.d x17, x19, (x10)
mulhu x16, x20, x16
remuw x13, x15, x15
li x8, 2415919061
amoor.d x16, x20, (x8)
fminm.s f20, f19, f19
csrrs x15, fflags, x0
li x8, 2415919042
amomin.w.aqrl x20, x14, (x8)
fnmadd.d f20, f15, f13, f19, rdn
csrrs x18, fflags, x0
fence.i
fmv.w.x f16, x15
csrrs x20, fflags, x0
divu x17, x19, x14
lui x13, 720896
mul x16, x20, x18
sraw x19, x16, x16
minu x13, x18, x16
c.add x15, x15
remuw x20, x17, x19
fence.tso
fcvt.s.d f16, f19, rdn
csrrs x19, fflags, x0
zext.h x13, x16
clz x14, x16
fmv.x.d x16, f14
csrrs x19, fflags, x0
fdiv.s f19, f13, f15, rdn
csrrs x13, fflags, x0
add x15, x14, x19
li x9, 2415919053
amomaxu.d.rl x18, x19, (x9)
fnmadd.d f20, f20, f16, f15, dyn
csrrs x17, fflags, x0
binvi x13, x13, 24
li x10, 2415919056
lbu x14, 13(x10)
sh1add x18, x19, x13
slli x19, x14, 38
li x10, 2415919037
flw f15, 8(x10)
csrrs x17, fflags, x0
fsqrt.d f16, f13, rdn
csrrs x16, fflags, x0
fmadd.s f14, f16, f13, f20, rdn
csrrs x19, fflags, x0
binvi x13, x16, 54
fmadd.d f16, f20, f18, f19, rmm
csrrs x19, fflags, x0
sraiw x16, x14, 11
li x8, 2415919072
c.sd x14, 0(x8)
c.nop
addw x18, x16, x18
sh2add x17, x17, x14
fadd.s f15, f16, f13, rmm
csrrs x16, fflags, x0
fround.d f16, f18, rdn
csrrs x17, fflags, x0
c.srli x13, 34
ctz x16, x20
sh1add.uw x16, x20, x18
fcvt.d.lu f20, x14, rne
csrrs x13, fflags, x0
fcvt.s.wu f17, x13, rne
csrrs x20, fflags, x0
fmv.x.d x15, f15
csrrs x20, fflags, x0
li x11, 2415919049
amoswap.d.aq x16, x14, (x11)
mulw x14, x15, x19
fli.d f18, 1.25
csrrs x20, fflags, x0
mulhsu x18, x14, x17
fence.i
c.lui x14, 0xffff3
li x9, 2415919033
amoadd.w.rl x14, x19, (x9)
sext.h x19, x18
li x11, 2415919063
lb x19, 5(x11)
maxu x15, x14, x13
c.or x13, x15
fleq.s x18, f13, f15
csrrs x15, fflags, x0
orc.b x17, x19
binvi x15, x13, 10
fsgnjn.d f18, f19, f19
csrrs x18, fflags, x0
fcvt.wu.d x18, f16, rtz
csrrs x14, fflags, x0
fsgnjx.s f17, f18, f15
csrrs x16, fflags, x0
fround.s f20, f17, rne
csrrs x13, fflags, x0
fcvt.d.wu f14, x13
csrrs x16, fflags, x0
fence.tso
c.lui x16, 0xd
feq.s x13, f18, f18
csrrs x17, fflags, x0
sllw x16, x16, x19
remw x15, x18, x17
sltu x15, x20, x19
fcvt.d.s f20, f14
csrrs x17, fflags, x0
li x11, 2415919063
amoxor.d.rl x13, x17, (x11)
mulh x15, x19, x14
fcvt.lu.d x16, f15, dyn
csrrs x18, fflags, x0
mulh x14, x15, x14
fmsub.d f16, f15, f13, f15, dyn
csrrs x15, fflags, x0
li x10, 2415919042
c.lw x15, 16(x10)
fli.s f14, 1.0
csrrs x14, fflags, x0
fence.i
li x12, 2415919044
lb x13, 10(x12)
fmv.x.d x17, f13
csrrs x20, fflags, x0
binv x19, x17, x13
fminm.s f20, f15, f19
csrrs x15, fflags, x0
fmv.x.w x17, f18
csrrs x16, fflags, x0
li x12, 2415919062
amomax.d x15, x17, (x12)
fcvt.w.d x19, f20, dyn
csrrs x19, fflags, x0
fcvt.lu.s x20, f19, dyn
csrrs x16, fflags, x0
c.addw x13, x14
addi x17, x18, -1013
fsgnj.s f16, f15, f14
csrrs x20, fflags, x0
clz x15, x16
flt.s x20, f16, f17
csrrs x13, fflags, x0
and x13, x15, x20
li x12, 2415919049
amoor.d x17, x19, (x12)
sltu x18, x18, x18
fmadd.s f20, f15, f14, f16, rup
csrrs x17, fflags, x0
fmv.d.x f14, x15
csrrs x19, fflags, x0
remuw x16, x20, x15
li x10, 2415919062
fsd f19, 7(x10)
csrrs x17, fflags, x0
sext.h x20, x13
sltu x18, x16, x19
srli x20, x15, 45
fcvt.d.w f20, x19
csrrs x16, fflags, x0
li x8, 2415919040
lbu x20, 4(x8)
c.and x15, x13
remu x15, x15, x20
flt.s x20, f14, f20
csrrs x16, fflags, x0
csrrci x17, fcsr, 22
li x2, 2415919048
c.lwsp x15, 0(sp)
fcvt.d.wu f19, x14
csrrs x14, fflags, x0
c.addw x13, x15
fmin.s f19, f17, f14
csrrs x13, fflags, x0
fence.i
mulh x14, x19, x20
srl x17, x20, x19
fnmadd.d f16, f19, f17, f20, rmm
csrrs x13, fflags, x0
fnmadd.d f19, f17, f15, f16, rmm
csrrs x15, fflags, x0
fence.i
li x8, 2415919050
amoxor.d.aqrl x18, x19, (x8)
li x12, 2415919065
amoand.d x15, x19, (x12)
ctzw x13, x18
mulh x13, x17, x16
li x12, 2415919057
c.lw x14, 4(x12)
fence.tso
add.uw x13, x19, x13
fcvt.d.lu f14, x17, dyn
csrrs x19, fflags, x0
remu x17, x18, x17
feq.d x13, f16, f18
csrrs x17, fflags, x0
c.and x15, x15
slliw x20, x17, 26
fcvt.wu.s x14, f13, rmm
csrrs x14, fflags, x0
c.andi x13, 15
addi x14, x18, -1231
fnmsub.s f20, f14, f16, f18, rmm
csrrs x19, fflags, x0
fsqrt.s f15, f20, dyn
csrrs x20, fflags, x0
li x11, 2415919061
lh x15, 1(x11)
fli.d f16, 2.5
csrrs x20, fflags, x0
fence.i
c.xor x14, x13
fmsub.s f20, f14, f16, f20, rtz
csrrs x13, fflags, x0
li x11, 2415919063
amoand.d.rl x15, x15, (x11)
fmadd.s f16, f16, f16, f19, dyn
csrrs x18, fflags, x0
andi x14, x13, 429
fnmadd.s f19, f13, f16, f19, rtz
csrrs x16, fflags, x0
bclr x13, x16, x15
fround.s f16, f18, rmm
csrrs x17, fflags, x0
fnmsub.d f15, f16, f19, f16, dyn
csrrs x19, fflags, x0
fcvt.d.wu f13, x18
csrrs x16, fflags, x0
sh2add.uw x19, x16, x15
li x10, 2415919067
amomin.d.aqrl x17, x18, (x10)
fcvt.d.l f16, x16, rtz
csrrs x16, fflags, x0
sh1add x19, x19, x16
srli x19, x18, 36
flt.s x14, f15, f15
csrrs x14, fflags, x0
maxu x15, x19, x19
bclri x15, x19, 42
fcvt.s.w f19, x20, dyn
csrrs x17, fflags, x0
froundnx.d f15, f17, dyn
csrrs x16, fflags, x0
fsgnjx.s f14, f20, f15
csrrs x17, fflags, x0
froundnx.s f18, f20, rdn
csrrs x16, fflags, x0
c.mv x13, x15
sh3add x17, x14, x15
clz x19, x18
addw x19, x20, x16
fence.tso
flt.s x16, f16, f20
csrrs x18, fflags, x0
li x9, 2415919066
amomin.w x14, x13, (x9)
fround.d f20, f18, rup
csrrs x16, fflags, x0
li x10, 2415919052
amoand.d.rl x16, x20, (x10)
addi x16, x13, 743
c.addi x14, 7
minu x19, x16, x19
c.addiw x18, 29
fence.tso
li x10, 2415919050
amoor.w.rl x18, x13, (x10)
fcvt.w.s x14, f19, rtz
csrrs x16, fflags, x0
fcvt.s.lu f15, x18, dyn
csrrs x14, fflags, x0
bclr x17, x17, x16
fcvtmod.w.d x13, f20, rtz
csrrs x20, fflags, x0
li x12, 2415919065
fld f13, 3(x12)
csrrs x19, fflags, x0
li x20, 131
csrrs x20, fcsr, x20
li x8, 2415919053
sw x20, 14(x8)
fmv.d.x f14, x13
csrrs x20, fflags, x0
rem x19, x19, x17
li x8, 2415919058
amoadd.w x14, x19, (x8)
sraw x16, x16, x20
li x12, 2415919032
c.ld x13, 0(x12)
fmsub.s f13, f13, f17, f17, dyn
csrrs x15, fflags, x0
c.and x13, x13
fsgnjn.s f13, f13, f17
csrrs x16, fflags, x0
fnmadd.d f17, f15, f13, f13, dyn
csrrs x15, fflags, x0
li x10, 2415919046
amomaxu.d x18, x17, (x10)
bext x17, x18, x20
sub x15, x16, x17
li x2, 2415919053
c.ldsp x18, 16(sp)
slliw x16, x16, 26
fnmsub.d f17, f19, f14, f15, rmm
csrrs x17, fflags, x0
fnmsub.s f17, f18, f15, f13, dyn
csrrs x13, fflags, x0
li x8, 2415919069
fsw f13, 10(x8)
csrrs x16, fflags, x0
divw x14, x17, x19
fmax.d f20, f16, f13
csrrs x18, fflags, x0
c.addi x17, 13
c.nop
li x8, 2415919067
amoxor.d.aqrl x18, x14, (x8)
slti x19, x18, -1949
xor x13, x17, x16
srliw x16, x14, 23
li x12, 2415919063
lhu x19, 14(x12)
div x15, x14, x18
c.srai x15, 29
c.mv x15, x15
min x20, x15, x13
lui x16, 593920
li x11, 2415919069
amoxor.w.aqrl x20, x13, (x11)
c.ebreak
li x12, 2415919065
lh x20, 14(x12)
fadd.d f15, f20, f15, dyn
csrrs x16, fflags, x0
lui x15, 737280
fle.s x16, f20, f13
csrrs x15, fflags, x0
fmaxm.d f13, f16, f16
csrrs x15, fflags, x0
feq.d x17, f18, f15
csrrs x19, fflags, x0
c.srai x13, 19
sraiw x18, x15, 17
li x8, 2415919044
amomax.d.rl x14, x17, (x8)
subw x13, x19, x17
li x9, 2415919035
c.ld x15, 16(x9)
fcvt.wu.d x16, f13, rtz
csrrs x18, fflags, x0
c.li x15, -5
mulhu x16, x19, x19
fli.s f19, 16.0
csrrs x17, fflags, x0
fcvt.wu.s x20, f18, rmm
csrrs x16, fflags, x0
c.lui x15, 0xd
c.addw x14, x14
fsqrt.d f17, f17, rmm
csrrs x17, fflags, x0
fmax.d f20, f20, f15
csrrs x17, fflags, x0
li x10, 2415919046
amoand.w.aqrl x18, x14, (x10)
li x12, 2415919068
amomax.d.aqrl x16, x16, (x12)
li x12, 2415919036
lwu x16, 3(x12)
fence.i
li x10, 2415919056
amominu.d.aq x19, x13, (x10)
li x12, 2415919062
lb x13, 1(x12)
fsub.s f20, f16, f19, dyn
csrrs x15, fflags, x0
fence.tso
sh3add.uw x14, x13, x16
fcvt.s.l f15, x20, dyn
csrrs x15, fflags, x0
fcvt.w.s x13, f19, dyn
csrrs x18, fflags, x0
sltiu x17, x15, -136
fcvt.s.wu f20, x13, dyn
csrrs x14, fflags, x0
feq.d x14, f20, f19
csrrs x20, fflags, x0
sh2add x14, x15, x17
sext.h x19, x16
or x13, x19, x20
minu x13, x15, x15
sh1add x14, x20, x15
li x8, 2415919037
sb x18, 13(x8)
sltu x17, x13, x15
fsub.s f19, f15, f16, dyn
csrrs x20, fflags, x0
binv x16, x19, x18
fnmadd.d f13, f16, f20, f16, dyn
csrrs x19, fflags, x0
bclr x20, x18, x18
fcvt.lu.s x15, f19, rmm
csrrs x16, fflags, x0
cpopw x17, x16
addiw x19, x20, 834
fround.s f14, f15, dyn
csrrs x15, fflags, x0
fmin.d f16, f16, f14
csrrs x20, fflags, x0
divw x15, x17, x18
zext.h x19, x16
fcvtmod.w.d x20, f13, rtz
csrrs x17, fflags, x0
fmsub.d f17, f18, f17, f13, rmm
csrrs x15, fflags, x0
fnmsub.d f14, f19, f17, f18, rtz
csrrs x18, fflags, x0
bexti x20, x18, 8
bexti x14, x14, 12
fsgnjn.d f14, f16, f20
csrrs x16, fflags, x0
remuw x14, x17, x20
froundnx.s f15, f17, dyn
csrrs x17, fflags, x0
sh1add x16, x15, x15
li x8, 2415919071
c.sd x14, 16(x8)
li x11, 2415919063
amomin.w.aq x17, x17, (x11)
maxu x18, x19, x14
li x11, 2415919063
amoadd.d x20, x17, (x11)
li x12, 2415919038
c.ld x13, 16(x12)
divuw x19, x20, x18
addw x13, x15, x15
fltq.s x17, f15, f17
csrrs x15, fflags, x0
bset x16, x18, x16
li x8, 2415919036
fsd f14, 3(x8)
csrrs x15, fflags, x0
fence.i
li x9, 2415919041
sd x14, 6(x9)
fdiv.d f19, f17, f20, dyn
csrrs x20, fflags, x0
fmaxm.s f18, f13, f17
csrrs x19, fflags, x0
li x12, 2415919045
ld x20, 0(x12)
c.lui x20, 0xffff4
flt.d x17, f18, f20
csrrs x13, fflags, x0
div x14, x15, x20
li x12, 2415919070
amoswap.w.rl x18, x14, (x12)
fleq.s x13, f20, f19
csrrs x16, fflags, x0
c.add x19, x19
fmaxm.d f16, f19, f17
csrrs x16, fflags, x0
fmv.x.d x16, f14
csrrs x18, fflags, x0
bclr x20, x16, x18
sh1add x19, x18, x14
remuw x17, x14, x19
divuw x13, x17, x18
divuw x17, x18, x19
fltq.s x20, f17, f15
csrrs x17, fflags, x0
li x2, 2415919056
c.sdsp x15, 0(sp)
c.addi x14, -19
sllw x15, x19, x13
sub x20, x16, x13
li x8, 2415919070
amoxor.w.aqrl x14, x16, (x8)
li x9, 2415919054
amoswap.d x16, x20, (x9)
slt x17, x15, x20
srli x17, x20, 26
fsgnj.d f19, f20, f15
csrrs x19, fflags, x0
fcvt.d.lu f19, x13, rtz
csrrs x15, fflags, x0
min x13, x16, x19
c.xor x15, x14
li x11, 2415919040
amomin.w.rl x18, x16, (x11)
slt x15, x13, x15
li x9, 2415919056
lh x19, 9(x9)
slti x14, x17, -590
fround.d f13, f13, dyn
csrrs x14, fflags, x0
csrrsi x20, dscratch0, 13
li x10, 2415919048
amoxor.d.rl x19, x18, (x10)
rem x18, x16, x15
slt x13, x20, x14
fminm.d f16, f16, f17
csrrs x18, fflags, x0
fdiv.s f20, f15, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919053
amomax.w.rl x17, x13, (x10)
flt.s x15, f20, f18
csrrs x14, fflags, x0
c.nop
clz x15, x17
orc.b x13, x18
li x10, 2415919058
lw x19, 13(x10)
fadd.s f15, f20, f19, rmm
csrrs x17, fflags, x0
fence.i
li x8, 2415919041
sd x14, 14(x8)
fsgnj.d f18, f13, f14
csrrs x13, fflags, x0
remuw x14, x20, x18
fence.i
clz x13, x13
sh2add x18, x14, x20
flt.d x14, f13, f19
csrrs x18, fflags, x0
c.addw x14, x13
csrrsi x16, mcause, 30
li x2, 2415919057
c.sdsp x20, 16(sp)
li x12, 2415919064
amomaxu.w x18, x14, (x12)
fmax.d f13, f20, f19
csrrs x19, fflags, x0
fdiv.s f15, f20, f18, dyn
csrrs x20, fflags, x0
c.addi16sp sp, 16
or x19, x16, x19
fcvt.s.d f14, f13, rne
csrrs x20, fflags, x0
fmax.s f16, f13, f15
csrrs x19, fflags, x0
c.srai x15, 24
li x12, 2415919035
amoxor.d.aq x17, x17, (x12)
fsqrt.s f15, f19, rup
csrrs x20, fflags, x0
sltu x17, x18, x17
mulhsu x16, x15, x16
c.xor x13, x14
fsgnjx.d f20, f16, f19
csrrs x18, fflags, x0
ctzw x15, x20
fmaxm.s f16, f19, f18
csrrs x17, fflags, x0
fcvt.w.s x20, f19, dyn
csrrs x13, fflags, x0
fence.tso
cpop x19, x15
fcvt.lu.s x14, f18, rtz
csrrs x16, fflags, x0
ctz x18, x18
fsqrt.d f18, f15, dyn
csrrs x17, fflags, x0
andi x19, x16, 1292
fsgnjn.d f17, f13, f20
csrrs x15, fflags, x0
addw x18, x15, x17
fcvt.wu.s x17, f20, dyn
csrrs x16, fflags, x0
li x12, 2415919053
amoand.w.aq x19, x15, (x12)
feq.d x17, f18, f13
csrrs x13, fflags, x0
li x10, 2415919053
amoxor.w x16, x18, (x10)
sltiu x15, x17, -373
c.ebreak
fcvt.l.s x20, f19, dyn
csrrs x20, fflags, x0
li x12, 2415919041
ld x14, 0(x12)
mul x16, x20, x16
and x16, x19, x16
fmul.s f13, f15, f20, rne
csrrs x17, fflags, x0
csrrci x13, fcsr, 10
fminm.d f19, f18, f20
csrrs x20, fflags, x0
li x10, 2415919036
amoxor.d.aq x19, x16, (x10)
li x11, 2415919035
amoadd.d.aq x18, x16, (x11)
li x9, 2415919052
amomax.w.rl x20, x14, (x9)
fcvt.s.d f17, f20, dyn
csrrs x20, fflags, x0
fsqrt.s f13, f20, dyn
csrrs x15, fflags, x0
sub x18, x17, x20
fsqrt.d f15, f14, rmm
csrrs x15, fflags, x0
c.addiw x16, 31
fence.i
li x2, 2415919072
c.ldsp x13, 8(sp)
fence.i
li x10, 2415919043
amomin.w.aqrl x18, x13, (x10)
fround.d f17, f20, dyn
csrrs x17, fflags, x0
li x2, 2415919052
c.ldsp x16, 16(sp)
fence.i
fence.i
fminm.d f17, f13, f19
csrrs x14, fflags, x0
clzw x14, x14
c.mv x18, x13
li x10, 2415919068
amomaxu.d.rl x15, x15, (x10)
add x19, x14, x19
sh3add.uw x13, x16, x14
fltq.s x15, f16, f18
csrrs x15, fflags, x0
ctzw x19, x17
fsgnjn.d f19, f14, f15
csrrs x15, fflags, x0
li x8, 2415919045
amominu.d.rl x15, x15, (x8)
li x12, 2415919055
lwu x19, 13(x12)
c.sub x14, x15
remw x17, x19, x17
slli x16, x13, 36
fcvt.d.s f19, f15
csrrs x13, fflags, x0
fsgnjn.s f17, f15, f13
csrrs x19, fflags, x0
feq.s x17, f15, f13
csrrs x15, fflags, x0
li x10, 2415919070
lb x20, 14(x10)
li x11, 2415919049
fsd f13, 14(x11)
csrrs x16, fflags, x0
fsub.s f15, f14, f17, rup
csrrs x14, fflags, x0
ctzw x19, x17
li x12, 2415919051
amoswap.w.aq x17, x16, (x12)
fclass.d x20, f19
csrrs x16, fflags, x0
fsgnjn.d f14, f17, f14
csrrs x13, fflags, x0
c.srai x15, 23
orc.b x14, x17
fmax.d f17, f14, f16
csrrs x20, fflags, x0
li x10, 2415919058
amominu.w.aq x20, x17, (x10)
fnmsub.s f20, f14, f15, f18, dyn
csrrs x13, fflags, x0
mulhsu x14, x16, x20
froundnx.s f20, f17, dyn
csrrs x16, fflags, x0
srlw x17, x15, x18
divuw x16, x16, x20
froundnx.s f18, f13, dyn
csrrs x16, fflags, x0
froundnx.s f18, f14, dyn
csrrs x20, fflags, x0
max x19, x13, x20
fnmsub.s f17, f15, f16, f15, dyn
csrrs x13, fflags, x0
fsqrt.s f17, f19, rdn
csrrs x13, fflags, x0
bseti x14, x18, 20
li x11, 2415919047
amomaxu.w x19, x14, (x11)
sll x13, x19, x18
csrrwi x20, instret, 20
sltiu x18, x18, 1488
li x9, 2415919072
flw f15, 1(x9)
csrrs x18, fflags, x0
sub x14, x17, x13
bset x16, x18, x17
li x10, 2415919066
sw x17, 10(x10)
c.add x17, x20
bext x19, x19, x16
fdiv.d f14, f20, f17, rne
csrrs x19, fflags, x0
fminm.s f18, f15, f14
csrrs x15, fflags, x0
fence.i
sraw x19, x16, x15
li x11, 2415919059
amominu.w x13, x13, (x11)
fmadd.s f20, f20, f15, f19, dyn
csrrs x14, fflags, x0
lui x16, 143360
bseti x16, x19, 33
fsub.d f17, f16, f19, dyn
csrrs x19, fflags, x0
sh3add x14, x18, x19
fmul.d f20, f20, f20, rup
csrrs x18, fflags, x0
li x9, 2415919063
flw f13, 15(x9)
csrrs x13, fflags, x0
li x2, 2415919049
c.ldsp x17, 16(sp)
c.subw x13, x13
c.addiw x17, -28
fcvt.l.s x16, f20, dyn
csrrs x20, fflags, x0
fltq.s x18, f15, f15
csrrs x17, fflags, x0
fround.s f17, f17, rdn
csrrs x16, fflags, x0
remuw x19, x20, x13
fmin.d f18, f13, f16
csrrs x18, fflags, x0
fmadd.d f20, f19, f18, f20, dyn
csrrs x20, fflags, x0
binvi x13, x20, 24
fsqrt.s f15, f19, dyn
csrrs x20, fflags, x0
li x10, 2415919044
amoand.d.aqrl x16, x18, (x10)
slti x15, x17, -1439
sllw x16, x20, x15
fsgnjn.s f20, f19, f15
csrrs x19, fflags, x0
fmin.s f16, f15, f17
csrrs x20, fflags, x0
fsgnjn.d f20, f13, f18
csrrs x17, fflags, x0
li x10, 2415919033
fsd f15, 3(x10)
csrrs x17, fflags, x0
srliw x19, x15, 7
fmadd.s f16, f14, f20, f13, rup
csrrs x16, fflags, x0
sext.h x18, x14
fmaxm.d f19, f15, f15
csrrs x15, fflags, x0
sll x17, x15, x14
fsub.s f17, f17, f18, rtz
csrrs x14, fflags, x0
sraiw x15, x15, 3
fclass.d x13, f13
csrrs x13, fflags, x0
bset x13, x14, x19
c.mv x15, x17
li x8, 2415919035
amoadd.d.aq x20, x19, (x8)
sltiu x14, x17, 374
fsqrt.s f17, f19, rne
csrrs x19, fflags, x0
c.or x14, x13
fnmadd.d f13, f17, f20, f13, dyn
csrrs x13, fflags, x0
fmul.s f19, f14, f19, dyn
csrrs x18, fflags, x0
fli.d f16, 0x1.0p-8
csrrs x19, fflags, x0
mulw x19, x20, x13
fcvt.l.s x13, f13, rtz
csrrs x16, fflags, x0
minu x16, x15, x17
sh1add.uw x19, x20, x13
li x12, 2415919056
amominu.d x19, x16, (x12)
ctzw x20, x18
c.li x16, 23
li x9, 2415919054
amomin.d.aqrl x18, x15, (x9)
binvi x14, x16, 41
addw x19, x17, x19
fmv.d.x f14, x20
csrrs x18, fflags, x0
c.slli x17, 45
fence.i
li x11, 2415919059
sh x17, 6(x11)
fltq.s x13, f17, f19
csrrs x14, fflags, x0
csrrsi x17, dcsr, 10
li x12, 2415919047
fsw f18, 16(x12)
csrrs x19, fflags, x0
froundnx.d f18, f19, rmm
csrrs x13, fflags, x0
and x16, x15, x14
fcvt.s.wu f19, x19, rdn
csrrs x19, fflags, x0
c.andi x14, -27
sext.h x19, x14
fmax.d f17, f20, f20
csrrs x15, fflags, x0
fcvt.w.s x18, f13, rdn
csrrs x15, fflags, x0
li x9, 2415919046
c.lw x15, 16(x9)
fcvt.s.d f14, f15, dyn
csrrs x13, fflags, x0
li x8, 2415919053
c.sw x15, 16(x8)
fmadd.d f14, f17, f20, f19, rtz
csrrs x14, fflags, x0
fcvt.d.lu f18, x14, rdn
csrrs x15, fflags, x0
sraw x14, x13, x18
lui x13, 20480
fcvt.d.wu f17, x18
csrrs x19, fflags, x0
c.srai x15, 51
bset x13, x16, x13
c.ebreak
mulw x18, x16, x13
ori x17, x16, -1969
add.uw x15, x20, x18
add.uw x17, x16, x18
li x9, 2415919054
c.sd x14, 8(x9)
binv x15, x14, x13
fcvt.wu.d x19, f14, rne
csrrs x18, fflags, x0
c.addiw x14, -5
li x10, 2415919050
c.lw x14, 16(x10)
sll x20, x19, x20
fle.s x20, f17, f20
csrrs x18, fflags, x0
sub x18, x15, x13
addw x13, x18, x17
c.ebreak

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