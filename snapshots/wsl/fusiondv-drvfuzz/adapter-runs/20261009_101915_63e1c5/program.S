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
li x13, 0xfa96e560c306f76
li x14, 0xf478b5eb279b0df8
li x15, 0xde8002e27bff32c8
li x16, 0xd77cefefe20ef252
li x17, 0x1aa23d4fede2402c
li x18, 0xec4b6bd6ab1d6641
li x19, 0xf050eda621b47ca7
li x20, 0xb836f79856381cd5
li x8, 0x5a124fd7850c98c6
fmv.d.x f13, x8
li x8, 0x74a01a3a5c3c3250
fmv.d.x f14, x8
li x8, 0x178ea2a210dd43e2
fmv.d.x f15, x8
li x8, 0x52759520a35e6a40
fmv.d.x f16, x8
li x8, 0xaad482da43f9d851
fmv.d.x f17, x8
li x8, 0xec92f90bc21d46a0
fmv.d.x f18, x8
li x8, 0xe690b7437c8f8225
fmv.d.x f19, x8
li x8, 0x5ee5f931cecef32
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4759e49bcd7de38b
sd x10, 0(x9)
li x10, 0x73286608827e4c44
sd x10, 8(x9)
li x10, 0x80053c17ca3f2810
sd x10, 16(x9)
li x10, 0xbb8f1235999de75b
sd x10, 24(x9)
li x10, 0x20062dd078320e24
sd x10, 32(x9)
li x10, 0x1e0430490a8d49ef
sd x10, 40(x9)
li x10, 0x35a1cd2ed0374ec9
sd x10, 48(x9)
li x10, 0x833bfde3c6d6027b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divw x15, x15, x13
li x11, 2415919041
amoxor.d.rl x16, x16, (x11)
li x10, 2415919034
c.sd x15, 16(x10)
li x8, 2415919059
fsw f19, 7(x8)
csrrs x16, fflags, x0
fcvt.s.d f13, f20, rmm
csrrs x19, fflags, x0
cpop x16, x17
fsgnj.s f14, f15, f18
csrrs x18, fflags, x0
fcvt.d.l f14, x18, dyn
csrrs x17, fflags, x0
fcvt.s.w f13, x13, rdn
csrrs x19, fflags, x0
fcvt.s.wu f16, x14, rdn
csrrs x14, fflags, x0
fli.s f16, 128.0
csrrs x20, fflags, x0
sh1add x16, x14, x18
li x12, 2415919037
ld x15, 10(x12)
li x10, 2415919034
amomax.w.rl x19, x19, (x10)
fcvt.s.l f17, x14, rdn
csrrs x17, fflags, x0
fcvt.lu.d x19, f18, rmm
csrrs x19, fflags, x0
cpop x14, x18
mulhsu x18, x18, x14
minu x17, x18, x18
fleq.s x13, f20, f15
csrrs x17, fflags, x0
fminm.s f18, f14, f17
csrrs x17, fflags, x0
fmax.s f20, f13, f19
csrrs x17, fflags, x0
sh3add x17, x18, x13
fence.i
fle.d x17, f17, f14
csrrs x15, fflags, x0
fcvt.s.lu f19, x16, dyn
csrrs x14, fflags, x0
fence.i
rem x16, x15, x13
bset x13, x14, x18
li x12, 2415919050
c.sd x14, 16(x12)
clz x18, x15
fcvt.s.lu f17, x16, rtz
csrrs x18, fflags, x0
sext.b x20, x16
li x12, 2415919054
lb x16, 12(x12)
binv x15, x13, x20
fcvt.d.lu f13, x19, dyn
csrrs x20, fflags, x0
remu x19, x13, x18
sllw x13, x19, x20
fnmadd.s f13, f18, f16, f16, dyn
csrrs x13, fflags, x0
li x9, 2415919045
sb x17, 11(x9)
c.and x14, x14
li x10, 2415919050
amomin.d.aqrl x20, x19, (x10)
cpopw x15, x16
sh3add.uw x13, x15, x16
csrrsi x19, dscratch1, 20
sraw x13, x19, x16
fround.s f15, f15, rmm
csrrs x14, fflags, x0
rem x16, x18, x14
mulhsu x15, x16, x18
mulhu x18, x15, x17
fltq.s x13, f18, f13
csrrs x16, fflags, x0
li x8, 2415919052
sd x18, 10(x8)
slti x14, x15, -2045
c.addi x15, -28
rem x18, x13, x14
li x2, 2415919036
c.sdsp x20, 8(sp)
slti x19, x18, 113
fnmadd.d f15, f20, f14, f18, dyn
csrrs x20, fflags, x0
fnmsub.s f20, f20, f20, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919033
sd x14, 6(x10)
fcvtmod.w.d x20, f19, rtz
csrrs x13, fflags, x0
addw x17, x17, x17
fcvtmod.w.d x20, f19, rtz
csrrs x16, fflags, x0
c.srli x13, 2
xori x19, x13, 1786
ori x16, x20, 838
lui x14, 466944
fdiv.d f14, f14, f17, rne
csrrs x14, fflags, x0
li x2, 2415919072
c.ldsp x17, 16(sp)
sltu x18, x16, x18
ori x20, x17, 199
fleq.d x15, f17, f15
csrrs x18, fflags, x0
sltiu x19, x17, -1081
srai x19, x17, 38
feq.d x15, f19, f15
csrrs x13, fflags, x0
c.lui x17, 0xffff2
maxu x18, x18, x15
c.subw x15, x14
remu x19, x17, x17
li x12, 2415919064
fsd f14, 15(x12)
csrrs x19, fflags, x0
feq.s x18, f14, f20
csrrs x19, fflags, x0
fsgnjn.s f17, f17, f18
csrrs x18, fflags, x0
remuw x16, x20, x17
c.srai x13, 16
lui x19, 741376
c.add x19, x20
sh1add.uw x18, x14, x20
fsqrt.d f17, f19, dyn
csrrs x15, fflags, x0
fmin.s f16, f13, f18
csrrs x16, fflags, x0
fcvt.d.lu f16, x16, dyn
csrrs x14, fflags, x0
feq.d x19, f13, f16
csrrs x14, fflags, x0
fcvt.d.w f20, x15
csrrs x19, fflags, x0
feq.s x18, f16, f13
csrrs x17, fflags, x0
li x9, 2415919046
sb x14, 6(x9)
c.srai x14, 38
li x2, 2415919050
c.lwsp x19, 12(sp)
ori x16, x16, -1435
fmul.s f18, f14, f19, dyn
csrrs x14, fflags, x0
li x8, 2415919065
c.sw x15, 4(x8)
c.addi x13, -29
fsgnjn.d f16, f20, f15
csrrs x18, fflags, x0
fleq.s x18, f15, f18
csrrs x18, fflags, x0
li x10, 2415919035
flw f16, 13(x10)
csrrs x15, fflags, x0
fcvt.s.wu f19, x15, dyn
csrrs x15, fflags, x0
fcvt.d.l f14, x14, rup
csrrs x16, fflags, x0
li x12, 2415919057
amoswap.w.rl x14, x20, (x12)
fle.d x13, f20, f14
csrrs x18, fflags, x0
fleq.d x15, f17, f17
csrrs x20, fflags, x0
cpopw x13, x20
xor x15, x16, x18
fence iw, o
fcvt.d.s f18, f19
csrrs x14, fflags, x0
subw x18, x14, x19
cpop x14, x17
c.lui x16, 0x5
li x2, 2415919045
c.swsp x19, 0(sp)
sltiu x16, x13, 1983
fmul.d f15, f20, f13, rne
csrrs x15, fflags, x0
div x17, x18, x13
li x11, 2415919053
c.sw x14, 12(x11)
li x10, 2415919040
amoxor.w x20, x18, (x10)
ctzw x18, x13
li x11, 2415919037
amomin.w x20, x17, (x11)
xori x17, x14, 350
fmin.d f15, f16, f15
csrrs x17, fflags, x0
fli.d f13, 1.5
csrrs x20, fflags, x0
srl x15, x14, x20
fcvt.s.w f14, x16, dyn
csrrs x18, fflags, x0
c.addi16sp sp, 16
bseti x20, x15, 28
fmul.d f13, f18, f18, dyn
csrrs x14, fflags, x0
xor x14, x18, x19
fence.i
fmv.w.x f16, x17
csrrs x17, fflags, x0
slt x19, x13, x15
remu x16, x20, x14
mulhsu x14, x19, x16
fdiv.d f15, f13, f15, dyn
csrrs x20, fflags, x0
fmv.w.x f13, x20
csrrs x17, fflags, x0
li x2, 2415919066
c.swsp x20, 16(sp)
fnmadd.s f16, f18, f13, f19, rtz
csrrs x14, fflags, x0
li x8, 2415919066
amominu.w.aq x13, x20, (x8)
mulhsu x17, x19, x15
fmv.x.w x14, f19
csrrs x14, fflags, x0
c.addiw x17, -23
fcvt.s.w f16, x16, rmm
csrrs x17, fflags, x0
sraw x15, x20, x16
fdiv.d f18, f17, f20, dyn
csrrs x20, fflags, x0
fmax.d f15, f17, f15
csrrs x15, fflags, x0
c.add x16, x19
or x16, x17, x19
srlw x18, x18, x18
li x2, 2415919063
c.ldsp x15, 0(sp)
fmul.s f15, f18, f17, dyn
csrrs x17, fflags, x0
orc.b x17, x15
sh1add x19, x13, x14
binvi x14, x13, 10
sh1add x15, x19, x17
li x8, 2415919063
amoand.w.aqrl x18, x17, (x8)
xori x13, x20, 1655
feq.d x17, f15, f15
csrrs x18, fflags, x0
li x9, 2415919070
sh x14, 7(x9)
clzw x16, x17
fsqrt.d f20, f19, dyn
csrrs x15, fflags, x0
li x8, 2415919033
amomaxu.d x18, x18, (x8)
li x11, 2415919046
sw x17, 6(x11)
li x2, 2415919066
c.ldsp x16, 16(sp)
fmul.d f14, f20, f15, dyn
csrrs x18, fflags, x0
divuw x18, x20, x14
sltiu x15, x18, 494
sub x18, x14, x19
fence.i
c.srli x14, 48
sh3add x15, x17, x14
sra x15, x14, x13
c.srli x15, 61
addiw x19, x16, 242
fence.i
fltq.d x15, f14, f18
csrrs x17, fflags, x0
add x16, x18, x19
mulhsu x20, x20, x18
c.ebreak
max x14, x14, x20
fcvt.lu.s x20, f20, dyn
csrrs x19, fflags, x0
bset x19, x18, x14
fle.d x19, f17, f14
csrrs x16, fflags, x0
bclr x20, x17, x20
minu x14, x18, x13
flt.d x14, f20, f16
csrrs x18, fflags, x0
fcvt.d.w f17, x13
csrrs x17, fflags, x0
li x9, 2415919042
amomin.w.aq x14, x16, (x9)
c.mv x20, x13
sh3add.uw x18, x18, x17
ctz x15, x18
li x9, 2415919033
fld f20, 4(x9)
csrrs x17, fflags, x0
divw x18, x20, x20
fence.i
flt.d x18, f18, f16
csrrs x15, fflags, x0
li x12, 2415919057
fsw f16, 3(x12)
csrrs x18, fflags, x0
fsgnj.d f18, f20, f17
csrrs x18, fflags, x0
li x2, 2415919056
c.sdsp x19, 8(sp)
li x8, 2415919067
amomin.d.rl x20, x16, (x8)
li x13, 3056079443989954912
csrrs x19, dpc, x13
c.andi x13, 28
li x2, 2415919033
c.swsp x17, 16(sp)
fence.i
fnmadd.s f18, f15, f17, f15, dyn
csrrs x15, fflags, x0
fence.i
clzw x16, x16
slti x16, x13, -1717
li x8, 2415919063
amomaxu.d.aqrl x16, x20, (x8)
li x12, 2415919066
amominu.w.aq x14, x13, (x12)
add x16, x13, x14
fmv.x.w x16, f13
csrrs x16, fflags, x0
fcvt.wu.d x15, f15, dyn
csrrs x13, fflags, x0
li x12, 2415919045
lbu x20, 2(x12)
addw x13, x13, x19
fcvt.wu.d x18, f16, rdn
csrrs x19, fflags, x0
sllw x18, x16, x19
li x12, 2415919051
amomax.d.aqrl x16, x17, (x12)
remw x19, x17, x20
sra x16, x15, x17
li x2, 2415919039
c.sdsp x19, 8(sp)
fleq.s x17, f13, f19
csrrs x20, fflags, x0
bexti x20, x18, 59
binv x17, x16, x18
fcvt.d.lu f20, x17, dyn
csrrs x20, fflags, x0
feq.s x14, f18, f16
csrrs x18, fflags, x0
xori x15, x16, 1056
li x12, 2415919041
lhu x14, 2(x12)
sra x15, x13, x18
fsub.d f20, f18, f18, rup
csrrs x16, fflags, x0
fcvt.lu.d x13, f20, rtz
csrrs x18, fflags, x0
fcvt.d.wu f16, x17
csrrs x14, fflags, x0
fcvt.wu.s x20, f16, rne
csrrs x16, fflags, x0
min x15, x16, x18
srl x14, x15, x20
fle.s x18, f19, f14
csrrs x13, fflags, x0
fcvt.s.d f18, f15, rdn
csrrs x14, fflags, x0
li x11, 2415919047
c.ld x15, 8(x11)
fence.i
fmv.w.x f20, x16
csrrs x13, fflags, x0
fsub.d f14, f14, f17, dyn
csrrs x14, fflags, x0
slti x15, x20, 1182
li x12, 2415919040
amominu.w x15, x13, (x12)
fnmsub.d f13, f13, f15, f16, dyn
csrrs x16, fflags, x0
li x12, 2415919034
amomax.d.rl x20, x20, (x12)
fmv.w.x f19, x16
csrrs x15, fflags, x0
fleq.d x16, f19, f19
csrrs x20, fflags, x0
li x10, 2415919050
c.lw x13, 0(x10)
li x8, 2415919053
amominu.d.rl x14, x16, (x8)
li x12, 2415919059
sh x18, 8(x12)
minu x19, x16, x19
fcvt.d.l f16, x15, dyn
csrrs x20, fflags, x0
li x12, 2415919052
amomaxu.w.aq x13, x16, (x12)
fcvt.w.d x13, f20, dyn
csrrs x13, fflags, x0
fcvt.d.l f13, x14, rne
csrrs x16, fflags, x0
fmsub.s f14, f14, f16, f17, rdn
csrrs x15, fflags, x0
subw x13, x18, x18
fcvt.l.d x20, f14, rne
csrrs x18, fflags, x0
feq.d x13, f14, f16
csrrs x16, fflags, x0
slti x15, x20, -268
fnmadd.s f17, f16, f17, f14, dyn
csrrs x20, fflags, x0
c.li x19, -25
fmadd.d f18, f17, f19, f19, dyn
csrrs x19, fflags, x0
fsgnjx.d f18, f16, f13
csrrs x15, fflags, x0
li x12, 2415919042
lh x19, 7(x12)
srli x13, x15, 25
c.or x15, x13
zext.h x14, x17
li x11, 2415919055
amoadd.w x19, x16, (x11)
bseti x17, x13, 37
fle.d x18, f19, f19
csrrs x20, fflags, x0
sllw x13, x15, x17
csrrwi x20, cycle, 26
slli.uw x17, x17, 61
li x12, 2415919054
sh x16, 5(x12)
flt.d x15, f18, f16
csrrs x14, fflags, x0
max x18, x17, x13
csrrsi x20, instret, 8
slli.uw x15, x14, 4
li x8, 2415919058
amominu.w.aqrl x16, x17, (x8)
li x9, 2415919067
flw f19, 3(x9)
csrrs x18, fflags, x0
divuw x13, x15, x14
li x10, 2415919042
amomax.w.aq x17, x19, (x10)
li x11, 2415919065
amoand.w.rl x19, x14, (x11)
srai x16, x15, 45
feq.d x17, f13, f15
csrrs x19, fflags, x0
slli x19, x19, 52
bexti x13, x20, 51
li x8, 2415919043
amoadd.w.aqrl x13, x14, (x8)
sh1add.uw x15, x16, x20
fence.i
orc.b x15, x18
li x12, 2415919062
amomax.w.aqrl x18, x13, (x12)
sext.h x16, x20
c.addi16sp sp, 16
fnmadd.s f14, f17, f15, f19, rup
csrrs x14, fflags, x0
c.slli x17, 35
rem x19, x20, x13
fcvt.s.wu f19, x17, rne
csrrs x14, fflags, x0
fcvt.lu.s x19, f17, rup
csrrs x20, fflags, x0
sll x13, x20, x15
bset x20, x13, x20
zext.h x18, x19
bset x13, x14, x20
min x15, x15, x19
li x9, 2415919046
amoadd.d.aqrl x17, x18, (x9)
mulh x17, x14, x17
li x11, 2415919037
amomaxu.w.rl x17, x13, (x11)
bexti x17, x15, 24
fcvt.wu.d x16, f17, dyn
csrrs x13, fflags, x0
min x13, x13, x16
li x11, 2415919048
flw f20, 6(x11)
csrrs x15, fflags, x0
maxu x17, x19, x19
fence.i
sh2add.uw x16, x20, x17
li x10, 2415919063
flw f17, 7(x10)
csrrs x14, fflags, x0
srl x19, x14, x13
c.li x16, -30
fsub.s f20, f17, f18, dyn
csrrs x15, fflags, x0
fcvt.wu.s x14, f16, rtz
csrrs x15, fflags, x0
fnmadd.d f14, f18, f20, f20, rdn
csrrs x16, fflags, x0
li x8, 2415919056
lwu x16, 10(x8)
fnmadd.d f19, f15, f19, f14, dyn
csrrs x20, fflags, x0
sraw x20, x15, x19
divu x14, x16, x16
sh2add x15, x14, x17
srli x15, x18, 56
remuw x20, x20, x15
fcvt.s.d f19, f18, dyn
csrrs x17, fflags, x0
li x11, 2415919050
amoxor.d.rl x20, x13, (x11)
fcvt.w.s x17, f20, dyn
csrrs x14, fflags, x0
sext.h x15, x17
mulhsu x20, x13, x19
fmsub.s f20, f17, f13, f14, dyn
csrrs x13, fflags, x0
fence.i
c.srai x15, 53
fclass.s x15, f20
csrrs x20, fflags, x0
li x15, 5064828927306377496
csrrs x17, dpc, x15
sh3add x16, x18, x18
srai x17, x15, 62
maxu x14, x20, x18
fcvt.s.d f17, f20, dyn
csrrs x14, fflags, x0
li x2, 2415919032
c.lwsp x16, 0(sp)
fcvt.l.s x13, f19, rmm
csrrs x14, fflags, x0
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
flt.s x16, f19, f18
csrrs x16, fflags, x0
srl x14, x20, x14
srli x17, x15, 4
c.subw x15, x13
add.uw x20, x13, x16
slli.uw x17, x19, 19
sraw x16, x13, x16
addi x18, x19, -1285
maxu x13, x16, x19
li x10, 2415919069
sw x13, 11(x10)
li x9, 2415919035
amoand.d.rl x19, x19, (x9)
fleq.s x16, f15, f19
csrrs x15, fflags, x0
fdiv.s f19, f16, f19, dyn
csrrs x14, fflags, x0
minu x19, x20, x14
and x20, x20, x20
c.mv x13, x13
li x12, 2415919044
amominu.w.aqrl x20, x13, (x12)
fcvt.wu.d x18, f14, dyn
csrrs x13, fflags, x0
slli x18, x18, 18
fmv.x.d x18, f16
csrrs x14, fflags, x0
fmv.x.w x17, f19
csrrs x16, fflags, x0
fnmadd.s f18, f14, f14, f17, dyn
csrrs x18, fflags, x0
fsub.d f20, f13, f20, dyn
csrrs x13, fflags, x0
fence.i
cpopw x16, x19
fmax.s f17, f19, f20
csrrs x17, fflags, x0
c.or x13, x15
sh2add.uw x15, x13, x15
ori x15, x13, -450
c.ebreak
li x8, 2415919061
amominu.w.aq x16, x16, (x8)
bext x15, x17, x18
fmv.d.x f13, x20
csrrs x16, fflags, x0
li x12, 2415919047
amoswap.w.aqrl x16, x18, (x12)
fmin.d f18, f17, f16
csrrs x18, fflags, x0
sext.b x19, x13
slli x13, x18, 28
c.nop
sh2add x16, x18, x19
li x9, 2415919070
c.ld x14, 0(x9)
fminm.s f18, f17, f18
csrrs x19, fflags, x0
bclri x19, x13, 20
fcvt.wu.d x15, f13, rtz
csrrs x19, fflags, x0
mulw x15, x17, x19
fence i, r
fclass.d x13, f17
csrrs x18, fflags, x0
li x12, 2415919064
amoswap.d.rl x14, x13, (x12)
fence.i
clzw x16, x20
c.or x13, x15
binvi x17, x19, 17
fnmsub.d f13, f13, f17, f20, rne
csrrs x19, fflags, x0
fence orw, i
sh1add.uw x20, x16, x17
andi x18, x15, 604
li x9, 2415919060
c.ld x15, 16(x9)
c.li x19, 10
xori x13, x14, 1403
divuw x17, x13, x17
fcvt.s.wu f19, x15, rtz
csrrs x19, fflags, x0
li x11, 2415919058
lwu x17, 5(x11)
fmadd.s f14, f14, f16, f18, dyn
csrrs x19, fflags, x0
fence.i
fmadd.d f14, f20, f19, f14, rmm
csrrs x13, fflags, x0
fmax.d f18, f18, f19
csrrs x19, fflags, x0
fsgnjn.d f15, f19, f20
csrrs x17, fflags, x0
li x9, 2415919047
lb x15, 0(x9)
li x9, 2415919049
flw f13, 9(x9)
csrrs x15, fflags, x0
fmsub.s f17, f20, f17, f19, dyn
csrrs x17, fflags, x0
fle.d x13, f20, f15
csrrs x13, fflags, x0
li x8, 2415919070
amoadd.d.aqrl x19, x16, (x8)
li x10, 2415919036
c.sd x15, 0(x10)
fcvt.w.d x15, f17, rmm
csrrs x15, fflags, x0
li x8, 2415919070
amominu.d.aqrl x20, x17, (x8)
c.subw x14, x15
li x10, 2415919067
amoand.d.aqrl x19, x18, (x10)
fence.i
fsgnjn.d f19, f17, f20
csrrs x13, fflags, x0
c.li x14, 3
li x12, 2415919037
amoor.d.aqrl x15, x13, (x12)
fmaxm.d f13, f18, f17
csrrs x17, fflags, x0
fnmadd.s f17, f15, f20, f13, rne
csrrs x13, fflags, x0
fcvt.wu.s x17, f15, dyn
csrrs x14, fflags, x0
remuw x13, x18, x20
mulhsu x15, x20, x16
mul x13, x18, x16
fsgnj.s f16, f13, f17
csrrs x20, fflags, x0
c.addi x17, -14
li x12, 2415919066
flw f18, 8(x12)
csrrs x14, fflags, x0
li x10, 2415919058
amoand.d.aq x16, x13, (x10)
slli x19, x13, 17
fltq.s x17, f19, f18
csrrs x14, fflags, x0
max x13, x16, x17
fmul.s f20, f16, f14, rdn
csrrs x19, fflags, x0
fdiv.d f17, f15, f17, rmm
csrrs x20, fflags, x0
fnmadd.d f20, f14, f19, f17, rdn
csrrs x20, fflags, x0
srai x14, x14, 61
li x11, 2415919065
flw f14, 15(x11)
csrrs x19, fflags, x0
fdiv.s f17, f15, f15, rup
csrrs x14, fflags, x0
clzw x20, x19
fltq.s x20, f17, f20
csrrs x16, fflags, x0
flt.d x14, f20, f20
csrrs x13, fflags, x0
bclri x19, x16, 45
li x10, 2415919068
lw x14, 2(x10)
fence.i
li x12, 2415919034
lbu x16, 5(x12)
fmadd.d f14, f20, f18, f13, rtz
csrrs x15, fflags, x0
add x16, x14, x17
fmv.d.x f17, x19
csrrs x15, fflags, x0
remu x18, x13, x17
li x9, 2415919037
amomax.w.rl x15, x14, (x9)
fcvt.d.s f16, f18
csrrs x20, fflags, x0
c.and x14, x15
fminm.s f13, f18, f16
csrrs x13, fflags, x0
fcvt.d.wu f16, x17
csrrs x13, fflags, x0
c.nop
fmax.d f20, f16, f20
csrrs x19, fflags, x0
li x11, 2415919062
amomaxu.d x16, x16, (x11)
c.andi x13, -25
fsgnjx.s f20, f14, f13
csrrs x18, fflags, x0
fcvt.d.lu f15, x13, rmm
csrrs x19, fflags, x0
srai x20, x18, 54
li x12, 2415919045
lh x14, 9(x12)
bclr x16, x13, x13
c.mv x17, x14
feq.s x17, f15, f13
csrrs x20, fflags, x0
fsqrt.d f19, f16, rtz
csrrs x17, fflags, x0
li x10, 2415919056
amoxor.d x16, x15, (x10)
li x8, 2415919036
amoand.d.rl x20, x20, (x8)
mulhu x14, x20, x19
mulw x13, x19, x17
feq.s x18, f14, f18
csrrs x13, fflags, x0
sub x16, x13, x18
fmin.s f17, f16, f19
csrrs x18, fflags, x0
c.slli x18, 42
fence.i
fcvt.lu.s x19, f18, rne
csrrs x19, fflags, x0
fleq.d x18, f20, f14
csrrs x16, fflags, x0
fle.s x18, f19, f13
csrrs x16, fflags, x0
fcvt.s.wu f16, x17, rmm
csrrs x14, fflags, x0
fsqrt.d f17, f16, dyn
csrrs x13, fflags, x0
fcvt.d.wu f15, x19
csrrs x19, fflags, x0
li x9, 2415919033
fsw f15, 16(x9)
csrrs x13, fflags, x0
fli.s f18, 16.0
csrrs x18, fflags, x0
remuw x13, x14, x15
fcvt.w.d x14, f15, rmm
csrrs x16, fflags, x0
li x2, 2415919068
c.lwsp x16, 12(sp)
sh2add.uw x20, x18, x18
fmv.d.x f18, x19
csrrs x16, fflags, x0
li x9, 2415919067
amomin.d.rl x15, x13, (x9)
fence.tso
fence.tso
remu x14, x20, x15
fmv.d.x f15, x13
csrrs x18, fflags, x0
csrrsi x17, fcsr, 21
slt x14, x13, x13
li x8, 2415919065
amoxor.w.rl x13, x13, (x8)
fcvt.wu.s x13, f13, rmm
csrrs x13, fflags, x0
fsgnj.s f17, f14, f14
csrrs x20, fflags, x0
fmv.w.x f20, x15
csrrs x17, fflags, x0
fcvt.d.l f18, x18, dyn
csrrs x18, fflags, x0
max x19, x14, x17
feq.s x14, f14, f19
csrrs x18, fflags, x0
li x12, 2415919058
amomaxu.w.rl x18, x17, (x12)
li x10, 2415919055
amomin.d.rl x16, x13, (x10)
cpop x20, x20
li x8, 2415919062
amominu.d.aq x17, x20, (x8)
or x20, x18, x18
li x8, 2415919038
amomaxu.w.aq x15, x15, (x8)
c.nop
fmv.x.w x18, f20
csrrs x17, fflags, x0
sh3add.uw x20, x16, x19
srli x13, x18, 25
li x2, 2415919041
c.sdsp x16, 16(sp)
bclr x16, x16, x14
fnmsub.s f18, f15, f18, f17, dyn
csrrs x19, fflags, x0
or x15, x18, x14
fmax.s f15, f17, f19
csrrs x19, fflags, x0
li x11, 2415919041
sh x13, 14(x11)
addw x20, x17, x16
sraw x13, x19, x17
fmaxm.d f15, f14, f15
csrrs x15, fflags, x0
fsgnj.d f15, f15, f20
csrrs x19, fflags, x0
li x12, 2415919047
sd x16, 12(x12)
sraw x15, x14, x16
max x13, x14, x20
slt x20, x18, x17
addw x20, x19, x15
fsgnjx.s f15, f15, f18
csrrs x17, fflags, x0
c.andi x15, -14
bclri x15, x18, 40
fnmsub.s f15, f14, f14, f16, rne
csrrs x15, fflags, x0
binvi x13, x17, 57
c.addiw x15, -26
max x17, x17, x18
fcvt.s.l f15, x16, dyn
csrrs x18, fflags, x0
sh3add x14, x14, x14
fdiv.d f15, f17, f14, dyn
csrrs x13, fflags, x0
rem x13, x19, x15
fcvt.s.d f19, f14, rtz
csrrs x17, fflags, x0
fminm.s f20, f13, f19
csrrs x18, fflags, x0
li x10, 2415919035
amomin.w.rl x17, x13, (x10)
c.xor x14, x13
c.mv x19, x19
fcvt.s.w f15, x19, rdn
csrrs x13, fflags, x0
fcvt.lu.d x13, f19, rup
csrrs x19, fflags, x0
orc.b x15, x17
addiw x13, x18, 126
li x8, 2415919043
fsw f18, 1(x8)
csrrs x20, fflags, x0
li x9, 2415919059
amoxor.d.rl x18, x14, (x9)
froundnx.d f15, f13, rdn
csrrs x16, fflags, x0
fsqrt.d f13, f15, dyn
csrrs x18, fflags, x0
fmv.x.w x13, f17
csrrs x15, fflags, x0
froundnx.s f19, f15, dyn
csrrs x20, fflags, x0
ori x20, x16, 448
fnmadd.d f19, f14, f18, f14, rne
csrrs x17, fflags, x0
divuw x15, x19, x18
li x2, 2415919052
c.swsp x20, 0(sp)
fsgnj.d f17, f19, f19
csrrs x18, fflags, x0
sh3add.uw x13, x13, x13
fcvt.l.d x19, f16, rtz
csrrs x14, fflags, x0
mulhsu x20, x13, x15
fcvt.w.d x14, f20, rup
csrrs x20, fflags, x0
fmul.s f18, f14, f19, dyn
csrrs x14, fflags, x0
c.addi x15, 29
clz x13, x14
c.addiw x15, -16
li x8, 2415919061
lw x16, 12(x8)
and x15, x17, x20
fminm.s f15, f13, f18
csrrs x18, fflags, x0
ori x16, x19, -862
li x2, 2415919061
c.ldsp x20, 8(sp)
fmsub.s f19, f19, f17, f17, rmm
csrrs x19, fflags, x0
fmin.s f16, f15, f16
csrrs x16, fflags, x0
addw x18, x19, x15
fleq.s x14, f18, f19
csrrs x14, fflags, x0
fcvt.s.l f13, x14, rmm
csrrs x13, fflags, x0
bclri x17, x20, 9
srlw x19, x20, x14
csrrsi x16, dscratch1, 1
bclr x16, x15, x16
sub x19, x18, x14
flt.d x14, f14, f18
csrrs x18, fflags, x0
fsgnjn.s f18, f16, f17
csrrs x18, fflags, x0
li x8, 2415919064
lwu x18, 12(x8)
li x8, 2415919068
amoswap.d.aq x19, x17, (x8)
slt x16, x18, x17
c.xor x13, x13
li x11, 2415919055
amomaxu.d.rl x19, x14, (x11)
li x11, 2415919070
amoand.d.aqrl x18, x17, (x11)
srai x14, x17, 13
fsqrt.s f13, f15, dyn
csrrs x19, fflags, x0
c.add x14, x19
fli.s f19, 16.0
csrrs x15, fflags, x0
li x10, 2415919047
fsd f17, 1(x10)
csrrs x16, fflags, x0
fcvt.l.d x13, f15, rtz
csrrs x13, fflags, x0
fcvt.d.w f20, x20
csrrs x15, fflags, x0
divuw x20, x16, x13
remu x16, x16, x14
add x13, x18, x18
li x10, 2415919039
amomin.w x19, x20, (x10)
fcvtmod.w.d x16, f19, rtz
csrrs x20, fflags, x0
fence.i
c.addiw x20, -1
fsgnjn.d f17, f16, f17
csrrs x18, fflags, x0
li x11, 2415919068
lbu x14, 11(x11)
and x18, x13, x14
fmul.s f16, f15, f14, rmm
csrrs x15, fflags, x0
li x12, 2415919048
c.ld x15, 8(x12)
froundnx.d f16, f14, dyn
csrrs x13, fflags, x0
fsub.d f18, f16, f19, rup
csrrs x13, fflags, x0
fcvt.w.d x18, f15, dyn
csrrs x13, fflags, x0
li x2, 2415919050
c.lwsp x14, 8(sp)
fence.i
sh3add.uw x19, x20, x18
ctzw x16, x14
feq.s x14, f13, f18
csrrs x18, fflags, x0
c.addw x15, x15
fcvt.d.lu f15, x20, rup
csrrs x15, fflags, x0
fadd.d f13, f18, f20, rdn
csrrs x16, fflags, x0
fmv.x.w x13, f19
csrrs x18, fflags, x0
addi x16, x14, -1660
bext x16, x19, x18
fcvtmod.w.d x13, f16, rtz
csrrs x16, fflags, x0
li x8, 2415919068
amoor.d.aqrl x19, x14, (x8)
xori x14, x13, 1561
andi x15, x13, -628
li x10, 2415919070
c.ld x14, 0(x10)
fcvt.lu.d x17, f17, dyn
csrrs x20, fflags, x0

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