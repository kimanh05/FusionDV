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
li x13, 0x7ac0f81f842775d4
li x14, 0x5eba3c36ef2ab079
li x15, 0x637a182882536153
li x16, 0x3119586f483c0f9e
li x17, 0x49831aeea39255ef
li x18, 0x801df76cc08bcc4d
li x19, 0xe3db6243089c6f87
li x20, 0xb6d426c7fc889d4
li x8, 0x6f1110314f905f3a
fmv.d.x f13, x8
li x8, 0xc51b97d2c06dfcfd
fmv.d.x f14, x8
li x8, 0x30e9dfe152ce25c7
fmv.d.x f15, x8
li x8, 0x91e69e1ca33e4a6c
fmv.d.x f16, x8
li x8, 0x3539646c6508bcd2
fmv.d.x f17, x8
li x8, 0xfb02ec72d07829d
fmv.d.x f18, x8
li x8, 0xc041790cfb365d97
fmv.d.x f19, x8
li x8, 0x9932a11486626fcb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe160f23b6926c46f
sd x10, 0(x9)
li x10, 0xdfc6455ab07b4928
sd x10, 8(x9)
li x10, 0x767abdb8e0907e84
sd x10, 16(x9)
li x10, 0x1e567645615d3f8
sd x10, 24(x9)
li x10, 0x87aa57403a65cfaf
sd x10, 32(x9)
li x10, 0xc2e2aef77c9a5cb2
sd x10, 40(x9)
li x10, 0xf5f62cf3c2cc2306
sd x10, 48(x9)
li x10, 0x182c23385a4070b6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fnmsub.s f20, f18, f17, f15, rtz
csrrs x19, fflags, x0
fminm.d f15, f15, f18
csrrs x18, fflags, x0
remw x15, x19, x15
li x10, 2415919047
amoxor.w.aq x15, x18, (x10)
addi x15, x15, -1913
fdiv.d f19, f20, f20, rdn
csrrs x14, fflags, x0
andi x14, x19, -1170
fmadd.d f19, f16, f15, f13, rmm
csrrs x13, fflags, x0
li x12, 2415919064
lhu x20, 4(x12)
c.and x15, x13
li x14, -7826600892821357862
csrrc x15, mtval, x14
fence.i
sh2add.uw x19, x18, x17
fcvt.w.s x17, f17, dyn
csrrs x17, fflags, x0
fnmadd.d f13, f19, f15, f14, rtz
csrrs x17, fflags, x0
li x9, 2415919041
amoswap.d x20, x20, (x9)
divu x13, x18, x16
fmul.s f17, f16, f19, rtz
csrrs x17, fflags, x0
cpop x20, x15
feq.s x18, f16, f13
csrrs x19, fflags, x0
li x11, 2415919043
amomax.d.rl x16, x18, (x11)
divw x20, x19, x18
fsqrt.d f13, f17, dyn
csrrs x17, fflags, x0
and x17, x17, x16
fsqrt.s f18, f20, rne
csrrs x20, fflags, x0
fmsub.s f16, f16, f17, f19, rdn
csrrs x13, fflags, x0
fleq.s x13, f20, f14
csrrs x15, fflags, x0
fcvt.d.wu f13, x15
csrrs x20, fflags, x0
csrrci x20, dpc, 13
c.addi x14, 5
fclass.d x14, f15
csrrs x13, fflags, x0
fmsub.s f19, f14, f18, f17, dyn
csrrs x18, fflags, x0
li x10, 2415919046
fld f13, 2(x10)
csrrs x13, fflags, x0
fence.i
feq.s x15, f16, f20
csrrs x16, fflags, x0
fcvt.s.lu f17, x15, dyn
csrrs x17, fflags, x0
sext.h x14, x19
fcvt.d.lu f13, x15, rne
csrrs x18, fflags, x0
fcvt.l.s x18, f13, rtz
csrrs x20, fflags, x0
fli.d f17, 0x1.0p-7
csrrs x19, fflags, x0
li x9, 2415919047
amoadd.d.rl x20, x19, (x9)
fence.i
slli x13, x16, 26
lui x15, 114688
fsgnj.d f15, f20, f20
csrrs x18, fflags, x0
li x8, 2415919070
lh x15, 0(x8)
li x12, 2415919063
amoswap.w.rl x17, x18, (x12)
c.addiw x16, 18
andi x16, x15, 1375
sll x18, x18, x13
fdiv.d f13, f13, f14, rmm
csrrs x13, fflags, x0
fcvtmod.w.d x18, f20, rtz
csrrs x14, fflags, x0
fence.tso
li x11, 2415919049
amominu.w.aq x15, x19, (x11)
mulh x16, x14, x15
c.srai x15, 46
srai x20, x15, 27
li x9, 2415919048
c.sd x14, 16(x9)
binvi x13, x13, 58
remw x15, x15, x20
fsgnjn.s f17, f14, f19
csrrs x18, fflags, x0
fdiv.s f18, f19, f15, rtz
csrrs x20, fflags, x0
li x12, 2415919060
sd x18, 14(x12)
fsgnj.d f19, f15, f20
csrrs x19, fflags, x0
slli x13, x16, 33
remu x18, x13, x17
sub x14, x20, x19
fcvtmod.w.d x20, f18, rtz
csrrs x18, fflags, x0
froundnx.d f13, f15, dyn
csrrs x16, fflags, x0
fdiv.d f16, f13, f14, dyn
csrrs x17, fflags, x0
fmv.x.w x20, f13
csrrs x20, fflags, x0
li x9, 2415919056
c.sw x14, 8(x9)
c.sub x13, x15
sh2add x14, x17, x18
c.srai x15, 18
c.li x16, 8
sh3add.uw x19, x13, x13
remu x13, x19, x19
fcvtmod.w.d x16, f16, rtz
csrrs x16, fflags, x0
fcvt.d.lu f14, x18, dyn
csrrs x18, fflags, x0
fcvt.s.l f14, x15, dyn
csrrs x19, fflags, x0
c.addi x20, -11
fnmadd.s f14, f20, f18, f20, rne
csrrs x14, fflags, x0
li x10, 2415919069
c.sw x13, 16(x10)
fsgnjn.d f18, f20, f17
csrrs x14, fflags, x0
fsub.d f18, f20, f16, rup
csrrs x20, fflags, x0
bexti x19, x14, 9
rem x13, x13, x15
c.add x13, x14
li x9, 2415919070
amoxor.w.aq x16, x17, (x9)
c.srai x14, 35
li x12, 2415919049
amomax.w.aq x13, x15, (x12)
li x11, 2415919042
amomaxu.w.aqrl x19, x19, (x11)
add x19, x17, x20
fcvt.s.l f14, x14, rup
csrrs x19, fflags, x0
li x12, 2415919041
amominu.d.aqrl x14, x18, (x12)
cpop x18, x20
li x10, 2415919058
sb x14, 0(x10)
fcvt.s.lu f20, x19, dyn
csrrs x15, fflags, x0
fround.s f19, f19, rmm
csrrs x18, fflags, x0
fmin.s f17, f16, f18
csrrs x15, fflags, x0
orc.b x16, x13
li x10, 2415919040
amominu.d.rl x13, x20, (x10)
li x11, 2415919044
amomaxu.d.rl x19, x19, (x11)
sub x17, x20, x20
froundnx.d f19, f20, rtz
csrrs x20, fflags, x0
remw x19, x17, x16
fmsub.d f17, f17, f13, f14, rup
csrrs x13, fflags, x0
fence orw, orw
bset x13, x15, x20
binvi x16, x18, 46
bexti x19, x13, 21
sh1add x18, x18, x14
addi x13, x20, 2025
fence.i
li x9, 2415919048
lbu x16, 2(x9)
c.add x17, x17
c.li x17, 16
fmv.x.d x17, f19
csrrs x14, fflags, x0
fsub.d f15, f16, f15, rdn
csrrs x19, fflags, x0
divu x16, x19, x16
bexti x17, x13, 50
fmul.d f14, f19, f13, rne
csrrs x18, fflags, x0
fminm.s f15, f19, f15
csrrs x14, fflags, x0
maxu x17, x14, x16
addi x16, x19, 1125
li x12, 2415919040
amoand.d.rl x19, x20, (x12)
binvi x17, x17, 42
slli x15, x17, 44
fdiv.d f19, f17, f19, rup
csrrs x13, fflags, x0
li x9, 2415919058
lhu x15, 5(x9)
sll x20, x15, x16
li x2, 2415919040
c.ldsp x15, 8(sp)
bclri x20, x15, 42
li x12, 2415919062
c.sd x15, 0(x12)
fmin.d f19, f16, f15
csrrs x15, fflags, x0
fsqrt.d f17, f16, dyn
csrrs x16, fflags, x0
fcvt.lu.s x20, f18, dyn
csrrs x14, fflags, x0
li x8, 2415919043
lb x16, 11(x8)
fmax.d f16, f15, f15
csrrs x19, fflags, x0
fcvt.s.lu f16, x14, rdn
csrrs x18, fflags, x0
fmul.s f14, f14, f17, rup
csrrs x13, fflags, x0
fsgnj.d f17, f14, f18
csrrs x19, fflags, x0
minu x16, x18, x16
minu x14, x19, x17
mul x16, x19, x13
bset x15, x16, x16
fmin.d f19, f17, f16
csrrs x19, fflags, x0
sraw x17, x20, x16
sltiu x17, x19, 1554
fcvt.w.d x16, f16, rup
csrrs x19, fflags, x0
addw x19, x15, x13
cpopw x18, x18
slliw x16, x18, 5
li x10, 2415919034
lw x17, 7(x10)
sllw x20, x17, x15
li x8, 2415919032
lw x14, 16(x8)
slli x16, x15, 7
c.addiw x13, 16
remuw x17, x20, x15
fnmsub.s f19, f14, f15, f18, dyn
csrrs x18, fflags, x0
li x2, 2415919057
c.swsp x17, 16(sp)
li x8, 2415919065
ld x18, 12(x8)
bset x20, x13, x16
srlw x16, x15, x14
addiw x14, x19, -1448
addiw x17, x18, -1680
fence.i
li x2, 2415919043
c.lwsp x18, 16(sp)
li x2, 2415919047
c.sdsp x18, 16(sp)
fnmsub.d f15, f20, f19, f16, dyn
csrrs x16, fflags, x0
li x9, 2415919055
lw x15, 10(x9)
fadd.d f15, f13, f18, rne
csrrs x14, fflags, x0
fmv.w.x f19, x20
csrrs x18, fflags, x0
li x10, 2415919053
amoadd.d x18, x16, (x10)
csrrsi x17, fflags, 22
srl x16, x13, x16
fence io, r
slti x17, x17, -16
c.srai x15, 41
sraiw x20, x13, 5
li x8, 2415919053
amoxor.d.aqrl x16, x13, (x8)
cpop x13, x15
fmax.s f20, f18, f19
csrrs x17, fflags, x0
li x9, 2415919067
amomax.w x16, x14, (x9)
fsqrt.d f16, f14, rup
csrrs x18, fflags, x0
fclass.s x14, f16
csrrs x15, fflags, x0
srlw x13, x18, x19
fltq.s x15, f14, f16
csrrs x14, fflags, x0
fmv.w.x f18, x13
csrrs x13, fflags, x0
li x10, 2415919067
amomaxu.d x15, x15, (x10)
fmax.d f13, f17, f19
csrrs x18, fflags, x0
fcvt.d.lu f20, x18, dyn
csrrs x18, fflags, x0
c.addi16sp sp, 16
flt.s x15, f20, f16
csrrs x17, fflags, x0
fclass.d x17, f20
csrrs x13, fflags, x0
li x17, -2618175719592968299
csrrc x15, cycle, x17
li x12, 2415919049
amoxor.d.aq x14, x15, (x12)
bclr x16, x20, x16
clz x18, x19
fmsub.d f17, f18, f15, f17, dyn
csrrs x15, fflags, x0
sraw x20, x18, x20
fli.s f20, 0x1.0p-15
csrrs x16, fflags, x0
fminm.s f14, f20, f17
csrrs x18, fflags, x0
fmadd.s f18, f20, f14, f15, rmm
csrrs x15, fflags, x0
li x9, 2415919072
lwu x19, 7(x9)
sh2add.uw x13, x19, x13
remuw x18, x15, x20
fcvt.lu.s x13, f14, rne
csrrs x14, fflags, x0
fminm.d f17, f14, f17
csrrs x20, fflags, x0
maxu x13, x17, x17
remu x19, x13, x13
orc.b x15, x13
remw x17, x16, x15
xor x17, x20, x16
fcvt.d.w f16, x16
csrrs x18, fflags, x0
li x9, 2415919046
amoxor.d x17, x19, (x9)
li x8, 2415919034
c.lw x13, 8(x8)
li x9, 2415919064
sw x20, 15(x9)
fence.i
feq.s x18, f14, f14
csrrs x17, fflags, x0
li x12, 2415919069
amominu.d x15, x20, (x12)
fnmadd.s f13, f20, f20, f19, rtz
csrrs x14, fflags, x0
lui x14, 659456
li x2, 2415919046
c.sdsp x15, 0(sp)
lui x17, 360448
fsgnjx.s f13, f13, f16
csrrs x13, fflags, x0
binv x15, x13, x19
rem x17, x19, x19
li x9, 2415919055
c.ld x13, 8(x9)
froundnx.s f16, f20, rmm
csrrs x20, fflags, x0
fcvt.w.s x14, f20, dyn
csrrs x15, fflags, x0
binvi x16, x15, 16
fround.d f15, f15, dyn
csrrs x13, fflags, x0
fence.i
fmadd.d f15, f19, f19, f14, rne
csrrs x17, fflags, x0
addi x13, x13, -337
fmax.s f15, f14, f13
csrrs x14, fflags, x0
sltiu x19, x17, -593
clz x16, x16
c.sub x15, x14
fmin.d f16, f17, f20
csrrs x16, fflags, x0
fadd.d f14, f20, f19, rne
csrrs x13, fflags, x0
li x8, 2415919033
sh x19, 6(x8)
li x8, 2415919056
c.ld x14, 0(x8)
fence iow, orw
li x8, 2415919065
amoor.d.rl x19, x14, (x8)
fleq.d x13, f14, f17
csrrs x18, fflags, x0
c.andi x14, 10
li x16, 9111692430977744412
csrrw x20, mscratch, x16
c.addw x15, x13
li x12, 2415919033
c.lw x14, 12(x12)
c.addw x14, x13
fadd.s f13, f17, f19, dyn
csrrs x13, fflags, x0
li x11, 2415919066
amoxor.w.aq x14, x18, (x11)
fleq.s x17, f20, f15
csrrs x17, fflags, x0
li x2, 2415919041
c.swsp x20, 8(sp)
li x12, 2415919068
amomin.w x15, x17, (x12)
and x13, x16, x15
fsgnjx.d f16, f16, f20
csrrs x16, fflags, x0
c.srai x14, 3
li x8, 2415919062
lbu x20, 13(x8)
bseti x19, x19, 29
fcvt.w.d x20, f15, rtz
csrrs x16, fflags, x0
or x18, x20, x18
fence.i
sltu x19, x20, x14
li x11, 2415919057
lbu x14, 8(x11)
fcvt.w.s x16, f20, dyn
csrrs x13, fflags, x0
fence.i
fltq.s x18, f20, f13
csrrs x14, fflags, x0
fmul.d f19, f16, f13, dyn
csrrs x14, fflags, x0
fence.i
remu x14, x20, x17
fsgnjn.s f14, f16, f18
csrrs x16, fflags, x0
c.addw x15, x13
cpop x15, x13
maxu x16, x17, x14
fminm.d f15, f13, f18
csrrs x18, fflags, x0
fmul.s f15, f13, f14, rdn
csrrs x16, fflags, x0
li x8, 2415919057
amomin.d.aq x18, x18, (x8)
c.srli x14, 38
fle.d x20, f14, f13
csrrs x16, fflags, x0
fsgnjn.s f17, f14, f19
csrrs x13, fflags, x0
c.addw x13, x15
binvi x19, x20, 52
slt x14, x17, x13
fcvt.d.l f17, x13, dyn
csrrs x15, fflags, x0
c.addi x17, 30
sra x18, x15, x18
srai x16, x15, 32
csrrwi x15, mscratch, 16
fcvt.s.l f18, x18, rtz
csrrs x14, fflags, x0
fli.s f18, 65536.0
csrrs x18, fflags, x0
divu x18, x13, x13
fcvt.s.wu f14, x14, rdn
csrrs x16, fflags, x0
sltiu x14, x13, 647
fcvt.s.l f16, x14, rne
csrrs x18, fflags, x0
fnmsub.s f13, f19, f18, f19, dyn
csrrs x13, fflags, x0
c.subw x14, x13
add x20, x20, x15
li x10, 2415919055
amoand.w.rl x17, x19, (x10)
fence.i
slt x18, x18, x19
li x8, 2415919041
amoadd.w.aq x17, x14, (x8)
fcvt.s.w f20, x15, dyn
csrrs x18, fflags, x0
fmin.s f15, f17, f13
csrrs x15, fflags, x0
c.lui x16, 0x1d
fcvt.s.d f20, f19, dyn
csrrs x20, fflags, x0
c.andi x14, -2
csrrci x20, cycle, 9
sh2add x15, x18, x19
ctz x13, x18
li x2, 2415919064
c.swsp x13, 12(sp)
fltq.d x16, f13, f17
csrrs x14, fflags, x0
bext x19, x13, x13
fence.i
csrrci x15, mscratch, 22
fmul.s f20, f17, f15, rmm
csrrs x15, fflags, x0
minu x13, x19, x14
fence.i
fmax.s f13, f15, f13
csrrs x18, fflags, x0
fsub.d f19, f13, f20, dyn
csrrs x20, fflags, x0
li x11, 2415919061
amoand.w.aq x13, x19, (x11)
addiw x14, x20, -584
srai x14, x16, 1
li x8, 2415919052
amominu.w.aqrl x13, x16, (x8)
fleq.s x20, f17, f14
csrrs x16, fflags, x0
bclri x15, x19, 12
fli.d f19, -1.0
csrrs x17, fflags, x0
mulw x16, x20, x19
fence.i
c.addi16sp sp, 16
slt x14, x20, x16
fsub.s f17, f18, f15, rne
csrrs x19, fflags, x0
sll x16, x20, x15
flt.d x15, f14, f14
csrrs x19, fflags, x0
li x10, 2415919070
amomin.d.rl x13, x16, (x10)
fcvt.wu.s x17, f14, rmm
csrrs x18, fflags, x0
slli.uw x20, x18, 12
sraiw x17, x19, 16
fclass.d x17, f18
csrrs x14, fflags, x0
fmul.d f13, f13, f17, dyn
csrrs x19, fflags, x0
li x9, 2415919048
c.ld x13, 8(x9)
fadd.s f16, f15, f13, rmm
csrrs x19, fflags, x0
srl x16, x17, x16
fmin.d f18, f20, f17
csrrs x13, fflags, x0
remw x20, x14, x16
fmv.x.d x19, f18
csrrs x15, fflags, x0
fround.s f16, f18, dyn
csrrs x20, fflags, x0
li x8, 2415919038
amoadd.d x17, x13, (x8)
fnmadd.d f14, f19, f17, f16, rne
csrrs x14, fflags, x0
li x12, 2415919071
lbu x19, 14(x12)
bext x16, x17, x14
fli.d f13, 256.0
csrrs x16, fflags, x0
li x2, 2415919052
c.ldsp x20, 8(sp)
li x11, 2415919070
amoxor.w.aq x16, x14, (x11)
li x2, 2415919059
c.sdsp x14, 0(sp)
fcvt.wu.d x14, f19, rne
csrrs x13, fflags, x0
li x12, 2415919070
amoswap.w.aqrl x20, x13, (x12)
li x11, 2415919045
amoor.w.aqrl x16, x14, (x11)
clz x19, x15
orc.b x19, x19
li x12, 2415919045
amoswap.w.aq x20, x19, (x12)
remw x13, x13, x15
sh1add.uw x16, x19, x14
fcvt.lu.d x13, f18, rtz
csrrs x16, fflags, x0
c.ebreak
fmv.x.d x14, f18
csrrs x18, fflags, x0
c.li x16, -21
fclass.d x19, f14
csrrs x18, fflags, x0
fli.d f13, 1.0
csrrs x19, fflags, x0
fcvt.l.d x15, f17, rup
csrrs x20, fflags, x0
li x10, 2415919055
amoswap.w x15, x19, (x10)
max x16, x15, x14
fadd.d f15, f16, f19, dyn
csrrs x15, fflags, x0
c.slli x17, 48
li x12, 2415919070
lhu x17, 6(x12)
c.or x14, x13
fence.i
sllw x16, x14, x15
sh2add x20, x20, x14
fmv.w.x f20, x15
csrrs x14, fflags, x0
andi x15, x18, 1950
fdiv.s f20, f17, f16, dyn
csrrs x18, fflags, x0
clzw x19, x14
li x9, 2415919069
amoadd.d.aqrl x19, x17, (x9)
li x10, 2415919064
amoswap.d.aqrl x13, x18, (x10)
maxu x20, x13, x20
li x2, 2415919042
c.lwsp x15, 12(sp)
fltq.d x18, f19, f18
csrrs x16, fflags, x0
fmaxm.d f16, f18, f20
csrrs x14, fflags, x0
c.add x18, x17
fdiv.d f15, f19, f17, rtz
csrrs x15, fflags, x0
fleq.d x14, f15, f16
csrrs x16, fflags, x0
fmv.w.x f15, x18
csrrs x20, fflags, x0
c.or x13, x14
li x10, 2415919038
amominu.w.aq x19, x18, (x10)
fli.d f13, 0.25
csrrs x19, fflags, x0
fcvt.l.s x14, f20, dyn
csrrs x16, fflags, x0
fnmsub.d f16, f15, f14, f17, dyn
csrrs x16, fflags, x0
fcvt.lu.d x13, f17, rne
csrrs x19, fflags, x0
slliw x15, x19, 7
li x11, 2415919051
amomaxu.d.rl x14, x17, (x11)
fcvt.d.s f17, f20
csrrs x15, fflags, x0
srlw x20, x13, x16
fcvt.w.s x13, f18, rne
csrrs x13, fflags, x0
li x8, 2415919044
flw f20, 4(x8)
csrrs x16, fflags, x0
clz x14, x16
fence.tso
sub x17, x19, x14
li x11, 2415919053
c.sw x14, 0(x11)
fence.i
add x20, x13, x13
fcvt.l.s x20, f20, dyn
csrrs x14, fflags, x0
fcvt.d.wu f17, x16
csrrs x16, fflags, x0
bseti x14, x18, 24
c.add x20, x18
fmsub.d f14, f14, f17, f14, dyn
csrrs x16, fflags, x0
fmax.s f18, f14, f14
csrrs x14, fflags, x0
c.subw x14, x14
li x11, 2415919046
amoxor.w x19, x17, (x11)
c.xor x14, x15
sltu x19, x19, x19
min x16, x16, x13
cpopw x13, x15
li x12, 2415919040
sd x16, 15(x12)
li x9, 2415919049
lwu x18, 12(x9)
sllw x17, x18, x15
li x9, 2415919069
lbu x16, 0(x9)
clz x19, x16
sh2add x17, x20, x16
sh3add.uw x20, x15, x16
froundnx.d f17, f13, dyn
csrrs x13, fflags, x0
bseti x13, x13, 63
li x12, 2415919071
c.sd x13, 16(x12)
fle.s x14, f18, f19
csrrs x17, fflags, x0
c.srli x14, 23
li x8, 2415919048
amoswap.w.rl x17, x17, (x8)
sh1add.uw x14, x19, x18
fsub.s f14, f18, f14, rmm
csrrs x15, fflags, x0
fcvt.l.d x18, f16, dyn
csrrs x14, fflags, x0
divu x17, x16, x19
rem x17, x13, x17
mulw x15, x19, x18
li x8, 2415919068
c.lw x14, 8(x8)
add x20, x14, x20
fdiv.d f16, f17, f16, rne
csrrs x17, fflags, x0
fli.s f20, 0x1.0p-15
csrrs x17, fflags, x0
fmadd.d f15, f15, f19, f17, rtz
csrrs x13, fflags, x0
fmul.s f15, f20, f18, rmm
csrrs x15, fflags, x0
fle.s x18, f16, f17
csrrs x15, fflags, x0
fcvt.s.w f16, x17, dyn
csrrs x16, fflags, x0
li x9, 2415919071
sh x19, 2(x9)
sll x13, x16, x14
slli x13, x20, 42
mulhu x13, x13, x14
c.mv x15, x19
slli.uw x18, x19, 52
minu x19, x18, x17
fltq.s x13, f18, f16
csrrs x13, fflags, x0
c.and x14, x15
li x10, 2415919051
sd x17, 0(x10)
fsgnj.d f18, f19, f13
csrrs x18, fflags, x0
clzw x16, x15
ori x13, x14, -827
li x8, 2415919033
fsw f18, 4(x8)
csrrs x18, fflags, x0
fli.s f16, 0.5
csrrs x14, fflags, x0
xori x15, x20, 1543
c.ebreak
mulhsu x13, x13, x18
c.add x13, x18
csrrsi x20, cycle, 24
fcvt.d.wu f18, x18
csrrs x17, fflags, x0
lui x19, 770048
li x9, 2415919039
amomaxu.w x14, x19, (x9)
sllw x18, x19, x17
c.addiw x13, -10
li x2, 2415919067
c.lwsp x17, 8(sp)
fcvt.l.s x18, f15, dyn
csrrs x16, fflags, x0
fcvt.w.d x19, f18, dyn
csrrs x20, fflags, x0
rem x19, x15, x15
fltq.s x14, f17, f19
csrrs x17, fflags, x0
fle.d x15, f14, f18
csrrs x16, fflags, x0
fround.s f17, f17, rtz
csrrs x15, fflags, x0
sh1add x20, x20, x16
fence.i
fcvt.s.d f20, f15, dyn
csrrs x14, fflags, x0
fle.s x14, f15, f19
csrrs x20, fflags, x0
fmin.s f16, f17, f15
csrrs x13, fflags, x0
sll x18, x14, x15
fmaxm.s f17, f19, f15
csrrs x16, fflags, x0
li x12, 2415919054
lwu x20, 12(x12)
add.uw x19, x18, x17
sll x18, x18, x16
sh2add.uw x19, x19, x17
slliw x17, x16, 5
c.li x14, 21
fcvt.lu.d x14, f19, rmm
csrrs x15, fflags, x0
li x9, 2415919040
lbu x13, 1(x9)
fleq.d x20, f15, f20
csrrs x19, fflags, x0
srliw x18, x14, 20
flt.d x14, f14, f20
csrrs x19, fflags, x0
fdiv.d f13, f15, f13, rup
csrrs x17, fflags, x0
bseti x18, x20, 42
fsgnjn.d f13, f16, f16
csrrs x20, fflags, x0
fcvt.d.s f16, f16
csrrs x17, fflags, x0
rem x20, x14, x20
srliw x13, x19, 6
add.uw x13, x13, x19
c.add x16, x19
sh1add.uw x17, x19, x16
fcvt.s.l f14, x18, rne
csrrs x19, fflags, x0
ctzw x15, x20
mulhsu x20, x20, x19
fcvt.d.s f17, f16
csrrs x13, fflags, x0
minu x19, x13, x15
srliw x17, x14, 2
li x8, 2415919043
amominu.d x14, x13, (x8)
sext.b x13, x20
fsqrt.d f15, f15, rtz
csrrs x20, fflags, x0
li x8, 2415919046
lhu x13, 16(x8)
li x2, 2415919070
c.ldsp x15, 8(sp)
fcvt.w.d x17, f16, rtz
csrrs x16, fflags, x0
li x9, 2415919064
amoor.w.rl x14, x19, (x9)
fdiv.d f14, f15, f17, rdn
csrrs x14, fflags, x0
xor x15, x17, x19
srai x17, x17, 60
fmul.d f20, f19, f16, dyn
csrrs x20, fflags, x0
li x12, 2415919062
amoxor.w.rl x14, x16, (x12)
mulhsu x20, x19, x20
slliw x18, x20, 0
li x9, 2415919036
lwu x16, 13(x9)
fcvt.lu.s x14, f17, rne
csrrs x13, fflags, x0
feq.s x20, f18, f16
csrrs x16, fflags, x0
fminm.s f15, f17, f16
csrrs x13, fflags, x0
fmax.s f18, f20, f20
csrrs x14, fflags, x0
fmv.x.d x20, f16
csrrs x17, fflags, x0
fltq.d x16, f14, f19
csrrs x20, fflags, x0
slli.uw x18, x18, 59
and x16, x17, x15
bext x16, x16, x19
li x12, 2415919070
fsd f14, 16(x12)
csrrs x17, fflags, x0
li x9, 2415919067
sw x20, 14(x9)
csrrsi x13, frm, 15
li x9, 2415919049
amoor.d.aq x15, x14, (x9)
fnmsub.s f19, f14, f15, f14, dyn
csrrs x20, fflags, x0
slt x13, x13, x19
sext.b x20, x13
li x10, 2415919071
amoxor.d.aqrl x18, x13, (x10)
li x9, 2415919061
c.lw x14, 4(x9)
sext.h x18, x19
srlw x13, x16, x20
li x12, 2415919047
amoor.d x15, x15, (x12)
froundnx.s f16, f20, rtz
csrrs x13, fflags, x0
c.srai x15, 30
fcvt.l.d x17, f20, dyn
csrrs x16, fflags, x0
fltq.d x19, f16, f15
csrrs x18, fflags, x0
add.uw x16, x14, x15
li x12, 2415919069
lwu x16, 9(x12)
li x10, 2415919050
amoswap.d.rl x17, x20, (x10)
fsgnjx.d f14, f15, f16
csrrs x17, fflags, x0
fnmsub.s f17, f15, f13, f17, rtz
csrrs x13, fflags, x0
srlw x14, x20, x13
divuw x18, x19, x14
feq.d x20, f14, f15
csrrs x16, fflags, x0
ori x17, x19, -732
li x10, 2415919036
lbu x16, 16(x10)
mulhsu x14, x14, x17
li x2, 2415919039
c.ldsp x16, 8(sp)
sltu x17, x20, x18
slt x13, x13, x20
slt x17, x14, x20
li x2, 2415919041
c.ldsp x18, 0(sp)
fmv.w.x f20, x19
csrrs x20, fflags, x0
fence.i
fmv.w.x f15, x14
csrrs x15, fflags, x0
sh3add.uw x19, x17, x18
bseti x15, x13, 28
fround.s f14, f15, rmm
csrrs x14, fflags, x0
fle.s x17, f16, f13
csrrs x20, fflags, x0
fmaxm.s f16, f15, f19
csrrs x15, fflags, x0
divw x20, x16, x17
li x12, 2415919051
amominu.w.aqrl x14, x15, (x12)
divu x16, x20, x15
minu x19, x15, x18
li x2, 2415919036
c.lwsp x13, 4(sp)
fminm.d f18, f18, f13
csrrs x17, fflags, x0
sh1add.uw x13, x20, x20
li x2, 2415919052
c.sdsp x19, 8(sp)
minu x18, x15, x16
fcvt.d.w f15, x20
csrrs x18, fflags, x0
fsgnjx.d f14, f17, f14
csrrs x14, fflags, x0
fleq.d x17, f14, f18
csrrs x18, fflags, x0
c.slli x14, 5
c.addw x14, x15
bext x16, x14, x17
xor x15, x15, x14
cpopw x13, x16
fsgnj.d f15, f14, f17
csrrs x14, fflags, x0
feq.s x13, f20, f14
csrrs x15, fflags, x0
remw x15, x19, x18
div x15, x17, x18
li x2, 2415919048
c.swsp x16, 8(sp)
fli.s f13, min
csrrs x18, fflags, x0
minu x18, x17, x20
li x10, 2415919049
fld f16, 0(x10)
csrrs x14, fflags, x0
c.and x14, x15
slli x18, x15, 3
fclass.d x17, f20
csrrs x18, fflags, x0
fcvt.s.wu f17, x13, rne
csrrs x14, fflags, x0
li x9, 2415919059
amomaxu.d.aqrl x13, x13, (x9)
ctz x13, x15
csrrwi x17, fcsr, 21
li x8, 2415919064
lb x20, 11(x8)
maxu x13, x20, x15
li x10, 2415919045
amoadd.d x18, x14, (x10)
li x10, 2415919063
lw x16, 7(x10)
li x11, 2415919051
c.ld x15, 0(x11)
feq.d x17, f20, f17
csrrs x15, fflags, x0
fcvt.w.s x19, f18, rup
csrrs x18, fflags, x0
li x13, -4081768511209833323
csrrc x14, dscratch1, x13
cpop x16, x19
c.addi16sp sp, 16
sll x13, x15, x16
c.addiw x19, -8
fcvt.s.wu f19, x16, rup
csrrs x19, fflags, x0
fcvt.d.wu f20, x15
csrrs x19, fflags, x0
li x11, 2415919059
sd x13, 7(x11)
divu x17, x19, x14
fcvt.s.d f13, f14, rne
csrrs x15, fflags, x0
fle.s x13, f14, f16
csrrs x20, fflags, x0
srai x17, x20, 5
csrrsi x18, fflags, 11
li x8, 2415919042
fld f13, 12(x8)
csrrs x13, fflags, x0
li x12, 2415919033
amoand.w.aq x16, x14, (x12)
add.uw x15, x14, x20
li x12, 2415919057
c.ld x14, 16(x12)
fmin.s f13, f15, f19
csrrs x18, fflags, x0
c.sub x13, x13
c.andi x13, 12
c.mv x14, x13
fmv.x.w x19, f18
csrrs x17, fflags, x0
fsgnjn.s f13, f15, f20
csrrs x20, fflags, x0
addiw x20, x19, 633
divu x18, x13, x18
fsgnjx.s f13, f16, f13
csrrs x15, fflags, x0
fence.i
xor x18, x20, x13
li x12, 2415919071
flw f14, 9(x12)
csrrs x19, fflags, x0
srliw x14, x16, 3
ctz x20, x20
feq.d x18, f13, f20
csrrs x18, fflags, x0
fence.i
ctzw x13, x17
srai x17, x18, 48
mul x15, x16, x16
fdiv.s f17, f16, f20, rne
csrrs x13, fflags, x0
c.addw x14, x13
fleq.s x19, f18, f17
csrrs x19, fflags, x0
sh1add x19, x17, x13
li x10, 2415919061
amoadd.w.aqrl x14, x19, (x10)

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