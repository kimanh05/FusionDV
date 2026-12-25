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
li x13, 0xa43ca5cafb95c232
li x14, 0xb3c8aac1476b112e
li x15, 0x47dfa9b9d4d7332a
li x16, 0x92e5d6913fa43ca4
li x17, 0xd35b1515dae6f1fe
li x18, 0xba2930a47a66b9f1
li x19, 0xa9fc689bb8557259
li x20, 0x7fb9ede55b43ab67
li x8, 0x39edcdba911557c0
fmv.d.x f13, x8
li x8, 0x9b298bfdd80214c8
fmv.d.x f14, x8
li x8, 0xf8432c3409ffed81
fmv.d.x f15, x8
li x8, 0xd316a596f1250c7
fmv.d.x f16, x8
li x8, 0x49d3f5fef987b7bc
fmv.d.x f17, x8
li x8, 0xf7bccd85bd5d87b
fmv.d.x f18, x8
li x8, 0xb98bc690364ee6c9
fmv.d.x f19, x8
li x8, 0xa19bff85dcc88b69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb4bafd2933a4c323
sd x10, 0(x9)
li x10, 0xeb950bf29b599ae8
sd x10, 8(x9)
li x10, 0xa0b23433387f9517
sd x10, 16(x9)
li x10, 0x84acce95ef26cf14
sd x10, 24(x9)
li x10, 0xbb48af48c7479dee
sd x10, 32(x9)
li x10, 0xf0dd4d48bdc0ad8f
sd x10, 40(x9)
li x10, 0xdb0701f975de377f
sd x10, 48(x9)
li x10, 0x5fdb87e8d10d9bc6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
sub x15, x20, x20
li x2, 2415919048
c.lwsp x17, 8(sp)
bexti x13, x14, 25
li x10, 2415919065
amomax.d x16, x15, (x10)
ori x19, x14, -473
slt x17, x18, x17
sra x20, x13, x20
fsgnjx.d f16, f19, f19
csrrs x16, fflags, x0
fence.i
fsgnj.s f20, f20, f19
csrrs x20, fflags, x0
rem x13, x14, x13
fmaxm.d f19, f20, f16
csrrs x18, fflags, x0
fnmsub.s f15, f14, f15, f17, rtz
csrrs x20, fflags, x0
fcvt.wu.d x15, f15, dyn
csrrs x19, fflags, x0
li x2, 2415919049
c.ldsp x19, 0(sp)
li x8, 2415919061
sd x14, 10(x8)
remuw x17, x18, x14
fence.i
fltq.d x20, f18, f16
csrrs x14, fflags, x0
li x11, 2415919055
amoadd.w.rl x19, x16, (x11)
li x10, 2415919057
amoswap.w.aqrl x13, x19, (x10)
li x9, 2415919038
sd x19, 10(x9)
fdiv.s f17, f14, f18, dyn
csrrs x16, fflags, x0
c.ebreak
addiw x16, x15, 2021
fdiv.s f16, f16, f20, rmm
csrrs x16, fflags, x0
bseti x13, x15, 48
fmadd.s f13, f19, f15, f19, dyn
csrrs x16, fflags, x0
fcvt.l.d x18, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919047
c.sd x15, 0(x10)
c.and x14, x15
slt x20, x17, x14
li x11, 2415919043
c.lw x13, 12(x11)
fence.i
li x8, 2415919047
amomin.w.aq x20, x15, (x8)
fmaxm.s f19, f20, f20
csrrs x17, fflags, x0
bexti x20, x18, 56
lui x19, 1036288
li x2, 2415919051
c.ldsp x15, 0(sp)
slliw x18, x18, 3
and x15, x18, x16
fltq.s x13, f19, f15
csrrs x17, fflags, x0
c.mv x13, x17
clz x14, x16
fmul.d f16, f17, f20, rmm
csrrs x16, fflags, x0
fcvt.d.wu f15, x16
csrrs x14, fflags, x0
fcvt.s.w f13, x14, dyn
csrrs x18, fflags, x0
li x8, 2415919039
ld x13, 11(x8)
divw x18, x16, x14
flt.s x20, f18, f19
csrrs x13, fflags, x0
srl x19, x13, x13
fsqrt.d f19, f15, rdn
csrrs x18, fflags, x0
bext x16, x20, x16
remw x14, x15, x18
div x16, x17, x20
srai x14, x14, 2
fclass.s x14, f19
csrrs x18, fflags, x0
fmin.d f20, f13, f19
csrrs x13, fflags, x0
li x11, 2415919054
amominu.w.rl x18, x20, (x11)
srlw x17, x18, x13
li x12, 2415919057
amominu.w.rl x18, x15, (x12)
li x2, 2415919050
c.swsp x14, 16(sp)
li x9, 2415919061
sb x15, 0(x9)
binv x16, x15, x16
ctz x20, x20
fsgnjx.d f20, f18, f16
csrrs x19, fflags, x0
srliw x14, x19, 22
fcvt.wu.s x14, f15, rdn
csrrs x19, fflags, x0
sllw x16, x17, x13
fcvt.d.w f15, x20
csrrs x16, fflags, x0
fmin.s f16, f16, f20
csrrs x19, fflags, x0
fence o, o
li x10, 2415919048
amominu.w.rl x14, x16, (x10)
li x10, 2415919063
amoor.w.aqrl x17, x20, (x10)
fence.i
c.mv x19, x16
fence.i
fclass.s x19, f13
csrrs x20, fflags, x0
cpopw x16, x14
c.sub x14, x13
c.or x14, x14
li x8, 2415919056
amoor.w.aq x17, x20, (x8)
sub x13, x18, x14
mulh x20, x17, x18
fence.i
li x9, 2415919055
lb x18, 14(x9)
sraw x18, x20, x17
fcvt.d.w f17, x19
csrrs x19, fflags, x0
clz x15, x20
fnmsub.s f15, f14, f14, f19, rne
csrrs x20, fflags, x0
c.srli x15, 25
fnmsub.d f18, f19, f14, f19, rmm
csrrs x19, fflags, x0
fmaxm.s f20, f14, f17
csrrs x17, fflags, x0
li x8, 2415919067
amomin.d x16, x20, (x8)
li x8, 2415919049
amoand.d.aq x17, x17, (x8)
fmsub.d f13, f17, f14, f18, rdn
csrrs x19, fflags, x0
li x10, 2415919049
fsd f14, 8(x10)
csrrs x16, fflags, x0
slli x17, x19, 4
fle.s x19, f20, f20
csrrs x16, fflags, x0
fsgnj.s f18, f20, f17
csrrs x16, fflags, x0
slli.uw x19, x17, 46
fnmsub.s f15, f19, f14, f14, rne
csrrs x15, fflags, x0
li x10, 2415919070
fld f16, 2(x10)
csrrs x13, fflags, x0
c.slli x13, 4
c.subw x13, x15
li x2, 2415919063
c.sdsp x19, 16(sp)
zext.h x15, x15
fcvt.s.w f20, x14, dyn
csrrs x15, fflags, x0
feq.d x14, f19, f17
csrrs x15, fflags, x0
cpop x20, x20
fmax.d f20, f13, f17
csrrs x18, fflags, x0
sh3add.uw x14, x13, x15
li x9, 2415919045
amoand.w.aq x20, x20, (x9)
min x18, x16, x14
bexti x13, x14, 8
fcvt.s.l f19, x18, rdn
csrrs x20, fflags, x0
li x9, 2415919070
lwu x16, 0(x9)
fcvt.d.s f19, f19
csrrs x16, fflags, x0
sext.h x16, x16
fleq.d x13, f15, f20
csrrs x13, fflags, x0
srliw x13, x15, 1
bclri x18, x14, 18
li x2, 2415919062
c.lwsp x18, 4(sp)
c.slli x19, 46
fcvt.s.lu f19, x16, rup
csrrs x18, fflags, x0
remu x14, x17, x15
fmax.d f19, f17, f16
csrrs x18, fflags, x0
sraiw x20, x16, 15
sltu x20, x16, x17
li x11, 2415919050
amomax.w.rl x15, x16, (x11)
li x12, 2415919056
fsw f13, 8(x12)
csrrs x18, fflags, x0
li x2, 2415919033
c.ldsp x19, 0(sp)
fcvt.s.wu f17, x16, dyn
csrrs x19, fflags, x0
or x17, x16, x20
c.srai x13, 55
xor x15, x17, x17
slt x18, x17, x19
bext x13, x20, x15
fadd.d f20, f16, f15, rmm
csrrs x15, fflags, x0
froundnx.s f13, f16, rne
csrrs x18, fflags, x0
c.andi x14, -13
or x16, x20, x14
fround.d f20, f17, dyn
csrrs x19, fflags, x0
fcvt.d.l f16, x15, dyn
csrrs x16, fflags, x0
maxu x18, x14, x20
li x18, 0
csrrs x19, frm, x18
mul x20, x20, x18
froundnx.d f20, f16, dyn
csrrs x17, fflags, x0
fmv.x.w x16, f19
csrrs x20, fflags, x0
li x14, -4772139065267565434
csrrw x18, dscratch1, x14
fmadd.s f16, f20, f15, f18, dyn
csrrs x18, fflags, x0
fcvt.s.wu f16, x15, rup
csrrs x18, fflags, x0
bclr x20, x17, x19
fsgnjn.s f20, f17, f19
csrrs x18, fflags, x0
divw x17, x19, x13
mul x15, x17, x19
fmax.s f16, f15, f20
csrrs x16, fflags, x0
fnmsub.d f13, f14, f20, f15, rdn
csrrs x20, fflags, x0
fcvt.l.s x14, f13, rup
csrrs x13, fflags, x0
zext.h x13, x16
li x10, 2415919066
fld f15, 6(x10)
csrrs x18, fflags, x0
sub x13, x16, x16
fcvt.d.l f15, x20, rtz
csrrs x15, fflags, x0
li x10, 2415919068
lhu x18, 5(x10)
li x12, 2415919039
amoadd.w.rl x20, x18, (x12)
fcvt.wu.d x18, f19, dyn
csrrs x19, fflags, x0
maxu x13, x17, x13
sext.h x15, x15
li x10, 2415919069
fsd f17, 13(x10)
csrrs x14, fflags, x0
srlw x18, x13, x13
li x8, 2415919062
lb x14, 3(x8)
remu x16, x20, x18
addiw x19, x20, 321
fmin.s f20, f17, f17
csrrs x20, fflags, x0
fcvt.d.lu f14, x19, rmm
csrrs x19, fflags, x0
li x9, 2415919033
sb x20, 14(x9)
slli x16, x20, 37
slli.uw x16, x14, 41
fnmadd.s f17, f18, f20, f14, rmm
csrrs x16, fflags, x0
li x8, 2415919054
amomin.d.aq x17, x15, (x8)
fdiv.d f14, f14, f17, dyn
csrrs x19, fflags, x0
rem x17, x18, x16
fence.i
srl x15, x16, x15
c.addw x15, x14
bseti x16, x13, 46
fsgnjn.s f19, f13, f15
csrrs x14, fflags, x0
froundnx.s f18, f15, rtz
csrrs x17, fflags, x0
c.slli x15, 38
li x2, 2415919051
c.swsp x18, 8(sp)
li x10, 2415919059
amomax.d x18, x16, (x10)
li x11, 2415919068
amomaxu.d.rl x13, x16, (x11)
fsqrt.d f18, f15, rmm
csrrs x19, fflags, x0
fence.tso
clz x13, x16
fleq.d x17, f17, f19
csrrs x16, fflags, x0
fsgnjn.s f18, f17, f19
csrrs x15, fflags, x0
li x12, 2415919069
lwu x19, 3(x12)
fsqrt.d f18, f15, rmm
csrrs x19, fflags, x0
ctz x17, x16
li x8, 2415919033
amoxor.w.aq x15, x13, (x8)
fleq.d x17, f20, f17
csrrs x20, fflags, x0
bclr x18, x13, x19
fence.tso
fsgnjx.d f19, f20, f14
csrrs x14, fflags, x0
fmadd.d f14, f20, f19, f18, dyn
csrrs x13, fflags, x0
sra x20, x13, x15
li x10, 2415919064
amoor.w.aqrl x13, x19, (x10)
fcvt.d.w f18, x15
csrrs x16, fflags, x0
fence orw, iw
sltu x14, x18, x20
fcvt.d.wu f19, x16
csrrs x14, fflags, x0
sh3add x14, x15, x19
c.sub x13, x13
fcvt.lu.s x17, f13, dyn
csrrs x15, fflags, x0
li x11, 2415919050
amoor.d.rl x19, x20, (x11)
sltu x13, x20, x13
c.and x15, x15
li x9, 2415919050
amoxor.w.aqrl x17, x16, (x9)
fmv.d.x f13, x20
csrrs x13, fflags, x0
li x9, 2415919069
amomin.w.aq x15, x19, (x9)
fcvt.lu.s x15, f14, rup
csrrs x15, fflags, x0
fence.i
li x8, 2415919037
amomaxu.w x15, x13, (x8)
li x8, 2415919059
amoxor.d.aqrl x16, x17, (x8)
fmaxm.s f14, f14, f14
csrrs x17, fflags, x0
c.addw x13, x15
li x12, 2415919032
lbu x15, 2(x12)
fence.i
li x11, 2415919062
amoadd.w.aqrl x19, x13, (x11)
li x8, 2415919041
sw x17, 8(x8)
fltq.d x20, f15, f15
csrrs x15, fflags, x0
fcvt.lu.d x17, f19, rtz
csrrs x20, fflags, x0
c.addw x13, x14
fcvtmod.w.d x19, f13, rtz
csrrs x14, fflags, x0
divw x16, x20, x20
mul x14, x19, x16
bclr x18, x13, x20
fcvt.s.wu f20, x13, rmm
csrrs x14, fflags, x0
fle.s x14, f20, f18
csrrs x16, fflags, x0
sext.b x14, x17
zext.h x20, x20
li x10, 2415919053
fsd f19, 12(x10)
csrrs x19, fflags, x0
fsub.s f17, f19, f18, rup
csrrs x18, fflags, x0
li x11, 2415919042
sd x18, 4(x11)
flt.s x14, f20, f18
csrrs x19, fflags, x0
lui x20, 741376
fltq.d x17, f13, f19
csrrs x19, fflags, x0
divw x13, x20, x13
addiw x19, x16, 1589
li x9, 2415919060
c.sd x15, 16(x9)
clzw x13, x15
c.nop
fltq.s x19, f14, f20
csrrs x18, fflags, x0
fmsub.s f20, f18, f13, f16, rup
csrrs x16, fflags, x0
fmax.d f13, f20, f16
csrrs x18, fflags, x0
fltq.s x16, f15, f14
csrrs x16, fflags, x0
fcvt.lu.d x13, f19, dyn
csrrs x18, fflags, x0
orc.b x16, x19
c.li x17, -15
fcvt.s.l f20, x15, rdn
csrrs x19, fflags, x0
c.li x18, 25
fcvt.s.lu f13, x18, dyn
csrrs x14, fflags, x0
li x9, 2415919057
sh x20, 4(x9)
fle.s x20, f16, f16
csrrs x20, fflags, x0
slt x20, x19, x13
li x8, 2415919064
amomaxu.w x14, x17, (x8)
fleq.s x14, f16, f18
csrrs x19, fflags, x0
fmin.d f17, f15, f17
csrrs x20, fflags, x0
fcvt.s.d f13, f14, dyn
csrrs x19, fflags, x0
sext.b x13, x20
zext.h x16, x14
li x10, 2415919065
amoand.w.aq x20, x17, (x10)
fmaxm.d f13, f13, f17
csrrs x14, fflags, x0
fadd.s f20, f16, f14, dyn
csrrs x13, fflags, x0
fcvt.d.s f15, f14
csrrs x15, fflags, x0
sh3add.uw x15, x19, x20
li x10, 2415919042
amoand.d.aqrl x18, x18, (x10)
c.addiw x13, -18
remu x20, x14, x16
mulhu x19, x19, x16
c.li x14, 21
mulh x19, x18, x18
fence.i
sh2add x20, x14, x16
c.srai x14, 31
mulhu x13, x14, x19
fnmadd.s f20, f15, f18, f16, dyn
csrrs x19, fflags, x0
fminm.d f16, f19, f15
csrrs x20, fflags, x0
sllw x17, x14, x15
c.ebreak
add.uw x13, x19, x18
li x11, 2415919072
lw x13, 16(x11)
fmax.d f15, f20, f16
csrrs x20, fflags, x0
li x9, 2415919069
c.sw x14, 0(x9)
fcvt.s.lu f13, x15, rmm
csrrs x14, fflags, x0
li x11, 2415919039
sw x14, 0(x11)
div x14, x13, x14
sllw x19, x13, x20
minu x13, x20, x15
li x9, 2415919033
amoxor.w.aqrl x20, x18, (x9)
xor x17, x16, x14
li x14, -6578342545920364077
csrrc x20, time, x14
sll x14, x17, x13
srai x18, x18, 10
fmax.d f13, f14, f16
csrrs x17, fflags, x0
xori x14, x17, -627
c.mv x18, x15
li x12, 2415919065
ld x20, 15(x12)
fleq.s x20, f16, f15
csrrs x16, fflags, x0
fence.i
fcvt.wu.d x20, f14, dyn
csrrs x14, fflags, x0
srai x17, x18, 53
andi x15, x14, -653
li x11, 2415919043
fsw f19, 11(x11)
csrrs x17, fflags, x0
fsqrt.s f18, f20, rne
csrrs x18, fflags, x0
fltq.s x13, f15, f19
csrrs x16, fflags, x0
fround.s f20, f19, dyn
csrrs x14, fflags, x0
mulhu x13, x14, x17
li x2, 2415919035
c.ldsp x18, 0(sp)
fmax.d f15, f16, f17
csrrs x15, fflags, x0
fltq.d x15, f19, f15
csrrs x18, fflags, x0
li x8, 2415919070
sb x13, 12(x8)
sub x19, x19, x15
fsgnjn.d f13, f14, f15
csrrs x13, fflags, x0
sraw x19, x15, x19
min x15, x18, x20
mulhsu x18, x17, x18
c.add x20, x17
fmin.s f20, f16, f18
csrrs x19, fflags, x0
li x12, 2415919059
amominu.w.rl x16, x19, (x12)
div x15, x20, x19
fcvt.lu.d x17, f20, dyn
csrrs x14, fflags, x0
li x11, 2415919069
amoswap.d.rl x15, x13, (x11)
li x9, 2415919060
c.ld x14, 0(x9)
c.subw x15, x13
c.andi x14, 17
sh1add.uw x13, x13, x13
fcvt.s.wu f17, x13, dyn
csrrs x18, fflags, x0
froundnx.s f20, f17, dyn
csrrs x19, fflags, x0
fcvt.d.w f18, x20
csrrs x16, fflags, x0
subw x16, x20, x20
feq.s x17, f20, f15
csrrs x15, fflags, x0
lui x15, 897024
fmin.d f13, f15, f13
csrrs x19, fflags, x0
fnmsub.s f15, f15, f18, f13, dyn
csrrs x13, fflags, x0
sh2add.uw x20, x20, x17
li x11, 2415919040
fsw f16, 2(x11)
csrrs x20, fflags, x0
fsgnjx.d f16, f17, f17
csrrs x13, fflags, x0
fcvt.d.l f18, x13, rdn
csrrs x17, fflags, x0
mulhsu x18, x15, x20
binvi x17, x17, 53
and x14, x13, x20
sh2add.uw x18, x15, x20
c.xor x14, x15
addi x20, x16, -1864
sltu x17, x16, x19
fmax.d f13, f18, f19
csrrs x14, fflags, x0
lui x15, 131072
li x12, 2415919037
amoor.d.aq x17, x17, (x12)
li x2, 2415919033
c.ldsp x13, 16(sp)
fnmsub.d f17, f20, f19, f13, dyn
csrrs x20, fflags, x0
li x10, 2415919052
amoand.w.aqrl x13, x13, (x10)
li x8, 2415919045
amomaxu.w.aqrl x16, x18, (x8)
fcvt.d.lu f16, x17, rmm
csrrs x17, fflags, x0
and x18, x15, x16
li x10, 2415919045
sh x19, 10(x10)
fltq.d x14, f13, f14
csrrs x13, fflags, x0
li x8, 2415919055
fsw f17, 16(x8)
csrrs x14, fflags, x0
ctz x17, x13
sh2add x15, x19, x17
fltq.s x15, f19, f14
csrrs x17, fflags, x0
srai x15, x19, 15
ori x17, x19, 404
li x8, 2415919060
lh x17, 2(x8)
fminm.s f18, f15, f19
csrrs x18, fflags, x0
fmin.d f16, f19, f14
csrrs x20, fflags, x0
fence.i
divuw x18, x14, x15
bclr x17, x18, x15
li x8, 2415919034
sw x17, 3(x8)
fcvt.w.s x18, f20, rmm
csrrs x16, fflags, x0
li x12, 2415919050
amomaxu.w.aqrl x14, x17, (x12)
fmul.d f20, f13, f18, rtz
csrrs x17, fflags, x0
li x2, 2415919043
c.ldsp x20, 0(sp)
c.slli x16, 46
binvi x20, x17, 19
fleq.d x14, f18, f14
csrrs x18, fflags, x0
sra x15, x20, x16
maxu x14, x20, x18
li x8, 2415919035
fld f16, 2(x8)
csrrs x19, fflags, x0
li x12, 2415919046
amomax.w.aq x13, x13, (x12)
fround.d f14, f16, dyn
csrrs x20, fflags, x0
fcvt.d.lu f18, x16, dyn
csrrs x16, fflags, x0
li x9, 2415919048
fsd f16, 13(x9)
csrrs x18, fflags, x0
fcvt.wu.d x18, f14, dyn
csrrs x20, fflags, x0
fsqrt.d f18, f16, rup
csrrs x14, fflags, x0
c.addi x20, -31
xori x14, x16, 1204
fmax.s f16, f15, f17
csrrs x19, fflags, x0
fclass.d x19, f16
csrrs x14, fflags, x0
li x10, 2415919059
amomin.d x15, x19, (x10)
remw x13, x15, x18
sh3add.uw x17, x20, x13
li x11, 2415919057
sw x15, 6(x11)
mulhsu x19, x14, x19
li x10, 2415919064
c.ld x15, 0(x10)
feq.s x20, f13, f16
csrrs x15, fflags, x0
fmin.s f13, f16, f14
csrrs x19, fflags, x0
fdiv.s f15, f17, f15, dyn
csrrs x17, fflags, x0
fadd.s f19, f15, f17, rdn
csrrs x19, fflags, x0
fcvt.w.s x20, f20, dyn
csrrs x18, fflags, x0
li x12, 2415919039
flw f13, 11(x12)
csrrs x20, fflags, x0
fnmsub.d f14, f15, f20, f19, rdn
csrrs x18, fflags, x0
fcvt.w.s x13, f16, rmm
csrrs x16, fflags, x0
binv x19, x18, x20
andi x14, x15, 805
remuw x16, x17, x17
li x9, 2415919036
fsd f20, 8(x9)
csrrs x15, fflags, x0
li x8, 2415919060
lw x14, 8(x8)
fcvt.w.d x14, f20, rne
csrrs x18, fflags, x0
sraiw x15, x20, 27
clz x17, x19
fdiv.s f20, f20, f18, dyn
csrrs x14, fflags, x0
and x14, x14, x17
binvi x14, x15, 31
fmv.w.x f15, x16
csrrs x17, fflags, x0
addw x15, x14, x15
fcvt.s.l f17, x15, dyn
csrrs x16, fflags, x0
fmax.d f17, f13, f13
csrrs x16, fflags, x0
fdiv.s f20, f19, f15, rmm
csrrs x14, fflags, x0
and x16, x18, x14
clzw x14, x19
fclass.s x17, f17
csrrs x18, fflags, x0
fence.i
li x9, 2415919035
amoand.w.rl x17, x19, (x9)
li x10, 2415919037
amominu.w.aq x20, x20, (x10)
feq.s x17, f15, f17
csrrs x19, fflags, x0
divw x15, x18, x18
fle.d x16, f19, f14
csrrs x14, fflags, x0
fsgnjn.s f17, f19, f14
csrrs x20, fflags, x0
csrrwi x14, mcause, 3
or x13, x17, x17
clz x16, x19
fsqrt.s f16, f17, rtz
csrrs x19, fflags, x0
sh3add x16, x17, x14
bexti x18, x19, 59
clz x14, x18
fcvt.s.lu f19, x17, rdn
csrrs x19, fflags, x0
li x9, 2415919066
sh x20, 2(x9)
fsub.d f18, f20, f20, dyn
csrrs x18, fflags, x0
and x18, x14, x14
minu x18, x14, x15
add.uw x16, x19, x17
xori x13, x15, -1205
sll x18, x14, x15
li x12, 2415919062
sw x17, 9(x12)
c.srai x13, 30
fmul.d f15, f16, f17, rtz
csrrs x18, fflags, x0
slti x13, x18, 1541
slti x18, x16, -1694
sraw x13, x16, x13
li x12, 2415919066
sd x14, 16(x12)
fcvt.lu.s x13, f14, dyn
csrrs x16, fflags, x0
li x8, 2415919057
flw f16, 5(x8)
csrrs x19, fflags, x0
fsgnjn.d f17, f20, f20
csrrs x20, fflags, x0
li x10, 2415919052
lhu x20, 4(x10)
li x12, 2415919064
amoor.d.aqrl x20, x17, (x12)
sh1add x13, x13, x15
sub x13, x17, x17
fmv.x.d x16, f14
csrrs x13, fflags, x0
fli.s f18, 32768.0
csrrs x15, fflags, x0
li x11, 2415919066
amoadd.w.aqrl x19, x20, (x11)
fltq.s x18, f15, f19
csrrs x19, fflags, x0
sh3add.uw x16, x14, x14
slli.uw x20, x15, 7
fcvt.d.s f15, f13
csrrs x15, fflags, x0
c.or x13, x15
bclri x18, x13, 2
binv x20, x19, x13
li x9, 2415919056
amoand.w.aqrl x18, x15, (x9)
fence.i
fsgnjn.d f13, f18, f13
csrrs x17, fflags, x0
fle.s x20, f15, f19
csrrs x16, fflags, x0
slli.uw x15, x14, 40
sh3add x13, x17, x13
li x2, 2415919038
c.lwsp x13, 12(sp)
fence.i
mulw x17, x14, x16
fence.tso
li x15, 97
csrrs x20, fcsr, x15
addw x18, x19, x14
addw x13, x16, x18
li x14, -8698648163348206295
csrrc x13, mtval, x14
srai x16, x16, 57
sh1add x20, x14, x13
c.subw x14, x14
cpopw x15, x16
fsgnjn.d f20, f15, f20
csrrs x17, fflags, x0
slt x19, x13, x19
fli.d f16, min
csrrs x19, fflags, x0
ori x13, x15, 112
froundnx.d f19, f17, rup
csrrs x20, fflags, x0
xori x19, x20, -888
fence.i
c.slli x17, 25
li x11, 2415919060
c.sw x14, 8(x11)
fmaxm.s f17, f15, f18
csrrs x17, fflags, x0
binv x18, x13, x15
c.lui x19, 0xe
fsgnjx.s f15, f18, f18
csrrs x15, fflags, x0
fcvt.wu.s x13, f19, rtz
csrrs x18, fflags, x0
fsgnjn.d f15, f19, f17
csrrs x16, fflags, x0
c.srai x13, 44
li x11, 2415919069
ld x16, 9(x11)
flt.d x20, f18, f14
csrrs x20, fflags, x0
c.lui x18, 0xfffee
fsub.s f13, f14, f16, rne
csrrs x15, fflags, x0
feq.s x20, f13, f20
csrrs x19, fflags, x0
fcvtmod.w.d x14, f16, rtz
csrrs x15, fflags, x0
fcvt.d.l f18, x20, dyn
csrrs x16, fflags, x0
li x8, 2415919057
sw x15, 8(x8)
max x13, x14, x15
li x9, 2415919040
flw f20, 8(x9)
csrrs x15, fflags, x0
feq.d x14, f15, f17
csrrs x13, fflags, x0
fminm.d f14, f18, f20
csrrs x13, fflags, x0
mulw x18, x19, x14
fsgnj.d f18, f17, f13
csrrs x19, fflags, x0
li x8, 2415919036
fld f14, 1(x8)
csrrs x16, fflags, x0
li x10, 2415919040
c.sd x14, 8(x10)
fence r, i
and x17, x19, x18
sraiw x20, x16, 4
fli.s f15, 0x1.0p-8
csrrs x13, fflags, x0
li x10, 2415919033
amoor.d.rl x14, x15, (x10)
fsgnj.s f13, f20, f18
csrrs x18, fflags, x0
c.slli x18, 9
c.ebreak
fence.i
c.addi x15, -13
binvi x20, x19, 12
fcvt.s.lu f14, x19, rdn
csrrs x15, fflags, x0
fmsub.d f16, f18, f15, f18, dyn
csrrs x14, fflags, x0
fclass.s x20, f13
csrrs x20, fflags, x0
li x10, 2415919036
amoor.w.rl x13, x19, (x10)
li x11, 2415919057
amomaxu.d x19, x17, (x11)
fltq.d x14, f14, f14
csrrs x13, fflags, x0
sh3add.uw x13, x20, x13
mulw x18, x13, x20
divuw x16, x19, x14
srai x18, x14, 51
xori x19, x13, 164
bexti x17, x17, 2
c.add x16, x14
li x12, 2415919065
c.lw x14, 0(x12)
cpopw x18, x17
fnmsub.s f16, f13, f20, f17, rdn
csrrs x15, fflags, x0
fround.d f17, f17, dyn
csrrs x15, fflags, x0
max x13, x15, x19
feq.d x15, f18, f15
csrrs x19, fflags, x0
sh3add.uw x14, x19, x20
mul x14, x15, x15
feq.s x15, f16, f19
csrrs x14, fflags, x0
cpop x14, x17
fsgnj.d f19, f19, f13
csrrs x13, fflags, x0
li x2, 2415919047
c.swsp x20, 4(sp)
binv x14, x16, x14
c.subw x14, x13
fcvt.d.wu f17, x15
csrrs x16, fflags, x0
li x8, 2415919041
amoor.w.aq x19, x17, (x8)
srai x15, x18, 26
divuw x15, x18, x13
csrrwi x17, frm, 14
c.addi16sp sp, 16
fle.s x18, f18, f13
csrrs x16, fflags, x0
li x11, 2415919033
amoxor.d.rl x14, x18, (x11)
sub x18, x17, x16
slt x16, x14, x15
mulh x14, x15, x20
andi x20, x17, -31
minu x13, x17, x15
li x9, 2415919054
amomaxu.d.rl x14, x15, (x9)
li x10, 2415919053
amoadd.d.aqrl x16, x15, (x10)
fcvt.s.d f17, f14, rdn
csrrs x15, fflags, x0
c.add x19, x17
fcvt.s.d f14, f17, dyn
csrrs x13, fflags, x0
sra x20, x13, x18
fltq.d x16, f20, f19
csrrs x16, fflags, x0
mulh x18, x13, x18
or x19, x18, x18
li x8, 2415919048
amomax.w.aq x14, x20, (x8)
sh2add x13, x20, x17
li x2, 2415919048
c.swsp x14, 8(sp)
froundnx.d f19, f14, rne
csrrs x17, fflags, x0
li x10, 2415919033
amomaxu.w.aq x20, x20, (x10)
addiw x18, x19, -1597
fle.s x13, f19, f16
csrrs x14, fflags, x0
fsqrt.s f13, f17, rdn
csrrs x18, fflags, x0
sext.h x15, x13
fli.d f17, 0.25
csrrs x13, fflags, x0
fmv.d.x f19, x19
csrrs x19, fflags, x0
c.lui x16, 0xfffea
flt.s x19, f16, f20
csrrs x16, fflags, x0
fmadd.d f14, f17, f13, f13, dyn
csrrs x18, fflags, x0
fcvt.s.lu f19, x16, dyn
csrrs x20, fflags, x0
fmsub.d f18, f20, f14, f20, rup
csrrs x19, fflags, x0
srai x13, x20, 5
maxu x19, x17, x16
li x12, 2415919062
c.sw x13, 0(x12)
li x12, 2415919052
amoand.d.aq x18, x16, (x12)
sext.b x13, x20
li x11, 2415919042
amoadd.w x14, x20, (x11)
li x10, 2415919064
c.sd x13, 0(x10)
div x19, x18, x14
fcvt.s.lu f14, x17, rdn
csrrs x19, fflags, x0
fmv.x.d x18, f17
csrrs x18, fflags, x0
fadd.s f19, f19, f14, rmm
csrrs x19, fflags, x0
li x12, 2415919039
lh x14, 14(x12)
c.and x15, x13
c.lui x20, 0x4
c.xor x13, x15
c.ebreak
li x11, 2415919037
lw x16, 11(x11)
li x12, 2415919043
amoand.d.aq x14, x13, (x12)
fleq.s x15, f19, f17
csrrs x14, fflags, x0
fence.tso
li x8, 2415919033
lb x14, 12(x8)
fcvt.w.d x15, f20, rup
csrrs x17, fflags, x0
fclass.s x16, f20
csrrs x14, fflags, x0
csrrsi x15, fcsr, 18
orc.b x14, x13
li x9, 2415919046
lh x19, 7(x9)
fcvt.d.wu f18, x16
csrrs x18, fflags, x0
sh3add.uw x14, x19, x18
li x12, 2415919066
sd x19, 3(x12)
li x2, 2415919041
c.sdsp x16, 16(sp)
fence.i
fence.i
sltiu x19, x14, 882
max x14, x17, x19
fmadd.d f14, f19, f18, f19, rne
csrrs x17, fflags, x0
fcvt.d.lu f20, x17, dyn
csrrs x14, fflags, x0
fence.i
fmaxm.d f20, f15, f19
csrrs x16, fflags, x0
fmv.x.w x14, f14
csrrs x16, fflags, x0
mulw x19, x14, x16
zext.h x16, x13
clz x14, x13
subw x14, x13, x14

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