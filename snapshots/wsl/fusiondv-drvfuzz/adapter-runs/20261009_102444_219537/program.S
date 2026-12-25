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
li x13, 0x4d135b62482fda46
li x14, 0x164a2f94b97627e4
li x15, 0xf92522537bfa6dbf
li x16, 0xfd1e33e4c2f85bbe
li x17, 0xa4ddfbb6290e2546
li x18, 0x95d84a5262e9293d
li x19, 0xf0b78f094e968f64
li x20, 0xfe0dbdcc570872cc
li x8, 0x800dd89af25acbef
fmv.d.x f13, x8
li x8, 0x4963f5651a006203
fmv.d.x f14, x8
li x8, 0x47eb9e37d622254d
fmv.d.x f15, x8
li x8, 0x405b79295cdc86b0
fmv.d.x f16, x8
li x8, 0x971e2fda41a29d7a
fmv.d.x f17, x8
li x8, 0x2599c6495b01ef68
fmv.d.x f18, x8
li x8, 0x833210fcc09c2b36
fmv.d.x f19, x8
li x8, 0x9743df043e4a7c40
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44e98aed5a63bbfa
sd x10, 0(x9)
li x10, 0x7750302797d7f92
sd x10, 8(x9)
li x10, 0xb855c1666044321e
sd x10, 16(x9)
li x10, 0xe170f82d2c2a275d
sd x10, 24(x9)
li x10, 0xc1735d56daee4a93
sd x10, 32(x9)
li x10, 0xf481bd5b29fb59ae
sd x10, 40(x9)
li x10, 0x9ce9270d41bf5108
sd x10, 48(x9)
li x10, 0xab623fd3ae95ad97
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmul.s f14, f16, f14, rup
csrrs x15, fflags, x0
fcvt.w.s x17, f16, dyn
csrrs x16, fflags, x0
fclass.s x13, f19
csrrs x14, fflags, x0
fli.s f19, 65536.0
csrrs x17, fflags, x0
sh2add x14, x16, x19
sh3add x14, x15, x13
addw x17, x18, x14
flt.d x16, f16, f17
csrrs x18, fflags, x0
fcvtmod.w.d x16, f17, rtz
csrrs x15, fflags, x0
srlw x16, x18, x13
flt.d x14, f20, f13
csrrs x14, fflags, x0
remu x20, x13, x18
li x8, 2415919046
amomin.w.aq x15, x20, (x8)
fcvt.s.w f13, x17, dyn
csrrs x20, fflags, x0
c.lui x14, 0x1b
csrrci x16, dscratch0, 23
sext.b x15, x19
c.sub x15, x14
fsqrt.d f15, f18, rtz
csrrs x13, fflags, x0
li x12, 2415919065
lbu x14, 15(x12)
sraiw x15, x16, 19
cpopw x20, x15
li x10, 2415919038
c.sw x14, 0(x10)
sll x17, x13, x15
sh2add.uw x19, x14, x14
li x9, 2415919042
lbu x20, 5(x9)
div x19, x14, x14
addi x16, x14, 1120
fmv.x.w x18, f19
csrrs x19, fflags, x0
li x8, 2415919064
sh x15, 12(x8)
li x11, 2415919042
amomax.d.rl x20, x20, (x11)
fsgnjn.s f14, f20, f14
csrrs x15, fflags, x0
feq.s x13, f15, f16
csrrs x18, fflags, x0
fmv.d.x f13, x17
csrrs x14, fflags, x0
fmv.d.x f17, x20
csrrs x17, fflags, x0
slt x16, x15, x14
and x20, x14, x20
fmaxm.s f19, f16, f16
csrrs x19, fflags, x0
froundnx.s f13, f20, dyn
csrrs x16, fflags, x0
li x2, 2415919061
c.lwsp x14, 4(sp)
fmadd.d f16, f15, f16, f16, dyn
csrrs x18, fflags, x0
li x12, 2415919040
lbu x19, 5(x12)
divu x19, x13, x20
fcvt.s.l f19, x18, dyn
csrrs x16, fflags, x0
sext.h x14, x20
c.subw x15, x15
li x8, 2415919038
amominu.w.aq x19, x17, (x8)
li x8, 2415919052
amominu.w.rl x14, x16, (x8)
li x12, 2415919048
amoxor.w x16, x19, (x12)
sh1add x16, x20, x15
c.addi x14, -7
clzw x14, x18
csrrci x13, dpc, 28
csrrci x19, fflags, 10
fdiv.s f19, f17, f19, rne
csrrs x13, fflags, x0
li x11, 2415919046
lb x19, 16(x11)
sllw x20, x14, x18
feq.s x16, f17, f15
csrrs x17, fflags, x0
fsgnjn.d f16, f18, f20
csrrs x19, fflags, x0
fcvt.w.s x20, f15, rne
csrrs x20, fflags, x0
c.or x14, x14
fle.d x19, f17, f20
csrrs x18, fflags, x0
li x2, 2415919064
c.ldsp x19, 8(sp)
sh1add.uw x16, x14, x14
sltiu x17, x19, -231
c.nop
mulhsu x16, x17, x15
cpop x17, x17
c.xor x14, x14
andi x13, x13, 155
fle.s x19, f19, f14
csrrs x18, fflags, x0
xori x15, x16, 704
li x2, 2415919061
c.lwsp x15, 0(sp)
fmv.x.d x20, f16
csrrs x18, fflags, x0
and x16, x13, x18
li x11, 2415919035
amominu.d.aq x17, x13, (x11)
andi x14, x17, 1488
li x9, 2415919046
amomaxu.w x20, x15, (x9)
li x2, 2415919035
c.lwsp x18, 0(sp)
fsqrt.d f19, f14, dyn
csrrs x19, fflags, x0
fcvt.w.s x13, f19, dyn
csrrs x15, fflags, x0
divuw x14, x14, x15
li x12, 2415919041
fld f16, 2(x12)
csrrs x16, fflags, x0
c.nop
c.slli x15, 44
li x12, 2415919059
amoadd.w.aq x16, x16, (x12)
fcvtmod.w.d x17, f19, rtz
csrrs x15, fflags, x0
fleq.s x14, f16, f13
csrrs x13, fflags, x0
sub x13, x17, x15
li x9, 2415919067
lhu x14, 0(x9)
li x2, 2415919057
c.ldsp x15, 16(sp)
li x10, 2415919064
amoor.w.aq x19, x17, (x10)
fcvt.l.s x19, f18, rup
csrrs x19, fflags, x0
sh2add x18, x18, x17
li x12, 2415919056
fsd f14, 15(x12)
csrrs x19, fflags, x0
xor x19, x19, x19
fdiv.d f19, f17, f16, rtz
csrrs x18, fflags, x0
bext x20, x16, x16
fcvt.w.d x17, f18, dyn
csrrs x18, fflags, x0
fsqrt.d f13, f20, rup
csrrs x14, fflags, x0
feq.d x20, f13, f19
csrrs x14, fflags, x0
c.ebreak
fmadd.d f20, f15, f19, f17, rne
csrrs x13, fflags, x0
li x2, 2415919066
c.lwsp x16, 12(sp)
c.addw x15, x15
fmadd.d f17, f16, f19, f13, rne
csrrs x19, fflags, x0
li x2, 2415919063
c.sdsp x19, 0(sp)
addi x14, x14, 1814
fcvt.s.w f18, x18, dyn
csrrs x20, fflags, x0
fence.i
addi x20, x16, -368
fsgnj.d f19, f17, f16
csrrs x17, fflags, x0
fround.s f15, f14, rne
csrrs x15, fflags, x0
li x10, 2415919063
lw x20, 9(x10)
fsqrt.s f13, f14, rne
csrrs x14, fflags, x0
fli.d f15, nan
csrrs x13, fflags, x0
li x12, 2415919059
c.sd x15, 0(x12)
cpopw x17, x15
fence.i
bset x20, x14, x13
sh2add x14, x17, x17
add.uw x17, x17, x15
or x18, x16, x19
li x12, 2415919072
lb x15, 4(x12)
fmv.d.x f20, x15
csrrs x13, fflags, x0
fcvt.d.wu f19, x20
csrrs x20, fflags, x0
div x13, x20, x16
fltq.d x18, f17, f18
csrrs x14, fflags, x0
fminm.d f15, f14, f14
csrrs x13, fflags, x0
bext x15, x13, x14
li x11, 2415919056
lh x15, 16(x11)
bexti x14, x19, 47
min x15, x14, x19
li x11, 2415919063
amoadd.w.aq x18, x13, (x11)
li x14, 23
csrrc x16, fflags, x14
c.srai x13, 57
sh1add x14, x13, x14
li x9, 2415919054
lwu x15, 0(x9)
sext.b x16, x15
li x12, 2415919061
amoxor.w.aq x17, x18, (x12)
sext.h x20, x13
c.slli x14, 45
fmaxm.d f18, f18, f18
csrrs x19, fflags, x0
divuw x18, x14, x17
clzw x17, x16
fcvt.s.l f17, x15, rup
csrrs x19, fflags, x0
binv x20, x18, x17
fence.i
li x9, 2415919062
c.sd x15, 8(x9)
mulhsu x18, x20, x18
fclass.s x14, f17
csrrs x18, fflags, x0
c.andi x13, -32
mulhu x16, x19, x19
fence.tso
bext x18, x19, x13
fence.i
li x12, 2415919050
sd x19, 3(x12)
divu x16, x13, x14
fcvt.wu.d x16, f19, rne
csrrs x19, fflags, x0
fence.i
li x9, 2415919061
amomaxu.d x18, x15, (x9)
fcvt.d.s f16, f19
csrrs x19, fflags, x0
fli.s f20, 0.75
csrrs x19, fflags, x0
fcvt.d.s f14, f18
csrrs x20, fflags, x0
li x11, 2415919044
amoadd.w.aqrl x18, x16, (x11)
li x12, 2415919047
amoswap.w.aq x13, x17, (x12)
sltiu x13, x17, -350
c.subw x14, x14
fmul.d f17, f18, f13, rne
csrrs x20, fflags, x0
li x11, 2415919069
amoadd.d.aq x16, x16, (x11)
bclri x16, x20, 49
li x10, 2415919056
lhu x16, 11(x10)
li x8, 2415919066
amomax.d.aq x18, x13, (x8)
fle.s x15, f17, f14
csrrs x20, fflags, x0
bset x15, x17, x17
minu x20, x13, x16
fnmsub.s f14, f13, f13, f13, rup
csrrs x16, fflags, x0
li x2, 2415919071
c.ldsp x17, 8(sp)
c.srli x15, 43
li x12, 2415919047
lb x15, 0(x12)
c.andi x15, -29
fnmadd.d f15, f18, f19, f19, rtz
csrrs x18, fflags, x0
bseti x14, x19, 57
li x12, 2415919071
amoswap.d.aq x20, x14, (x12)
li x8, 2415919053
fld f18, 2(x8)
csrrs x16, fflags, x0
sh1add x13, x18, x16
c.sub x15, x13
fnmsub.s f18, f20, f17, f18, dyn
csrrs x13, fflags, x0
li x8, 2415919045
amoand.w.aqrl x16, x20, (x8)
fsgnj.d f20, f15, f18
csrrs x20, fflags, x0
li x10, 2415919045
flw f15, 8(x10)
csrrs x18, fflags, x0
fence.i
fmin.s f14, f15, f15
csrrs x14, fflags, x0
li x11, 2415919065
amomax.w x15, x14, (x11)
srl x17, x17, x15
bset x20, x16, x19
fmsub.d f19, f20, f20, f17, dyn
csrrs x20, fflags, x0
fcvt.d.s f14, f14
csrrs x18, fflags, x0
c.mv x18, x19
fcvt.d.wu f15, x17
csrrs x17, fflags, x0
fence.i
cpopw x14, x16
fleq.s x15, f19, f15
csrrs x18, fflags, x0
c.sub x13, x13
sh3add.uw x14, x13, x16
fcvt.s.lu f15, x13, dyn
csrrs x13, fflags, x0
ctz x17, x14
addiw x15, x18, 1558
fcvt.w.s x15, f13, rup
csrrs x17, fflags, x0
li x9, 2415919059
amomaxu.w x16, x15, (x9)
fence ior, io
fli.d f13, 1.0
csrrs x16, fflags, x0
fleq.s x17, f15, f13
csrrs x13, fflags, x0
fnmadd.s f15, f14, f15, f17, rne
csrrs x19, fflags, x0
bexti x14, x15, 63
fle.s x20, f20, f14
csrrs x15, fflags, x0
bseti x14, x18, 33
fmax.d f19, f13, f20
csrrs x18, fflags, x0
li x8, 2415919072
lhu x20, 11(x8)
div x15, x14, x17
fround.d f14, f20, rmm
csrrs x20, fflags, x0
cpop x13, x15
c.andi x15, -10
fsgnj.s f18, f18, f20
csrrs x19, fflags, x0
li x11, 2415919035
lh x15, 3(x11)
fmv.x.d x14, f13
csrrs x16, fflags, x0
fmadd.d f17, f20, f19, f19, rne
csrrs x20, fflags, x0
li x12, 2415919060
lhu x18, 6(x12)
fminm.d f18, f20, f15
csrrs x19, fflags, x0
mulw x14, x19, x20
fmv.w.x f18, x17
csrrs x17, fflags, x0
fmul.s f14, f19, f14, dyn
csrrs x20, fflags, x0
fsub.s f19, f20, f15, rtz
csrrs x15, fflags, x0
fminm.s f20, f19, f14
csrrs x14, fflags, x0
li x12, 2415919055
sh x14, 4(x12)
fence.i
slti x20, x18, -1053
li x9, 2415919063
flw f19, 11(x9)
csrrs x19, fflags, x0
fdiv.d f17, f19, f15, rmm
csrrs x18, fflags, x0
div x16, x14, x18
fmul.d f16, f13, f15, rdn
csrrs x15, fflags, x0
sh3add x18, x15, x13
fcvt.s.wu f14, x14, rmm
csrrs x14, fflags, x0
fsgnjn.d f16, f19, f16
csrrs x17, fflags, x0
froundnx.s f16, f15, dyn
csrrs x16, fflags, x0
min x20, x18, x14
li x12, 2415919050
amoxor.d x13, x16, (x12)
maxu x16, x13, x17
fsqrt.s f13, f19, rup
csrrs x20, fflags, x0
sh1add x16, x20, x14
remu x19, x20, x15
li x2, 2415919039
c.ldsp x16, 16(sp)
sra x17, x15, x19
li x9, 2415919059
amominu.w.aq x13, x18, (x9)
fsqrt.d f14, f16, rne
csrrs x18, fflags, x0
fadd.s f14, f17, f13, rup
csrrs x14, fflags, x0
c.nop
slliw x16, x19, 26
flt.d x14, f19, f20
csrrs x19, fflags, x0
li x2, 2415919069
c.swsp x13, 16(sp)
li x9, 2415919042
sh x17, 3(x9)
fle.s x15, f18, f18
csrrs x19, fflags, x0
srl x16, x17, x17
fmv.x.w x18, f14
csrrs x19, fflags, x0
fmul.d f20, f20, f20, dyn
csrrs x17, fflags, x0
addw x18, x16, x17
fcvt.lu.s x18, f14, dyn
csrrs x16, fflags, x0
fnmadd.d f17, f17, f13, f13, rmm
csrrs x17, fflags, x0
fcvt.d.s f20, f17
csrrs x14, fflags, x0
bset x13, x20, x20
ctz x17, x19
li x11, 2415919034
amoand.d.aqrl x15, x16, (x11)
mul x16, x14, x16
addw x14, x14, x17
li x10, 2415919046
sd x14, 0(x10)
fmin.d f19, f18, f13
csrrs x20, fflags, x0
bseti x18, x15, 52
c.srai x13, 41
froundnx.s f18, f17, rtz
csrrs x13, fflags, x0
srai x14, x17, 28
fmaxm.d f13, f17, f18
csrrs x16, fflags, x0
c.sub x15, x15
fclass.s x19, f18
csrrs x17, fflags, x0
fround.s f18, f14, rdn
csrrs x15, fflags, x0
fmadd.d f14, f14, f16, f15, rtz
csrrs x20, fflags, x0
c.addw x15, x15
li x8, 2415919050
lwu x14, 14(x8)
li x12, 2415919063
amomin.d.aq x14, x18, (x12)
fsub.d f18, f16, f15, dyn
csrrs x17, fflags, x0
c.add x19, x19
fnmsub.s f13, f16, f17, f15, rmm
csrrs x13, fflags, x0
fcvt.d.wu f17, x15
csrrs x13, fflags, x0
mulhu x13, x14, x14
fcvt.w.d x19, f16, dyn
csrrs x19, fflags, x0
add.uw x19, x15, x19
fsgnjx.s f19, f13, f16
csrrs x18, fflags, x0
xor x16, x13, x16
feq.s x17, f16, f17
csrrs x14, fflags, x0
c.nop
li x11, 2415919049
amoswap.d.aqrl x15, x16, (x11)
or x16, x20, x18
fsqrt.s f19, f14, rdn
csrrs x14, fflags, x0
mulw x18, x20, x15
div x16, x13, x20
fmaxm.s f19, f20, f17
csrrs x17, fflags, x0
fcvt.lu.d x13, f14, rtz
csrrs x20, fflags, x0
fcvt.w.s x16, f14, rne
csrrs x20, fflags, x0
mulw x19, x20, x13
fcvt.s.w f18, x17, rtz
csrrs x14, fflags, x0
fsub.d f18, f14, f18, dyn
csrrs x20, fflags, x0
fnmadd.s f14, f16, f14, f13, rmm
csrrs x18, fflags, x0
li x12, 2415919053
c.sw x15, 16(x12)
mulh x18, x20, x20
li x11, 2415919055
sw x20, 2(x11)
fcvt.d.w f13, x19
csrrs x14, fflags, x0
clzw x14, x19
min x16, x16, x20
fadd.d f18, f20, f18, dyn
csrrs x15, fflags, x0
fli.d f18, 32768.0
csrrs x18, fflags, x0
li x8, 2415919035
lh x15, 2(x8)
fleq.d x19, f15, f15
csrrs x13, fflags, x0
fence.i
sh2add x17, x16, x17
c.addiw x18, 3
fcvt.w.s x17, f19, rtz
csrrs x15, fflags, x0
fcvt.s.wu f19, x16, rup
csrrs x14, fflags, x0
sh2add x18, x13, x18
addi x18, x16, 248
fcvt.wu.d x16, f16, rtz
csrrs x17, fflags, x0
fcvt.w.s x16, f20, dyn
csrrs x15, fflags, x0
fcvt.d.l f14, x13, dyn
csrrs x14, fflags, x0
li x12, 2415919069
amominu.d.rl x14, x18, (x12)
fminm.d f18, f13, f16
csrrs x19, fflags, x0
fsgnjx.d f20, f13, f14
csrrs x13, fflags, x0
bclr x20, x19, x16
fmadd.s f17, f17, f14, f18, dyn
csrrs x17, fflags, x0
bclr x18, x15, x18
fround.d f15, f15, rtz
csrrs x13, fflags, x0
divu x19, x15, x19
li x11, 2415919050
amomin.d.aq x17, x19, (x11)
fcvt.s.d f17, f14, rtz
csrrs x13, fflags, x0
sllw x14, x17, x15
sh1add x19, x13, x18
fence.tso
cpop x15, x19
min x16, x18, x13
divuw x19, x20, x19
sllw x18, x19, x18
srli x14, x19, 52
li x19, -6991208073909050019
csrrc x15, dscratch0, x19
slt x14, x18, x20
remu x15, x15, x20
c.lui x18, 0xfffed
srai x15, x17, 30
slliw x15, x20, 15
sext.b x17, x17
and x13, x17, x16
fcvt.d.wu f16, x20
csrrs x15, fflags, x0
fence.i
fmul.s f17, f19, f20, rmm
csrrs x20, fflags, x0
c.addiw x16, -28
xori x14, x19, -1200
mulh x18, x15, x20
fmv.x.w x19, f18
csrrs x15, fflags, x0
li x12, 2415919048
sh x15, 2(x12)
li x12, 2415919063
c.ld x13, 0(x12)
fmv.x.w x17, f18
csrrs x20, fflags, x0
fence.i
sltu x16, x13, x17
fcvt.s.l f20, x16, rtz
csrrs x15, fflags, x0
slti x18, x15, 1169
fcvt.wu.s x14, f18, rne
csrrs x18, fflags, x0
maxu x19, x18, x19
li x8, 2415919042
amoor.w.aqrl x19, x16, (x8)
li x12, 2415919036
fsw f13, 0(x12)
csrrs x19, fflags, x0
li x11, 2415919039
ld x14, 11(x11)
sltiu x15, x14, 1198
fsgnj.d f19, f18, f13
csrrs x13, fflags, x0
li x12, 2415919040
fsw f16, 8(x12)
csrrs x17, fflags, x0
fcvt.s.l f17, x15, rne
csrrs x18, fflags, x0
sh1add x18, x18, x19
fmv.x.d x13, f20
csrrs x18, fflags, x0
fclass.s x19, f17
csrrs x13, fflags, x0
fmaxm.d f14, f14, f19
csrrs x19, fflags, x0
lui x16, 466944
fnmadd.s f14, f16, f15, f14, dyn
csrrs x14, fflags, x0
or x13, x16, x19
srlw x20, x18, x13
li x12, 2415919069
amoswap.d.rl x20, x13, (x12)
li x17, 6485451790987777528
csrrw x19, mtval, x17
fcvt.l.d x15, f16, rup
csrrs x16, fflags, x0
fcvt.d.l f18, x13, rmm
csrrs x20, fflags, x0
add x14, x13, x20
c.and x15, x13
fsgnjx.d f20, f13, f17
csrrs x18, fflags, x0
fsqrt.s f15, f16, dyn
csrrs x13, fflags, x0
clzw x20, x18
li x9, 2415919048
amomax.w.aq x17, x20, (x9)
c.addi16sp sp, 16
maxu x18, x16, x19
li x8, 2415919037
amominu.w x16, x18, (x8)
li x10, 2415919053
sw x19, 2(x10)
max x14, x20, x18
fsgnjn.s f20, f20, f18
csrrs x13, fflags, x0
fcvt.d.w f18, x15
csrrs x13, fflags, x0
rem x16, x20, x18
bseti x15, x19, 30
min x15, x17, x18
li x11, 2415919071
amoadd.w.rl x19, x19, (x11)
fmsub.s f15, f18, f14, f18, rdn
csrrs x15, fflags, x0
fmin.s f17, f17, f19
csrrs x20, fflags, x0
divu x17, x16, x17
sh2add x19, x19, x20
flt.d x13, f14, f18
csrrs x20, fflags, x0
li x10, 2415919071
c.lw x13, 4(x10)
sext.h x16, x20
c.li x14, 12
orc.b x18, x19
ctz x18, x18
divu x20, x13, x19
bclri x18, x14, 57
fmax.s f19, f16, f15
csrrs x18, fflags, x0
srli x20, x20, 62
sraw x14, x13, x14
fli.s f16, 3.0
csrrs x15, fflags, x0
li x9, 2415919035
amominu.w x14, x16, (x9)
slt x13, x17, x18
li x8, 2415919036
fld f13, 4(x8)
csrrs x14, fflags, x0
fclass.s x20, f16
csrrs x14, fflags, x0
li x11, 2415919051
fld f19, 12(x11)
csrrs x17, fflags, x0
fcvt.s.w f18, x17, rtz
csrrs x16, fflags, x0
mulhu x13, x19, x16
c.or x15, x15
c.add x17, x20
fcvt.l.d x18, f13, rtz
csrrs x17, fflags, x0
li x8, 2415919067
amoswap.d.aqrl x19, x16, (x8)
li x11, 2415919063
amomaxu.w.aqrl x19, x18, (x11)
c.mv x14, x15
li x8, 2415919052
fld f15, 14(x8)
csrrs x20, fflags, x0
div x15, x16, x19
fcvt.wu.d x17, f13, rup
csrrs x13, fflags, x0
c.addw x13, x15
li x8, 2415919053
ld x13, 4(x8)
xor x18, x17, x14
li x2, 2415919039
c.lwsp x19, 0(sp)
sltu x19, x13, x18
fadd.d f20, f18, f17, rdn
csrrs x17, fflags, x0
sext.b x13, x15
li x8, 2415919053
sw x17, 4(x8)
li x12, 2415919051
sb x18, 15(x12)
c.srai x13, 30
li x12, 2415919048
amoor.d x14, x13, (x12)
binvi x16, x19, 51
fence iw, iorw
fsgnj.d f17, f19, f17
csrrs x16, fflags, x0
c.addi x20, 21
fltq.s x15, f16, f13
csrrs x14, fflags, x0
fclass.d x20, f13
csrrs x15, fflags, x0
fround.d f19, f14, dyn
csrrs x17, fflags, x0
fli.d f16, 0.75
csrrs x19, fflags, x0
fmul.s f19, f19, f18, dyn
csrrs x19, fflags, x0
fence.i
fsgnj.d f17, f19, f13
csrrs x17, fflags, x0
xor x14, x19, x17
c.xor x15, x15
slt x19, x15, x20
li x12, 2415919072
fsd f14, 15(x12)
csrrs x13, fflags, x0
c.subw x14, x13
fsgnjn.d f20, f16, f19
csrrs x14, fflags, x0
sh2add.uw x15, x17, x18
li x8, 2415919032
sd x16, 4(x8)
fence.i
li x10, 2415919053
amoadd.w.rl x18, x19, (x10)
zext.h x19, x18
fclass.d x17, f14
csrrs x16, fflags, x0
bext x20, x17, x13
add x13, x16, x18
c.andi x14, 24
fnmadd.s f20, f18, f19, f20, dyn
csrrs x18, fflags, x0
fcvt.s.lu f19, x19, rup
csrrs x20, fflags, x0
c.and x15, x15
fmv.x.d x15, f16
csrrs x15, fflags, x0
csrrci x20, dcsr, 12
li x8, 2415919063
sh x20, 13(x8)
li x11, 2415919071
amomax.d.rl x13, x14, (x11)
fsgnjn.s f14, f13, f19
csrrs x15, fflags, x0
li x9, 2415919039
amomaxu.w.aq x19, x19, (x9)
fmul.s f14, f13, f19, dyn
csrrs x18, fflags, x0
sh1add x17, x17, x17
mulh x15, x17, x20
c.lui x17, 0xfffe6
li x8, 2415919040
amomin.w.aqrl x17, x14, (x8)
fmsub.s f20, f13, f20, f15, rmm
csrrs x18, fflags, x0
flt.s x15, f13, f20
csrrs x16, fflags, x0
li x8, 2415919071
lb x18, 13(x8)
li x12, 2415919064
lh x16, 5(x12)
remu x13, x16, x16
fcvt.lu.d x15, f14, rtz
csrrs x19, fflags, x0
li x9, 2415919047
amomax.w x13, x20, (x9)
li x9, 2415919033
amoadd.w x13, x20, (x9)
li x9, 2415919070
sd x20, 14(x9)
fsgnj.d f13, f20, f18
csrrs x13, fflags, x0
li x2, 2415919054
c.lwsp x20, 0(sp)
sraw x15, x20, x16
fmin.s f19, f19, f15
csrrs x14, fflags, x0
feq.s x16, f17, f17
csrrs x13, fflags, x0
srlw x16, x20, x20
maxu x13, x17, x15
li x2, 2415919033
c.lwsp x20, 16(sp)
c.sub x15, x13
slti x18, x16, 1985
c.andi x13, 18
slliw x14, x15, 11
c.nop
fli.d f15, 4.0
csrrs x20, fflags, x0
fmin.s f19, f20, f18
csrrs x14, fflags, x0
fcvt.d.l f15, x14, rmm
csrrs x18, fflags, x0
xori x14, x16, 644
mul x20, x14, x15
xori x17, x13, 1063
maxu x19, x20, x18
divu x20, x20, x16
fence.i
maxu x16, x16, x14
fsgnjx.d f17, f19, f14
csrrs x16, fflags, x0
fcvtmod.w.d x18, f18, rtz
csrrs x20, fflags, x0
fsgnj.d f19, f19, f15
csrrs x16, fflags, x0
ctz x18, x19
orc.b x13, x18
fcvt.l.d x15, f16, dyn
csrrs x20, fflags, x0
c.nop
li x10, 2415919059
ld x17, 13(x10)
fence.i
li x11, 2415919039
c.ld x13, 8(x11)
ori x20, x14, 1096
fmul.s f14, f17, f20, dyn
csrrs x19, fflags, x0
li x12, 2415919059
amoxor.w.rl x15, x19, (x12)
fltq.s x18, f17, f13
csrrs x20, fflags, x0
li x10, 2415919048
amoswap.w.aqrl x14, x18, (x10)
li x9, 2415919066
amoxor.w.rl x14, x19, (x9)
fround.s f16, f18, rup
csrrs x14, fflags, x0
fmsub.s f13, f13, f17, f14, rmm
csrrs x19, fflags, x0
c.addi16sp sp, 16
srli x13, x16, 58
li x12, 2415919067
flw f16, 0(x12)
csrrs x14, fflags, x0
fence.i
divu x19, x17, x20
fround.s f19, f17, dyn
csrrs x19, fflags, x0
fmsub.d f17, f17, f20, f15, dyn
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x10, 2415919043
amoand.d.aqrl x16, x16, (x10)
c.or x13, x15
c.ebreak
mul x17, x20, x13
fence.i
li x8, 2415919068
lhu x19, 5(x8)
fclass.d x13, f17
csrrs x13, fflags, x0
srli x16, x19, 27
froundnx.s f20, f16, rdn
csrrs x19, fflags, x0
fltq.s x20, f17, f15
csrrs x16, fflags, x0
minu x15, x13, x16
fmul.d f13, f17, f13, rup
csrrs x18, fflags, x0
fltq.s x20, f16, f17
csrrs x18, fflags, x0
c.addiw x17, -12
slti x20, x17, 284
li x11, 2415919041
amomax.d x19, x18, (x11)
fleq.s x19, f14, f18
csrrs x14, fflags, x0
fround.d f20, f13, rne
csrrs x19, fflags, x0
fsqrt.s f14, f15, rtz
csrrs x13, fflags, x0
sra x18, x15, x18
fmaxm.d f19, f16, f18
csrrs x19, fflags, x0
li x2, 2415919060
c.lwsp x13, 0(sp)
fnmsub.s f17, f13, f16, f20, rdn
csrrs x14, fflags, x0
fcvt.d.lu f20, x13, rup
csrrs x17, fflags, x0
fsqrt.d f13, f15, dyn
csrrs x15, fflags, x0
sllw x16, x14, x18
bset x14, x14, x19
fence.i
c.lui x20, 0xffff5
c.addi x20, -17
clz x19, x20
cpop x20, x14
fcvt.w.d x18, f18, dyn
csrrs x17, fflags, x0
sh1add.uw x18, x20, x13
ori x13, x20, 929
fcvt.d.lu f20, x17, dyn
csrrs x13, fflags, x0
fence.i
fltq.s x15, f19, f14
csrrs x17, fflags, x0
c.mv x14, x18
li x9, 2415919065
amoxor.w.aq x14, x13, (x9)
sh2add.uw x14, x20, x16
li x8, 2415919038
lh x19, 7(x8)
binv x15, x14, x13
cpop x14, x17
divw x17, x18, x13
li x8, 2415919065
sh x13, 14(x8)
bext x17, x13, x15
fence.i
li x9, 2415919045
fld f17, 12(x9)
csrrs x13, fflags, x0
fround.s f13, f15, rdn
csrrs x18, fflags, x0
sh1add x18, x13, x15
sraiw x19, x19, 6
fmin.d f14, f14, f14
csrrs x17, fflags, x0
srai x19, x15, 36
bseti x17, x16, 19
li x12, 2415919059
lbu x15, 3(x12)
li x9, 2415919033
amomin.w.rl x16, x16, (x9)
fmv.x.w x16, f14
csrrs x14, fflags, x0
maxu x17, x18, x17
li x2, 2415919066
c.ldsp x20, 0(sp)
fmin.d f20, f20, f16
csrrs x18, fflags, x0
li x10, 2415919035
c.sd x14, 0(x10)
fcvt.w.d x15, f15, dyn
csrrs x20, fflags, x0
li x10, 2415919035
amominu.d.aq x13, x14, (x10)
or x17, x16, x15
fsgnjx.s f20, f17, f13
csrrs x20, fflags, x0
and x16, x17, x14
sllw x20, x15, x16
fcvt.w.d x20, f17, dyn
csrrs x17, fflags, x0
li x10, 2415919049
amoor.d.aqrl x20, x15, (x10)
fmadd.s f19, f17, f15, f17, rtz
csrrs x13, fflags, x0
c.srai x13, 51
remu x18, x20, x14
remuw x17, x14, x20
remw x20, x19, x19
sltu x14, x18, x18
li x10, 2415919061
c.sw x15, 4(x10)
li x9, 2415919032
amoadd.d.aq x16, x16, (x9)
li x8, 2415919042
sd x13, 13(x8)
c.addw x13, x13
fsqrt.s f20, f17, rmm
csrrs x17, fflags, x0
fmv.x.d x14, f20
csrrs x20, fflags, x0
fdiv.s f15, f14, f19, rdn
csrrs x16, fflags, x0
li x10, 2415919058
amoand.w.aqrl x17, x19, (x10)
sltu x16, x18, x15
fmv.x.d x17, f14
csrrs x17, fflags, x0
fcvt.d.lu f17, x20, rdn
csrrs x16, fflags, x0
fcvt.d.w f14, x16
csrrs x18, fflags, x0
fltq.d x16, f14, f19
csrrs x14, fflags, x0
srl x15, x19, x18
li x9, 2415919053
amomaxu.w x17, x17, (x9)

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