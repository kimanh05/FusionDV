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
li x13, 0x4406a05dd5b98840
li x14, 0x3fcc5baeb88fec6c
li x15, 0x855bf12cf2308f21
li x16, 0x4e66ec3244ff4316
li x17, 0x56fa92f55e65c640
li x18, 0x47ea0d1bcdd90f9e
li x19, 0x171b4a0aaaa4cec4
li x20, 0xb795e8c548625ea9
li x8, 0x8acaa06dda1331bd
fmv.d.x f13, x8
li x8, 0x529e93887ba3adb7
fmv.d.x f14, x8
li x8, 0x390363b14a281eca
fmv.d.x f15, x8
li x8, 0x58a9a5596628177d
fmv.d.x f16, x8
li x8, 0x2d3cc239ddbde567
fmv.d.x f17, x8
li x8, 0xa46103bb3165f935
fmv.d.x f18, x8
li x8, 0xd5d37317990d884c
fmv.d.x f19, x8
li x8, 0xa550336ddae1f4ec
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8970d25fb6798095
sd x10, 0(x9)
li x10, 0xbbd2d0f7eac78b7a
sd x10, 8(x9)
li x10, 0x1573f043b6adb09e
sd x10, 16(x9)
li x10, 0x4ff70a5260cd6d52
sd x10, 24(x9)
li x10, 0x844eff5866420816
sd x10, 32(x9)
li x10, 0x9b7026ba43e00e2f
sd x10, 40(x9)
li x10, 0xd480deff0dccf71b
sd x10, 48(x9)
li x10, 0x1bfb1545c6a40559
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919062
amoor.w.aq x20, x15, (x9)
flt.s x18, f14, f15
csrrs x15, fflags, x0
addi x13, x17, 1199
clz x14, x14
li x12, 2415919038
amoand.w.aqrl x16, x13, (x12)
xori x14, x17, 610
fnmsub.s f19, f17, f16, f16, rmm
csrrs x13, fflags, x0
sh3add.uw x16, x13, x14
fmv.w.x f15, x15
csrrs x16, fflags, x0
fcvt.l.d x14, f20, rmm
csrrs x18, fflags, x0
li x10, 2415919057
amoadd.w x17, x14, (x10)
fcvt.d.wu f15, x18
csrrs x18, fflags, x0
li x10, 2415919063
lbu x18, 10(x10)
bclri x18, x13, 44
subw x17, x15, x15
sltiu x20, x15, 144
sh1add.uw x14, x14, x15
fcvt.d.lu f20, x17, dyn
csrrs x13, fflags, x0
fclass.d x18, f17
csrrs x13, fflags, x0
fmin.s f18, f13, f16
csrrs x16, fflags, x0
fence.i
c.srli x13, 49
li x9, 2415919044
amoor.w x19, x17, (x9)
cpop x19, x17
li x11, 2415919069
lb x13, 0(x11)
fence.i
li x12, 2415919046
amoxor.d.aqrl x17, x19, (x12)
li x2, 2415919051
c.lwsp x20, 16(sp)
sltiu x15, x18, -956
fdiv.d f16, f14, f19, dyn
csrrs x17, fflags, x0
c.addw x14, x13
c.or x13, x13
sllw x18, x14, x16
fleq.s x14, f20, f20
csrrs x18, fflags, x0
binv x18, x16, x13
srlw x17, x20, x15
fsgnjn.s f14, f14, f16
csrrs x15, fflags, x0
fnmsub.d f16, f14, f13, f14, rup
csrrs x14, fflags, x0
srl x14, x20, x20
li x9, 2415919054
flw f18, 16(x9)
csrrs x16, fflags, x0
sraiw x20, x15, 31
li x12, 2415919051
amoxor.w.aqrl x15, x14, (x12)
andi x16, x18, -1570
c.addiw x16, -32
li x8, 2415919063
sd x16, 2(x8)
srl x14, x16, x15
fmaxm.d f13, f20, f14
csrrs x18, fflags, x0
fcvt.s.l f13, x15, dyn
csrrs x18, fflags, x0
c.and x13, x13
fmin.s f16, f18, f17
csrrs x15, fflags, x0
li x2, 2415919061
c.swsp x14, 12(sp)
fmv.d.x f14, x18
csrrs x16, fflags, x0
fsgnjn.d f18, f19, f14
csrrs x18, fflags, x0
c.xor x15, x14
li x2, 2415919072
c.ldsp x14, 0(sp)
add x18, x20, x19
fcvt.s.l f20, x15, rdn
csrrs x18, fflags, x0
li x11, 2415919064
amomax.w.rl x13, x13, (x11)
bexti x20, x14, 48
fence.i
add.uw x17, x20, x14
mul x16, x13, x16
fclass.d x17, f20
csrrs x20, fflags, x0
fence.i
fcvt.d.l f16, x20, dyn
csrrs x15, fflags, x0
xori x13, x15, 1825
or x20, x20, x17
bext x18, x16, x20
mulw x19, x13, x19
srl x13, x16, x13
li x12, 2415919043
lh x19, 16(x12)
mulw x15, x16, x17
srli x13, x17, 6
mulhu x14, x14, x19
fence.i
li x9, 2415919043
fld f15, 15(x9)
csrrs x18, fflags, x0
c.addw x13, x15
froundnx.s f16, f20, dyn
csrrs x18, fflags, x0
li x12, 2415919064
c.ld x15, 16(x12)
sub x20, x16, x16
fli.d f16, 0.875
csrrs x20, fflags, x0
sll x19, x18, x15
mulhsu x15, x18, x16
li x12, 2415919032
amomax.w x16, x14, (x12)
fleq.s x16, f18, f16
csrrs x17, fflags, x0
c.lui x16, 0xfffeb
csrrci x19, fflags, 9
divw x15, x19, x15
li x12, 2415919038
lbu x19, 6(x12)
li x11, 2415919032
lh x15, 14(x11)
bclr x17, x18, x17
remu x14, x16, x19
fltq.s x20, f19, f17
csrrs x14, fflags, x0
fsgnj.d f16, f19, f19
csrrs x14, fflags, x0
sh1add x13, x18, x15
fminm.d f13, f17, f15
csrrs x19, fflags, x0
c.subw x14, x14
cpopw x19, x13
fmaxm.d f18, f19, f17
csrrs x13, fflags, x0
li x10, 2415919066
amoadd.w x14, x19, (x10)
sh3add x20, x17, x16
fence.i
fltq.d x15, f15, f13
csrrs x14, fflags, x0
fminm.d f16, f16, f15
csrrs x14, fflags, x0
fle.s x16, f13, f16
csrrs x19, fflags, x0
c.xor x14, x14
div x20, x20, x17
li x11, 2415919054
amoand.w x17, x18, (x11)
fcvt.s.d f16, f16, dyn
csrrs x17, fflags, x0
fnmadd.s f17, f17, f15, f16, rdn
csrrs x16, fflags, x0
c.subw x13, x13
sltu x16, x20, x17
subw x19, x18, x16
fsgnjx.d f13, f15, f14
csrrs x14, fflags, x0
fsqrt.d f15, f16, rmm
csrrs x13, fflags, x0
fle.d x20, f19, f15
csrrs x19, fflags, x0
froundnx.d f17, f20, rup
csrrs x17, fflags, x0
fcvt.w.d x18, f16, rmm
csrrs x18, fflags, x0
fdiv.s f13, f13, f17, rmm
csrrs x14, fflags, x0
li x2, 2415919066
c.ldsp x15, 0(sp)
fmax.s f14, f17, f19
csrrs x17, fflags, x0
fli.s f20, 0.3125
csrrs x14, fflags, x0
fltq.d x18, f19, f13
csrrs x15, fflags, x0
fmul.d f14, f17, f18, rne
csrrs x16, fflags, x0
bext x18, x14, x20
fcvt.s.w f18, x15, rup
csrrs x17, fflags, x0
fmaxm.d f15, f20, f20
csrrs x19, fflags, x0
fmsub.s f16, f19, f14, f18, rup
csrrs x16, fflags, x0
fcvt.lu.d x17, f18, dyn
csrrs x20, fflags, x0
fsub.s f18, f16, f13, dyn
csrrs x19, fflags, x0
fcvt.l.s x17, f13, rup
csrrs x15, fflags, x0
remw x20, x16, x18
fcvt.wu.d x17, f19, dyn
csrrs x19, fflags, x0
fclass.s x20, f14
csrrs x16, fflags, x0
sllw x19, x20, x13
li x12, 2415919065
fsd f16, 13(x12)
csrrs x14, fflags, x0
remuw x15, x15, x19
fcvt.l.s x15, f17, dyn
csrrs x19, fflags, x0
zext.h x19, x17
rem x16, x13, x18
fsgnjn.s f13, f16, f19
csrrs x13, fflags, x0
fmv.x.w x13, f15
csrrs x13, fflags, x0
srliw x19, x14, 27
mulhu x19, x14, x14
c.add x20, x18
fsgnjx.d f15, f17, f20
csrrs x16, fflags, x0
sllw x17, x13, x18
fle.d x18, f19, f18
csrrs x18, fflags, x0
li x8, 2415919065
amoand.w.aq x20, x17, (x8)
orc.b x15, x15
li x14, 1124605084
csrrs x14, dcsr, x14
fadd.d f19, f16, f19, rdn
csrrs x15, fflags, x0
c.or x13, x15
or x19, x20, x17
fdiv.s f16, f13, f13, rdn
csrrs x14, fflags, x0
fcvt.lu.d x14, f19, rtz
csrrs x20, fflags, x0
li x11, 2415919049
amoxor.d.aq x20, x17, (x11)
fmsub.d f16, f18, f13, f15, dyn
csrrs x15, fflags, x0
li x8, 2415919043
amoor.d.aqrl x14, x13, (x8)
c.xor x14, x13
c.xor x15, x13
fsgnj.s f17, f18, f17
csrrs x18, fflags, x0
li x12, 2415919045
c.sw x15, 12(x12)
srai x16, x16, 34
li x9, 2415919049
amoxor.d.aq x14, x14, (x9)
li x12, 2415919061
amomin.d.rl x20, x20, (x12)
li x12, 2415919051
lhu x17, 0(x12)
c.addiw x19, -22
srliw x18, x14, 19
div x17, x13, x13
fcvt.wu.s x20, f19, rtz
csrrs x17, fflags, x0
li x12, 2415919047
amoadd.d.aq x13, x19, (x12)
fsqrt.s f17, f19, dyn
csrrs x13, fflags, x0
fence.tso
c.subw x14, x14
fence.tso
fadd.s f19, f16, f18, rne
csrrs x19, fflags, x0
li x16, 1
csrrc x17, fflags, x16
fmaxm.d f13, f20, f18
csrrs x18, fflags, x0
fsgnj.s f16, f15, f17
csrrs x14, fflags, x0
mulhsu x18, x16, x19
lui x20, 614400
binv x16, x16, x15
lui x20, 733184
fli.s f13, 16.0
csrrs x13, fflags, x0
fsqrt.s f15, f13, dyn
csrrs x15, fflags, x0
c.addi16sp sp, 16
fence.i
li x2, 2415919052
c.lwsp x17, 12(sp)
fminm.s f20, f13, f20
csrrs x19, fflags, x0
fli.s f15, 0x1.0p-15
csrrs x13, fflags, x0
li x12, 2415919054
fld f16, 15(x12)
csrrs x20, fflags, x0
li x8, 2415919056
lwu x14, 0(x8)
binvi x20, x13, 44
li x11, 2415919035
ld x20, 3(x11)
fround.d f20, f19, rup
csrrs x19, fflags, x0
fdiv.s f14, f19, f14, dyn
csrrs x16, fflags, x0
sll x18, x20, x17
li x8, 2415919044
c.sw x14, 12(x8)
fcvt.s.l f19, x20, dyn
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x12, 2415919036
c.ld x13, 0(x12)
feq.d x19, f16, f13
csrrs x16, fflags, x0
addiw x20, x15, -1654
addi x16, x13, -1008
fcvt.wu.s x14, f16, rne
csrrs x20, fflags, x0
slliw x20, x18, 9
div x15, x19, x18
slt x19, x16, x16
cpopw x16, x14
fsqrt.d f17, f16, rdn
csrrs x18, fflags, x0
or x14, x14, x17
fcvt.lu.d x17, f16, dyn
csrrs x16, fflags, x0
li x12, 2415919062
amoor.d.aqrl x19, x18, (x12)
fsgnjn.s f18, f19, f14
csrrs x15, fflags, x0
li x12, 2415919066
amoxor.w x20, x13, (x12)
fcvt.l.d x17, f19, dyn
csrrs x13, fflags, x0
addi x16, x13, -1404
c.li x17, -29
fclass.d x13, f17
csrrs x19, fflags, x0
fminm.s f19, f18, f17
csrrs x18, fflags, x0
li x8, 2415919036
amoadd.d.rl x14, x20, (x8)
ctzw x17, x20
fdiv.d f14, f15, f14, rtz
csrrs x15, fflags, x0
min x13, x14, x18
orc.b x16, x14
fcvt.d.wu f19, x20
csrrs x17, fflags, x0
fsgnjx.d f15, f18, f16
csrrs x13, fflags, x0
li x11, 2415919055
c.ld x13, 8(x11)
mulhsu x16, x19, x18
c.and x15, x13
li x8, 2415919051
amoand.d.aq x19, x20, (x8)
sltiu x19, x20, 571
fleq.d x16, f17, f19
csrrs x17, fflags, x0
fence.i
subw x15, x20, x14
feq.d x16, f19, f16
csrrs x13, fflags, x0
fsgnjx.s f18, f18, f13
csrrs x20, fflags, x0
c.subw x14, x14
li x12, 2415919035
amomaxu.d.rl x20, x17, (x12)
li x11, 2415919034
amomaxu.d.aq x17, x20, (x11)
li x8, 2415919072
amoadd.w x20, x13, (x8)
li x2, 2415919044
c.ldsp x13, 8(sp)
li x12, 2415919065
amoor.w x18, x18, (x12)
add x16, x18, x17
fnmsub.s f20, f13, f17, f17, rtz
csrrs x13, fflags, x0
fsub.s f18, f14, f17, rne
csrrs x18, fflags, x0
sh1add x13, x20, x18
fround.d f19, f17, rup
csrrs x17, fflags, x0
fcvtmod.w.d x17, f13, rtz
csrrs x15, fflags, x0
li x9, 2415919049
fsd f14, 15(x9)
csrrs x17, fflags, x0
li x12, 2415919033
amomax.d x20, x14, (x12)
fle.s x16, f17, f18
csrrs x13, fflags, x0
li x9, 2415919047
amoor.w.rl x20, x14, (x9)
li x9, 2415919049
amomin.d x19, x18, (x9)
li x8, 2415919049
lw x20, 9(x8)
subw x17, x15, x20
orc.b x16, x15
c.and x15, x14
sh2add x16, x15, x18
fle.s x15, f20, f13
csrrs x19, fflags, x0
srlw x19, x20, x13
c.sub x15, x15
mul x13, x16, x15
li x2, 2415919051
c.sdsp x19, 0(sp)
remw x17, x19, x19
fcvt.l.s x16, f14, dyn
csrrs x14, fflags, x0
fence.i
fminm.s f14, f15, f14
csrrs x13, fflags, x0
fcvt.wu.d x18, f18, rtz
csrrs x13, fflags, x0
fsgnjx.s f19, f13, f13
csrrs x18, fflags, x0
fround.d f16, f18, rne
csrrs x13, fflags, x0
fmadd.s f18, f16, f19, f17, rne
csrrs x17, fflags, x0
li x9, 2415919060
sw x14, 2(x9)
fcvt.d.s f17, f15
csrrs x14, fflags, x0
fsgnjn.d f18, f20, f15
csrrs x19, fflags, x0
li x11, 2415919055
amomax.d.aqrl x13, x17, (x11)
fcvt.d.l f16, x16, dyn
csrrs x20, fflags, x0
fsgnjx.d f13, f16, f15
csrrs x13, fflags, x0
xori x17, x14, -1505
fcvt.s.d f16, f16, rup
csrrs x17, fflags, x0
fmul.d f18, f17, f14, rdn
csrrs x14, fflags, x0
c.add x19, x18
fcvt.d.lu f14, x17, rup
csrrs x18, fflags, x0
ctz x20, x14
sh1add x18, x20, x18
li x10, 2415919066
amoor.w.aqrl x18, x18, (x10)
or x19, x19, x20
c.ebreak
fcvt.d.s f17, f13
csrrs x16, fflags, x0
ctz x15, x19
fltq.d x18, f18, f17
csrrs x20, fflags, x0
fcvt.d.lu f19, x14, rne
csrrs x17, fflags, x0
li x9, 2415919067
amominu.w x13, x17, (x9)
feq.s x14, f14, f19
csrrs x13, fflags, x0
sh3add x16, x15, x18
fcvt.wu.s x14, f14, dyn
csrrs x14, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x18, fflags, x0
fcvt.l.d x14, f16, rtz
csrrs x16, fflags, x0
rem x17, x18, x15
fcvt.lu.d x16, f14, rne
csrrs x18, fflags, x0
fence.i
froundnx.d f15, f14, rdn
csrrs x20, fflags, x0
li x8, 2415919063
amomaxu.d.aqrl x20, x19, (x8)
slt x20, x17, x18
srlw x18, x20, x16
c.addi16sp sp, 16
c.or x13, x14
fcvt.s.wu f19, x17, rmm
csrrs x19, fflags, x0
bset x15, x18, x14
slli x15, x16, 44
sh3add x18, x19, x19
srli x14, x14, 16
sext.h x20, x18
fmin.d f20, f17, f13
csrrs x19, fflags, x0
sext.h x18, x15
li x9, 2415919057
lhu x16, 9(x9)
slliw x20, x14, 30
sh1add x16, x14, x18
mulw x19, x14, x18
li x9, 2415919050
amomaxu.d.rl x20, x15, (x9)
froundnx.d f18, f20, rmm
csrrs x20, fflags, x0
li x8, 2415919047
amoswap.d.aq x17, x18, (x8)
c.addi x18, -1
addw x14, x18, x17
li x11, 2415919042
amomin.d.aq x17, x14, (x11)
c.subw x13, x14
li x11, 2415919064
lh x16, 5(x11)
fmaxm.s f17, f15, f15
csrrs x16, fflags, x0
fence.i
bset x17, x18, x13
li x12, 2415919039
sw x15, 7(x12)
mul x15, x13, x14
fclass.d x16, f19
csrrs x19, fflags, x0
srai x16, x19, 9
fltq.s x18, f14, f13
csrrs x16, fflags, x0
fmv.x.d x14, f18
csrrs x13, fflags, x0
li x12, 2415919035
amoand.w.aq x15, x15, (x12)
srlw x18, x14, x17
fcvt.wu.s x20, f18, dyn
csrrs x20, fflags, x0
fminm.d f18, f20, f14
csrrs x17, fflags, x0
fcvt.s.d f16, f20, dyn
csrrs x19, fflags, x0
bext x19, x17, x16
bclr x20, x20, x17
fnmadd.s f14, f13, f17, f14, rup
csrrs x19, fflags, x0
bset x14, x14, x19
li x2, 2415919048
c.ldsp x14, 16(sp)
li x10, 2415919033
fld f16, 8(x10)
csrrs x20, fflags, x0
fround.d f15, f20, rtz
csrrs x13, fflags, x0
fsgnjn.d f18, f19, f15
csrrs x20, fflags, x0
addiw x13, x15, 1058
srl x13, x20, x16
fdiv.s f14, f19, f15, rdn
csrrs x17, fflags, x0
fmul.s f16, f18, f16, dyn
csrrs x17, fflags, x0
srli x15, x16, 62
sh2add.uw x16, x16, x15
fsgnjn.s f18, f16, f17
csrrs x17, fflags, x0
fdiv.s f13, f18, f18, rne
csrrs x15, fflags, x0
froundnx.d f14, f15, rdn
csrrs x17, fflags, x0
li x8, 2415919035
sw x13, 8(x8)
div x20, x18, x18
c.addw x13, x15
maxu x13, x15, x13
sraw x20, x18, x16
fmv.d.x f20, x16
csrrs x14, fflags, x0
c.ebreak
fence.tso
add x18, x19, x17
fmadd.d f15, f20, f18, f13, rdn
csrrs x15, fflags, x0
fnmsub.s f17, f19, f14, f14, rtz
csrrs x15, fflags, x0
froundnx.s f19, f20, rtz
csrrs x15, fflags, x0
fcvt.wu.d x14, f15, dyn
csrrs x15, fflags, x0
fcvt.l.d x18, f18, rne
csrrs x19, fflags, x0
xor x17, x13, x16
slli x14, x15, 52
fle.s x20, f20, f20
csrrs x17, fflags, x0
li x8, 2415919070
amomaxu.w.rl x19, x13, (x8)
fltq.s x14, f17, f15
csrrs x20, fflags, x0
fcvt.lu.s x18, f16, rup
csrrs x13, fflags, x0
xor x16, x19, x13
li x9, 2415919048
lhu x20, 4(x9)
froundnx.s f16, f17, dyn
csrrs x20, fflags, x0
froundnx.s f16, f14, rtz
csrrs x18, fflags, x0
xori x16, x18, 1039
li x8, 2415919040
sh x17, 5(x8)
fcvt.wu.d x19, f19, rup
csrrs x16, fflags, x0
mulw x13, x14, x15
li x10, 2415919047
lw x16, 15(x10)
andi x18, x15, 541
c.ebreak
froundnx.s f13, f17, dyn
csrrs x15, fflags, x0
li x2, 2415919056
c.lwsp x14, 8(sp)
c.subw x13, x15
fmadd.s f16, f20, f17, f17, rup
csrrs x13, fflags, x0
fmaxm.d f17, f16, f13
csrrs x16, fflags, x0
fltq.d x13, f15, f20
csrrs x20, fflags, x0
slt x15, x17, x15
li x11, 2415919034
lwu x19, 16(x11)
zext.h x16, x20
fcvt.lu.d x15, f20, rmm
csrrs x14, fflags, x0
fcvtmod.w.d x15, f20, rtz
csrrs x18, fflags, x0
c.srli x15, 4
ctz x17, x15
sraiw x14, x17, 1
fsgnjx.s f15, f15, f14
csrrs x20, fflags, x0
fence.i
ctz x15, x14
li x2, 2415919040
c.sdsp x19, 16(sp)
li x8, 2415919055
sw x17, 9(x8)
fleq.d x13, f14, f18
csrrs x14, fflags, x0
clzw x18, x14
fnmsub.s f16, f17, f19, f19, rtz
csrrs x17, fflags, x0
fmv.d.x f14, x18
csrrs x14, fflags, x0
li x9, 2415919064
amoswap.d.rl x18, x19, (x9)
fsgnjx.s f16, f17, f16
csrrs x13, fflags, x0
c.and x13, x13
mul x18, x13, x16
rem x13, x15, x13
add x16, x19, x14
fence.i
fmv.w.x f18, x20
csrrs x18, fflags, x0
mulw x18, x20, x14
srli x17, x20, 13
clzw x17, x17
fcvt.wu.d x13, f17, dyn
csrrs x14, fflags, x0
fmv.x.w x17, f15
csrrs x13, fflags, x0
fence.i
binvi x17, x17, 42
li x11, 2415919040
amomin.d.aq x15, x14, (x11)
max x16, x14, x19
fclass.d x20, f18
csrrs x15, fflags, x0
c.lui x18, 0xffffe
maxu x20, x14, x18
li x8, 2415919035
lw x16, 8(x8)
mulh x14, x17, x16
andi x18, x15, 1175
fmv.x.w x13, f14
csrrs x15, fflags, x0
fcvt.lu.s x14, f14, rup
csrrs x16, fflags, x0
li x11, 2415919033
sb x16, 5(x11)
froundnx.s f14, f19, rdn
csrrs x17, fflags, x0
fence.i
sh3add x13, x13, x18
c.srai x15, 44
max x14, x13, x13
fence.i
fsgnjn.s f15, f14, f17
csrrs x16, fflags, x0
li x11, 2415919071
lh x14, 7(x11)
bseti x19, x17, 41
li x10, 2415919043
amoand.d x19, x14, (x10)
slt x15, x14, x18
max x18, x13, x17
li x12, 2415919046
c.lw x13, 4(x12)
fcvt.s.l f19, x19, dyn
csrrs x14, fflags, x0
minu x17, x18, x14
bclr x14, x20, x19
li x12, 2415919067
c.ld x15, 16(x12)
li x8, 2415919035
amominu.w x15, x17, (x8)
li x12, 2415919064
flw f14, 15(x12)
csrrs x17, fflags, x0
fsgnjn.d f20, f13, f20
csrrs x14, fflags, x0
sltu x19, x19, x14
add x15, x13, x17
binvi x20, x15, 47
sh3add.uw x15, x19, x15
c.addw x14, x13
mulhsu x18, x15, x18
sltiu x19, x16, 1225
addw x18, x16, x15
srl x15, x20, x13
c.addw x15, x13
fmv.x.d x16, f20
csrrs x14, fflags, x0
li x8, 2415919036
fsd f19, 15(x8)
csrrs x19, fflags, x0
fmax.d f17, f13, f15
csrrs x15, fflags, x0
sh3add x16, x19, x14
li x10, 2415919047
lbu x13, 5(x10)
fround.d f16, f18, rtz
csrrs x19, fflags, x0
fcvt.w.s x15, f19, rtz
csrrs x17, fflags, x0
add.uw x20, x19, x19
sext.b x13, x19
div x18, x14, x20
fmul.s f13, f16, f14, rmm
csrrs x16, fflags, x0
fclass.s x18, f20
csrrs x19, fflags, x0
li x12, 2415919062
amomax.d.aqrl x15, x15, (x12)
froundnx.d f13, f18, dyn
csrrs x17, fflags, x0
addw x16, x14, x17
c.andi x15, -32
add x13, x17, x17
li x11, 2415919051
amominu.w.rl x13, x13, (x11)
div x17, x18, x19
fclass.d x14, f18
csrrs x18, fflags, x0
subw x14, x16, x16
li x11, 2415919057
amoadd.w x14, x14, (x11)
clz x19, x13
binv x16, x16, x20
fround.d f20, f17, rup
csrrs x15, fflags, x0
srliw x20, x18, 21
sh2add x20, x18, x15
cpopw x15, x20
fnmsub.s f15, f20, f15, f14, rmm
csrrs x15, fflags, x0
fcvt.s.l f13, x13, rup
csrrs x17, fflags, x0
c.subw x13, x15
fround.s f18, f13, dyn
csrrs x19, fflags, x0
addiw x14, x14, 395
li x10, 2415919046
amomin.d x19, x19, (x10)
minu x17, x19, x15
fdiv.d f16, f14, f20, rne
csrrs x17, fflags, x0
fsqrt.s f13, f20, rdn
csrrs x17, fflags, x0
sh1add x15, x14, x13
fsub.d f15, f20, f14, rtz
csrrs x16, fflags, x0
orc.b x15, x18
flt.d x18, f17, f17
csrrs x15, fflags, x0
srli x16, x19, 60
fmin.s f17, f15, f16
csrrs x17, fflags, x0
clz x18, x14
addi x18, x13, 1359
li x12, 2415919057
fld f13, 5(x12)
csrrs x16, fflags, x0
fsub.s f16, f15, f15, rtz
csrrs x20, fflags, x0
li x11, 2415919055
amomin.w.rl x13, x16, (x11)
srl x14, x13, x16
c.subw x13, x14
fcvt.lu.d x16, f16, rne
csrrs x16, fflags, x0
li x8, 2415919072
amoadd.d.aq x13, x18, (x8)
fli.s f20, 0.25
csrrs x20, fflags, x0
sub x18, x13, x16
c.addiw x18, -2
li x9, 2415919039
amomax.w x14, x19, (x9)
csrrwi x18, cycle, 20
bexti x17, x15, 55
divw x19, x13, x15
divw x19, x20, x18
fmax.d f19, f13, f17
csrrs x14, fflags, x0
sraw x16, x16, x18
fcvt.s.d f13, f20, dyn
csrrs x16, fflags, x0
fround.s f15, f20, rne
csrrs x20, fflags, x0
divu x20, x13, x15
fle.d x18, f16, f17
csrrs x16, fflags, x0
xor x18, x19, x13
flt.s x14, f16, f18
csrrs x14, fflags, x0
li x8, 2415919037
sh x20, 8(x8)
fence.i
li x9, 2415919049
sb x16, 0(x9)
li x11, 2415919032
amomaxu.w x15, x17, (x11)
froundnx.d f20, f19, rup
csrrs x18, fflags, x0
fmv.x.w x16, f14
csrrs x20, fflags, x0
fnmadd.s f14, f15, f13, f18, rdn
csrrs x17, fflags, x0
fcvt.s.l f14, x15, dyn
csrrs x15, fflags, x0
c.slli x19, 19
fence.i
bset x18, x14, x15
divuw x20, x20, x14
addi x18, x15, -1013
sh2add x17, x18, x18
addi x15, x20, 1315
fsub.s f16, f20, f19, rmm
csrrs x16, fflags, x0
fence.i
fence o, orw
bclri x15, x19, 32
li x11, 2415919057
amomin.w x13, x16, (x11)
fmaxm.d f14, f19, f17
csrrs x14, fflags, x0
sh2add.uw x20, x17, x18
sub x13, x20, x19
fcvt.lu.d x15, f15, dyn
csrrs x19, fflags, x0
fnmsub.s f18, f15, f20, f20, rdn
csrrs x13, fflags, x0
sllw x18, x19, x16
fcvt.wu.d x13, f19, dyn
csrrs x15, fflags, x0
clz x17, x15
fmadd.s f20, f14, f20, f18, dyn
csrrs x16, fflags, x0
fcvt.s.wu f15, x15, rmm
csrrs x20, fflags, x0
or x20, x14, x13
srlw x18, x20, x18
ctzw x17, x17
fsgnjx.s f20, f15, f15
csrrs x15, fflags, x0
or x18, x18, x14
li x8, 2415919057
sd x19, 0(x8)
c.add x13, x13
li x11, 2415919061
c.sd x13, 0(x11)
li x9, 2415919037
amomaxu.w.aqrl x17, x16, (x9)
fcvt.w.d x18, f14, rup
csrrs x13, fflags, x0
sllw x13, x19, x17
li x11, 2415919056
lh x19, 6(x11)
froundnx.d f18, f19, rup
csrrs x16, fflags, x0
li x2, 2415919051
c.ldsp x16, 8(sp)
c.subw x13, x15
li x8, 2415919057
c.ld x14, 0(x8)
li x9, 2415919054
amomin.w.aqrl x15, x15, (x9)
clzw x19, x19
orc.b x19, x18
fsgnjn.s f20, f18, f14
csrrs x17, fflags, x0
fmv.x.d x20, f13
csrrs x20, fflags, x0
fcvt.d.l f17, x19, rdn
csrrs x18, fflags, x0
binv x20, x18, x16
clzw x15, x14
addi x15, x16, 1128
fleq.s x19, f19, f15
csrrs x20, fflags, x0
li x9, 2415919032
c.sd x14, 0(x9)
remw x13, x19, x13
srlw x17, x20, x17
fli.s f19, 16.0
csrrs x13, fflags, x0
c.ebreak
and x15, x19, x19
srai x18, x18, 16
fmv.w.x f18, x13
csrrs x19, fflags, x0
max x18, x20, x15
feq.s x17, f16, f17
csrrs x18, fflags, x0
fmul.d f16, f13, f20, dyn
csrrs x19, fflags, x0
fleq.d x15, f16, f17
csrrs x19, fflags, x0
cpop x13, x16
slli.uw x17, x17, 50
li x12, 2415919072
amomax.d.aqrl x18, x13, (x12)
mulhsu x20, x15, x14
zext.h x15, x14
rem x17, x16, x17
c.mv x13, x17
li x2, 2415919049
c.lwsp x20, 8(sp)
li x2, 2415919036
c.lwsp x20, 16(sp)
li x8, 2415919058
sw x14, 15(x8)
li x2, 2415919046
c.ldsp x13, 16(sp)
li x10, 2415919072
c.sd x14, 0(x10)
or x17, x19, x20
fmsub.s f13, f20, f17, f15, rup
csrrs x18, fflags, x0
fsgnj.s f15, f14, f14
csrrs x17, fflags, x0
fence.i
li x2, 2415919039
c.lwsp x17, 4(sp)
li x10, 2415919063
amominu.w x16, x19, (x10)
min x16, x20, x13
divu x14, x16, x14
add.uw x17, x20, x16
froundnx.d f17, f16, rne
csrrs x14, fflags, x0
c.addi16sp sp, 16
sh2add.uw x18, x14, x18
clz x14, x20
li x12, 2415919035
lh x17, 10(x12)
and x18, x18, x18
ori x15, x17, 55
sh2add x15, x15, x14
fcvt.lu.d x19, f14, rmm
csrrs x15, fflags, x0
fmaxm.s f13, f18, f13
csrrs x18, fflags, x0
c.addi x19, -1
fsqrt.s f13, f17, rtz
csrrs x13, fflags, x0
bexti x17, x14, 46
bset x15, x15, x14
cpop x17, x15
srai x17, x16, 17
c.mv x15, x13
fli.s f17, nan
csrrs x14, fflags, x0
remu x20, x14, x16
fle.d x20, f17, f20
csrrs x16, fflags, x0
li x12, 2415919067
amoswap.w.rl x16, x18, (x12)
c.addi x19, 25
fmaxm.d f18, f20, f14
csrrs x19, fflags, x0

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