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
li x13, 0x3b9b63681364787a
li x14, 0x76ebd37a1eeacbc
li x15, 0xe4b3afd9ecc4a40f
li x16, 0xa1329b6f076e2e1b
li x17, 0xa512ac7c0f1cdf71
li x18, 0x97a20f3737984522
li x19, 0xa2181703d4534084
li x20, 0x9bbba8261206cfe8
li x8, 0x30b3f561f4d5e94e
fmv.d.x f13, x8
li x8, 0xa7ea2362f58651a8
fmv.d.x f14, x8
li x8, 0x5518fadad773b413
fmv.d.x f15, x8
li x8, 0xbc1a5df63524e54a
fmv.d.x f16, x8
li x8, 0xc4966ed2eb09dab7
fmv.d.x f17, x8
li x8, 0x1c47d0b6a2ad15c2
fmv.d.x f18, x8
li x8, 0xe63689fbd954d57f
fmv.d.x f19, x8
li x8, 0xe12e0d16c39a76d0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8d5a9637ae2b9acd
sd x10, 0(x9)
li x10, 0x41f4a1785b42c4d
sd x10, 8(x9)
li x10, 0xe926e954b5651288
sd x10, 16(x9)
li x10, 0x3a403d1013e7703c
sd x10, 24(x9)
li x10, 0xea1327ab0d9cd2eb
sd x10, 32(x9)
li x10, 0xe199565cea1a2e36
sd x10, 40(x9)
li x10, 0xb5418aecc3097c7e
sd x10, 48(x9)
li x10, 0x5a3f9c315ef5ae54
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmsub.s f20, f18, f20, f19, rup
csrrs x13, fflags, x0
fcvt.d.w f20, x19
csrrs x19, fflags, x0
li x10, 2415919040
amoadd.w.aq x16, x17, (x10)
sll x20, x15, x17
addi x16, x16, -1004
sraw x15, x18, x15
mulw x14, x17, x20
fence.i
fence iorw, ow
divuw x18, x13, x13
srlw x16, x15, x13
li x2, 2415919036
c.ldsp x16, 0(sp)
add x20, x19, x20
fence.tso
mulhu x15, x15, x15
li x2, 2415919051
c.ldsp x15, 8(sp)
max x19, x15, x20
flt.s x14, f20, f14
csrrs x18, fflags, x0
orc.b x16, x15
sltiu x17, x15, 1595
fle.d x18, f13, f18
csrrs x13, fflags, x0
fmv.w.x f16, x17
csrrs x13, fflags, x0
binv x13, x14, x14
fsgnj.d f14, f20, f16
csrrs x14, fflags, x0
fli.s f19, 2.5
csrrs x18, fflags, x0
c.slli x19, 34
fcvt.d.w f18, x14
csrrs x17, fflags, x0
fmul.s f17, f18, f19, rne
csrrs x13, fflags, x0
cpopw x19, x15
fsgnjx.s f20, f15, f20
csrrs x20, fflags, x0
fence.i
sh1add.uw x14, x14, x20
flt.d x18, f19, f20
csrrs x16, fflags, x0
add.uw x18, x18, x13
addiw x14, x13, 1213
li x10, 2415919045
fsw f18, 8(x10)
csrrs x19, fflags, x0
fcvt.w.s x13, f15, rup
csrrs x13, fflags, x0
srlw x13, x13, x16
minu x18, x18, x15
fsub.s f16, f19, f15, dyn
csrrs x16, fflags, x0
c.addi x14, -22
cpopw x18, x19
mulh x19, x16, x13
sllw x15, x15, x13
c.or x14, x13
slliw x18, x13, 30
fcvt.l.s x20, f17, rdn
csrrs x13, fflags, x0
fmv.x.d x20, f17
csrrs x17, fflags, x0
c.slli x19, 32
fsgnjn.s f15, f18, f14
csrrs x16, fflags, x0
froundnx.d f16, f13, dyn
csrrs x13, fflags, x0
sh2add x13, x16, x17
fle.s x13, f16, f14
csrrs x19, fflags, x0
addiw x16, x14, -370
li x11, 2415919055
sb x17, 9(x11)
li x8, 2415919054
amomaxu.d.aq x20, x14, (x8)
fcvt.w.s x13, f20, dyn
csrrs x15, fflags, x0
add.uw x15, x13, x19
slli x16, x14, 54
li x11, 2415919050
lhu x20, 16(x11)
binvi x14, x19, 0
li x12, 2415919045
c.sd x13, 0(x12)
fle.d x17, f16, f18
csrrs x13, fflags, x0
fmaxm.s f17, f14, f19
csrrs x15, fflags, x0
fsgnjx.s f19, f14, f20
csrrs x15, fflags, x0
csrrsi x19, mcause, 11
flt.d x14, f13, f16
csrrs x20, fflags, x0
li x10, 2415919045
lb x16, 6(x10)
remu x19, x18, x15
slliw x17, x14, 31
li x12, 2415919032
amomax.w.rl x14, x15, (x12)
slt x18, x15, x14
li x9, 2415919069
c.sw x13, 12(x9)
fnmsub.s f19, f20, f16, f20, rtz
csrrs x20, fflags, x0
fcvt.d.lu f17, x16, rtz
csrrs x14, fflags, x0
c.add x17, x20
sh2add x20, x18, x17
fmaxm.d f19, f14, f20
csrrs x13, fflags, x0
li x11, 2415919033
c.ld x13, 8(x11)
and x20, x14, x15
andi x18, x18, -209
fcvtmod.w.d x13, f15, rtz
csrrs x13, fflags, x0
fli.s f13, 0x1.0p-3
csrrs x20, fflags, x0
sra x19, x20, x18
li x11, 2415919041
c.sw x15, 0(x11)
ori x19, x17, 1359
c.sub x13, x14
c.srai x15, 1
sh1add x20, x14, x16
li x10, 2415919053
amominu.w.rl x18, x13, (x10)
lui x15, 602112
li x8, 2415919036
flw f13, 7(x8)
csrrs x18, fflags, x0
fsgnjn.s f20, f17, f20
csrrs x16, fflags, x0
li x12, 2415919061
sw x13, 8(x12)
sltu x20, x13, x13
fcvt.l.s x14, f14, dyn
csrrs x18, fflags, x0
fsgnj.s f18, f20, f14
csrrs x19, fflags, x0
fcvt.s.wu f15, x14, rtz
csrrs x13, fflags, x0
rem x14, x15, x19
c.add x15, x17
fcvt.lu.d x14, f13, rtz
csrrs x19, fflags, x0
subw x16, x16, x14
c.andi x13, -25
li x10, 2415919056
amoxor.d.aqrl x16, x19, (x10)
minu x14, x15, x15
csrrwi x19, mcause, 0
li x12, 2415919065
amominu.d x20, x14, (x12)
fmv.x.d x18, f18
csrrs x19, fflags, x0
fmin.d f16, f14, f14
csrrs x19, fflags, x0
fmul.d f16, f16, f17, rdn
csrrs x16, fflags, x0
fmin.s f14, f17, f14
csrrs x18, fflags, x0
fmax.d f14, f14, f18
csrrs x13, fflags, x0
c.ebreak
fence.i
c.subw x14, x14
divuw x15, x13, x15
li x11, 2415919067
lh x15, 12(x11)
fcvt.wu.s x20, f18, dyn
csrrs x19, fflags, x0
li x9, 2415919047
amoor.d.rl x18, x17, (x9)
fence.i
divuw x19, x17, x17
fminm.s f20, f14, f14
csrrs x13, fflags, x0
sh2add.uw x19, x20, x14
li x8, 2415919050
amomaxu.d.rl x13, x18, (x8)
cpop x17, x16
fcvt.w.d x13, f18, rtz
csrrs x14, fflags, x0
fmadd.d f13, f20, f13, f13, rmm
csrrs x15, fflags, x0
fmadd.s f20, f20, f17, f15, rtz
csrrs x16, fflags, x0
fcvt.d.wu f16, x18
csrrs x17, fflags, x0
ori x14, x20, 538
or x14, x19, x16
binv x20, x14, x20
min x17, x18, x15
fadd.d f18, f19, f18, rdn
csrrs x17, fflags, x0
bset x16, x17, x15
max x19, x19, x14
sllw x13, x18, x13
sltu x20, x19, x15
fcvt.s.d f14, f16, dyn
csrrs x14, fflags, x0
srliw x19, x19, 15
fnmsub.d f18, f13, f17, f20, rne
csrrs x18, fflags, x0
c.nop
li x9, 2415919034
amoadd.d x18, x15, (x9)
fli.d f14, 0x1.0p-8
csrrs x20, fflags, x0
froundnx.s f18, f13, rup
csrrs x16, fflags, x0
or x14, x15, x17
rem x15, x13, x17
zext.h x14, x18
fmul.s f16, f13, f17, rdn
csrrs x17, fflags, x0
slli.uw x13, x13, 34
fsgnjx.d f14, f13, f19
csrrs x16, fflags, x0
li x8, 2415919063
sw x19, 8(x8)
li x12, 2415919052
lh x19, 11(x12)
froundnx.d f19, f20, rmm
csrrs x20, fflags, x0
fmin.d f20, f16, f20
csrrs x19, fflags, x0
fsqrt.s f16, f14, dyn
csrrs x20, fflags, x0
li x9, 2415919067
lh x15, 4(x9)
fadd.s f14, f15, f20, dyn
csrrs x20, fflags, x0
max x14, x20, x14
remu x16, x16, x17
fsgnj.s f19, f13, f16
csrrs x17, fflags, x0
fnmsub.s f15, f20, f17, f19, rdn
csrrs x17, fflags, x0
c.sub x13, x13
li x10, 2415919032
c.ld x13, 16(x10)
remu x15, x14, x15
fcvt.s.d f19, f18, rne
csrrs x15, fflags, x0
andi x17, x15, -112
fmax.s f17, f18, f19
csrrs x18, fflags, x0
binv x13, x14, x16
clz x20, x16
fminm.d f18, f18, f14
csrrs x14, fflags, x0
fsqrt.s f14, f18, dyn
csrrs x13, fflags, x0
fle.s x19, f20, f13
csrrs x15, fflags, x0
fcvt.s.wu f17, x19, dyn
csrrs x14, fflags, x0
fcvt.s.lu f16, x17, rmm
csrrs x20, fflags, x0
fnmadd.s f18, f13, f19, f15, rdn
csrrs x20, fflags, x0
li x11, 2415919035
sh x14, 7(x11)
fmv.d.x f14, x13
csrrs x15, fflags, x0
fround.d f14, f20, rne
csrrs x19, fflags, x0
li x11, 2415919038
ld x15, 9(x11)
subw x14, x17, x20
remw x16, x15, x13
fence.i
srl x17, x17, x13
fence.i
c.add x18, x20
fcvt.d.s f14, f13
csrrs x15, fflags, x0
bexti x14, x20, 19
slti x17, x20, -374
fcvt.l.d x19, f17, rne
csrrs x13, fflags, x0
fmaxm.d f13, f13, f18
csrrs x17, fflags, x0
bclr x13, x14, x13
fence.i
ori x13, x18, -768
li x10, 2415919047
amoswap.d.rl x19, x15, (x10)
li x10, 2415919066
amomax.d.aqrl x14, x20, (x10)
fmv.d.x f16, x13
csrrs x14, fflags, x0
li x11, 2415919061
amomin.w.aqrl x16, x13, (x11)
li x9, 2415919071
fsw f13, 0(x9)
csrrs x14, fflags, x0
c.srai x14, 50
fmin.d f18, f17, f19
csrrs x14, fflags, x0
c.addi16sp sp, 16
sltiu x17, x15, 1516
add x14, x15, x16
orc.b x20, x19
fdiv.d f14, f17, f13, dyn
csrrs x18, fflags, x0
li x2, 2415919068
c.ldsp x17, 8(sp)
li x8, 2415919057
sw x14, 14(x8)
c.add x20, x16
li x12, 2415919055
sw x18, 2(x12)
fmul.s f15, f17, f20, rup
csrrs x15, fflags, x0
li x10, 2415919046
amoand.d.aqrl x16, x16, (x10)
fround.d f18, f17, dyn
csrrs x15, fflags, x0
addiw x15, x14, 314
fmv.w.x f19, x20
csrrs x18, fflags, x0
c.or x13, x13
li x2, 2415919052
c.swsp x17, 8(sp)
fence.i
fleq.s x13, f13, f17
csrrs x20, fflags, x0
fmaxm.s f15, f17, f13
csrrs x18, fflags, x0
mulw x19, x19, x15
sh1add.uw x20, x15, x13
fmv.x.d x19, f20
csrrs x15, fflags, x0
fclass.s x18, f15
csrrs x17, fflags, x0
slliw x16, x14, 7
li x2, 2415919040
c.sdsp x13, 16(sp)
bset x17, x15, x15
cpopw x14, x14
div x15, x20, x14
li x10, 2415919032
amomaxu.d x18, x16, (x10)
fminm.s f17, f16, f15
csrrs x14, fflags, x0
fcvt.l.d x20, f14, rmm
csrrs x13, fflags, x0
li x8, 2415919059
sd x17, 11(x8)
fcvt.l.d x16, f16, dyn
csrrs x17, fflags, x0
c.addi x17, -1
li x10, 2415919034
c.lw x14, 4(x10)
fsgnjx.s f20, f15, f20
csrrs x20, fflags, x0
flt.s x15, f19, f13
csrrs x13, fflags, x0
fsqrt.s f17, f17, rup
csrrs x20, fflags, x0
fmul.d f13, f15, f17, rmm
csrrs x17, fflags, x0
fcvt.lu.d x20, f17, dyn
csrrs x16, fflags, x0
addi x17, x15, 479
rem x17, x14, x13
li x12, 2415919056
amoand.d.aq x19, x18, (x12)
fleq.d x15, f14, f13
csrrs x19, fflags, x0
fence.i
li x12, 2415919038
amomax.d x14, x19, (x12)
mulhu x15, x16, x20
or x15, x14, x18
srlw x16, x13, x18
clz x18, x14
li x11, 2415919054
c.sw x14, 12(x11)
slt x15, x20, x15
mulhsu x19, x17, x20
orc.b x20, x17
addi x15, x18, 1428
fsgnjx.s f19, f17, f17
csrrs x19, fflags, x0
sh2add x15, x15, x16
li x10, 2415919067
amoor.d.rl x16, x13, (x10)
c.addi16sp sp, 16
fcvt.wu.d x14, f16, rdn
csrrs x15, fflags, x0
li x11, 2415919068
amoxor.d x15, x14, (x11)
fle.s x14, f13, f14
csrrs x15, fflags, x0
fclass.s x18, f17
csrrs x20, fflags, x0
fdiv.d f16, f17, f14, rne
csrrs x17, fflags, x0
fmax.d f20, f13, f20
csrrs x16, fflags, x0
c.srai x14, 48
fmv.x.d x15, f20
csrrs x20, fflags, x0
mulhu x15, x20, x19
fmv.w.x f16, x16
csrrs x14, fflags, x0
li x12, 2415919041
amoor.d x20, x15, (x12)
li x8, 2415919046
amoadd.d.aqrl x14, x18, (x8)
ctz x19, x14
fence iow, r
li x12, 2415919058
amoand.w x13, x17, (x12)
fltq.d x13, f19, f16
csrrs x14, fflags, x0
li x11, 2415919032
sd x19, 6(x11)
fcvt.w.s x17, f20, rtz
csrrs x13, fflags, x0
fround.d f17, f15, rdn
csrrs x14, fflags, x0
fmax.s f14, f17, f17
csrrs x16, fflags, x0
c.li x19, -14
flt.d x14, f14, f19
csrrs x13, fflags, x0
li x11, 2415919050
fld f14, 6(x11)
csrrs x15, fflags, x0
xori x19, x14, 1851
fcvt.lu.d x14, f17, rtz
csrrs x15, fflags, x0
fdiv.d f17, f14, f15, rup
csrrs x19, fflags, x0
c.xor x15, x14
slli x16, x17, 56
mulhu x15, x16, x20
fcvt.d.s f18, f20
csrrs x14, fflags, x0
sltiu x20, x19, 508
fround.d f17, f14, dyn
csrrs x20, fflags, x0
li x11, 2415919054
fsd f18, 9(x11)
csrrs x17, fflags, x0
sraw x13, x14, x16
fmsub.d f14, f14, f14, f18, rdn
csrrs x20, fflags, x0
div x18, x17, x16
c.lui x14, 0x1f
li x12, 2415919047
amoand.d x16, x20, (x12)
c.subw x13, x13
xori x16, x13, -926
li x8, 2415919061
c.lw x13, 16(x8)
li x15, 6667308928874813494
csrrw x14, dscratch0, x15
fnmsub.s f20, f14, f14, f17, dyn
csrrs x14, fflags, x0
fsub.d f15, f16, f13, rmm
csrrs x19, fflags, x0
li x11, 2415919070
amoadd.d.aqrl x18, x15, (x11)
feq.d x13, f14, f16
csrrs x15, fflags, x0
fsub.s f15, f20, f16, rdn
csrrs x15, fflags, x0
c.subw x13, x13
divuw x17, x14, x18
fli.d f20, 128.0
csrrs x17, fflags, x0
fcvt.wu.s x13, f17, dyn
csrrs x14, fflags, x0
fmadd.d f15, f14, f14, f15, rdn
csrrs x14, fflags, x0
fmin.s f15, f13, f20
csrrs x17, fflags, x0
li x12, 2415919069
lb x17, 16(x12)
fcvt.wu.s x16, f20, rdn
csrrs x14, fflags, x0
fsub.s f16, f20, f17, rne
csrrs x19, fflags, x0
slliw x20, x16, 31
orc.b x17, x20
li x12, 2415919033
sh x18, 10(x12)
li x8, 2415919068
lb x17, 4(x8)
fence.i
fmadd.d f18, f19, f16, f15, rmm
csrrs x17, fflags, x0
li x10, 2415919043
amomin.d.aqrl x19, x15, (x10)
fence.i
fmul.s f20, f16, f19, rmm
csrrs x19, fflags, x0
cpop x16, x18
li x2, 2415919036
c.swsp x14, 12(sp)
li x12, 2415919059
amoadd.d.aq x17, x14, (x12)
slli.uw x15, x18, 47
li x11, 2415919047
amomax.d.aq x20, x19, (x11)
fsgnjx.d f13, f18, f16
csrrs x19, fflags, x0
fmv.x.w x14, f18
csrrs x18, fflags, x0
c.xor x14, x13
li x8, 2415919041
flw f13, 16(x8)
csrrs x13, fflags, x0
li x10, 2415919060
amoadd.d x20, x19, (x10)
orc.b x18, x15
clzw x15, x13
li x11, 2415919067
fsw f13, 11(x11)
csrrs x13, fflags, x0
fcvt.lu.d x13, f16, rup
csrrs x14, fflags, x0
clz x13, x17
li x10, 2415919052
sd x20, 2(x10)
mulh x13, x16, x19
fround.d f19, f17, rdn
csrrs x18, fflags, x0
li x11, 2415919055
amoswap.d.aqrl x17, x20, (x11)
sra x20, x16, x14
c.add x15, x16
li x12, 2415919049
amoor.d.aq x18, x19, (x12)
c.srai x13, 20
fcvt.s.l f16, x20, rdn
csrrs x13, fflags, x0
c.ebreak
li x9, 2415919072
amomax.d.rl x18, x16, (x9)
fmin.d f16, f17, f13
csrrs x18, fflags, x0
fence.i
li x10, 2415919036
lwu x16, 6(x10)
sraiw x15, x17, 28
c.nop
clz x16, x13
fcvt.d.wu f13, x20
csrrs x14, fflags, x0
fsgnjn.s f18, f13, f18
csrrs x13, fflags, x0
c.mv x16, x13
li x10, 2415919043
amomin.d x19, x19, (x10)
c.ebreak
fcvt.w.d x13, f13, dyn
csrrs x14, fflags, x0
lui x16, 335872
fence.tso
fltq.s x17, f14, f16
csrrs x15, fflags, x0
fleq.d x18, f16, f14
csrrs x20, fflags, x0
zext.h x17, x20
li x12, 2415919050
amoadd.d x17, x16, (x12)
li x8, 2415919070
amoswap.d.aqrl x17, x15, (x8)
c.sub x14, x14
li x11, 2415919047
lh x20, 13(x11)
fdiv.s f18, f17, f20, dyn
csrrs x17, fflags, x0
c.nop
sh3add.uw x20, x18, x13
fsgnjx.s f19, f14, f15
csrrs x14, fflags, x0
li x12, 2415919053
sb x20, 5(x12)
li x9, 2415919061
amoswap.d x17, x19, (x9)
fcvt.d.s f16, f13
csrrs x18, fflags, x0
li x9, 2415919061
amominu.w.aq x19, x17, (x9)
fle.d x13, f20, f18
csrrs x20, fflags, x0
fcvt.wu.s x15, f20, rtz
csrrs x13, fflags, x0
orc.b x15, x15
mulhu x14, x15, x20
li x11, 2415919039
fld f17, 10(x11)
csrrs x20, fflags, x0
li x11, 2415919045
c.sw x14, 0(x11)
sraiw x20, x14, 11
sh3add.uw x14, x17, x16
li x8, 2415919041
amoswap.w x19, x20, (x8)
feq.s x17, f13, f19
csrrs x20, fflags, x0
li x2, 2415919044
c.swsp x16, 8(sp)
li x10, 2415919069
sd x20, 0(x10)
slli.uw x15, x17, 12
li x12, 2415919032
amominu.w.rl x14, x18, (x12)
fcvt.w.s x18, f13, rmm
csrrs x13, fflags, x0
fminm.d f18, f16, f17
csrrs x17, fflags, x0
sub x20, x19, x19
fence.i
addw x20, x17, x15
feq.s x20, f18, f20
csrrs x20, fflags, x0
li x10, 2415919067
c.lw x13, 12(x10)
csrrsi x17, mtval, 27
li x2, 2415919043
c.swsp x13, 0(sp)
fence.i
sh3add x18, x19, x14
mulw x18, x17, x15
fmsub.s f18, f17, f20, f19, rdn
csrrs x17, fflags, x0
fence.i
fleq.s x17, f18, f19
csrrs x15, fflags, x0
slli x16, x13, 21
fcvt.d.wu f16, x20
csrrs x13, fflags, x0
fsgnj.s f13, f15, f15
csrrs x15, fflags, x0
ori x14, x13, -1987
c.addi x17, 7
sh2add x18, x18, x16
li x10, 2415919071
fsw f13, 5(x10)
csrrs x18, fflags, x0
fmv.x.w x17, f15
csrrs x14, fflags, x0
fnmadd.s f13, f19, f18, f20, dyn
csrrs x15, fflags, x0
fsgnjn.d f20, f13, f17
csrrs x20, fflags, x0
fcvt.wu.s x13, f20, rdn
csrrs x18, fflags, x0
fence.i
c.andi x13, -11
li x2, 2415919032
c.lwsp x19, 4(sp)
sraw x13, x19, x13
xori x18, x20, -363
li x12, 2415919063
lhu x17, 15(x12)
flt.d x19, f19, f13
csrrs x13, fflags, x0
addw x20, x19, x20
fsgnj.d f14, f18, f14
csrrs x13, fflags, x0
andi x14, x19, 135
binvi x13, x18, 12
c.addi16sp sp, 16
li x19, -1732860433541298333
csrrs x19, mtval, x19
fsgnjx.s f17, f15, f13
csrrs x16, fflags, x0
fli.d f20, 4.0
csrrs x16, fflags, x0
fcvt.wu.d x19, f18, rne
csrrs x15, fflags, x0
remu x16, x16, x17
bexti x19, x17, 15
divw x15, x15, x18
fmin.d f13, f14, f14
csrrs x14, fflags, x0
ctzw x15, x19
c.ebreak
mulw x18, x17, x17
flt.d x20, f13, f17
csrrs x17, fflags, x0
clz x20, x17
sub x17, x17, x15
fsub.d f16, f16, f16, rup
csrrs x20, fflags, x0
fence ir, iow
sraiw x18, x13, 20
fclass.d x15, f18
csrrs x14, fflags, x0
froundnx.s f16, f13, rdn
csrrs x18, fflags, x0
div x17, x20, x14
sraiw x14, x14, 8
li x11, 2415919051
fsd f16, 2(x11)
csrrs x18, fflags, x0
bclri x19, x17, 47
minu x18, x14, x15
andi x16, x13, -324
slli.uw x19, x14, 54
li x11, 2415919037
amomaxu.w.aq x16, x19, (x11)
addiw x17, x14, 215
sh3add.uw x15, x14, x15
addw x15, x13, x18
sraiw x20, x13, 22
fcvt.s.lu f16, x13, rtz
csrrs x14, fflags, x0
li x8, 2415919046
amoand.d.aqrl x20, x18, (x8)
add.uw x13, x19, x15
fsqrt.s f14, f13, rmm
csrrs x19, fflags, x0
divu x20, x16, x20
fcvtmod.w.d x15, f17, rtz
csrrs x15, fflags, x0
fclass.d x15, f14
csrrs x18, fflags, x0
feq.d x16, f20, f16
csrrs x19, fflags, x0
ctzw x16, x15
c.srai x13, 27
sllw x13, x18, x14
fcvt.d.lu f17, x14, rdn
csrrs x18, fflags, x0
c.mv x20, x19
li x9, 2415919059
amomax.d.rl x16, x17, (x9)
sltiu x18, x19, -867
fence.i
flt.s x20, f17, f20
csrrs x15, fflags, x0
li x9, 2415919042
amoadd.w.aqrl x13, x17, (x9)
fcvt.s.l f14, x14, rmm
csrrs x13, fflags, x0
fmv.x.w x19, f18
csrrs x15, fflags, x0
fence.i
cpop x20, x14
c.srai x15, 45
fmv.w.x f17, x19
csrrs x14, fflags, x0
bexti x13, x18, 8
clz x20, x18
fcvt.s.d f16, f19, rtz
csrrs x18, fflags, x0
li x12, 2415919044
fld f14, 7(x12)
csrrs x13, fflags, x0
mul x18, x15, x13
c.andi x15, -20
bexti x16, x14, 56
fltq.s x19, f19, f13
csrrs x17, fflags, x0
li x8, 2415919035
amomax.d.aqrl x14, x16, (x8)
fleq.d x17, f17, f19
csrrs x20, fflags, x0
bclri x18, x20, 54
fleq.s x14, f16, f17
csrrs x13, fflags, x0
li x11, 2415919039
amominu.w.aqrl x13, x14, (x11)
slti x15, x15, -684
c.or x14, x14
bclri x16, x17, 19
orc.b x13, x17
c.subw x14, x14
div x14, x14, x13
li x10, 2415919062
c.lw x14, 8(x10)
mulhu x15, x14, x15
fcvt.l.s x14, f20, rtz
csrrs x20, fflags, x0
flt.s x16, f15, f18
csrrs x13, fflags, x0
bclr x17, x14, x14
mulw x15, x18, x14
binv x16, x13, x13
fnmadd.s f15, f14, f14, f15, dyn
csrrs x17, fflags, x0
fmv.x.w x17, f16
csrrs x18, fflags, x0
slti x17, x20, 58
divu x17, x14, x18
orc.b x13, x13
fcvt.l.s x14, f17, dyn
csrrs x17, fflags, x0
c.mv x15, x13
fence.i
li x11, 2415919048
fsw f20, 1(x11)
csrrs x14, fflags, x0
li x10, 2415919070
lw x20, 14(x10)
fmv.x.d x13, f17
csrrs x20, fflags, x0
c.mv x18, x19
addiw x18, x15, 1207
fleq.d x13, f18, f15
csrrs x16, fflags, x0
fence.tso
fcvt.lu.d x17, f13, dyn
csrrs x19, fflags, x0
slt x14, x15, x20
fsgnjn.d f19, f16, f17
csrrs x16, fflags, x0
li x9, 2415919058
amoadd.w x13, x19, (x9)
fnmsub.s f17, f13, f20, f14, dyn
csrrs x18, fflags, x0
srli x15, x19, 4
bseti x18, x20, 3
andi x13, x19, -1412
li x8, 2415919057
c.sd x13, 16(x8)
li x2, 2415919056
c.swsp x14, 8(sp)
ctz x17, x14
fence o, o
sra x15, x18, x16
fsgnjn.s f13, f13, f16
csrrs x14, fflags, x0
fcvt.s.d f17, f15, rdn
csrrs x18, fflags, x0
feq.s x20, f15, f17
csrrs x19, fflags, x0
fdiv.d f19, f19, f19, dyn
csrrs x17, fflags, x0
srai x15, x16, 37
fltq.s x14, f19, f20
csrrs x20, fflags, x0
li x18, 6912060792174115737
csrrs x17, mscratch, x18
bexti x15, x17, 22
lui x16, 802816
fcvt.lu.d x17, f14, rup
csrrs x17, fflags, x0
addi x18, x18, -1571
mulhu x13, x14, x20
srli x15, x15, 16
li x10, 2415919055
amomaxu.d.aq x20, x19, (x10)
divw x17, x14, x17
or x15, x19, x14
fence irw, i
csrrwi x14, dpc, 9
fmsub.d f14, f18, f15, f18, rmm
csrrs x17, fflags, x0
bclr x13, x19, x17
fcvt.s.w f16, x20, dyn
csrrs x14, fflags, x0
fsgnjn.d f13, f15, f20
csrrs x16, fflags, x0
max x17, x15, x13
fsgnjn.s f18, f17, f14
csrrs x20, fflags, x0
li x11, 2415919049
amoadd.d.rl x14, x14, (x11)
addw x15, x17, x19
fltq.d x13, f20, f14
csrrs x18, fflags, x0
fmax.d f18, f17, f14
csrrs x18, fflags, x0
min x15, x17, x16
li x10, 2415919057
amoor.w.rl x14, x15, (x10)
fminm.s f20, f19, f13
csrrs x16, fflags, x0
feq.s x19, f13, f14
csrrs x15, fflags, x0
sraiw x14, x18, 0
fmaxm.d f14, f16, f19
csrrs x13, fflags, x0
divw x19, x15, x16
fle.d x18, f16, f18
csrrs x13, fflags, x0
sra x19, x16, x16
li x12, 2415919040
lw x16, 15(x12)
c.nop
li x9, 2415919046
sd x18, 15(x9)
c.srai x15, 56
c.nop
fmin.s f17, f15, f19
csrrs x14, fflags, x0
fmsub.s f15, f19, f18, f15, rdn
csrrs x17, fflags, x0
fcvt.d.w f20, x20
csrrs x16, fflags, x0
fsgnj.d f19, f19, f14
csrrs x13, fflags, x0
fnmadd.d f20, f14, f16, f18, rup
csrrs x17, fflags, x0
c.addi16sp sp, 16
li x12, 2415919041
amominu.d.rl x18, x14, (x12)
fcvt.d.lu f16, x20, rdn
csrrs x19, fflags, x0
fcvt.s.wu f15, x16, rdn
csrrs x18, fflags, x0
li x10, 2415919058
lw x18, 4(x10)
fltq.d x20, f17, f16
csrrs x16, fflags, x0
fle.s x13, f18, f14
csrrs x15, fflags, x0
fmin.s f13, f14, f19
csrrs x14, fflags, x0
max x20, x13, x17
fcvt.d.l f19, x14, rmm
csrrs x20, fflags, x0
sh3add x13, x14, x16
fcvt.s.d f20, f18, dyn
csrrs x20, fflags, x0
fleq.d x17, f15, f20
csrrs x19, fflags, x0
li x12, 2415919071
amominu.d.rl x16, x18, (x12)
sh1add x20, x17, x18
fence.i
srai x14, x17, 50
min x18, x13, x20
binv x19, x19, x19
clz x18, x17
sh1add x18, x20, x15
feq.d x13, f20, f16
csrrs x17, fflags, x0
c.subw x13, x14
bclr x16, x18, x19
fli.s f13, 0.5
csrrs x16, fflags, x0
li x9, 2415919059
lh x18, 16(x9)
li x9, 2415919034
amoswap.d x18, x15, (x9)
fsqrt.d f19, f13, dyn
csrrs x15, fflags, x0
li x10, 2415919065
amomin.d.aqrl x16, x16, (x10)
binvi x20, x17, 38
li x10, 2415919056
amoor.d.rl x17, x19, (x10)
mul x13, x20, x17
divuw x16, x13, x16
cpop x20, x14
orc.b x17, x20
fmsub.d f16, f14, f20, f15, rmm
csrrs x15, fflags, x0
slt x19, x13, x15
fsgnjx.d f15, f14, f17
csrrs x15, fflags, x0
and x19, x14, x13
c.andi x15, 12
fmul.s f16, f16, f17, rtz
csrrs x18, fflags, x0
srl x19, x19, x19
c.and x14, x14
ctz x16, x16
li x11, 2415919039
amomin.w.aqrl x19, x15, (x11)
c.xor x13, x14
c.slli x17, 30
c.or x14, x14
addw x13, x16, x14
feq.d x16, f13, f14
csrrs x13, fflags, x0
fnmsub.d f18, f19, f20, f20, dyn
csrrs x20, fflags, x0
sh3add x17, x18, x18
li x11, 2415919050
amomin.w.rl x18, x17, (x11)
c.slli x14, 47
sh1add x16, x20, x17
fmul.d f15, f19, f14, rdn
csrrs x16, fflags, x0
binv x16, x13, x20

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