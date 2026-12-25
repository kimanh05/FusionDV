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
li x13, 0x1b150cf1c0665850
li x14, 0x6626d6c765cc2cc6
li x15, 0x4bce54188a465557
li x16, 0xc717fdd82ba389d1
li x17, 0xac9eb4a736306995
li x18, 0x6024afb94c54e8d5
li x19, 0x4600e6bfb4e67c1a
li x20, 0x6b76b6ec3d25b04f
li x8, 0xdb34e0fbab810767
fmv.d.x f13, x8
li x8, 0x4aa942df0f63acab
fmv.d.x f14, x8
li x8, 0xeb02e0a44ee4bc26
fmv.d.x f15, x8
li x8, 0xff07a2d15be2f24e
fmv.d.x f16, x8
li x8, 0x934214e7ccda6cff
fmv.d.x f17, x8
li x8, 0xc75518a87820d8a7
fmv.d.x f18, x8
li x8, 0x81a6e51369a7eef0
fmv.d.x f19, x8
li x8, 0x8787531d02f8e8a3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2f64564baeb190a
sd x10, 0(x9)
li x10, 0x77b4345aa201ca37
sd x10, 8(x9)
li x10, 0xdd009658666411d4
sd x10, 16(x9)
li x10, 0x82b06923ecfa7acc
sd x10, 24(x9)
li x10, 0x2704d3e382ae387d
sd x10, 32(x9)
li x10, 0x6e419c9e423986f7
sd x10, 40(x9)
li x10, 0x17670add8b02d03a
sd x10, 48(x9)
li x10, 0x12d192567014da4c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.andi x13, -5
div x16, x15, x17
fmv.x.w x13, f17
csrrs x15, fflags, x0
srai x13, x17, 43
slliw x18, x13, 24
fence.i
lui x20, 442368
li x2, 2415919050
c.lwsp x15, 4(sp)
li x15, -3924268125119345224
csrrw x19, instret, x15
li x10, 2415919065
sd x14, 0(x10)
sllw x14, x19, x13
froundnx.d f20, f15, rtz
csrrs x13, fflags, x0
binvi x14, x17, 12
c.addi x13, 24
fmadd.d f14, f15, f16, f13, rmm
csrrs x13, fflags, x0
mul x18, x14, x13
fli.d f20, 2.0
csrrs x16, fflags, x0
c.srai x15, 15
c.xor x13, x15
li x10, 2415919035
c.lw x13, 16(x10)
li x12, 2415919061
amoand.w x16, x14, (x12)
sllw x13, x19, x14
li x9, 2415919056
amomaxu.d.aq x15, x13, (x9)
xori x19, x18, -1807
mulhsu x14, x18, x14
sext.h x15, x17
li x10, 2415919047
amoand.w x17, x13, (x10)
c.and x15, x15
bexti x16, x17, 23
sraiw x13, x20, 12
bseti x19, x19, 16
sh3add x17, x15, x18
c.lui x14, 0xfffed
c.or x14, x15
rem x20, x17, x20
li x11, 2415919035
lw x20, 10(x11)
fence.i
fround.s f19, f15, dyn
csrrs x20, fflags, x0
remu x14, x19, x14
li x12, 2415919064
sd x13, 1(x12)
li x10, 2415919059
c.sw x14, 16(x10)
fcvt.lu.d x17, f19, rup
csrrs x18, fflags, x0
fnmsub.d f14, f13, f16, f14, rne
csrrs x16, fflags, x0
remu x15, x17, x16
feq.d x13, f13, f13
csrrs x17, fflags, x0
slli.uw x20, x17, 62
li x9, 2415919062
amomin.w.aq x13, x16, (x9)
li x10, 2415919039
c.lw x14, 4(x10)
fsgnj.d f15, f18, f15
csrrs x14, fflags, x0
li x11, 2415919041
ld x20, 12(x11)
li x2, 2415919057
c.ldsp x17, 16(sp)
ori x20, x18, 360
sh2add x14, x16, x18
li x12, 2415919068
c.sw x13, 4(x12)
flt.s x17, f18, f18
csrrs x16, fflags, x0
li x8, 2415919046
amoor.d x20, x13, (x8)
c.and x15, x13
c.subw x14, x13
li x10, 2415919051
ld x16, 6(x10)
remuw x14, x16, x19
fence.i
fcvt.s.w f20, x19, dyn
csrrs x20, fflags, x0
c.ebreak
li x8, 2415919053
amoor.d.aq x17, x16, (x8)
addiw x20, x20, -1233
flt.d x15, f16, f19
csrrs x20, fflags, x0
c.ebreak
remu x18, x16, x18
c.and x15, x13
sra x13, x16, x15
fence.i
c.li x17, 14
fmsub.d f19, f14, f15, f15, rmm
csrrs x17, fflags, x0
sll x17, x20, x14
fcvt.d.lu f17, x14, rdn
csrrs x18, fflags, x0
fround.s f19, f16, rdn
csrrs x17, fflags, x0
fence.i
c.andi x15, -18
lui x13, 458752
srlw x16, x19, x20
fsub.d f17, f16, f14, rne
csrrs x20, fflags, x0
mulhsu x19, x15, x14
fcvt.s.l f18, x19, dyn
csrrs x19, fflags, x0
li x12, 2415919042
lhu x17, 14(x12)
feq.d x15, f20, f16
csrrs x13, fflags, x0
fclass.s x20, f19
csrrs x15, fflags, x0
fsqrt.s f16, f19, rdn
csrrs x16, fflags, x0
sra x14, x13, x15
fclass.s x18, f17
csrrs x19, fflags, x0
li x9, 2415919033
fsd f19, 6(x9)
csrrs x19, fflags, x0
addiw x18, x16, -766
c.addiw x17, -3
addw x19, x15, x18
li x2, 2415919040
c.swsp x15, 0(sp)
li x2, 2415919057
c.swsp x19, 4(sp)
li x11, 2415919060
amoxor.d x19, x15, (x11)
flt.s x18, f14, f13
csrrs x17, fflags, x0
li x8, 2415919040
sw x17, 8(x8)
clzw x14, x19
feq.s x19, f18, f17
csrrs x13, fflags, x0
slli x17, x16, 27
binvi x17, x14, 17
fmax.s f20, f14, f14
csrrs x20, fflags, x0
li x12, 2415919032
amoand.w.aq x17, x13, (x12)
sext.h x16, x14
fcvt.wu.s x18, f18, rdn
csrrs x14, fflags, x0
sh1add.uw x19, x19, x15
clz x16, x13
or x20, x17, x13
fmsub.s f15, f18, f14, f13, dyn
csrrs x16, fflags, x0
fmaxm.s f16, f18, f16
csrrs x14, fflags, x0
mulhsu x20, x14, x13
fsqrt.d f17, f15, rup
csrrs x17, fflags, x0
c.andi x14, -10
andi x16, x19, -1767
fmv.d.x f19, x13
csrrs x20, fflags, x0
c.mv x15, x17
fclass.d x17, f16
csrrs x16, fflags, x0
fleq.d x17, f20, f16
csrrs x15, fflags, x0
sext.h x17, x17
sh3add.uw x18, x20, x19
fence.i
mulhu x18, x20, x15
clz x14, x15
fleq.d x17, f13, f19
csrrs x18, fflags, x0
fleq.d x20, f19, f13
csrrs x13, fflags, x0
sext.h x13, x15
andi x16, x13, 1403
addw x15, x18, x13
subw x16, x19, x17
c.lui x18, 0x1c
fmul.d f17, f19, f18, rmm
csrrs x19, fflags, x0
feq.d x14, f20, f20
csrrs x17, fflags, x0
addi x20, x15, -692
c.or x13, x15
li x11, 2415919035
c.sw x13, 16(x11)
c.sub x13, x13
li x8, 2415919056
amoor.d.rl x15, x20, (x8)
srli x20, x14, 48
fmadd.d f19, f16, f18, f14, rup
csrrs x16, fflags, x0
froundnx.s f17, f20, rne
csrrs x18, fflags, x0
fmv.x.d x18, f15
csrrs x15, fflags, x0
sext.b x19, x18
li x8, 2415919042
amoadd.d.aqrl x20, x17, (x8)
c.and x13, x13
fsqrt.s f17, f14, dyn
csrrs x15, fflags, x0
slli.uw x18, x20, 52
fence ior, iw
remu x16, x13, x20
clz x14, x19
fli.d f13, 1.5
csrrs x19, fflags, x0
ctz x18, x19
fcvt.d.s f14, f17
csrrs x20, fflags, x0
andi x13, x14, 1805
li x10, 2415919046
lw x17, 9(x10)
bclr x18, x19, x15
fsqrt.d f17, f15, rmm
csrrs x13, fflags, x0
fmax.d f19, f17, f19
csrrs x15, fflags, x0
li x11, 2415919045
flw f16, 16(x11)
csrrs x20, fflags, x0
binv x14, x14, x20
max x18, x15, x17
fadd.s f16, f20, f13, rmm
csrrs x13, fflags, x0
fcvt.wu.d x15, f14, dyn
csrrs x18, fflags, x0
fence.i
fnmadd.d f18, f15, f20, f16, rmm
csrrs x20, fflags, x0
fsqrt.d f14, f18, rne
csrrs x19, fflags, x0
c.add x15, x14
fleq.d x16, f14, f20
csrrs x15, fflags, x0
fcvt.l.s x15, f17, dyn
csrrs x20, fflags, x0
srli x13, x17, 36
fcvt.w.s x20, f17, rtz
csrrs x17, fflags, x0
c.addiw x19, -2
li x8, 2415919035
amomin.d.aq x20, x15, (x8)
bexti x17, x18, 58
or x18, x20, x16
bclr x17, x15, x14
c.or x14, x13
add x14, x13, x20
sh1add.uw x15, x14, x18
fltq.d x20, f17, f13
csrrs x13, fflags, x0
srli x14, x20, 61
li x8, 2415919049
amomaxu.d.aqrl x18, x20, (x8)
fence.tso
li x11, 2415919070
sd x13, 15(x11)
fround.d f17, f13, rne
csrrs x13, fflags, x0
fcvtmod.w.d x13, f15, rtz
csrrs x14, fflags, x0
fmax.d f17, f16, f19
csrrs x15, fflags, x0
feq.s x19, f18, f13
csrrs x19, fflags, x0
sh1add.uw x20, x15, x14
fsqrt.s f15, f14, dyn
csrrs x19, fflags, x0
fsgnj.s f20, f15, f18
csrrs x20, fflags, x0
li x8, 2415919059
amomax.w x20, x17, (x8)
c.addw x14, x15
fround.d f13, f17, dyn
csrrs x14, fflags, x0
froundnx.d f15, f20, dyn
csrrs x18, fflags, x0
li x12, 2415919045
amoswap.w.aqrl x13, x18, (x12)
li x9, 2415919061
fsw f20, 14(x9)
csrrs x18, fflags, x0
cpopw x13, x14
li x2, 2415919063
c.sdsp x15, 0(sp)
max x14, x15, x17
fleq.d x16, f16, f13
csrrs x20, fflags, x0
subw x20, x14, x19
bext x18, x18, x14
divu x19, x13, x17
fmv.x.w x16, f16
csrrs x13, fflags, x0
fnmadd.d f16, f15, f13, f13, rup
csrrs x18, fflags, x0
ori x13, x18, 1893
rem x18, x16, x17
fmin.s f14, f19, f16
csrrs x15, fflags, x0
lui x15, 249856
li x11, 2415919067
fsw f17, 1(x11)
csrrs x16, fflags, x0
fcvt.l.s x20, f16, rup
csrrs x15, fflags, x0
fence.i
xori x15, x14, 11
li x8, 2415919058
lwu x17, 4(x8)
slli.uw x19, x19, 4
fcvt.d.lu f19, x15, rup
csrrs x17, fflags, x0
li x11, 2415919072
lb x20, 9(x11)
c.srai x13, 46
fnmsub.d f16, f17, f15, f17, rup
csrrs x14, fflags, x0
c.subw x15, x15
li x8, 2415919057
ld x19, 5(x8)
fsgnj.s f14, f13, f20
csrrs x18, fflags, x0
li x11, 2415919038
amomin.d.aq x14, x20, (x11)
li x11, 2415919041
amomaxu.d x20, x18, (x11)
bset x14, x14, x13
xor x19, x18, x20
andi x13, x17, -1898
bext x16, x20, x13
li x11, 2415919036
amoswap.d.rl x16, x15, (x11)
li x12, 2415919039
amoand.w.aq x17, x17, (x12)
rem x19, x18, x19
c.ebreak
fadd.s f13, f18, f14, rup
csrrs x18, fflags, x0
fclass.d x15, f13
csrrs x17, fflags, x0
li x8, 2415919066
amoand.d.rl x14, x17, (x8)
ori x17, x16, -1182
fence.i
fcvt.d.w f15, x18
csrrs x19, fflags, x0
zext.h x16, x14
li x10, 2415919053
c.sd x15, 16(x10)
fnmsub.d f20, f19, f18, f18, rup
csrrs x17, fflags, x0
fcvt.lu.d x18, f17, rup
csrrs x16, fflags, x0
srliw x15, x20, 20
fadd.s f14, f14, f17, rne
csrrs x17, fflags, x0
mulh x13, x14, x14
slli.uw x19, x16, 40
mulw x19, x20, x20
minu x17, x18, x15
fence.i
li x2, 2415919043
c.ldsp x17, 8(sp)
li x9, 2415919068
lh x19, 7(x9)
mulhu x20, x16, x20
mulhsu x17, x13, x14
fcvt.d.l f20, x15, rtz
csrrs x18, fflags, x0
fcvt.d.s f13, f19
csrrs x16, fflags, x0
c.addiw x13, -19
fminm.d f20, f16, f20
csrrs x16, fflags, x0
fsub.d f14, f19, f20, rne
csrrs x19, fflags, x0
fsgnjx.s f15, f13, f15
csrrs x18, fflags, x0
srl x15, x20, x18
c.andi x13, -28
li x10, 2415919072
lh x13, 9(x10)
minu x20, x19, x19
cpop x19, x17
bext x18, x18, x17
c.and x13, x15
divw x13, x18, x17
max x13, x14, x19
c.and x14, x13
fmv.w.x f18, x17
csrrs x17, fflags, x0
xor x15, x16, x19
fsgnjn.d f14, f14, f19
csrrs x17, fflags, x0
fadd.s f15, f19, f14, dyn
csrrs x13, fflags, x0
li x8, 2415919047
amoor.w x18, x16, (x8)
flt.s x15, f18, f14
csrrs x19, fflags, x0
sh2add x13, x18, x17
bexti x20, x19, 54
fnmadd.d f17, f16, f20, f16, rmm
csrrs x17, fflags, x0
fmv.x.w x16, f14
csrrs x14, fflags, x0
fltq.d x16, f17, f19
csrrs x16, fflags, x0
fcvt.wu.s x17, f17, dyn
csrrs x14, fflags, x0
sub x13, x17, x20
max x18, x15, x19
fclass.d x15, f14
csrrs x15, fflags, x0
remu x13, x18, x18
fmv.d.x f15, x18
csrrs x14, fflags, x0
mul x19, x20, x13
fmv.w.x f17, x14
csrrs x14, fflags, x0
li x12, 2415919034
lw x18, 11(x12)
remu x16, x13, x16
feq.s x19, f17, f16
csrrs x13, fflags, x0
add.uw x16, x15, x14
sh2add.uw x16, x13, x19
fence.i
fcvt.s.d f17, f16, dyn
csrrs x14, fflags, x0
fle.d x15, f15, f17
csrrs x19, fflags, x0
fence.i
addi x20, x19, 323
fsgnj.d f20, f16, f16
csrrs x19, fflags, x0
fcvt.d.l f19, x18, rmm
csrrs x13, fflags, x0
li x11, 2415919055
c.ld x15, 16(x11)
fli.s f17, 32768.0
csrrs x16, fflags, x0
fltq.s x16, f16, f17
csrrs x13, fflags, x0
fleq.d x14, f18, f14
csrrs x18, fflags, x0
fnmadd.s f14, f19, f18, f19, dyn
csrrs x17, fflags, x0
fcvt.d.lu f13, x17, dyn
csrrs x13, fflags, x0
sext.b x20, x16
li x8, 2415919048
fsd f17, 10(x8)
csrrs x20, fflags, x0
fclass.s x17, f17
csrrs x14, fflags, x0
fsgnjx.s f15, f14, f20
csrrs x13, fflags, x0
remu x17, x13, x20
srliw x17, x15, 10
bclr x20, x19, x18
fcvt.l.d x16, f14, rne
csrrs x13, fflags, x0
li x11, 2415919052
c.lw x13, 4(x11)
li x9, 2415919034
amomin.d.aq x13, x14, (x9)
c.mv x14, x19
mulw x19, x20, x16
li x11, 2415919035
fsd f14, 1(x11)
csrrs x15, fflags, x0
fle.s x18, f13, f15
csrrs x15, fflags, x0
li x8, 2415919034
amoswap.w.aqrl x20, x19, (x8)
li x12, 2415919036
fsw f16, 5(x12)
csrrs x14, fflags, x0
li x10, 2415919047
sd x13, 2(x10)
fclass.s x20, f19
csrrs x19, fflags, x0
fclass.s x14, f18
csrrs x15, fflags, x0
fsgnjx.s f20, f20, f17
csrrs x13, fflags, x0
clz x13, x20
divu x15, x17, x20
fence w, or
c.srai x14, 39
sh3add.uw x20, x18, x15
sext.h x17, x17
c.xor x15, x15
fmaxm.s f20, f18, f16
csrrs x18, fflags, x0
li x8, 2415919043
amomaxu.w.rl x16, x19, (x8)
li x11, 2415919036
amoxor.d.rl x19, x14, (x11)
li x9, 2415919071
amoxor.w.aqrl x13, x17, (x9)
li x12, 2415919047
sw x14, 11(x12)
fence io, ow
fcvt.s.wu f16, x16, dyn
csrrs x16, fflags, x0
fmaxm.s f18, f16, f17
csrrs x19, fflags, x0
li x10, 2415919067
lbu x13, 6(x10)
c.add x19, x18
li x2, 2415919056
c.lwsp x13, 4(sp)
xori x17, x17, 1155
mulhu x14, x13, x14
sh2add x15, x13, x15
li x11, 2415919063
amoor.d.rl x19, x14, (x11)
slli x13, x13, 19
min x20, x20, x16
fmadd.d f14, f17, f20, f20, rdn
csrrs x17, fflags, x0
fcvt.l.d x14, f16, rup
csrrs x15, fflags, x0
fnmsub.d f18, f14, f18, f16, rup
csrrs x20, fflags, x0
sh1add.uw x19, x16, x16
c.srli x14, 5
bexti x15, x13, 20
c.lui x19, 0xfffe8
li x10, 2415919050
c.sd x13, 0(x10)
csrrsi x18, instret, 14
li x8, 2415919032
amomax.d.aq x18, x18, (x8)
fmadd.d f14, f17, f19, f17, rtz
csrrs x15, fflags, x0
sraw x15, x15, x13
li x12, 2415919054
amoadd.d x16, x14, (x12)
froundnx.d f19, f17, dyn
csrrs x17, fflags, x0
fmv.d.x f15, x15
csrrs x17, fflags, x0
csrrsi x17, dpc, 5
sraiw x18, x16, 25
srai x16, x17, 40
li x10, 2415919059
amoor.w.aqrl x20, x18, (x10)
fence.i
fmv.x.w x18, f17
csrrs x14, fflags, x0
subw x17, x16, x13
fmaxm.s f15, f14, f19
csrrs x13, fflags, x0
li x12, 2415919039
lh x13, 10(x12)
or x14, x19, x18
fmin.s f18, f17, f13
csrrs x18, fflags, x0
sh2add x19, x18, x19
fround.d f16, f17, dyn
csrrs x20, fflags, x0
fleq.d x16, f16, f14
csrrs x13, fflags, x0
srliw x13, x14, 26
fmv.x.d x16, f16
csrrs x16, fflags, x0
divuw x15, x19, x16
li x8, 2415919054
amoswap.d.aqrl x18, x16, (x8)
fround.d f19, f13, dyn
csrrs x20, fflags, x0
fsgnjx.s f17, f16, f15
csrrs x15, fflags, x0
mulw x15, x16, x18
slli.uw x18, x13, 49
fle.d x16, f16, f19
csrrs x17, fflags, x0
fmul.s f15, f14, f18, rtz
csrrs x17, fflags, x0
fcvt.d.w f14, x16
csrrs x15, fflags, x0
li x9, 2415919070
lw x14, 4(x9)
fleq.s x19, f14, f17
csrrs x19, fflags, x0
addiw x13, x17, -1106
fcvt.l.s x18, f18, rdn
csrrs x13, fflags, x0
divu x18, x13, x19
fmadd.d f14, f17, f16, f15, dyn
csrrs x17, fflags, x0
orc.b x17, x16
fence.i
fle.s x19, f16, f19
csrrs x20, fflags, x0
li x12, 2415919052
lwu x16, 4(x12)
li x11, 2415919034
amoand.w.aq x16, x15, (x11)
ctz x17, x17
fdiv.d f17, f14, f13, rup
csrrs x18, fflags, x0
c.slli x15, 4
li x8, 2415919046
ld x13, 12(x8)
fmaxm.s f16, f17, f16
csrrs x17, fflags, x0
fence.i
fmul.d f15, f14, f18, rup
csrrs x15, fflags, x0
fcvt.l.s x17, f16, dyn
csrrs x20, fflags, x0
li x9, 2415919042
sh x18, 1(x9)
li x10, 2415919053
amominu.w x14, x15, (x10)
remu x19, x15, x14
fsgnjn.s f14, f13, f14
csrrs x19, fflags, x0
fle.d x18, f13, f17
csrrs x19, fflags, x0
froundnx.s f13, f16, dyn
csrrs x17, fflags, x0
fltq.d x13, f19, f14
csrrs x19, fflags, x0
li x2, 2415919038
c.ldsp x18, 8(sp)
li x10, 2415919040
amoor.d.aqrl x19, x19, (x10)
maxu x14, x17, x18
li x11, 2415919036
c.ld x13, 0(x11)
fmsub.s f19, f15, f16, f18, rdn
csrrs x19, fflags, x0
li x10, 2415919033
flw f18, 0(x10)
csrrs x16, fflags, x0
bext x16, x20, x13
bclri x19, x18, 45
mulhu x19, x16, x20
li x12, 2415919055
sd x17, 15(x12)
fmv.d.x f13, x13
csrrs x15, fflags, x0
fmv.x.d x17, f18
csrrs x14, fflags, x0
fmsub.s f19, f18, f20, f15, dyn
csrrs x18, fflags, x0
sll x16, x13, x19
srliw x18, x17, 23
flt.s x14, f18, f20
csrrs x18, fflags, x0
fli.d f20, 16.0
csrrs x20, fflags, x0
li x2, 2415919058
c.sdsp x14, 16(sp)
li x9, 2415919051
sh x20, 9(x9)
fcvt.d.lu f13, x16, rtz
csrrs x16, fflags, x0
fmsub.d f16, f19, f20, f15, dyn
csrrs x16, fflags, x0
li x9, 2415919046
sh x20, 11(x9)
fdiv.s f15, f17, f17, dyn
csrrs x18, fflags, x0
c.ebreak
fcvt.lu.d x18, f16, rdn
csrrs x13, fflags, x0
fli.d f15, 1.25
csrrs x18, fflags, x0
maxu x14, x16, x16
fsqrt.s f17, f17, dyn
csrrs x20, fflags, x0
froundnx.s f16, f20, dyn
csrrs x13, fflags, x0
mulw x18, x17, x20
fltq.s x18, f13, f16
csrrs x14, fflags, x0
bexti x18, x17, 43
divu x17, x16, x15
sltiu x15, x15, 896
fcvt.s.d f18, f20, dyn
csrrs x20, fflags, x0
li x12, 2415919033
amoand.w x15, x15, (x12)
fsub.d f13, f16, f16, dyn
csrrs x19, fflags, x0
max x13, x14, x19
fsgnjn.d f20, f18, f14
csrrs x17, fflags, x0
li x9, 2415919034
c.sw x14, 12(x9)
sh3add.uw x17, x15, x19
c.addw x14, x14
srl x16, x17, x14
li x12, 2415919063
lb x14, 3(x12)
fdiv.d f18, f15, f16, rtz
csrrs x14, fflags, x0
li x12, 2415919047
amoswap.d.rl x19, x13, (x12)
fmv.w.x f17, x13
csrrs x13, fflags, x0
clz x16, x13
c.subw x15, x14
li x10, 2415919065
amoor.w x13, x15, (x10)
div x19, x15, x14
slt x16, x18, x16
fcvt.l.d x15, f16, rtz
csrrs x16, fflags, x0
fcvt.lu.d x13, f17, rtz
csrrs x20, fflags, x0
c.subw x15, x13
mulhu x16, x18, x20
addw x14, x13, x14
li x8, 2415919052
c.ld x13, 0(x8)
fmin.s f20, f16, f20
csrrs x15, fflags, x0
fminm.s f13, f17, f13
csrrs x14, fflags, x0
clzw x13, x19
c.ebreak
fmv.d.x f16, x16
csrrs x16, fflags, x0
fnmsub.s f15, f15, f18, f17, dyn
csrrs x19, fflags, x0
fsgnjn.s f19, f19, f16
csrrs x14, fflags, x0
csrrwi x15, mscratch, 13
fence.i
fcvt.d.l f18, x14, rdn
csrrs x13, fflags, x0
sltiu x17, x17, -1300
fnmsub.d f15, f19, f15, f13, dyn
csrrs x15, fflags, x0
li x8, 2415919064
amoadd.w.aqrl x16, x19, (x8)
or x16, x15, x13
fcvt.lu.s x16, f17, rmm
csrrs x18, fflags, x0
li x12, 2415919059
amomin.d.aq x17, x16, (x12)
maxu x20, x17, x14
li x2, 2415919035
c.sdsp x17, 0(sp)
li x12, 2415919047
amoand.w.aqrl x14, x13, (x12)
fcvt.w.d x15, f18, rtz
csrrs x17, fflags, x0
fence.i
li x12, 2415919063
c.sd x15, 16(x12)
li x8, 2415919059
amoand.d.aqrl x18, x17, (x8)
fcvt.l.s x13, f17, rdn
csrrs x18, fflags, x0
c.addi x20, -4
fence.i
fcvt.d.w f19, x14
csrrs x13, fflags, x0
fcvt.w.d x18, f17, rtz
csrrs x19, fflags, x0
zext.h x20, x19
li x11, 2415919058
lwu x20, 15(x11)
sll x19, x19, x16
orc.b x16, x17
cpopw x16, x18
c.nop
orc.b x14, x19
xori x13, x16, -1569
fdiv.d f15, f16, f16, rmm
csrrs x20, fflags, x0
srai x19, x15, 17
addw x15, x16, x18
fsgnjn.d f18, f18, f19
csrrs x15, fflags, x0
c.subw x14, x15
fli.s f15, min
csrrs x14, fflags, x0
fcvt.lu.s x16, f13, rdn
csrrs x17, fflags, x0
fmadd.s f13, f15, f18, f16, dyn
csrrs x18, fflags, x0
binvi x19, x13, 21
slli.uw x19, x17, 9
li x10, 2415919037
amoor.d.aqrl x16, x20, (x10)
cpop x14, x15
fsgnj.s f17, f15, f17
csrrs x15, fflags, x0
fence.i
c.ebreak
fmul.d f16, f15, f20, rne
csrrs x15, fflags, x0
li x12, 2415919059
amoadd.d.aq x13, x18, (x12)
li x11, 2415919071
amoswap.w.aqrl x19, x14, (x11)
fmax.d f20, f18, f20
csrrs x17, fflags, x0
sraw x20, x17, x17
srai x17, x18, 58
c.lui x20, 0x18
c.or x14, x13
li x10, 2415919058
sw x13, 2(x10)
sh2add x14, x18, x14
c.li x19, 19
fmin.s f20, f18, f15
csrrs x18, fflags, x0
li x2, 2415919041
c.sdsp x19, 16(sp)
sh3add x17, x14, x15
li x12, 2415919052
c.sd x13, 8(x12)
fmin.d f16, f19, f15
csrrs x18, fflags, x0
c.sub x14, x15
li x10, 2415919037
amoxor.w x13, x16, (x10)
bclr x19, x19, x18
li x9, 2415919052
lwu x18, 0(x9)
c.mv x15, x16
binvi x19, x17, 25
and x18, x13, x20
slli x19, x14, 39
fsgnjx.d f19, f14, f18
csrrs x20, fflags, x0
fli.s f15, 0.3125
csrrs x19, fflags, x0
fsgnjx.s f13, f20, f14
csrrs x18, fflags, x0
li x10, 2415919044
fsw f15, 1(x10)
csrrs x13, fflags, x0
li x12, 2415919042
sb x15, 7(x12)
fmsub.s f20, f18, f15, f18, rup
csrrs x13, fflags, x0
fence.i
li x8, 2415919072
amoand.d x18, x16, (x8)
bclr x14, x17, x15
li x12, 2415919046
amomin.w.rl x19, x17, (x12)
li x12, 2415919045
c.sw x13, 16(x12)
fmax.s f20, f19, f14
csrrs x20, fflags, x0
sh2add x20, x18, x17
fcvt.lu.s x15, f15, rne
csrrs x19, fflags, x0
fmul.d f15, f15, f20, rmm
csrrs x16, fflags, x0
li x10, 2415919057
sb x13, 2(x10)
sraiw x16, x17, 15
li x12, 2415919040
amoxor.d x18, x18, (x12)
li x9, 2415919045
amominu.d.rl x18, x19, (x9)
cpop x20, x17
fli.s f13, 65536.0
csrrs x20, fflags, x0
fcvt.s.wu f19, x17, dyn
csrrs x14, fflags, x0
li x12, 2415919043
amoadd.d x14, x17, (x12)
li x8, 2415919034
lw x16, 7(x8)
fcvt.lu.s x17, f14, rmm
csrrs x17, fflags, x0
c.xor x13, x14
fleq.d x16, f19, f20
csrrs x13, fflags, x0
fence.tso
li x11, 2415919040
ld x17, 4(x11)
sllw x17, x17, x15
li x2, 2415919054
c.sdsp x13, 8(sp)
fadd.s f19, f20, f20, rtz
csrrs x15, fflags, x0
andi x15, x17, 2036
bseti x17, x14, 20
min x13, x14, x13
maxu x17, x15, x13
fsub.s f15, f20, f19, dyn
csrrs x13, fflags, x0
mul x15, x13, x14
fnmadd.s f18, f15, f15, f14, dyn
csrrs x13, fflags, x0
fcvt.s.wu f13, x20, rdn
csrrs x20, fflags, x0
feq.d x17, f16, f14
csrrs x14, fflags, x0
fclass.d x20, f16
csrrs x18, fflags, x0
mulw x16, x15, x20
fmsub.d f18, f20, f14, f15, rup
csrrs x13, fflags, x0
fsgnjx.s f13, f19, f18
csrrs x16, fflags, x0
c.addiw x14, -28
fmul.s f17, f19, f20, rne
csrrs x15, fflags, x0
c.nop
li x8, 2415919061
amoxor.w.aq x19, x16, (x8)
li x8, 2415919052
amoadd.d x16, x13, (x8)
fcvt.d.w f20, x17
csrrs x17, fflags, x0
fmv.d.x f20, x15
csrrs x17, fflags, x0
c.sub x15, x14
fdiv.s f17, f19, f15, rmm
csrrs x15, fflags, x0
c.srai x14, 11
fmin.s f17, f17, f16
csrrs x20, fflags, x0
fmul.d f15, f19, f16, rdn
csrrs x16, fflags, x0
fmaxm.s f20, f20, f15
csrrs x13, fflags, x0
clz x19, x17
sh2add x16, x20, x18
c.nop
fdiv.s f13, f19, f16, rup
csrrs x16, fflags, x0
fleq.s x18, f20, f19
csrrs x20, fflags, x0
c.and x13, x15
fmax.d f18, f16, f18
csrrs x19, fflags, x0
and x19, x16, x14
fcvt.d.w f16, x18
csrrs x17, fflags, x0
li x11, 2415919069
flw f16, 13(x11)
csrrs x15, fflags, x0
divu x14, x13, x20
li x10, 2415919060
flw f19, 8(x10)
csrrs x15, fflags, x0
li x2, 2415919039
c.swsp x14, 12(sp)
bexti x13, x18, 13
and x16, x18, x15
froundnx.s f14, f17, rmm
csrrs x14, fflags, x0
fle.d x14, f14, f18
csrrs x18, fflags, x0
sll x18, x19, x19
fli.s f16, -1.0
csrrs x13, fflags, x0
fnmsub.d f20, f19, f15, f17, dyn
csrrs x17, fflags, x0
min x17, x14, x17
c.lui x16, 0x1b
slli x20, x13, 6
slt x18, x20, x18
li x11, 2415919055
amoor.d.aqrl x15, x13, (x11)
orc.b x20, x13
fmadd.d f16, f18, f18, f13, dyn
csrrs x19, fflags, x0
fnmadd.d f15, f17, f18, f20, rtz
csrrs x18, fflags, x0
fadd.s f20, f17, f13, rne
csrrs x13, fflags, x0
li x10, 2415919041
amomaxu.d.aq x19, x15, (x10)
fltq.d x16, f20, f18
csrrs x13, fflags, x0
li x11, 2415919058
amoxor.w.rl x13, x20, (x11)
fcvt.w.s x20, f15, rup
csrrs x13, fflags, x0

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