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
li x13, 0x8c53d54cc2cac168
li x14, 0xc8726ee0340632e
li x15, 0x4999a8ed42425a8c
li x16, 0x21d3faadf56eb33e
li x17, 0xa7db17c608fa0eed
li x18, 0x8f688f4b7b1abeaf
li x19, 0xfd49a2ac4cb5147f
li x20, 0x285ee6864ec8853a
li x8, 0xb1d8ee17a17e6079
fmv.d.x f13, x8
li x8, 0x584cb1d3abdb38b3
fmv.d.x f14, x8
li x8, 0x4dbf27dd2d61da06
fmv.d.x f15, x8
li x8, 0x950578b96ee1a19f
fmv.d.x f16, x8
li x8, 0x2ef7d7988eafe7e
fmv.d.x f17, x8
li x8, 0x84ec2aae4349aa9
fmv.d.x f18, x8
li x8, 0xfda47902e01bc9d0
fmv.d.x f19, x8
li x8, 0xe4ffbbba1a4a4029
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe989db1f3c5faa3
sd x10, 0(x9)
li x10, 0x6256e4f9f80bf22e
sd x10, 8(x9)
li x10, 0x28cda4ca0e9e5eec
sd x10, 16(x9)
li x10, 0x5ab202612080f5c1
sd x10, 24(x9)
li x10, 0x91a5b7de24989d2b
sd x10, 32(x9)
li x10, 0x130d0663f80eaeb4
sd x10, 40(x9)
li x10, 0xde3d09dd06182e3
sd x10, 48(x9)
li x10, 0x3d0fdf4326ba7192
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
mul x14, x13, x18
cpop x15, x13
froundnx.d f18, f20, rdn
csrrs x15, fflags, x0
fnmadd.d f18, f13, f15, f19, rmm
csrrs x20, fflags, x0
li x12, 2415919038
fsw f17, 7(x12)
csrrs x19, fflags, x0
fcvt.d.wu f15, x14
csrrs x13, fflags, x0
li x2, 2415919067
c.swsp x16, 0(sp)
fence.tso
fsgnj.d f18, f13, f14
csrrs x20, fflags, x0
fminm.s f17, f17, f14
csrrs x17, fflags, x0
flt.d x15, f14, f20
csrrs x15, fflags, x0
li x9, 2415919063
c.ld x14, 0(x9)
fence.i
li x8, 2415919058
amomin.w x16, x20, (x8)
srli x14, x16, 14
c.mv x17, x17
li x2, 2415919053
c.sdsp x13, 0(sp)
sub x17, x18, x18
c.lui x13, 0x11
bseti x13, x20, 56
srai x19, x16, 28
fnmadd.s f18, f16, f20, f19, dyn
csrrs x18, fflags, x0
c.slli x13, 6
li x2, 2415919054
c.sdsp x19, 0(sp)
li x2, 2415919054
c.swsp x14, 16(sp)
fcvt.wu.s x19, f19, dyn
csrrs x19, fflags, x0
sraiw x20, x14, 9
fcvt.s.l f18, x14, rne
csrrs x19, fflags, x0
c.xor x15, x15
fnmsub.s f20, f14, f14, f14, dyn
csrrs x13, fflags, x0
fcvt.l.s x18, f15, dyn
csrrs x13, fflags, x0
rem x19, x16, x16
maxu x17, x20, x14
fltq.d x19, f15, f17
csrrs x20, fflags, x0
slliw x14, x20, 26
fli.s f16, 1.75
csrrs x17, fflags, x0
bclri x19, x15, 4
c.li x17, 7
srl x13, x20, x17
c.xor x15, x14
li x11, 2415919063
c.sd x14, 16(x11)
clzw x15, x13
sll x19, x14, x17
sh1add.uw x13, x14, x17
c.slli x18, 61
sh3add.uw x15, x13, x15
csrrwi x20, time, 12
fence.i
fsgnj.d f17, f13, f16
csrrs x19, fflags, x0
fcvt.d.wu f13, x14
csrrs x18, fflags, x0
fence iw, or
li x2, 2415919039
c.sdsp x16, 0(sp)
bset x14, x16, x16
fmv.x.w x19, f19
csrrs x19, fflags, x0
li x9, 2415919048
amoand.w.aq x14, x16, (x9)
c.sub x13, x13
li x12, 2415919064
amoxor.d x13, x18, (x12)
c.addw x15, x15
fence.i
fmv.x.w x16, f13
csrrs x16, fflags, x0
sh3add x16, x18, x18
c.slli x17, 34
c.and x15, x14
fence.i
slt x16, x20, x19
fcvt.wu.s x15, f13, dyn
csrrs x16, fflags, x0
fsgnjx.s f13, f18, f17
csrrs x17, fflags, x0
froundnx.d f14, f17, rup
csrrs x15, fflags, x0
fcvt.s.wu f13, x13, dyn
csrrs x19, fflags, x0
fcvt.lu.d x20, f14, dyn
csrrs x16, fflags, x0
li x9, 2415919061
c.sd x15, 8(x9)
add x18, x17, x14
slli.uw x14, x13, 18
div x17, x16, x16
fcvt.l.s x13, f15, rmm
csrrs x19, fflags, x0
froundnx.s f20, f16, rne
csrrs x14, fflags, x0
li x9, 2415919061
sh x19, 12(x9)
li x10, 2415919034
flw f17, 5(x10)
csrrs x19, fflags, x0
li x12, 2415919046
lhu x14, 8(x12)
li x8, 2415919059
lbu x16, 16(x8)
fcvt.d.s f18, f18
csrrs x15, fflags, x0
li x10, 2415919068
amoswap.d.aqrl x19, x15, (x10)
c.addiw x16, 31
li x10, 2415919043
amoxor.w.rl x19, x20, (x10)
fminm.s f19, f20, f17
csrrs x19, fflags, x0
fence.tso
rem x19, x20, x13
mulw x20, x14, x15
fsqrt.d f19, f17, dyn
csrrs x20, fflags, x0
fcvt.s.w f15, x16, dyn
csrrs x15, fflags, x0
fli.d f15, 0x1.0p-16
csrrs x18, fflags, x0
li x10, 2415919072
amomaxu.w.aqrl x20, x18, (x10)
li x11, 2415919032
amomaxu.w.aq x15, x18, (x11)
sh3add.uw x15, x13, x19
orc.b x19, x16
fmsub.d f16, f17, f15, f20, dyn
csrrs x14, fflags, x0
fmv.x.w x15, f13
csrrs x18, fflags, x0
fsqrt.s f15, f19, dyn
csrrs x14, fflags, x0
li x9, 2415919049
ld x17, 12(x9)
maxu x20, x20, x14
fmsub.s f18, f20, f18, f20, rtz
csrrs x17, fflags, x0
sll x16, x18, x18
li x10, 2415919050
amomaxu.d x19, x16, (x10)
divw x14, x15, x18
li x10, 2415919071
amoand.d.aqrl x19, x17, (x10)
fmsub.s f17, f16, f19, f19, dyn
csrrs x16, fflags, x0
fsgnj.s f19, f18, f20
csrrs x20, fflags, x0
fadd.s f20, f18, f17, dyn
csrrs x18, fflags, x0
fsgnjx.d f18, f14, f17
csrrs x17, fflags, x0
feq.d x17, f17, f15
csrrs x19, fflags, x0
clz x15, x18
sltu x20, x17, x15
li x10, 2415919040
fld f15, 11(x10)
csrrs x17, fflags, x0
fcvt.lu.s x15, f18, dyn
csrrs x20, fflags, x0
sh3add.uw x14, x14, x19
ori x15, x20, 1996
li x9, 2415919059
ld x15, 4(x9)
c.srai x15, 16
fcvt.s.d f15, f17, rup
csrrs x18, fflags, x0
clzw x13, x15
li x2, 2415919046
c.lwsp x16, 16(sp)
binvi x14, x13, 34
fmv.d.x f16, x15
csrrs x16, fflags, x0
fcvt.l.d x14, f13, rne
csrrs x17, fflags, x0
srai x17, x20, 9
ctz x18, x15
mulhsu x18, x18, x15
fcvt.d.lu f15, x14, rtz
csrrs x19, fflags, x0
sh2add x13, x15, x17
fminm.d f20, f14, f14
csrrs x17, fflags, x0
fsgnj.s f19, f14, f16
csrrs x20, fflags, x0
srliw x20, x14, 8
li x8, 2415919053
fld f20, 4(x8)
csrrs x16, fflags, x0
flt.s x15, f14, f13
csrrs x13, fflags, x0
min x16, x18, x15
fle.s x16, f19, f13
csrrs x17, fflags, x0
zext.h x15, x14
fadd.s f18, f14, f19, dyn
csrrs x16, fflags, x0
fcvt.lu.s x20, f14, dyn
csrrs x19, fflags, x0
fence.i
min x18, x17, x19
srai x16, x14, 15
fcvt.s.lu f13, x18, dyn
csrrs x14, fflags, x0
li x8, 2415919033
amoxor.w.aqrl x20, x16, (x8)
li x11, 2415919042
amoadd.w x15, x16, (x11)
fadd.d f20, f17, f18, rne
csrrs x17, fflags, x0
li x2, 2415919045
c.ldsp x19, 8(sp)
fmul.d f15, f19, f15, rne
csrrs x13, fflags, x0
clzw x13, x16
fmadd.d f20, f17, f16, f18, rmm
csrrs x16, fflags, x0
srli x19, x14, 14
fsgnj.d f19, f15, f17
csrrs x14, fflags, x0
fcvt.l.d x17, f13, rup
csrrs x20, fflags, x0
fdiv.s f13, f19, f18, dyn
csrrs x19, fflags, x0
srlw x15, x20, x15
li x9, 2415919064
amoxor.w.rl x20, x15, (x9)
subw x18, x17, x13
li x9, 2415919050
amominu.w.aq x18, x15, (x9)
li x12, 2415919032
amoand.w.aqrl x18, x19, (x12)
fcvt.wu.d x19, f13, rtz
csrrs x16, fflags, x0
fmadd.s f19, f16, f19, f14, dyn
csrrs x20, fflags, x0
fmsub.d f17, f14, f15, f15, rup
csrrs x17, fflags, x0
slli.uw x15, x16, 34
fmin.d f15, f14, f19
csrrs x14, fflags, x0
li x2, 2415919069
c.ldsp x13, 8(sp)
fdiv.s f15, f19, f18, rmm
csrrs x13, fflags, x0
and x16, x14, x14
fleq.s x17, f17, f18
csrrs x19, fflags, x0
fcvt.w.s x19, f16, dyn
csrrs x17, fflags, x0
and x15, x15, x16
divuw x17, x18, x13
fcvt.wu.d x14, f13, rmm
csrrs x18, fflags, x0
sraiw x13, x18, 21
fence.i
li x12, 2415919044
amomax.d.aqrl x20, x13, (x12)
min x18, x14, x15
fmsub.s f15, f20, f17, f16, dyn
csrrs x18, fflags, x0
c.slli x15, 63
c.and x14, x13
c.andi x15, -9
li x12, 2415919035
amoor.w.rl x15, x14, (x12)
div x19, x18, x16
li x14, 2038689878781246212
csrrw x13, dpc, x14
feq.d x13, f20, f17
csrrs x15, fflags, x0
fence.i
fsgnjx.s f17, f20, f17
csrrs x17, fflags, x0
li x9, 2415919066
lh x17, 15(x9)
fnmadd.s f20, f20, f20, f16, rup
csrrs x15, fflags, x0
fnmsub.d f14, f15, f15, f17, rtz
csrrs x17, fflags, x0
sh1add.uw x16, x18, x20
fleq.s x18, f13, f17
csrrs x15, fflags, x0
c.subw x13, x14
mulw x16, x18, x19
mulh x18, x17, x13
flt.d x16, f13, f14
csrrs x14, fflags, x0
fadd.d f16, f19, f20, rdn
csrrs x18, fflags, x0
maxu x13, x14, x19
slti x19, x15, 1219
ctz x20, x16
fsgnjx.d f18, f16, f19
csrrs x15, fflags, x0
bclri x19, x14, 27
li x12, 2415919060
c.lw x15, 0(x12)
li x8, 2415919045
amoand.w x13, x16, (x8)
fltq.d x13, f20, f13
csrrs x17, fflags, x0
bseti x13, x19, 31
fle.s x20, f16, f15
csrrs x18, fflags, x0
fsgnj.d f13, f13, f16
csrrs x20, fflags, x0
divu x14, x17, x18
c.nop
li x11, 2415919052
amomax.w.rl x19, x20, (x11)
mulhu x16, x14, x17
fcvt.s.w f20, x14, rne
csrrs x17, fflags, x0
fcvt.wu.d x18, f14, dyn
csrrs x19, fflags, x0
c.xor x15, x14
cpopw x13, x18
li x10, 2415919039
lb x19, 11(x10)
add.uw x19, x15, x17
sext.h x13, x16
sh2add x18, x15, x16
fmax.s f16, f14, f16
csrrs x19, fflags, x0
sltu x17, x17, x16
binv x18, x18, x18
bext x13, x16, x17
c.li x19, -16
feq.s x16, f13, f19
csrrs x18, fflags, x0
fmv.x.w x16, f15
csrrs x15, fflags, x0
xor x18, x16, x18
c.xor x15, x15
fcvt.lu.s x14, f20, rtz
csrrs x13, fflags, x0
li x9, 2415919043
lw x15, 6(x9)
fdiv.d f15, f20, f13, dyn
csrrs x16, fflags, x0
fmsub.d f19, f18, f19, f15, rup
csrrs x17, fflags, x0
sraiw x16, x18, 26
li x11, 2415919038
amomax.d.aqrl x17, x16, (x11)
li x10, 2415919035
amoor.w.aqrl x13, x14, (x10)
zext.h x16, x19
fcvt.wu.d x20, f13, dyn
csrrs x16, fflags, x0
fmv.d.x f18, x20
csrrs x18, fflags, x0
remw x18, x13, x13
fcvt.l.d x17, f19, dyn
csrrs x18, fflags, x0
fltq.d x20, f13, f20
csrrs x19, fflags, x0
slt x16, x14, x17
addw x18, x19, x18
sh3add x16, x16, x20
addiw x14, x17, -1665
c.addw x13, x13
li x12, 2415919048
amoxor.w.aq x17, x18, (x12)
fadd.d f14, f20, f20, dyn
csrrs x16, fflags, x0
binvi x13, x14, 33
fence.i
c.xor x13, x15
binv x18, x13, x20
sh1add.uw x20, x17, x17
bext x14, x13, x16
fsgnjn.d f15, f14, f20
csrrs x14, fflags, x0
flt.d x17, f17, f16
csrrs x15, fflags, x0
mulw x16, x17, x18
fmax.s f15, f17, f19
csrrs x20, fflags, x0
li x10, 2415919034
amoand.d x19, x18, (x10)
li x12, 2415919072
fsd f14, 7(x12)
csrrs x17, fflags, x0
fsgnjn.s f20, f13, f15
csrrs x17, fflags, x0
fle.d x14, f18, f14
csrrs x14, fflags, x0
fadd.s f18, f16, f15, rmm
csrrs x15, fflags, x0
c.srai x15, 49
remuw x16, x18, x17
fsqrt.s f16, f15, rdn
csrrs x16, fflags, x0
fmv.w.x f19, x17
csrrs x20, fflags, x0
srl x16, x14, x18
clz x19, x17
fcvt.l.s x19, f18, dyn
csrrs x14, fflags, x0
fsqrt.d f13, f13, rdn
csrrs x16, fflags, x0
fmsub.d f13, f17, f17, f19, dyn
csrrs x14, fflags, x0
sh2add x14, x18, x18
fence.i
csrrci x20, dscratch0, 12
fadd.s f20, f20, f20, rmm
csrrs x13, fflags, x0
fle.d x13, f18, f19
csrrs x19, fflags, x0
fence.i
li x12, 2415919033
lb x18, 11(x12)
fcvt.s.d f18, f20, dyn
csrrs x13, fflags, x0
fsgnj.s f20, f19, f19
csrrs x14, fflags, x0
csrrsi x13, dpc, 22
orc.b x19, x14
li x11, 2415919052
sh x16, 15(x11)
c.addiw x14, 21
li x11, 2415919051
lhu x20, 5(x11)
li x9, 2415919039
sb x17, 3(x9)
add x15, x13, x14
fmul.s f16, f13, f18, rtz
csrrs x19, fflags, x0
ori x20, x15, -1990
fcvt.s.wu f19, x14, rdn
csrrs x17, fflags, x0
ctzw x20, x13
clz x17, x19
li x10, 2415919069
amoor.w.aqrl x14, x14, (x10)
fcvt.d.wu f20, x15
csrrs x15, fflags, x0
fmadd.s f19, f15, f19, f19, rtz
csrrs x16, fflags, x0
fnmsub.s f15, f18, f13, f20, dyn
csrrs x19, fflags, x0
fminm.s f16, f15, f15
csrrs x14, fflags, x0
li x12, 2415919039
flw f16, 10(x12)
csrrs x17, fflags, x0
fsub.d f18, f17, f20, dyn
csrrs x20, fflags, x0
li x8, 2415919032
amominu.d.aq x14, x20, (x8)
bclri x17, x17, 20
li x9, 2415919047
amomaxu.d.rl x13, x15, (x9)
fclass.s x17, f20
csrrs x19, fflags, x0
li x2, 2415919068
c.sdsp x14, 16(sp)
sh1add.uw x18, x18, x19
slti x17, x14, -1793
li x8, 2415919057
amomax.w.rl x14, x16, (x8)
c.li x16, -3
remu x14, x16, x16
fcvt.s.l f17, x20, rne
csrrs x13, fflags, x0
fmv.d.x f17, x15
csrrs x20, fflags, x0
slli x14, x15, 19
c.li x15, 8
fence.i
clz x14, x20
mulw x13, x16, x20
li x9, 2415919053
c.ld x13, 8(x9)
addi x20, x14, -1345
li x12, 2415919065
sb x14, 13(x12)
minu x18, x20, x20
sll x16, x17, x16
c.ebreak
li x12, 2415919045
amomax.d.aqrl x17, x14, (x12)
slt x20, x16, x17
fle.d x15, f13, f19
csrrs x15, fflags, x0
flt.d x14, f19, f20
csrrs x13, fflags, x0
fsgnjx.s f14, f18, f18
csrrs x16, fflags, x0
fadd.d f16, f18, f16, rup
csrrs x14, fflags, x0
andi x16, x14, 987
li x2, 2415919042
c.swsp x15, 0(sp)
li x8, 2415919069
amominu.w.rl x17, x17, (x8)
sltu x18, x15, x20
fence.i
fsub.s f18, f16, f14, rup
csrrs x16, fflags, x0
xori x15, x17, -1028
li x10, 2415919071
lbu x19, 7(x10)
slliw x15, x18, 1
and x16, x19, x18
mulh x16, x16, x14
fmax.s f13, f17, f16
csrrs x14, fflags, x0
fmul.s f18, f13, f20, rup
csrrs x15, fflags, x0
flt.s x16, f20, f20
csrrs x19, fflags, x0
li x9, 2415919071
c.ld x15, 0(x9)
fsgnj.s f14, f15, f14
csrrs x14, fflags, x0
maxu x14, x14, x19
fsgnj.s f19, f19, f17
csrrs x19, fflags, x0
subw x20, x20, x18
c.subw x15, x15
fnmsub.d f19, f17, f19, f17, dyn
csrrs x14, fflags, x0
andi x13, x16, -1019
flt.d x17, f18, f19
csrrs x19, fflags, x0
li x10, 2415919056
amomax.d.aqrl x14, x20, (x10)
li x10, 2415919037
amominu.w x20, x14, (x10)
fcvt.l.d x19, f15, rtz
csrrs x18, fflags, x0
fence.i
divuw x17, x18, x14
fcvt.d.lu f20, x15, rne
csrrs x16, fflags, x0
fcvt.d.w f14, x18
csrrs x17, fflags, x0
fmul.d f16, f15, f13, dyn
csrrs x15, fflags, x0
fcvt.lu.d x18, f20, rup
csrrs x19, fflags, x0
fcvt.d.s f16, f17
csrrs x18, fflags, x0
fltq.s x14, f19, f14
csrrs x16, fflags, x0
andi x13, x17, 1947
sext.b x14, x14
fcvt.l.s x17, f14, dyn
csrrs x16, fflags, x0
li x12, 2415919047
amoand.w.aq x13, x13, (x12)
ctzw x20, x20
fsgnjx.d f17, f16, f16
csrrs x18, fflags, x0
fmul.d f18, f13, f17, rdn
csrrs x20, fflags, x0
fmv.w.x f20, x15
csrrs x19, fflags, x0
minu x18, x13, x18
c.addi16sp sp, 16
fadd.d f13, f20, f18, dyn
csrrs x19, fflags, x0
fsgnj.s f20, f20, f13
csrrs x15, fflags, x0
li x9, 2415919063
flw f16, 12(x9)
csrrs x19, fflags, x0
fence.i
bset x16, x16, x13
sllw x20, x18, x13
li x8, 2415919062
lb x16, 13(x8)
c.slli x19, 11
flt.d x19, f20, f18
csrrs x14, fflags, x0
subw x20, x19, x20
fmv.x.d x14, f15
csrrs x15, fflags, x0
li x10, 2415919051
lb x16, 10(x10)
mul x20, x20, x13
fcvt.wu.s x13, f17, rne
csrrs x20, fflags, x0
fminm.d f19, f17, f18
csrrs x19, fflags, x0
fle.d x14, f16, f17
csrrs x16, fflags, x0
ctz x15, x18
slti x16, x13, -936
div x20, x19, x19
li x10, 2415919049
lhu x17, 10(x10)
fmsub.s f15, f14, f19, f20, rdn
csrrs x17, fflags, x0
fadd.s f20, f13, f16, rdn
csrrs x15, fflags, x0
csrrci x14, mtval2, 28
li x12, 2415919061
c.sd x15, 0(x12)
fcvt.l.s x14, f13, rdn
csrrs x16, fflags, x0
bset x18, x19, x19
fsgnjx.d f15, f16, f13
csrrs x17, fflags, x0
slli x18, x19, 54
fsub.d f17, f13, f20, dyn
csrrs x14, fflags, x0
c.mv x17, x18
flt.s x14, f17, f17
csrrs x20, fflags, x0
c.addi16sp sp, 16
mulhsu x14, x20, x13
fle.s x13, f20, f16
csrrs x19, fflags, x0
fcvt.d.l f14, x17, rmm
csrrs x13, fflags, x0
fmaxm.d f14, f17, f15
csrrs x14, fflags, x0
fsgnjx.d f18, f18, f13
csrrs x13, fflags, x0
fmsub.s f20, f15, f16, f18, rtz
csrrs x13, fflags, x0
li x10, 2415919068
amoand.w.aq x14, x15, (x10)
divu x14, x16, x18
li x11, 2415919056
amoor.d.rl x14, x15, (x11)
li x10, 2415919048
c.ld x14, 16(x10)
c.andi x13, 5
fcvt.d.s f19, f18
csrrs x15, fflags, x0
c.li x19, 19
sraiw x14, x17, 0
maxu x20, x13, x20
zext.h x15, x13
li x10, 2415919064
lb x19, 4(x10)
srai x20, x18, 62
cpop x13, x13
max x19, x15, x16
addw x18, x20, x17
fsub.d f15, f20, f18, rtz
csrrs x14, fflags, x0
li x8, 2415919032
c.sw x14, 8(x8)
c.addiw x19, -27
li x9, 2415919041
sh x15, 6(x9)
c.andi x15, -16
fclass.d x18, f13
csrrs x18, fflags, x0
ctz x17, x16
li x9, 2415919071
amoxor.w x18, x15, (x9)
c.addi16sp sp, 16
li x8, 2415919035
lw x19, 14(x8)
li x9, 2415919037
c.sw x15, 8(x9)
fclass.s x19, f18
csrrs x14, fflags, x0
fcvtmod.w.d x15, f16, rtz
csrrs x20, fflags, x0
li x2, 2415919035
c.lwsp x15, 8(sp)
li x2, 2415919047
c.ldsp x14, 0(sp)
c.addw x14, x15
li x12, 2415919044
fld f19, 13(x12)
csrrs x16, fflags, x0
addiw x16, x16, -524
li x8, 2415919039
amoor.w.aqrl x13, x17, (x8)
c.subw x15, x15
c.li x16, -14
fcvt.l.d x15, f13, rtz
csrrs x14, fflags, x0
slli.uw x13, x17, 4
c.srli x15, 32
rem x18, x13, x14
fcvt.wu.d x14, f18, dyn
csrrs x13, fflags, x0
add x17, x17, x15
slli x16, x20, 1
fmv.w.x f18, x14
csrrs x17, fflags, x0
c.srli x14, 48
mulhu x19, x16, x18
fmv.w.x f18, x17
csrrs x16, fflags, x0
ctzw x16, x18
li x9, 2415919052
amoswap.d x14, x17, (x9)
fcvt.s.wu f17, x15, rup
csrrs x19, fflags, x0
li x9, 2415919041
amoand.d x20, x17, (x9)
divu x15, x14, x19
fcvt.wu.d x20, f19, dyn
csrrs x14, fflags, x0
sh2add x14, x17, x13
fence ow, or
fnmadd.d f15, f14, f14, f16, rdn
csrrs x14, fflags, x0
srl x15, x15, x13
srai x13, x17, 1
fmsub.d f20, f15, f18, f20, rup
csrrs x15, fflags, x0
fsgnjx.s f17, f20, f16
csrrs x20, fflags, x0
divu x18, x16, x17
fsub.s f13, f18, f18, rmm
csrrs x20, fflags, x0
li x12, 2415919066
lb x19, 15(x12)
li x11, 2415919063
amomaxu.w.aq x15, x14, (x11)
fli.d f19, 0.3125
csrrs x17, fflags, x0
li x20, 21
csrrs x16, fflags, x20
slli.uw x16, x14, 12
clz x19, x18
bext x16, x19, x20
fsqrt.d f16, f17, rmm
csrrs x18, fflags, x0
fmsub.d f17, f20, f13, f20, rdn
csrrs x19, fflags, x0
mulhu x20, x14, x17
add.uw x13, x14, x18
li x12, 2415919041
amomax.w.aqrl x16, x13, (x12)
remu x19, x20, x16
li x10, 2415919055
lb x20, 14(x10)
li x12, 2415919032
amomaxu.w.aqrl x16, x18, (x12)
li x2, 2415919049
c.lwsp x15, 0(sp)
fence.i
fcvt.s.l f19, x16, rtz
csrrs x19, fflags, x0
fcvt.l.d x15, f18, dyn
csrrs x13, fflags, x0
li x11, 2415919070
c.sd x15, 0(x11)
sh2add x20, x14, x13
c.add x15, x14
sh2add.uw x20, x16, x15
clzw x13, x15
fcvt.d.wu f16, x19
csrrs x15, fflags, x0
remw x15, x18, x17
fminm.s f13, f15, f14
csrrs x13, fflags, x0
li x15, 3
csrrw x15, frm, x15
fmsub.s f13, f15, f16, f18, dyn
csrrs x15, fflags, x0
c.add x16, x13
fmul.s f18, f19, f20, dyn
csrrs x14, fflags, x0
li x8, 2415919032
amominu.w.aq x16, x17, (x8)
fcvt.s.w f14, x17, rdn
csrrs x19, fflags, x0
li x11, 2415919045
amoadd.w x17, x13, (x11)
fcvt.s.l f20, x15, rdn
csrrs x15, fflags, x0
li x2, 2415919068
c.sdsp x17, 8(sp)
fence io, io
bseti x15, x13, 53
fadd.s f20, f16, f20, dyn
csrrs x14, fflags, x0
fmsub.d f13, f18, f13, f20, rne
csrrs x17, fflags, x0
fli.s f20, 0.875
csrrs x14, fflags, x0
binv x15, x19, x13
mulhsu x15, x19, x15
fcvt.w.d x14, f20, rmm
csrrs x13, fflags, x0
srlw x13, x15, x18
li x8, 2415919070
lh x18, 11(x8)
fmaxm.d f13, f14, f14
csrrs x19, fflags, x0
fmv.d.x f15, x19
csrrs x20, fflags, x0
c.sub x13, x14
binvi x14, x17, 24
fmin.s f20, f13, f13
csrrs x13, fflags, x0
li x11, 2415919071
amomin.w.rl x20, x18, (x11)
li x10, 2415919050
lh x17, 10(x10)
c.addiw x17, 20
fli.d f15, 0.25
csrrs x14, fflags, x0
li x9, 2415919042
amoadd.w.aq x20, x13, (x9)
li x10, 2415919043
sb x17, 1(x10)
fcvt.s.lu f15, x16, rtz
csrrs x17, fflags, x0
sll x15, x15, x15
c.srli x14, 25
fround.s f14, f16, rup
csrrs x17, fflags, x0
fmadd.d f16, f19, f20, f14, rne
csrrs x20, fflags, x0
divuw x17, x18, x16
li x8, 2415919063
c.sd x15, 16(x8)
fround.s f19, f14, rmm
csrrs x14, fflags, x0
xor x20, x17, x18
sh1add x17, x18, x15
fcvt.l.d x18, f17, rmm
csrrs x15, fflags, x0
li x2, 2415919033
c.swsp x19, 8(sp)
li x8, 2415919033
amoswap.d.aqrl x17, x20, (x8)
bclri x15, x15, 36
li x2, 2415919043
c.sdsp x20, 8(sp)
fmv.w.x f16, x17
csrrs x15, fflags, x0
fsgnjn.s f16, f17, f13
csrrs x19, fflags, x0
add x14, x20, x16
li x9, 2415919049
amomin.w.aq x20, x19, (x9)
fence.i
fsgnjn.d f16, f13, f20
csrrs x18, fflags, x0
li x9, 2415919041
amoand.d.aq x19, x14, (x9)
fcvt.s.wu f19, x16, dyn
csrrs x18, fflags, x0
fcvt.d.l f18, x15, dyn
csrrs x20, fflags, x0
sext.h x16, x16
fsqrt.s f19, f14, rtz
csrrs x15, fflags, x0
xor x15, x18, x18
sext.b x14, x19
li x11, 2415919044
amominu.w x16, x19, (x11)
li x10, 2415919069
lw x17, 11(x10)
fence.i
fcvt.w.d x14, f18, rmm
csrrs x18, fflags, x0
li x12, 2415919060
sb x19, 7(x12)
sub x18, x16, x17
sllw x14, x20, x15
fmsub.d f13, f16, f13, f14, dyn
csrrs x20, fflags, x0
fli.s f16, 0x1.0p-4
csrrs x14, fflags, x0
slliw x15, x14, 14
sltu x16, x20, x14
li x2, 2415919071
c.lwsp x18, 8(sp)
c.and x14, x14
fround.d f20, f13, dyn
csrrs x17, fflags, x0
srlw x14, x19, x15
remw x15, x20, x15
bclri x19, x19, 28
fclass.s x15, f15
csrrs x20, fflags, x0
ori x19, x18, -583
remu x18, x15, x20
li x12, 2415919057
sd x15, 16(x12)
srli x14, x14, 33
c.srai x13, 50
fminm.d f15, f16, f18
csrrs x13, fflags, x0
fcvt.d.lu f15, x17, rne
csrrs x19, fflags, x0
fmin.s f18, f18, f15
csrrs x19, fflags, x0
fcvt.w.s x17, f18, dyn
csrrs x13, fflags, x0
sll x14, x20, x15
addiw x19, x13, -310
fmaxm.s f17, f17, f17
csrrs x19, fflags, x0
c.li x13, 13
orc.b x20, x17
li x10, 2415919040
sd x15, 10(x10)
bext x13, x13, x19
srli x17, x14, 56
bclr x19, x18, x14
c.xor x15, x14
fcvt.lu.d x18, f19, dyn
csrrs x18, fflags, x0
c.or x13, x15
fence.i
li x2, 2415919048
c.sdsp x15, 16(sp)
subw x17, x18, x13
srlw x17, x19, x20
li x9, 2415919033
amomaxu.w.aqrl x16, x18, (x9)
addw x17, x20, x14
fsub.s f14, f19, f17, dyn
csrrs x15, fflags, x0
li x10, 2415919060
sw x15, 12(x10)
fmin.d f15, f13, f13
csrrs x14, fflags, x0
li x10, 2415919072
amoor.w.aqrl x15, x13, (x10)
sltu x16, x19, x16
fsub.d f15, f13, f13, dyn
csrrs x18, fflags, x0
fli.d f19, 32768.0
csrrs x18, fflags, x0
c.addw x14, x14
sraw x17, x19, x15
fence.i
cpop x15, x18
feq.d x16, f15, f19
csrrs x13, fflags, x0
divu x19, x15, x18
li x9, 2415919060
amomaxu.w.rl x20, x14, (x9)
sh2add.uw x20, x19, x18
li x8, 2415919058
amoswap.d.aq x20, x14, (x8)
fdiv.d f14, f13, f13, dyn
csrrs x17, fflags, x0
li x12, 2415919047
lh x17, 1(x12)
remu x20, x19, x20
min x13, x20, x17
c.sub x14, x14
divuw x16, x19, x19
fadd.d f18, f16, f13, rne
csrrs x19, fflags, x0
lui x20, 413696
fcvt.w.d x17, f14, rup
csrrs x18, fflags, x0
li x9, 2415919064
lb x18, 9(x9)
div x18, x19, x16
fcvt.d.l f20, x15, rne
csrrs x19, fflags, x0
c.ebreak
ori x16, x13, 1735
li x9, 2415919050
amomaxu.d.aq x15, x19, (x9)
flt.s x14, f19, f14
csrrs x13, fflags, x0
froundnx.s f20, f13, rmm
csrrs x16, fflags, x0
sraw x14, x20, x15
li x9, 2415919045
amomax.w x13, x18, (x9)
li x9, 2415919035
sd x19, 14(x9)
c.subw x15, x14
binv x15, x20, x16
sh3add.uw x17, x13, x18
binvi x19, x13, 31
andi x20, x14, 44
fence.i
li x18, 5901391981301950437
csrrw x13, time, x18
fsub.d f17, f18, f18, rup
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