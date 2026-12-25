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
li x13, 0x99bb62b222ff5011
li x14, 0x44257cde78204c2c
li x15, 0x80a06a89b81efb08
li x16, 0xd404dcf4217fe114
li x17, 0x4f771fab14a888f2
li x18, 0xb11d50530b65a379
li x19, 0x46a68ed54a69e2df
li x20, 0x2fc9633b403decba
li x8, 0x8c050eddc9450f9c
fmv.d.x f13, x8
li x8, 0x22a3d0902d39f75b
fmv.d.x f14, x8
li x8, 0xf43d40f47666c09f
fmv.d.x f15, x8
li x8, 0x723f926c08b89c0b
fmv.d.x f16, x8
li x8, 0x96c31489353acef3
fmv.d.x f17, x8
li x8, 0x2d6a428c8dac5109
fmv.d.x f18, x8
li x8, 0xfac3167e30a82ce0
fmv.d.x f19, x8
li x8, 0x2a5d5ac8f9f70d96
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7eb3f5f30aa13fe5
sd x10, 0(x9)
li x10, 0xef1778db24b33f77
sd x10, 8(x9)
li x10, 0x4020719d47302831
sd x10, 16(x9)
li x10, 0x33a02143b8843f81
sd x10, 24(x9)
li x10, 0xca62513b53c2ad4
sd x10, 32(x9)
li x10, 0xf583a355ff1dc793
sd x10, 40(x9)
li x10, 0x4da3617c3865162a
sd x10, 48(x9)
li x10, 0xa2ae00ae8315b471
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919032
lbu x14, 15(x12)
li x10, 2415919048
amoand.d.aq x20, x17, (x10)
csrrci x13, frm, 9
sh2add.uw x20, x17, x15
xor x13, x19, x16
c.nop
li x8, 2415919044
sh x17, 16(x8)
srl x18, x14, x16
mulh x16, x19, x15
li x9, 2415919050
c.sd x13, 0(x9)
fcvt.d.w f14, x13
csrrs x19, fflags, x0
fdiv.d f17, f15, f20, rne
csrrs x14, fflags, x0
li x12, 2415919054
amomaxu.d.rl x14, x18, (x12)
fmin.d f18, f19, f15
csrrs x16, fflags, x0
fcvt.d.w f18, x15
csrrs x13, fflags, x0
fdiv.s f19, f20, f17, rne
csrrs x18, fflags, x0
fclass.s x18, f18
csrrs x19, fflags, x0
fsub.d f14, f13, f13, dyn
csrrs x18, fflags, x0
fnmsub.s f19, f14, f17, f18, rne
csrrs x18, fflags, x0
sraiw x20, x13, 21
li x10, 2415919035
amominu.d.rl x16, x17, (x10)
sext.h x17, x14
sub x14, x15, x15
sh2add x20, x14, x16
li x9, 2415919041
lwu x18, 4(x9)
fdiv.s f16, f15, f19, rmm
csrrs x14, fflags, x0
fence.i
fcvt.d.s f14, f17
csrrs x16, fflags, x0
fcvt.s.d f14, f13, dyn
csrrs x17, fflags, x0
fltq.s x19, f20, f13
csrrs x16, fflags, x0
froundnx.d f16, f18, rtz
csrrs x19, fflags, x0
fence iw, o
fcvtmod.w.d x16, f19, rtz
csrrs x20, fflags, x0
fclass.d x13, f19
csrrs x20, fflags, x0
li x12, 2415919059
amoadd.w.aqrl x15, x18, (x12)
fminm.d f18, f19, f20
csrrs x20, fflags, x0
clz x17, x19
fleq.d x20, f17, f13
csrrs x15, fflags, x0
sraiw x17, x20, 29
fsgnjn.s f16, f20, f18
csrrs x18, fflags, x0
fleq.d x17, f20, f19
csrrs x14, fflags, x0
fcvt.d.s f19, f17
csrrs x14, fflags, x0
li x11, 2415919043
amominu.d.aqrl x16, x15, (x11)
sh3add.uw x13, x18, x14
fsgnjn.d f14, f16, f13
csrrs x19, fflags, x0
li x11, 2415919050
c.sd x13, 8(x11)
minu x15, x18, x13
li x8, 2415919036
amominu.d.rl x15, x18, (x8)
srliw x14, x20, 28
li x2, 2415919059
c.ldsp x17, 8(sp)
fcvt.s.lu f18, x17, rup
csrrs x18, fflags, x0
li x2, 2415919035
c.lwsp x20, 12(sp)
li x2, 2415919068
c.ldsp x20, 0(sp)
sra x15, x19, x15
li x10, 2415919045
amoadd.w.aq x13, x20, (x10)
fence.i
fsgnjx.s f18, f17, f16
csrrs x13, fflags, x0
fmv.x.w x20, f18
csrrs x19, fflags, x0
li x11, 2415919067
amoand.d x20, x19, (x11)
mulhsu x20, x18, x14
fle.d x15, f20, f13
csrrs x13, fflags, x0
remuw x16, x16, x18
fcvt.w.d x16, f18, dyn
csrrs x18, fflags, x0
bext x13, x19, x16
fle.d x19, f18, f16
csrrs x20, fflags, x0
fclass.s x20, f15
csrrs x19, fflags, x0
li x10, 2415919061
sh x13, 2(x10)
li x11, 2415919070
fsw f16, 4(x11)
csrrs x16, fflags, x0
ori x15, x13, 1118
xori x16, x18, -1025
fcvtmod.w.d x19, f20, rtz
csrrs x14, fflags, x0
srai x14, x19, 15
c.and x13, x14
fence.i
li x9, 2415919044
amoadd.d.aq x20, x20, (x9)
c.srai x15, 19
sraw x19, x15, x16
fsub.s f19, f15, f13, rmm
csrrs x17, fflags, x0
srl x20, x17, x14
fcvt.s.l f19, x19, rdn
csrrs x18, fflags, x0
fcvt.lu.d x16, f13, rdn
csrrs x20, fflags, x0
fcvt.w.s x16, f18, rup
csrrs x15, fflags, x0
li x12, 2415919066
amoxor.d.rl x16, x13, (x12)
fsub.d f19, f15, f16, dyn
csrrs x18, fflags, x0
fcvtmod.w.d x13, f14, rtz
csrrs x13, fflags, x0
fnmsub.d f20, f17, f20, f17, rmm
csrrs x16, fflags, x0
orc.b x17, x20
subw x19, x15, x19
maxu x17, x14, x18
li x12, 2415919052
c.sw x14, 12(x12)
fcvt.lu.d x16, f15, dyn
csrrs x19, fflags, x0
bseti x18, x13, 22
c.addi16sp sp, 16
binvi x20, x15, 39
li x10, 2415919052
lh x13, 2(x10)
li x12, 2415919051
amoor.w.aq x14, x16, (x12)
bext x18, x19, x15
fcvt.s.w f16, x15, rmm
csrrs x17, fflags, x0
sub x20, x18, x20
sh3add.uw x14, x20, x18
sext.h x20, x13
flt.s x14, f20, f16
csrrs x17, fflags, x0
slti x18, x18, -1448
remw x15, x18, x15
addiw x13, x19, -1541
feq.d x18, f15, f15
csrrs x19, fflags, x0
c.li x20, -21
and x20, x16, x17
sraiw x14, x17, 16
srl x17, x19, x14
fmv.d.x f14, x17
csrrs x18, fflags, x0
li x2, 2415919035
c.ldsp x18, 16(sp)
c.subw x14, x14
fmsub.d f15, f18, f16, f20, rne
csrrs x15, fflags, x0
li x12, 2415919043
lb x16, 12(x12)
bexti x14, x19, 29
c.addiw x17, 5
fadd.s f19, f14, f18, rne
csrrs x19, fflags, x0
srl x18, x18, x13
subw x18, x17, x19
li x8, 2415919051
amomin.d x13, x15, (x8)
c.lui x20, 0x5
li x11, 2415919046
amoswap.d.aq x13, x14, (x11)
li x8, 2415919043
amoand.w.aq x20, x18, (x8)
sltiu x14, x19, -1061
fltq.d x19, f13, f18
csrrs x14, fflags, x0
addiw x20, x18, 210
fcvt.l.s x16, f15, dyn
csrrs x18, fflags, x0
fcvt.lu.s x16, f13, rmm
csrrs x20, fflags, x0
c.xor x14, x15
li x8, 2415919061
lbu x16, 3(x8)
sh1add x13, x13, x19
fmax.s f18, f17, f20
csrrs x14, fflags, x0
fcvt.d.s f16, f20
csrrs x18, fflags, x0
li x11, 2415919061
amoxor.d.aqrl x13, x19, (x11)
fadd.s f16, f16, f15, rmm
csrrs x20, fflags, x0
c.lui x17, 0xfffea
fleq.d x16, f17, f20
csrrs x14, fflags, x0
ctzw x20, x19
flt.d x17, f18, f13
csrrs x15, fflags, x0
li x8, 2415919049
amomaxu.d x15, x18, (x8)
li x9, 2415919066
amoswap.w.rl x15, x18, (x9)
fmv.w.x f16, x17
csrrs x13, fflags, x0
li x11, 2415919051
amoswap.w.aq x20, x18, (x11)
li x9, 2415919066
lw x20, 10(x9)
li x9, 2415919045
lw x15, 9(x9)
fcvt.wu.s x14, f18, rup
csrrs x13, fflags, x0
fsgnj.s f14, f15, f16
csrrs x15, fflags, x0
fmsub.s f18, f17, f15, f15, rdn
csrrs x20, fflags, x0
li x12, 2415919055
amominu.w.rl x19, x18, (x12)
srlw x19, x15, x16
fcvt.s.lu f13, x19, rmm
csrrs x14, fflags, x0
fcvt.s.d f19, f20, rmm
csrrs x16, fflags, x0
clzw x20, x18
fdiv.s f15, f19, f20, rtz
csrrs x14, fflags, x0
c.and x13, x14
or x13, x17, x15
li x20, 6823367820653820928
csrrc x15, dpc, x20
fmaxm.d f14, f15, f14
csrrs x19, fflags, x0
fcvt.d.s f14, f17
csrrs x16, fflags, x0
fminm.s f13, f14, f13
csrrs x16, fflags, x0
sh2add.uw x18, x19, x15
fleq.d x20, f17, f18
csrrs x19, fflags, x0
li x11, 2415919066
amoadd.w.aqrl x20, x20, (x11)
li x8, 2415919049
amomaxu.w.aqrl x15, x16, (x8)
fle.d x14, f13, f19
csrrs x16, fflags, x0
slliw x16, x17, 20
fence.i
ori x18, x13, 661
fle.s x15, f18, f15
csrrs x14, fflags, x0
ctz x14, x16
c.srai x14, 8
sh1add x19, x15, x18
fround.s f15, f20, rup
csrrs x18, fflags, x0
fsub.s f13, f14, f18, dyn
csrrs x16, fflags, x0
minu x18, x17, x18
bseti x18, x19, 6
fcvt.s.w f18, x19, dyn
csrrs x16, fflags, x0
c.sub x13, x13
orc.b x13, x17
fcvt.w.s x16, f13, dyn
csrrs x19, fflags, x0
li x16, -4411904396690041056
csrrs x16, dpc, x16
li x11, 2415919046
amoswap.d.aqrl x18, x17, (x11)
c.srli x15, 52
slti x20, x19, -1407
remuw x20, x17, x13
max x15, x19, x15
maxu x20, x16, x13
li x12, 2415919061
amomax.d x17, x13, (x12)
sh3add x14, x17, x19
li x11, 2415919057
amoor.d.aq x13, x17, (x11)
fsgnj.s f17, f14, f13
csrrs x15, fflags, x0
fsgnjx.d f20, f18, f13
csrrs x18, fflags, x0
lui x18, 757760
fmv.d.x f14, x20
csrrs x18, fflags, x0
bseti x19, x19, 29
and x17, x14, x14
fmv.x.d x18, f13
csrrs x20, fflags, x0
srliw x20, x19, 22
fadd.d f15, f18, f18, rdn
csrrs x15, fflags, x0
c.slli x20, 35
fence.i
fence.i
fli.s f15, 0.75
csrrs x16, fflags, x0
sra x14, x13, x15
li x8, 2415919057
amominu.d.aq x19, x14, (x8)
fclass.d x15, f18
csrrs x13, fflags, x0
divu x19, x15, x15
slt x16, x19, x13
li x10, 2415919042
sw x18, 5(x10)
fsgnjx.s f20, f18, f20
csrrs x15, fflags, x0
addiw x20, x13, -1937
sh1add.uw x14, x16, x19
fmax.s f20, f19, f20
csrrs x18, fflags, x0
mulw x18, x14, x20
li x12, 2415919061
lw x18, 12(x12)
fmv.x.d x15, f20
csrrs x14, fflags, x0
c.slli x19, 28
fsgnjx.d f20, f17, f19
csrrs x14, fflags, x0
li x9, 2415919064
c.ld x15, 0(x9)
fence.i
addi x19, x17, 1198
li x12, 2415919033
fsd f16, 2(x12)
csrrs x16, fflags, x0
li x11, 2415919042
amoswap.d.rl x17, x13, (x11)
li x11, 2415919037
amomin.d.aqrl x19, x15, (x11)
fnmsub.s f13, f14, f14, f14, dyn
csrrs x18, fflags, x0
divw x13, x16, x15
li x16, -5013952061092890624
csrrw x13, mtval, x16
fence.i
fcvt.s.l f13, x14, rtz
csrrs x14, fflags, x0
c.ebreak
sext.b x14, x18
sllw x13, x15, x14
c.andi x15, -9
fcvt.s.l f16, x18, rmm
csrrs x15, fflags, x0
c.nop
fsub.s f15, f13, f18, rtz
csrrs x16, fflags, x0
clz x17, x20
fround.d f15, f17, dyn
csrrs x20, fflags, x0
li x8, 2415919060
fsw f14, 15(x8)
csrrs x15, fflags, x0
lui x13, 315392
bseti x18, x18, 40
orc.b x13, x17
remuw x17, x20, x18
fle.s x14, f18, f14
csrrs x14, fflags, x0
mulh x15, x15, x13
divw x15, x20, x14
c.li x14, 21
fcvt.l.s x20, f17, rne
csrrs x20, fflags, x0
fsgnj.s f13, f19, f19
csrrs x20, fflags, x0
fsqrt.d f19, f17, dyn
csrrs x15, fflags, x0
fcvt.l.s x15, f20, rne
csrrs x14, fflags, x0
mulw x14, x14, x16
bset x14, x14, x17
sltu x13, x15, x16
li x12, 2415919070
amoadd.w.aqrl x16, x16, (x12)
fltq.s x15, f20, f16
csrrs x13, fflags, x0
fle.d x15, f17, f17
csrrs x15, fflags, x0
c.addiw x13, 4
fence.tso
csrrci x13, dscratch1, 15
slliw x20, x14, 19
li x8, 2415919043
fld f19, 16(x8)
csrrs x14, fflags, x0
ori x15, x15, 1775
subw x13, x17, x18
rem x20, x18, x18
mulw x15, x14, x20
fence.i
fle.d x16, f18, f17
csrrs x18, fflags, x0
fence.i
li x9, 2415919070
amoxor.w x14, x17, (x9)
fence iow, ir
c.lui x14, 0xfffe0
li x9, 2415919055
amomax.w.aq x18, x14, (x9)
li x9, 2415919068
amoswap.w.aq x15, x14, (x9)
fsgnjx.s f14, f19, f15
csrrs x15, fflags, x0
divu x18, x18, x17
c.mv x13, x13
fnmsub.d f15, f14, f20, f18, dyn
csrrs x15, fflags, x0
rem x16, x19, x19
fadd.d f19, f17, f19, rup
csrrs x18, fflags, x0
c.addw x14, x13
feq.s x17, f16, f20
csrrs x16, fflags, x0
add.uw x14, x16, x16
li x12, 2415919051
lw x18, 7(x12)
fcvt.lu.s x13, f17, dyn
csrrs x15, fflags, x0
bexti x20, x14, 21
c.slli x14, 23
fminm.s f19, f14, f15
csrrs x20, fflags, x0
mulhsu x15, x17, x13
fcvt.wu.s x19, f20, rdn
csrrs x20, fflags, x0
li x8, 2415919034
amomaxu.w.aqrl x13, x14, (x8)
li x12, 2415919053
fld f19, 2(x12)
csrrs x15, fflags, x0
mulhsu x18, x13, x20
add.uw x16, x17, x18
fmv.x.d x13, f18
csrrs x13, fflags, x0
lui x18, 983040
li x10, 2415919044
amominu.d x19, x13, (x10)
li x8, 2415919038
lb x18, 15(x8)
li x11, 2415919043
amoadd.d.rl x20, x19, (x11)
cpop x20, x13
c.addi16sp sp, 16
c.mv x20, x13
clz x16, x18
fcvt.s.l f13, x20, rup
csrrs x18, fflags, x0
fltq.s x14, f15, f17
csrrs x18, fflags, x0
div x18, x14, x20
srliw x17, x17, 2
srlw x17, x16, x14
c.addiw x14, -13
bseti x13, x16, 30
rem x19, x13, x14
fround.d f17, f19, dyn
csrrs x17, fflags, x0
srliw x14, x14, 4
divw x19, x20, x14
li x9, 2415919049
lh x15, 7(x9)
c.slli x16, 25
xor x14, x16, x16
li x8, 2415919041
lwu x14, 0(x8)
remuw x20, x19, x19
fcvt.d.lu f20, x20, rdn
csrrs x19, fflags, x0
sllw x20, x20, x16
fsgnj.s f17, f18, f20
csrrs x14, fflags, x0
fround.d f15, f15, rmm
csrrs x14, fflags, x0
add x17, x15, x18
li x10, 2415919033
fsw f13, 5(x10)
csrrs x13, fflags, x0
minu x20, x17, x17
fcvt.wu.d x15, f19, rup
csrrs x14, fflags, x0
fround.s f16, f20, rmm
csrrs x16, fflags, x0
li x11, 2415919055
lb x17, 14(x11)
fcvt.s.w f17, x18, rtz
csrrs x18, fflags, x0
li x2, 2415919037
c.swsp x20, 0(sp)
max x17, x19, x16
rem x16, x19, x17
fence.i
ctz x17, x15
fsgnjn.s f18, f18, f14
csrrs x19, fflags, x0
sllw x16, x14, x20
li x13, 0
csrrw x16, frm, x13
clz x17, x14
fsgnjx.d f13, f14, f18
csrrs x14, fflags, x0
xori x13, x20, 1518
add x14, x20, x19
fcvt.d.l f19, x18, rmm
csrrs x20, fflags, x0
li x2, 2415919046
c.ldsp x19, 8(sp)
addiw x13, x17, 1309
addw x20, x14, x16
fle.d x16, f15, f15
csrrs x18, fflags, x0
li x15, -881106819707675671
csrrw x18, instret, x15
fence.i
fence.tso
slli x14, x17, 24
fcvt.w.s x14, f17, rdn
csrrs x16, fflags, x0
fnmsub.s f14, f13, f20, f15, rup
csrrs x18, fflags, x0
c.subw x14, x13
fcvt.l.d x13, f17, rne
csrrs x13, fflags, x0
and x19, x13, x15
flt.s x18, f14, f16
csrrs x14, fflags, x0
divw x13, x15, x16
fmv.x.w x14, f14
csrrs x14, fflags, x0
fnmadd.d f20, f13, f14, f18, rtz
csrrs x16, fflags, x0
fcvt.wu.d x14, f13, rup
csrrs x14, fflags, x0
sllw x17, x14, x13
li x12, 2415919039
amoand.w.aqrl x17, x15, (x12)
fnmadd.d f13, f18, f20, f19, rtz
csrrs x14, fflags, x0
c.addiw x15, 11
sraw x16, x17, x20
sraiw x17, x16, 16
li x17, -4584662127596106344
csrrc x18, dpc, x17
divw x15, x18, x13
fmv.x.d x16, f15
csrrs x13, fflags, x0
li x12, 2415919048
sb x18, 14(x12)
c.srli x15, 48
sllw x18, x19, x14
sh1add.uw x16, x16, x19
fcvt.d.l f19, x20, rtz
csrrs x16, fflags, x0
remuw x16, x16, x13
c.sub x14, x14
li x9, 2415919032
amoswap.w x17, x18, (x9)
addw x15, x18, x15
and x16, x17, x20
fle.s x16, f15, f15
csrrs x19, fflags, x0
fcvt.d.w f16, x16
csrrs x20, fflags, x0
fclass.d x16, f20
csrrs x19, fflags, x0
fround.d f14, f20, rtz
csrrs x15, fflags, x0
c.li x13, 29
fle.d x18, f20, f14
csrrs x14, fflags, x0
c.addiw x17, -31
fnmsub.d f19, f19, f16, f19, dyn
csrrs x17, fflags, x0
fence.i
fmv.x.w x14, f17
csrrs x19, fflags, x0
li x12, 2415919048
amoand.w x16, x19, (x12)
fcvt.d.lu f13, x16, rtz
csrrs x14, fflags, x0
fcvt.w.d x14, f18, rne
csrrs x14, fflags, x0
clz x15, x18
fle.s x19, f14, f14
csrrs x19, fflags, x0
divw x19, x19, x16
sltiu x16, x13, -439
fclass.s x13, f19
csrrs x14, fflags, x0
sltiu x19, x17, 46
fcvt.w.s x20, f17, rmm
csrrs x15, fflags, x0
fcvt.s.d f17, f14, rup
csrrs x18, fflags, x0
fsqrt.d f16, f15, rtz
csrrs x19, fflags, x0
add x16, x13, x20
fmin.d f19, f19, f20
csrrs x17, fflags, x0
sh3add x14, x18, x13
fence.i
fclass.s x20, f16
csrrs x19, fflags, x0
c.add x15, x19
sll x13, x15, x13
fdiv.s f17, f14, f14, rup
csrrs x17, fflags, x0
sll x13, x19, x15
fcvt.d.s f19, f20
csrrs x19, fflags, x0
fsub.d f20, f20, f17, rne
csrrs x14, fflags, x0
feq.s x16, f18, f20
csrrs x15, fflags, x0
fence.i
maxu x19, x15, x15
fnmadd.s f14, f17, f16, f20, rtz
csrrs x16, fflags, x0
clzw x14, x19
fnmadd.d f15, f15, f20, f13, rmm
csrrs x18, fflags, x0
fminm.d f16, f14, f17
csrrs x18, fflags, x0
cpop x16, x13
fmin.d f20, f17, f16
csrrs x14, fflags, x0
li x9, 2415919040
fsw f19, 15(x9)
csrrs x15, fflags, x0
c.mv x20, x20
fcvt.d.wu f17, x19
csrrs x19, fflags, x0
remw x18, x16, x14
fsqrt.s f19, f15, dyn
csrrs x18, fflags, x0
clz x14, x16
fadd.s f13, f14, f17, dyn
csrrs x20, fflags, x0
fcvt.d.l f16, x16, dyn
csrrs x16, fflags, x0
sltiu x16, x14, 1002
sltiu x19, x16, -264
fsgnj.d f13, f18, f16
csrrs x13, fflags, x0
c.subw x15, x15
rem x18, x20, x18
li x9, 2415919037
amomax.w.aq x16, x13, (x9)
bclr x16, x20, x20
fcvt.s.d f14, f20, rmm
csrrs x15, fflags, x0
bexti x17, x13, 39
fcvt.l.s x19, f20, rdn
csrrs x14, fflags, x0
sh1add.uw x18, x13, x20
fcvt.d.wu f14, x19
csrrs x20, fflags, x0
mul x16, x19, x20
fcvt.w.s x13, f18, rtz
csrrs x13, fflags, x0
c.addw x15, x13
li x9, 2415919041
amoadd.d.aqrl x15, x19, (x9)
mulw x16, x14, x15
li x10, 2415919058
c.sw x14, 12(x10)
c.nop
li x9, 2415919060
amoor.w.aq x15, x18, (x9)
bclr x16, x13, x16
li x11, 2415919035
sw x14, 3(x11)
maxu x16, x17, x16
c.subw x14, x13
mulhu x14, x16, x20
srl x17, x19, x20
fcvt.lu.s x14, f17, dyn
csrrs x14, fflags, x0
fsgnjn.d f20, f13, f19
csrrs x20, fflags, x0
fsqrt.s f16, f18, rtz
csrrs x16, fflags, x0
fmv.x.w x16, f16
csrrs x18, fflags, x0
slti x19, x17, 572
fmin.s f17, f16, f15
csrrs x17, fflags, x0
fadd.d f20, f15, f14, dyn
csrrs x17, fflags, x0
fmv.x.d x19, f16
csrrs x20, fflags, x0
or x15, x14, x19
fcvt.d.l f14, x19, rmm
csrrs x15, fflags, x0
li x9, 2415919034
fsd f19, 0(x9)
csrrs x17, fflags, x0
li x9, 2415919055
amoswap.w x18, x19, (x9)
fmv.w.x f13, x16
csrrs x18, fflags, x0
c.mv x16, x16
fmin.d f16, f20, f18
csrrs x15, fflags, x0
li x2, 2415919071
c.lwsp x17, 4(sp)
li x12, 2415919057
sb x18, 5(x12)
li x11, 2415919060
fsd f14, 3(x11)
csrrs x17, fflags, x0
bext x16, x13, x18
c.srai x15, 6
srl x18, x18, x20
lui x14, 229376
add.uw x15, x13, x14
slt x16, x20, x19
fcvt.s.l f19, x14, rtz
csrrs x15, fflags, x0
fmin.s f16, f16, f14
csrrs x14, fflags, x0
li x2, 2415919046
c.sdsp x15, 0(sp)
li x11, 2415919058
lwu x14, 5(x11)
bset x16, x18, x13
divw x17, x20, x17
fmul.s f15, f16, f18, rup
csrrs x15, fflags, x0
fleq.s x16, f15, f13
csrrs x13, fflags, x0
zext.h x16, x20
li x9, 2415919056
amomin.d.rl x19, x19, (x9)
c.and x14, x13
fcvt.s.l f20, x13, dyn
csrrs x18, fflags, x0
slt x19, x17, x15
bset x17, x17, x16
fmsub.d f16, f18, f18, f16, dyn
csrrs x13, fflags, x0
fence.i
srliw x19, x15, 21
and x18, x16, x20
srlw x17, x19, x20
subw x14, x16, x13
bexti x19, x15, 62
fmsub.d f17, f18, f18, f14, dyn
csrrs x13, fflags, x0
sra x17, x16, x14
fence.i
c.ebreak
li x11, 2415919053
c.lw x14, 16(x11)
sh2add.uw x17, x18, x14
fence.i
sh2add x20, x19, x15
fdiv.s f16, f16, f15, rdn
csrrs x20, fflags, x0
sub x20, x16, x15
slli.uw x15, x20, 35
clzw x17, x18
fsqrt.d f20, f20, rne
csrrs x16, fflags, x0
sh1add.uw x19, x19, x18
li x10, 2415919034
c.ld x15, 8(x10)
cpop x15, x16
max x19, x16, x13
csrrci x19, dpc, 27
li x10, 2415919048
sh x17, 9(x10)
fmax.d f13, f20, f15
csrrs x13, fflags, x0
li x9, 2415919068
sd x17, 0(x9)
fmsub.s f15, f19, f16, f20, rtz
csrrs x18, fflags, x0
fnmsub.d f14, f13, f17, f18, rne
csrrs x19, fflags, x0
fcvt.s.w f13, x19, rup
csrrs x20, fflags, x0
and x16, x19, x20
fltq.s x17, f15, f20
csrrs x17, fflags, x0
sh3add x20, x20, x20
sh2add.uw x16, x14, x14
c.srli x14, 18
li x10, 2415919068
amoadd.d.aqrl x15, x17, (x10)
addw x13, x13, x15
fround.d f14, f17, rdn
csrrs x15, fflags, x0
li x8, 2415919051
sd x17, 7(x8)
div x18, x16, x19
li x9, 2415919071
sw x16, 13(x9)
and x19, x14, x18
bclr x14, x16, x14
c.lui x19, 0x3
fclass.d x18, f14
csrrs x20, fflags, x0
fclass.d x15, f16
csrrs x16, fflags, x0
fcvt.s.w f17, x15, dyn
csrrs x15, fflags, x0
remuw x16, x17, x19
fclass.s x13, f20
csrrs x16, fflags, x0
li x11, 2415919056
ld x13, 3(x11)
fclass.s x14, f20
csrrs x19, fflags, x0
sext.h x19, x13
fence.i
fcvt.d.wu f18, x18
csrrs x15, fflags, x0
sllw x17, x19, x20
fcvtmod.w.d x20, f19, rtz
csrrs x16, fflags, x0
addiw x15, x19, 1022
slti x13, x17, 454
li x8, 2415919060
amomin.d.aq x16, x18, (x8)
ctz x19, x15
fcvt.s.lu f19, x20, dyn
csrrs x13, fflags, x0
remu x16, x17, x14
addiw x16, x20, -1774
bset x19, x20, x16
fmadd.d f15, f13, f19, f20, rne
csrrs x13, fflags, x0
c.or x15, x13
fclass.s x17, f16
csrrs x20, fflags, x0
max x16, x20, x20
li x11, 2415919068
amoswap.d x14, x16, (x11)
li x2, 2415919038
c.sdsp x18, 16(sp)
li x9, 2415919040
c.lw x13, 16(x9)
c.add x14, x18
c.subw x15, x14
li x9, 2415919067
amoand.w.aq x13, x13, (x9)
sext.b x19, x19
c.lui x14, 0xfffe4
clz x14, x19
mulhu x15, x14, x15
binvi x19, x15, 27
c.lui x16, 0x15
flt.s x18, f17, f16
csrrs x17, fflags, x0
fnmadd.s f16, f13, f16, f20, dyn
csrrs x14, fflags, x0
li x12, 2415919037
sh x13, 5(x12)
fnmsub.d f20, f19, f16, f13, rtz
csrrs x15, fflags, x0
subw x14, x18, x15
fleq.d x15, f20, f14
csrrs x19, fflags, x0
fclass.d x18, f15
csrrs x17, fflags, x0
min x13, x17, x14
li x12, 2415919056
c.sw x14, 16(x12)
fcvt.wu.s x19, f20, rtz
csrrs x20, fflags, x0
li x8, 2415919045
lb x16, 7(x8)
c.add x16, x14
li x8, 2415919042
amoxor.d.rl x17, x13, (x8)
li x9, 2415919047
c.ld x15, 8(x9)
rem x16, x14, x18
li x11, 2415919057
amoor.d.aq x13, x20, (x11)
c.addi16sp sp, 16
fcvt.wu.d x13, f16, rne
csrrs x14, fflags, x0
fmin.d f18, f20, f17
csrrs x19, fflags, x0
li x9, 2415919041
sd x14, 5(x9)
sh2add x13, x17, x16
li x11, 2415919071
fsw f20, 1(x11)
csrrs x15, fflags, x0
fcvt.d.s f18, f14
csrrs x13, fflags, x0
li x10, 2415919069
amomin.w.aqrl x19, x20, (x10)
fltq.s x17, f13, f18
csrrs x14, fflags, x0
fmv.x.d x18, f13
csrrs x14, fflags, x0
fence.i
li x12, 2415919045
amoand.w.aqrl x20, x18, (x12)
fadd.s f13, f13, f15, rtz
csrrs x13, fflags, x0
sh3add.uw x19, x20, x13
srai x18, x14, 2
fcvt.lu.d x20, f16, rup
csrrs x18, fflags, x0
fcvt.s.lu f14, x17, rtz
csrrs x17, fflags, x0
bclri x16, x19, 9
li x11, 2415919041
lwu x20, 0(x11)
fsgnj.s f20, f14, f16
csrrs x16, fflags, x0
c.li x17, -25
fmaxm.s f18, f18, f16
csrrs x15, fflags, x0
fcvt.wu.s x17, f17, rtz
csrrs x15, fflags, x0
li x9, 2415919036
c.sd x13, 16(x9)
fleq.d x19, f13, f14
csrrs x13, fflags, x0
sllw x16, x13, x16
fminm.d f16, f20, f17
csrrs x20, fflags, x0
froundnx.d f17, f13, dyn
csrrs x14, fflags, x0
fmsub.d f13, f18, f13, f20, dyn
csrrs x15, fflags, x0
minu x19, x13, x17
fmv.x.w x20, f17
csrrs x17, fflags, x0
fsgnj.s f18, f19, f17
csrrs x15, fflags, x0
li x10, 2415919072
c.sd x15, 0(x10)
li x8, 2415919038
sb x20, 8(x8)
cpop x14, x17
li x10, 2415919035
c.ld x13, 8(x10)
binvi x19, x20, 12
li x11, 2415919069
sw x20, 11(x11)
flt.d x20, f13, f18
csrrs x20, fflags, x0
fnmadd.s f15, f20, f17, f20, rne
csrrs x19, fflags, x0
li x8, 2415919046
amoadd.w.aqrl x17, x14, (x8)
fmv.x.d x17, f16
csrrs x18, fflags, x0
li x8, 2415919056
amoswap.w.aqrl x17, x13, (x8)
c.mv x17, x20
ctz x17, x17
divuw x19, x14, x14
li x8, 2415919072
amoor.w x19, x20, (x8)
andi x16, x16, 1159
fmv.d.x f16, x19
csrrs x17, fflags, x0
fcvt.s.wu f20, x17, dyn
csrrs x16, fflags, x0
li x9, 2415919049
fsw f13, 13(x9)
csrrs x13, fflags, x0
c.andi x14, -31
bclri x13, x14, 42
li x9, 2415919052
amomax.d.rl x20, x17, (x9)
c.addiw x13, -16
fadd.d f17, f17, f17, rup
csrrs x13, fflags, x0
srli x18, x19, 5
ctzw x17, x18
add.uw x13, x19, x19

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