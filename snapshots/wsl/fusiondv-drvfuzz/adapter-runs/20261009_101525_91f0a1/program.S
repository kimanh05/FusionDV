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
li x13, 0x1fb80478f24b2bd4
li x14, 0x692b6b337e1b0dcf
li x15, 0x8002a80638798b3e
li x16, 0x24464a3049e9c53e
li x17, 0x4df32d89e926a5ff
li x18, 0x697993264076bd21
li x19, 0xab0c4902965c91dd
li x20, 0xe4ea8b20f4b24dbf
li x8, 0x988e8f4f967e33cc
fmv.d.x f13, x8
li x8, 0x1e4078ef1a005e35
fmv.d.x f14, x8
li x8, 0xcd6469bbca6191ef
fmv.d.x f15, x8
li x8, 0xf4cc309767834b15
fmv.d.x f16, x8
li x8, 0x8d281c83093c3710
fmv.d.x f17, x8
li x8, 0xdd9b049e0d3db9b4
fmv.d.x f18, x8
li x8, 0xd3bb1aec4a856c7e
fmv.d.x f19, x8
li x8, 0xbc002ecffa5d3bfc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf64ed50c9b1d40b0
sd x10, 0(x9)
li x10, 0x4726861a5bb31fbb
sd x10, 8(x9)
li x10, 0x6fcaaaf02ac5ca2
sd x10, 16(x9)
li x10, 0x37600e90dabe6f64
sd x10, 24(x9)
li x10, 0x61e21cf780da7010
sd x10, 32(x9)
li x10, 0x8f68e6eae4a11d2d
sd x10, 40(x9)
li x10, 0x67f7f744f3b3b0fb
sd x10, 48(x9)
li x10, 0xc30d47a97622a9c2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.srai x15, 15
fsqrt.d f20, f18, dyn
csrrs x20, fflags, x0
bclr x19, x18, x20
c.sub x14, x13
li x12, 2415919067
c.sw x15, 12(x12)
fclass.d x16, f18
csrrs x14, fflags, x0
li x12, 2415919045
c.sd x14, 16(x12)
sext.h x19, x20
fminm.d f13, f14, f13
csrrs x13, fflags, x0
remuw x20, x13, x17
slliw x13, x18, 7
fcvt.w.s x14, f20, rmm
csrrs x14, fflags, x0
fsgnjn.s f16, f13, f18
csrrs x18, fflags, x0
li x2, 2415919068
c.ldsp x16, 16(sp)
addw x20, x14, x19
li x11, 2415919072
amomax.d.aq x18, x17, (x11)
bseti x13, x17, 31
mulh x16, x13, x13
fmv.x.w x16, f14
csrrs x15, fflags, x0
li x12, 2415919072
lh x18, 0(x12)
li x11, 2415919062
amoxor.w.aqrl x17, x17, (x11)
c.ebreak
fmax.s f15, f13, f19
csrrs x16, fflags, x0
li x9, 2415919067
c.sw x15, 4(x9)
or x18, x15, x14
fmv.w.x f14, x14
csrrs x20, fflags, x0
fmv.w.x f17, x13
csrrs x13, fflags, x0
li x11, 2415919049
lh x18, 7(x11)
fcvt.lu.d x19, f15, dyn
csrrs x17, fflags, x0
slliw x15, x19, 18
fmul.s f16, f13, f15, rup
csrrs x15, fflags, x0
slli.uw x18, x17, 27
c.mv x19, x14
and x18, x17, x16
li x10, 2415919060
amoand.w.aqrl x19, x19, (x10)
addiw x15, x20, 594
min x19, x13, x15
sub x17, x15, x16
li x11, 2415919062
sw x19, 12(x11)
xor x19, x14, x13
li x10, 2415919036
lb x14, 1(x10)
c.add x18, x17
c.ebreak
fmin.s f14, f18, f20
csrrs x18, fflags, x0
fcvt.s.lu f13, x19, rdn
csrrs x15, fflags, x0
div x19, x18, x15
fmv.x.w x18, f18
csrrs x18, fflags, x0
mulh x16, x19, x18
addw x18, x17, x13
ctz x19, x15
fmv.d.x f14, x16
csrrs x16, fflags, x0
fsgnj.s f17, f19, f15
csrrs x16, fflags, x0
add x20, x19, x14
fence.tso
fcvt.d.l f15, x16, rne
csrrs x14, fflags, x0
c.sub x13, x15
andi x14, x13, -1870
sll x18, x13, x16
c.mv x17, x18
sltiu x17, x17, 268
sh3add x18, x19, x16
fsgnj.s f16, f19, f14
csrrs x13, fflags, x0
fence.i
bclr x17, x15, x15
fdiv.d f15, f19, f18, rne
csrrs x14, fflags, x0
mulhsu x16, x20, x20
li x10, 2415919057
lh x20, 5(x10)
fdiv.s f18, f15, f14, rmm
csrrs x17, fflags, x0
remuw x16, x20, x17
fclass.d x16, f14
csrrs x13, fflags, x0
sh2add.uw x15, x15, x15
li x2, 2415919051
c.sdsp x17, 8(sp)
fleq.s x15, f15, f19
csrrs x13, fflags, x0
fcvt.lu.d x17, f16, rtz
csrrs x14, fflags, x0
li x11, 2415919065
sh x20, 3(x11)
lui x13, 987136
lui x15, 552960
remw x13, x16, x19
fcvt.wu.s x13, f20, rdn
csrrs x15, fflags, x0
binvi x17, x17, 45
fcvt.s.l f17, x19, rne
csrrs x16, fflags, x0
fence.i
li x8, 2415919046
amominu.d.aq x16, x19, (x8)
li x11, 2415919055
amoadd.d x13, x19, (x11)
c.sub x14, x15
addi x14, x16, 1522
fmv.d.x f17, x17
csrrs x19, fflags, x0
li x9, 2415919072
amoxor.w x14, x15, (x9)
froundnx.d f13, f18, rne
csrrs x14, fflags, x0
c.subw x13, x14
fnmadd.d f18, f19, f20, f18, rtz
csrrs x17, fflags, x0
sltu x18, x18, x14
fmv.x.w x20, f14
csrrs x17, fflags, x0
c.xor x14, x15
div x16, x20, x18
c.srli x15, 58
fsgnjn.s f19, f14, f20
csrrs x20, fflags, x0
or x19, x19, x16
fcvt.s.wu f15, x15, rne
csrrs x17, fflags, x0
minu x13, x14, x19
fdiv.s f16, f13, f13, rup
csrrs x19, fflags, x0
li x10, 2415919037
lhu x20, 8(x10)
fleq.d x16, f18, f19
csrrs x15, fflags, x0
fnmadd.s f20, f18, f14, f15, rtz
csrrs x20, fflags, x0
remw x14, x14, x19
fcvtmod.w.d x13, f16, rtz
csrrs x17, fflags, x0
feq.d x20, f15, f18
csrrs x16, fflags, x0
li x12, 2415919057
amoxor.d x18, x17, (x12)
fli.d f15, 0.4375
csrrs x14, fflags, x0
ctz x13, x18
fcvt.wu.d x14, f17, rmm
csrrs x17, fflags, x0
bext x18, x19, x18
cpop x16, x20
maxu x15, x15, x17
fence.i
li x11, 2415919047
amoand.d x20, x18, (x11)
add.uw x16, x19, x15
fadd.d f19, f20, f15, rne
csrrs x17, fflags, x0
fmadd.s f16, f16, f19, f13, rne
csrrs x13, fflags, x0
c.xor x13, x13
li x8, 2415919062
sb x18, 5(x8)
c.ebreak
li x9, 2415919039
amomin.d.aqrl x15, x17, (x9)
li x8, 2415919056
fsw f17, 8(x8)
csrrs x16, fflags, x0
li x10, 2415919032
amoor.d x16, x13, (x10)
li x10, 2415919032
fsd f14, 10(x10)
csrrs x14, fflags, x0
sh1add x14, x19, x19
li x8, 2415919033
sd x18, 4(x8)
fmul.d f16, f17, f13, rdn
csrrs x18, fflags, x0
li x8, 2415919056
c.sw x15, 0(x8)
fence.i
fnmadd.d f15, f18, f13, f14, dyn
csrrs x18, fflags, x0
fcvt.s.wu f16, x17, dyn
csrrs x17, fflags, x0
add x14, x14, x18
li x10, 2415919067
amominu.d.aq x13, x17, (x10)
fsub.s f19, f16, f13, dyn
csrrs x17, fflags, x0
li x9, 2415919038
ld x19, 12(x9)
c.xor x14, x13
binvi x13, x17, 59
fsgnjn.s f18, f17, f13
csrrs x20, fflags, x0
fence.i
fcvt.s.l f18, x18, dyn
csrrs x20, fflags, x0
mulh x14, x18, x16
li x2, 2415919036
c.swsp x18, 8(sp)
fmin.s f14, f19, f19
csrrs x15, fflags, x0
froundnx.s f18, f18, dyn
csrrs x19, fflags, x0
li x9, 2415919043
sw x19, 7(x9)
fcvtmod.w.d x16, f16, rtz
csrrs x13, fflags, x0
c.mv x14, x17
c.addi x16, -7
li x8, 2415919055
sw x14, 9(x8)
div x17, x20, x18
fence.i
xori x13, x14, -687
mulw x20, x15, x19
li x11, 2415919064
amomaxu.d.aqrl x20, x16, (x11)
sh3add x16, x14, x17
fcvt.s.l f15, x16, rup
csrrs x18, fflags, x0
li x10, 2415919040
amomaxu.d.rl x13, x18, (x10)
fence.i
zext.h x13, x20
fmaxm.s f15, f17, f20
csrrs x16, fflags, x0
bext x20, x15, x13
li x9, 2415919062
amoswap.d.aqrl x16, x14, (x9)
sh1add x17, x20, x16
srai x13, x17, 26
fcvt.l.d x18, f20, rup
csrrs x16, fflags, x0
c.srai x13, 38
fnmadd.s f15, f18, f13, f15, rmm
csrrs x18, fflags, x0
li x8, 2415919059
amoor.w.aq x14, x17, (x8)
slli.uw x14, x19, 23
fround.d f17, f14, rup
csrrs x13, fflags, x0
fmv.w.x f18, x14
csrrs x18, fflags, x0
sraiw x16, x19, 20
sext.b x15, x13
fsgnj.d f19, f20, f13
csrrs x18, fflags, x0
fsqrt.d f17, f15, dyn
csrrs x15, fflags, x0
li x2, 2415919054
c.sdsp x15, 16(sp)
max x19, x18, x14
fnmsub.d f14, f14, f19, f18, dyn
csrrs x18, fflags, x0
li x12, 2415919062
amomin.w.rl x18, x20, (x12)
addi x15, x17, 179
sh2add.uw x15, x16, x19
fcvt.lu.d x19, f19, rdn
csrrs x15, fflags, x0
fence.tso
fnmsub.d f20, f15, f16, f18, dyn
csrrs x16, fflags, x0
slli.uw x16, x20, 30
li x2, 2415919039
c.sdsp x13, 0(sp)
li x2, 2415919036
c.swsp x13, 0(sp)
li x8, 2415919050
amomaxu.d x13, x18, (x8)
fmaxm.d f20, f14, f18
csrrs x15, fflags, x0
li x10, 2415919057
sb x20, 16(x10)
fence.tso
li x8, 2415919045
ld x18, 8(x8)
li x2, 2415919070
c.ldsp x15, 0(sp)
fmul.s f13, f19, f15, rup
csrrs x14, fflags, x0
remu x18, x20, x18
ori x18, x19, 154
minu x19, x20, x20
fence.i
fround.d f15, f18, dyn
csrrs x17, fflags, x0
li x12, 2415919045
amomax.d.aqrl x18, x17, (x12)
ctz x18, x16
sllw x18, x13, x17
li x12, 2415919037
fsd f18, 12(x12)
csrrs x14, fflags, x0
fltq.s x18, f14, f13
csrrs x16, fflags, x0
c.addiw x15, 0
c.andi x15, 17
fsgnjx.s f15, f14, f19
csrrs x20, fflags, x0
fcvt.s.w f19, x14, dyn
csrrs x20, fflags, x0
zext.h x20, x16
sraw x20, x17, x20
li x11, 2415919043
sh x15, 3(x11)
addw x18, x15, x13
minu x19, x15, x14
sltu x13, x15, x20
fsgnjx.s f19, f13, f16
csrrs x13, fflags, x0
c.ebreak
bseti x16, x17, 44
mul x19, x18, x16
fnmsub.s f15, f19, f15, f20, rup
csrrs x19, fflags, x0
li x8, 2415919072
fsd f18, 15(x8)
csrrs x15, fflags, x0
li x2, 2415919062
c.swsp x18, 4(sp)
froundnx.d f16, f20, dyn
csrrs x18, fflags, x0
li x10, 2415919044
amomaxu.d.rl x17, x20, (x10)
c.sub x14, x14
fmaxm.d f19, f15, f15
csrrs x20, fflags, x0
slt x16, x13, x18
fmin.s f13, f16, f18
csrrs x14, fflags, x0
fleq.s x13, f17, f13
csrrs x14, fflags, x0
li x11, 2415919063
amomax.w x20, x19, (x11)
fcvt.lu.s x13, f19, rup
csrrs x13, fflags, x0
fcvt.l.s x19, f13, rne
csrrs x13, fflags, x0
fence.tso
fmv.x.w x17, f19
csrrs x19, fflags, x0
fmul.s f14, f18, f13, rmm
csrrs x14, fflags, x0
feq.s x17, f14, f13
csrrs x19, fflags, x0
li x10, 2415919062
amomin.w x19, x18, (x10)
slli x16, x20, 29
mulh x13, x13, x14
li x10, 2415919039
amoand.d.aq x14, x14, (x10)
fsgnjx.s f15, f16, f14
csrrs x18, fflags, x0
fsgnjn.s f18, f18, f13
csrrs x19, fflags, x0
fcvt.s.wu f18, x18, rtz
csrrs x20, fflags, x0
fnmsub.s f14, f14, f17, f13, rdn
csrrs x14, fflags, x0
fence.i
c.ebreak
c.andi x14, -20
ctz x20, x20
fminm.d f20, f18, f20
csrrs x17, fflags, x0
li x12, 2415919045
amoadd.d x16, x19, (x12)
fmsub.d f19, f19, f17, f20, rmm
csrrs x19, fflags, x0
mul x17, x14, x14
fli.s f14, 32768.0
csrrs x15, fflags, x0
fnmadd.s f13, f20, f16, f19, rtz
csrrs x20, fflags, x0
fmin.d f14, f17, f13
csrrs x17, fflags, x0
fmv.x.d x20, f18
csrrs x18, fflags, x0
li x9, 2415919048
lb x16, 3(x9)
fcvt.lu.d x16, f13, rne
csrrs x15, fflags, x0
fle.s x14, f17, f19
csrrs x18, fflags, x0
sub x18, x17, x14
li x12, 2415919035
lhu x15, 14(x12)
or x18, x14, x18
fcvt.d.lu f18, x16, rne
csrrs x14, fflags, x0
fmv.x.w x13, f13
csrrs x14, fflags, x0
fle.d x19, f18, f20
csrrs x14, fflags, x0
bexti x19, x15, 6
cpop x20, x13
fmul.d f17, f17, f19, rtz
csrrs x14, fflags, x0
addiw x17, x15, -304
binv x17, x18, x15
clz x13, x13
mulw x16, x13, x16
sllw x17, x16, x13
fcvt.w.s x13, f13, rup
csrrs x18, fflags, x0
li x9, 2415919035
sw x19, 0(x9)
srl x14, x15, x16
srai x13, x18, 58
li x2, 2415919045
c.lwsp x13, 8(sp)
li x12, 2415919034
lh x15, 11(x12)
remu x19, x20, x17
divuw x14, x14, x18
li x9, 2415919059
amomaxu.d.aq x15, x20, (x9)
c.li x14, -14
flt.s x14, f19, f13
csrrs x19, fflags, x0
maxu x15, x16, x15
srliw x13, x16, 16
li x12, 2415919042
lbu x17, 16(x12)
mul x18, x15, x16
fminm.s f20, f19, f14
csrrs x19, fflags, x0
srliw x19, x19, 12
min x13, x17, x15
sh1add x15, x20, x14
li x2, 2415919068
c.lwsp x13, 0(sp)
fsqrt.s f15, f16, rtz
csrrs x17, fflags, x0
sh1add x17, x16, x14
mul x20, x19, x13
divuw x13, x17, x14
c.slli x17, 62
fcvt.wu.s x14, f14, dyn
csrrs x18, fflags, x0
c.li x14, 20
fmv.d.x f17, x13
csrrs x16, fflags, x0
xor x14, x15, x13
addiw x20, x13, -1207
srlw x18, x17, x19
mul x17, x16, x19
li x11, 2415919045
sw x17, 10(x11)
minu x13, x19, x16
fltq.d x14, f13, f15
csrrs x16, fflags, x0
sra x13, x14, x13
bclri x14, x18, 28
fmsub.d f16, f20, f20, f13, rdn
csrrs x14, fflags, x0
li x2, 2415919042
c.swsp x19, 0(sp)
fcvt.l.d x19, f19, dyn
csrrs x19, fflags, x0
zext.h x14, x19
sraiw x20, x19, 30
srl x19, x14, x14
fcvt.s.w f13, x17, rtz
csrrs x16, fflags, x0
c.nop
fmadd.d f15, f13, f20, f19, rmm
csrrs x14, fflags, x0
li x9, 2415919035
lwu x15, 15(x9)
fmv.w.x f13, x19
csrrs x17, fflags, x0
sh2add x13, x14, x15
li x10, 2415919039
flw f17, 16(x10)
csrrs x15, fflags, x0
sh2add.uw x13, x20, x18
fence.i
min x14, x19, x13
slli x14, x16, 1
fadd.s f15, f18, f17, dyn
csrrs x16, fflags, x0
fleq.d x13, f20, f13
csrrs x20, fflags, x0
fcvt.wu.d x15, f16, dyn
csrrs x18, fflags, x0
sh3add x19, x16, x20
froundnx.d f20, f20, rtz
csrrs x15, fflags, x0
mul x15, x14, x19
sraiw x16, x17, 18
bclri x19, x17, 29
min x15, x13, x16
c.lui x16, 0xffffd
fltq.d x16, f19, f16
csrrs x20, fflags, x0
flt.d x18, f14, f13
csrrs x17, fflags, x0
fmsub.s f19, f14, f13, f20, dyn
csrrs x19, fflags, x0
fence.i
addiw x14, x14, 1694
fence.i
fmul.s f17, f17, f13, rup
csrrs x19, fflags, x0
srlw x16, x15, x16
binv x15, x15, x15
slt x17, x17, x19
feq.s x15, f17, f16
csrrs x19, fflags, x0
fmul.d f18, f14, f19, dyn
csrrs x13, fflags, x0
li x8, 2415919043
amoor.d.aqrl x15, x13, (x8)
li x2, 2415919046
c.sdsp x15, 16(sp)
fcvt.lu.d x19, f13, rmm
csrrs x20, fflags, x0
sltiu x17, x20, 195
li x9, 2415919049
amoand.d.rl x17, x17, (x9)
froundnx.d f13, f13, dyn
csrrs x18, fflags, x0
fcvt.w.s x14, f16, rup
csrrs x17, fflags, x0
li x8, 2415919043
lh x17, 5(x8)
fmv.d.x f19, x19
csrrs x15, fflags, x0
fcvt.wu.s x17, f19, rmm
csrrs x20, fflags, x0
li x12, 2415919045
lb x14, 13(x12)
fcvt.s.d f16, f13, dyn
csrrs x20, fflags, x0
li x9, 2415919033
sd x13, 12(x9)
li x9, 2415919069
amoand.d.rl x19, x14, (x9)
mulhu x20, x16, x14
li x10, 2415919048
amoand.d.aq x18, x17, (x10)
li x11, 2415919062
amoxor.w.aq x19, x18, (x11)
sh2add x15, x13, x15
li x8, 2415919068
c.sw x14, 0(x8)
fadd.d f19, f18, f18, dyn
csrrs x16, fflags, x0
addw x20, x19, x13
sll x14, x20, x20
fcvt.d.l f15, x16, rne
csrrs x16, fflags, x0
fence.i
li x10, 2415919064
lbu x19, 1(x10)
fence.i
zext.h x16, x18
fence iw, orw
minu x18, x14, x15
fsqrt.d f16, f17, rne
csrrs x20, fflags, x0
fcvt.w.s x14, f13, rup
csrrs x13, fflags, x0
fcvt.d.w f15, x20
csrrs x16, fflags, x0
ctzw x20, x18
c.or x13, x15
fcvt.d.wu f18, x15
csrrs x20, fflags, x0
slli x18, x20, 21
fcvt.d.lu f17, x19, rmm
csrrs x17, fflags, x0
addiw x14, x19, 733
c.addw x13, x15
fcvt.l.d x18, f17, dyn
csrrs x16, fflags, x0
li x11, 2415919066
lw x20, 1(x11)
li x9, 2415919051
amominu.d.aq x20, x17, (x9)
li x12, 2415919052
amoadd.w.aqrl x14, x15, (x12)
fleq.d x17, f14, f13
csrrs x15, fflags, x0
fmax.s f17, f18, f16
csrrs x16, fflags, x0
fclass.d x17, f18
csrrs x15, fflags, x0
li x11, 2415919072
sb x17, 11(x11)
li x8, 2415919067
ld x19, 12(x8)
li x10, 2415919051
lb x20, 13(x10)
c.sub x15, x13
fcvt.s.d f18, f13, rup
csrrs x15, fflags, x0
li x8, 2415919064
amomaxu.d.aqrl x17, x13, (x8)
srai x16, x20, 35
bext x17, x20, x16
fcvt.wu.d x20, f14, rup
csrrs x15, fflags, x0
slliw x20, x15, 21
c.slli x17, 59
c.add x18, x13
fence irw, ior
xori x16, x20, 1270
sh3add x20, x15, x20
fcvt.d.l f16, x14, rdn
csrrs x20, fflags, x0
c.lui x15, 0xc
fcvt.l.d x19, f14, rmm
csrrs x18, fflags, x0
mulh x16, x13, x19
li x2, 2415919062
c.swsp x14, 8(sp)
fcvt.s.d f20, f13, dyn
csrrs x16, fflags, x0
fmadd.d f14, f20, f19, f16, rtz
csrrs x19, fflags, x0
li x11, 2415919058
amoor.d.aqrl x16, x19, (x11)
fle.d x20, f20, f17
csrrs x18, fflags, x0
binv x15, x16, x17
c.mv x20, x14
fsgnj.s f15, f19, f16
csrrs x17, fflags, x0
fcvt.lu.s x17, f13, dyn
csrrs x18, fflags, x0
sh2add.uw x16, x17, x17
fmaxm.d f13, f19, f18
csrrs x18, fflags, x0
fcvt.d.s f14, f19
csrrs x17, fflags, x0
fcvt.d.wu f14, x20
csrrs x15, fflags, x0
fminm.s f16, f13, f15
csrrs x15, fflags, x0
fmul.d f15, f16, f16, dyn
csrrs x13, fflags, x0
li x9, 2415919064
amoor.w.aq x18, x16, (x9)
flt.d x15, f19, f20
csrrs x17, fflags, x0
fmin.s f14, f18, f14
csrrs x14, fflags, x0
li x9, 2415919039
sh x17, 4(x9)
fclass.d x16, f18
csrrs x14, fflags, x0
fmul.s f19, f13, f18, rmm
csrrs x19, fflags, x0
bclri x17, x18, 37
li x10, 2415919035
sw x18, 14(x10)
fnmsub.d f17, f18, f14, f13, rup
csrrs x13, fflags, x0
li x8, 2415919046
sw x14, 13(x8)
fdiv.s f18, f16, f15, rmm
csrrs x16, fflags, x0
froundnx.s f15, f13, rne
csrrs x14, fflags, x0
li x9, 2415919052
amoor.d.aqrl x17, x15, (x9)
fcvt.s.w f17, x17, dyn
csrrs x13, fflags, x0
mulhsu x19, x17, x13
fmul.s f17, f15, f16, rdn
csrrs x13, fflags, x0
minu x14, x18, x18
li x12, 2415919062
c.sw x15, 12(x12)
fcvt.s.w f13, x15, rup
csrrs x18, fflags, x0
fcvt.l.d x19, f16, rtz
csrrs x20, fflags, x0
li x12, 2415919033
amomax.w.aqrl x18, x18, (x12)
bset x15, x18, x14
cpopw x15, x16
sh2add.uw x16, x16, x17
sraiw x14, x16, 17
li x8, 2415919042
amomax.w.aqrl x13, x19, (x8)
fsgnj.d f17, f13, f17
csrrs x20, fflags, x0
li x12, 2415919062
amomax.w x16, x13, (x12)
bset x19, x14, x17
cpop x17, x15
li x9, 2415919069
amoor.d x17, x17, (x9)
fdiv.d f16, f13, f15, rup
csrrs x16, fflags, x0
li x8, 2415919049
fsw f17, 13(x8)
csrrs x17, fflags, x0
li x10, 2415919048
amomax.w.rl x15, x20, (x10)
fmsub.d f14, f20, f16, f19, rne
csrrs x19, fflags, x0
binv x19, x15, x13
li x11, 2415919060
sh x20, 10(x11)
li x8, 2415919069
lh x20, 0(x8)
c.ebreak
fsgnjx.d f19, f18, f20
csrrs x19, fflags, x0
fcvt.wu.d x17, f13, dyn
csrrs x14, fflags, x0
fdiv.d f14, f15, f13, rne
csrrs x15, fflags, x0
li x11, 2415919063
amoxor.d.rl x19, x15, (x11)
sh3add.uw x20, x14, x15
rem x16, x15, x13
li x10, 2415919066
lwu x16, 4(x10)
fminm.d f20, f19, f20
csrrs x17, fflags, x0
c.li x13, -11
c.addiw x16, -22
li x12, 2415919036
amomaxu.d.rl x17, x15, (x12)
li x9, 2415919056
lhu x13, 14(x9)
fnmadd.s f17, f18, f19, f15, dyn
csrrs x14, fflags, x0
fcvt.d.wu f16, x17
csrrs x20, fflags, x0
fcvt.w.s x20, f14, dyn
csrrs x16, fflags, x0
li x11, 2415919063
amoadd.d x20, x20, (x11)
li x10, 2415919059
amoor.w.aqrl x14, x18, (x10)
li x2, 2415919039
c.lwsp x20, 0(sp)
fcvt.l.d x17, f17, rne
csrrs x16, fflags, x0
fround.s f20, f14, rdn
csrrs x20, fflags, x0
c.subw x13, x15
sllw x16, x14, x17
orc.b x20, x16
li x8, 2415919053
lb x19, 4(x8)
remuw x13, x16, x16
mulhsu x15, x14, x17
rem x19, x14, x20
sraiw x14, x16, 31
fmadd.d f20, f18, f13, f17, dyn
csrrs x16, fflags, x0
c.andi x13, -23
andi x19, x15, -1853
li x9, 2415919053
amomaxu.d x20, x13, (x9)
fmv.w.x f17, x15
csrrs x15, fflags, x0
fcvtmod.w.d x20, f17, rtz
csrrs x20, fflags, x0
li x8, 2415919060
lwu x18, 6(x8)
c.lui x13, 0xfffec
fsgnjx.d f13, f15, f18
csrrs x20, fflags, x0
li x19, 15
csrrw x19, fflags, x19
bclri x13, x18, 48
sext.h x18, x14
li x11, 2415919060
amoand.d x13, x14, (x11)
li x9, 2415919058
lb x20, 9(x9)
fence.i
ctz x16, x15
fmin.s f13, f13, f14
csrrs x20, fflags, x0
li x11, 2415919058
amoand.w.aqrl x18, x15, (x11)
li x9, 2415919069
lbu x14, 15(x9)
li x9, 2415919052
amoswap.w x18, x13, (x9)
fmul.s f15, f18, f20, dyn
csrrs x16, fflags, x0
sext.h x17, x19
fence.i
rem x20, x13, x13
divu x16, x20, x15
fnmadd.s f17, f16, f17, f14, rtz
csrrs x15, fflags, x0
fcvt.d.w f19, x18
csrrs x14, fflags, x0
fsqrt.s f20, f19, dyn
csrrs x20, fflags, x0
add.uw x17, x20, x17
fcvt.s.l f20, x13, dyn
csrrs x20, fflags, x0
froundnx.d f14, f16, rmm
csrrs x16, fflags, x0
max x17, x15, x13
bseti x18, x14, 7
fcvt.l.d x16, f15, rdn
csrrs x19, fflags, x0
froundnx.d f18, f20, rmm
csrrs x16, fflags, x0
c.addi16sp sp, 16
ori x16, x13, -371
li x2, 2415919052
c.ldsp x19, 16(sp)
fmul.d f19, f13, f14, rup
csrrs x19, fflags, x0
li x12, 2415919033
amomax.d x13, x18, (x12)
srlw x14, x18, x18
slti x13, x14, 897
fnmsub.s f20, f19, f18, f18, rmm
csrrs x20, fflags, x0
fround.d f18, f18, rne
csrrs x20, fflags, x0
addi x18, x18, -873
ctzw x17, x19
fmv.d.x f15, x19
csrrs x16, fflags, x0
srl x16, x17, x20
fmv.w.x f19, x19
csrrs x16, fflags, x0
fadd.d f16, f19, f18, rtz
csrrs x15, fflags, x0
fsgnjn.s f20, f17, f20
csrrs x20, fflags, x0
c.addiw x20, -15
li x10, 2415919060
lh x20, 3(x10)
li x11, 2415919051
fld f18, 4(x11)
csrrs x17, fflags, x0
bexti x20, x16, 20
li x20, 3661388746266051246
csrrs x18, instret, x20
fmv.x.d x19, f19
csrrs x16, fflags, x0
fsgnjn.s f16, f18, f18
csrrs x15, fflags, x0
mulw x20, x19, x14
fleq.d x14, f17, f17
csrrs x19, fflags, x0
fence.i
c.nop
fcvt.w.s x19, f13, rup
csrrs x20, fflags, x0
add x15, x17, x19
fminm.d f14, f13, f15
csrrs x15, fflags, x0
bclri x20, x14, 1
fmv.x.d x18, f20
csrrs x17, fflags, x0
c.addiw x13, -18
li x8, 2415919053
amomax.w.rl x15, x15, (x8)
li x9, 2415919070
amominu.d x15, x17, (x9)
fmin.s f13, f19, f13
csrrs x14, fflags, x0
clzw x17, x17
sh1add x18, x14, x16
sext.b x18, x19
li x11, 2415919055
ld x16, 14(x11)
fcvt.s.lu f15, x13, dyn
csrrs x18, fflags, x0
fcvtmod.w.d x16, f15, rtz
csrrs x16, fflags, x0
fdiv.s f17, f16, f17, rne
csrrs x17, fflags, x0
li x9, 2415919069
lw x15, 16(x9)
fnmsub.d f16, f19, f20, f15, rdn
csrrs x17, fflags, x0
fclass.s x13, f13
csrrs x20, fflags, x0
froundnx.d f17, f13, dyn
csrrs x18, fflags, x0
fence.i
mulhu x14, x16, x16
addiw x15, x16, 299
fcvt.wu.d x18, f16, rtz
csrrs x17, fflags, x0
bexti x15, x17, 33
fnmsub.s f17, f14, f20, f20, rtz
csrrs x13, fflags, x0
rem x18, x15, x15
fdiv.s f20, f13, f13, dyn
csrrs x18, fflags, x0
fcvt.d.s f18, f14
csrrs x15, fflags, x0
fli.s f16, 4.0
csrrs x14, fflags, x0
fsub.s f16, f15, f13, rup
csrrs x13, fflags, x0
c.or x13, x13
fdiv.d f13, f19, f16, rtz
csrrs x18, fflags, x0
li x8, 2415919050
c.lw x13, 0(x8)
li x12, 2415919041
sb x20, 7(x12)
and x20, x14, x18
min x19, x19, x16
sraw x20, x17, x13
fcvt.lu.s x19, f15, rne
csrrs x15, fflags, x0
c.or x14, x15
sub x13, x14, x20
li x11, 2415919060
amominu.d x15, x18, (x11)
fli.s f14, 0.4375
csrrs x17, fflags, x0
li x12, 2415919043
lbu x15, 14(x12)
fcvt.d.w f16, x13
csrrs x17, fflags, x0
divuw x15, x16, x15
fcvt.w.d x16, f19, rne
csrrs x17, fflags, x0
slti x20, x20, 1839
minu x14, x15, x18
rem x19, x19, x13
c.srli x13, 10
fmaxm.s f13, f16, f15
csrrs x14, fflags, x0
c.mv x13, x19
add.uw x15, x14, x20
fence.i
c.addw x15, x14
fsgnjx.s f17, f19, f16
csrrs x17, fflags, x0
mulhsu x17, x20, x19
fcvt.d.wu f14, x15
csrrs x17, fflags, x0
clz x16, x13
fence.i
cpopw x18, x13
c.nop
fclass.s x17, f13
csrrs x15, fflags, x0
fnmadd.d f20, f19, f15, f13, rtz
csrrs x15, fflags, x0
c.and x13, x13
fsgnjx.d f16, f20, f14
csrrs x20, fflags, x0
max x14, x14, x13
sltiu x16, x15, -1619
sh1add x13, x17, x15
fleq.s x14, f18, f14
csrrs x19, fflags, x0
li x9, 2415919052
lwu x18, 5(x9)
fdiv.d f19, f19, f14, rdn
csrrs x17, fflags, x0
fmul.s f18, f20, f16, dyn
csrrs x14, fflags, x0
fence.tso
csrrci x14, dscratch1, 14
li x11, 2415919040
amomaxu.d.rl x15, x13, (x11)
fnmadd.d f17, f13, f20, f13, dyn
csrrs x18, fflags, x0
c.addi x16, -31
li x10, 2415919043
lbu x15, 2(x10)
li x11, 2415919044
amominu.w.rl x19, x18, (x11)
fmul.s f18, f15, f19, rup
csrrs x14, fflags, x0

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