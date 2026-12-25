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
li x13, 0x4b88323ca0999271
li x14, 0x11826d1d09d87237
li x15, 0x55ec498b0bfa315f
li x16, 0x8748655e392e6d3
li x17, 0x7c183ac90378e0ba
li x18, 0xe9f81226ee8877ef
li x19, 0x11a2301dd57e19c8
li x20, 0xc521478fdd1b3809
li x8, 0x4ce526942ad2177
fmv.d.x f13, x8
li x8, 0xfaab97e9596f8eb1
fmv.d.x f14, x8
li x8, 0x15a9f58d93f0522d
fmv.d.x f15, x8
li x8, 0xc9d39ef7ee35197a
fmv.d.x f16, x8
li x8, 0x4716e9a1d735c372
fmv.d.x f17, x8
li x8, 0x2a44749d1b62c1e1
fmv.d.x f18, x8
li x8, 0xd1b7b0cdeaae75e4
fmv.d.x f19, x8
li x8, 0xb8050ad572067e04
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x94e0b0c45d0995e4
sd x10, 0(x9)
li x10, 0x7ce8f76105430411
sd x10, 8(x9)
li x10, 0x6a67ae527bffe830
sd x10, 16(x9)
li x10, 0xe3dfccb899ed75be
sd x10, 24(x9)
li x10, 0x538110d5359e231f
sd x10, 32(x9)
li x10, 0x8f63c03b8d28b139
sd x10, 40(x9)
li x10, 0x260712f7f4ee739a
sd x10, 48(x9)
li x10, 0xb849408a63d0a7db
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919057
c.sdsp x16, 0(sp)
li x12, 2415919041
lw x18, 12(x12)
fence.i
fminm.d f13, f20, f18
csrrs x16, fflags, x0
fsqrt.d f19, f20, dyn
csrrs x17, fflags, x0
li x8, 2415919035
lw x16, 4(x8)
fcvt.s.d f20, f13, rup
csrrs x17, fflags, x0
divuw x20, x17, x13
c.andi x14, 31
c.subw x15, x14
fcvt.wu.d x16, f14, rne
csrrs x17, fflags, x0
li x9, 2415919059
amoswap.d.aq x18, x19, (x9)
fli.s f14, 1.75
csrrs x19, fflags, x0
c.addiw x14, 24
xor x14, x19, x15
li x8, 2415919034
amoor.d.rl x17, x20, (x8)
c.add x14, x20
li x2, 2415919035
c.sdsp x16, 0(sp)
fnmsub.s f20, f17, f18, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919045
amomaxu.d.aq x15, x16, (x12)
fmv.w.x f13, x14
csrrs x14, fflags, x0
fle.s x19, f13, f17
csrrs x13, fflags, x0
fli.d f17, 0x1.0p-4
csrrs x16, fflags, x0
divw x14, x19, x13
sra x13, x15, x14
fmax.s f17, f19, f18
csrrs x19, fflags, x0
li x8, 2415919068
c.ld x15, 16(x8)
csrrwi x13, fcsr, 21
feq.d x14, f20, f20
csrrs x18, fflags, x0
li x10, 2415919036
sd x19, 3(x10)
fcvt.s.l f13, x17, dyn
csrrs x15, fflags, x0
fmv.w.x f16, x18
csrrs x20, fflags, x0
c.ebreak
srai x19, x17, 24
fcvt.lu.s x14, f17, rtz
csrrs x19, fflags, x0
mulhu x19, x17, x18
c.or x13, x13
clz x16, x19
zext.h x18, x17
fclass.s x14, f16
csrrs x17, fflags, x0
sext.b x15, x19
fle.s x15, f17, f19
csrrs x18, fflags, x0
slli x14, x17, 18
li x2, 2415919037
c.sdsp x15, 8(sp)
li x11, 2415919061
lbu x16, 8(x11)
divw x18, x18, x13
add.uw x18, x15, x17
fcvt.d.lu f14, x17, rmm
csrrs x16, fflags, x0
fadd.d f14, f13, f15, rdn
csrrs x13, fflags, x0
li x10, 2415919066
fsd f19, 11(x10)
csrrs x14, fflags, x0
cpopw x13, x17
sh2add.uw x15, x20, x13
csrrwi x18, dcsr, 27
fleq.d x17, f14, f13
csrrs x20, fflags, x0
sext.h x17, x16
sraw x16, x18, x16
clzw x14, x20
fadd.s f19, f15, f15, rup
csrrs x14, fflags, x0
li x10, 2415919052
amominu.w x16, x15, (x10)
li x9, 2415919035
lwu x15, 5(x9)
slt x19, x19, x14
fcvt.wu.s x20, f13, rne
csrrs x14, fflags, x0
li x12, 2415919040
ld x15, 14(x12)
xor x13, x15, x18
li x10, 2415919045
amoxor.w.aqrl x16, x14, (x10)
li x9, 2415919055
amoor.w x15, x13, (x9)
fnmsub.s f15, f20, f17, f18, dyn
csrrs x13, fflags, x0
min x16, x15, x19
clzw x13, x15
fsqrt.s f18, f14, rne
csrrs x17, fflags, x0
fsqrt.s f20, f19, rtz
csrrs x17, fflags, x0
fcvt.wu.s x13, f13, dyn
csrrs x14, fflags, x0
sltu x16, x19, x13
li x10, 2415919037
amomaxu.d.aqrl x13, x18, (x10)
fsqrt.s f15, f19, rmm
csrrs x13, fflags, x0
c.nop
fnmadd.s f13, f18, f16, f20, rup
csrrs x13, fflags, x0
remu x20, x17, x20
fle.d x18, f18, f18
csrrs x17, fflags, x0
fadd.s f20, f19, f15, rne
csrrs x17, fflags, x0
li x20, 10
csrrw x17, mcause, x20
fnmadd.s f17, f19, f19, f13, dyn
csrrs x17, fflags, x0
zext.h x18, x16
srai x15, x18, 16
fcvt.d.l f17, x14, dyn
csrrs x20, fflags, x0
c.add x14, x13
c.slli x14, 51
li x11, 2415919057
amomin.d.aqrl x15, x15, (x11)
li x9, 2415919032
amoswap.w.aqrl x20, x15, (x9)
c.and x15, x13
ori x16, x14, 1477
fence rw, o
fence.i
sll x20, x14, x17
bclri x13, x14, 18
mulhu x18, x20, x14
srai x16, x16, 60
ctz x19, x19
cpopw x19, x16
bext x13, x13, x20
srl x18, x19, x16
fle.d x17, f16, f16
csrrs x15, fflags, x0
li x11, 2415919072
amoor.d x18, x17, (x11)
sh1add x20, x16, x18
fli.s f20, 16.0
csrrs x14, fflags, x0
binvi x15, x20, 5
srl x17, x17, x15
fnmsub.s f18, f20, f13, f13, rdn
csrrs x15, fflags, x0
fminm.d f17, f20, f13
csrrs x20, fflags, x0
fence.i
sext.b x19, x19
fmadd.s f14, f17, f18, f17, rdn
csrrs x19, fflags, x0
li x9, 2415919040
amoor.d.aqrl x16, x13, (x9)
orc.b x20, x13
slliw x19, x14, 0
fcvt.s.w f13, x14, dyn
csrrs x14, fflags, x0
li x11, 2415919057
amominu.w.rl x14, x16, (x11)
fsqrt.d f15, f13, dyn
csrrs x13, fflags, x0
csrrwi x18, time, 14
li x12, 2415919068
amominu.w.aqrl x18, x20, (x12)
fence.i
fnmsub.d f17, f20, f13, f14, rtz
csrrs x16, fflags, x0
bclr x19, x19, x13
c.ebreak
mulhu x13, x16, x18
fcvt.d.s f16, f18
csrrs x17, fflags, x0
srl x13, x19, x18
slli x18, x19, 42
c.andi x13, -22
fence.i
fleq.s x18, f19, f17
csrrs x19, fflags, x0
li x8, 2415919040
amoxor.w.aq x15, x18, (x8)
or x18, x15, x16
mulw x14, x15, x19
fmv.w.x f17, x20
csrrs x16, fflags, x0
fence.tso
fcvt.lu.s x16, f19, rne
csrrs x15, fflags, x0
rem x15, x14, x20
fsub.s f20, f20, f15, rmm
csrrs x14, fflags, x0
li x2, 2415919036
c.lwsp x20, 12(sp)
fcvt.s.d f17, f15, dyn
csrrs x20, fflags, x0
li x10, 2415919063
fsd f18, 14(x10)
csrrs x19, fflags, x0
fcvt.d.w f15, x19
csrrs x18, fflags, x0
li x11, 2415919033
sb x16, 13(x11)
fnmadd.d f18, f20, f14, f16, rmm
csrrs x16, fflags, x0
c.ebreak
froundnx.d f18, f16, dyn
csrrs x18, fflags, x0
ctz x15, x20
c.subw x13, x15
sext.h x20, x13
fltq.d x18, f18, f13
csrrs x17, fflags, x0
flt.d x19, f18, f19
csrrs x14, fflags, x0
fence.i
fltq.d x17, f14, f19
csrrs x13, fflags, x0
feq.d x17, f13, f17
csrrs x18, fflags, x0
fnmsub.s f13, f13, f16, f17, rdn
csrrs x20, fflags, x0
fence.i
c.srai x13, 21
fadd.d f19, f18, f18, dyn
csrrs x20, fflags, x0
li x11, 2415919047
amoxor.w.aqrl x18, x15, (x11)
fence.i
sext.b x16, x17
li x8, 2415919070
amoor.w.rl x15, x14, (x8)
srl x20, x16, x20
fdiv.s f14, f19, f16, rup
csrrs x18, fflags, x0
fcvt.d.s f20, f14
csrrs x19, fflags, x0
li x12, 2415919056
ld x16, 0(x12)
fmv.w.x f16, x16
csrrs x14, fflags, x0
fence.i
slti x15, x13, -347
fsgnj.s f20, f13, f16
csrrs x15, fflags, x0
sub x19, x19, x14
fcvt.d.wu f13, x17
csrrs x19, fflags, x0
li x2, 2415919066
c.ldsp x14, 8(sp)
fli.s f15, 0.3125
csrrs x17, fflags, x0
li x12, 2415919037
lw x20, 9(x12)
fle.s x17, f20, f17
csrrs x16, fflags, x0
li x2, 2415919057
c.swsp x16, 12(sp)
divu x14, x20, x16
sh2add.uw x17, x16, x20
sh1add x14, x14, x13
binv x19, x13, x17
fcvt.wu.d x17, f16, dyn
csrrs x15, fflags, x0
fmsub.s f15, f16, f15, f16, dyn
csrrs x15, fflags, x0
li x8, 2415919044
amomaxu.d x13, x17, (x8)
fadd.s f13, f15, f19, dyn
csrrs x13, fflags, x0
fcvt.wu.s x17, f18, rne
csrrs x19, fflags, x0
li x11, 2415919061
lhu x15, 4(x11)
fmadd.d f19, f15, f20, f16, dyn
csrrs x16, fflags, x0
sh2add x15, x15, x16
c.xor x15, x14
fnmsub.d f15, f20, f15, f17, rup
csrrs x19, fflags, x0
fcvt.s.w f19, x17, dyn
csrrs x16, fflags, x0
fcvt.s.l f16, x14, dyn
csrrs x20, fflags, x0
csrrsi x15, instret, 9
li x10, 2415919042
amoswap.d.aqrl x20, x20, (x10)
fmv.x.w x18, f18
csrrs x13, fflags, x0
li x9, 2415919065
amomin.d x20, x19, (x9)
remu x16, x18, x17
li x10, 2415919060
amoadd.w.aqrl x18, x16, (x10)
fmaxm.s f20, f19, f20
csrrs x15, fflags, x0
fdiv.s f15, f17, f19, dyn
csrrs x13, fflags, x0
subw x13, x19, x15
fltq.d x13, f15, f17
csrrs x13, fflags, x0
srl x13, x19, x15
c.li x18, 18
c.lui x15, 0x3
fcvt.s.lu f15, x15, rtz
csrrs x17, fflags, x0
fcvt.w.s x20, f13, dyn
csrrs x13, fflags, x0
c.addi16sp sp, 16
fle.d x19, f16, f15
csrrs x13, fflags, x0
sltu x14, x15, x19
lui x15, 274432
c.nop
fmv.x.d x17, f19
csrrs x18, fflags, x0
fleq.d x16, f13, f14
csrrs x15, fflags, x0
sext.b x19, x18
fnmadd.d f16, f13, f20, f17, rtz
csrrs x15, fflags, x0
fnmadd.d f17, f13, f13, f13, dyn
csrrs x14, fflags, x0
froundnx.s f15, f19, rne
csrrs x15, fflags, x0
fence.tso
zext.h x18, x15
ctz x14, x18
slli.uw x20, x15, 55
lui x13, 974848
li x8, 2415919067
c.sd x13, 8(x8)
fltq.s x18, f14, f14
csrrs x14, fflags, x0
li x12, 2415919052
c.lw x14, 4(x12)
flt.d x20, f15, f18
csrrs x16, fflags, x0
fdiv.d f17, f17, f16, rtz
csrrs x13, fflags, x0
flt.d x14, f18, f16
csrrs x18, fflags, x0
fcvt.w.d x14, f14, rup
csrrs x20, fflags, x0
fsgnj.d f15, f15, f15
csrrs x15, fflags, x0
mulhu x17, x18, x19
fmv.d.x f15, x18
csrrs x13, fflags, x0
ori x20, x14, 251
li x12, 2415919042
amoxor.d.aq x20, x19, (x12)
fmv.x.d x14, f15
csrrs x19, fflags, x0
c.subw x14, x13
li x11, 2415919035
lb x19, 5(x11)
fsgnjn.s f16, f20, f20
csrrs x20, fflags, x0
or x15, x14, x20
slli.uw x13, x18, 0
cpop x13, x15
divw x16, x18, x14
fsqrt.d f14, f20, dyn
csrrs x15, fflags, x0
li x2, 2415919070
c.lwsp x20, 16(sp)
fmul.d f16, f14, f17, rne
csrrs x18, fflags, x0
ori x16, x20, -1020
fmax.s f14, f20, f18
csrrs x15, fflags, x0
li x11, 2415919034
ld x20, 7(x11)
rem x16, x17, x18
fmul.s f16, f15, f15, dyn
csrrs x14, fflags, x0
li x9, 2415919063
amominu.d.aqrl x20, x19, (x9)
subw x14, x14, x16
fcvt.lu.s x17, f15, rmm
csrrs x19, fflags, x0
sltiu x19, x14, -1372
fleq.s x20, f15, f13
csrrs x18, fflags, x0
or x14, x14, x16
li x13, -9223372036854775783
csrrw x16, mcause, x13
fence.i
clz x17, x19
li x9, 2415919066
ld x13, 1(x9)
c.and x15, x14
csrrsi x15, dscratch1, 14
fclass.d x18, f16
csrrs x14, fflags, x0
and x17, x20, x18
srliw x14, x14, 4
c.li x17, -23
c.sub x13, x13
li x10, 2415919033
sd x13, 15(x10)
fcvt.s.w f16, x16, dyn
csrrs x16, fflags, x0
feq.d x20, f20, f19
csrrs x15, fflags, x0
add x15, x17, x18
froundnx.d f19, f16, dyn
csrrs x18, fflags, x0
srliw x16, x19, 23
bexti x18, x15, 37
srl x14, x20, x20
li x9, 2415919054
c.sw x14, 4(x9)
sub x16, x19, x13
max x19, x13, x18
fmv.x.w x17, f19
csrrs x14, fflags, x0
li x12, 2415919060
amomin.w.aqrl x18, x13, (x12)
fli.d f18, 1.0
csrrs x16, fflags, x0
fcvt.d.s f18, f19
csrrs x20, fflags, x0
fmax.d f17, f20, f15
csrrs x13, fflags, x0
fcvt.s.l f18, x13, rup
csrrs x13, fflags, x0
fsgnj.d f15, f13, f14
csrrs x14, fflags, x0
addw x14, x14, x16
sra x14, x19, x20
c.ebreak
fsgnjn.d f17, f13, f17
csrrs x18, fflags, x0
c.mv x13, x13
sra x13, x20, x13
mulh x19, x18, x17
fence.tso
fcvt.d.l f15, x16, rdn
csrrs x14, fflags, x0
fence.tso
srli x15, x16, 3
c.andi x14, 30
fmaxm.s f18, f18, f19
csrrs x19, fflags, x0
fnmadd.s f18, f16, f15, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919055
fld f16, 1(x12)
csrrs x20, fflags, x0
c.subw x15, x14
andi x15, x14, 1764
fsqrt.d f16, f13, rtz
csrrs x19, fflags, x0
fltq.s x19, f17, f15
csrrs x16, fflags, x0
fcvt.s.lu f15, x14, rdn
csrrs x17, fflags, x0
li x9, 2415919069
amominu.d.aqrl x16, x16, (x9)
li x11, 2415919037
lbu x15, 1(x11)
li x8, 2415919055
fld f19, 14(x8)
csrrs x15, fflags, x0
fcvt.lu.d x13, f15, rdn
csrrs x20, fflags, x0
fmax.s f18, f15, f14
csrrs x19, fflags, x0
fnmadd.d f20, f20, f16, f13, rtz
csrrs x14, fflags, x0
fmin.d f19, f20, f19
csrrs x15, fflags, x0
li x9, 2415919064
amoswap.w.aq x16, x16, (x9)
li x11, 2415919039
c.ld x13, 16(x11)
li x12, 2415919037
amoxor.w.aqrl x16, x16, (x12)
fcvt.w.s x14, f18, dyn
csrrs x18, fflags, x0
fli.d f14, 0.375
csrrs x20, fflags, x0
fence.i
or x15, x17, x18
fcvt.s.lu f15, x19, dyn
csrrs x18, fflags, x0
c.lui x20, 0x8
li x12, 2415919049
lh x13, 11(x12)
li x8, 2415919069
amoadd.d.aqrl x15, x15, (x8)
sh3add x14, x13, x20
li x10, 2415919066
lw x14, 5(x10)
li x12, 2415919053
lw x13, 2(x12)
c.andi x13, -26
fcvt.s.lu f20, x15, rne
csrrs x17, fflags, x0
sh2add x13, x16, x16
fcvt.w.s x16, f20, dyn
csrrs x15, fflags, x0
bclri x15, x19, 5
li x9, 2415919039
amoadd.w.aq x15, x16, (x9)
sh2add.uw x17, x14, x13
addi x13, x16, 1899
bclri x20, x19, 15
max x14, x14, x14
fminm.d f16, f15, f16
csrrs x19, fflags, x0
clzw x19, x15
div x13, x15, x15
c.srai x13, 14
li x8, 2415919048
amoxor.d x19, x16, (x8)
c.addi16sp sp, 16
fcvtmod.w.d x18, f16, rtz
csrrs x14, fflags, x0
c.and x15, x15
fle.d x16, f17, f13
csrrs x15, fflags, x0
fmin.d f20, f16, f18
csrrs x20, fflags, x0
ctzw x14, x16
feq.d x14, f18, f17
csrrs x15, fflags, x0
fnmsub.s f17, f14, f17, f18, rup
csrrs x17, fflags, x0
mul x14, x15, x13
fence.i
fli.d f18, 65536.0
csrrs x18, fflags, x0
fle.s x15, f20, f17
csrrs x19, fflags, x0
bexti x13, x17, 53
fsqrt.s f20, f20, rup
csrrs x14, fflags, x0
li x12, 2415919058
fsd f20, 6(x12)
csrrs x18, fflags, x0
fdiv.d f16, f13, f19, rmm
csrrs x14, fflags, x0
fsqrt.d f16, f17, rne
csrrs x19, fflags, x0
sll x20, x17, x18
fcvt.w.d x13, f19, dyn
csrrs x17, fflags, x0
fmul.d f18, f13, f13, dyn
csrrs x19, fflags, x0
li x8, 2415919071
lwu x18, 9(x8)
li x11, 2415919055
c.ld x14, 8(x11)
ori x15, x16, 656
li x11, 2415919040
sw x19, 4(x11)
fadd.s f20, f17, f17, rup
csrrs x19, fflags, x0
fence.i
sh2add.uw x15, x20, x17
fmadd.s f18, f17, f15, f15, rtz
csrrs x13, fflags, x0
fcvt.l.d x19, f19, rtz
csrrs x19, fflags, x0
li x12, 2415919059
lbu x13, 16(x12)
fmv.d.x f16, x16
csrrs x17, fflags, x0
li x10, 2415919035
fld f16, 14(x10)
csrrs x15, fflags, x0
froundnx.d f18, f18, rmm
csrrs x18, fflags, x0
li x12, 2415919039
amoor.d.aq x15, x13, (x12)
li x9, 2415919050
amoxor.d x20, x16, (x9)
fmv.x.d x18, f18
csrrs x13, fflags, x0
mulh x14, x17, x13
fcvt.lu.d x20, f18, rmm
csrrs x20, fflags, x0
bexti x16, x14, 17
binv x16, x16, x19
subw x13, x13, x19
sraiw x18, x17, 18
fnmsub.s f17, f16, f19, f15, dyn
csrrs x13, fflags, x0
fcvt.d.l f15, x17, dyn
csrrs x14, fflags, x0
fadd.s f15, f16, f17, rmm
csrrs x16, fflags, x0
feq.d x17, f14, f17
csrrs x20, fflags, x0
sext.h x19, x14
slt x14, x17, x16
divu x14, x17, x18
c.addw x14, x13
li x15, 45
csrrc x15, fcsr, x15
clz x19, x15
c.ebreak
fmv.d.x f19, x14
csrrs x14, fflags, x0
c.addi16sp sp, 16
fcvt.l.d x14, f13, rdn
csrrs x20, fflags, x0
sll x19, x17, x19
ctz x20, x18
fmin.d f14, f14, f16
csrrs x19, fflags, x0
slt x20, x15, x15
li x12, 2415919049
lh x17, 2(x12)
fmaxm.d f13, f13, f13
csrrs x16, fflags, x0
fsub.d f13, f15, f20, rup
csrrs x16, fflags, x0
fltq.s x16, f13, f18
csrrs x17, fflags, x0
li x11, 2415919032
amomaxu.w.rl x13, x13, (x11)
li x11, 2415919052
amoswap.d.rl x13, x15, (x11)
clzw x18, x15
bexti x18, x20, 19
fmv.x.d x18, f16
csrrs x15, fflags, x0
li x2, 2415919068
c.ldsp x15, 0(sp)
fence.i
fltq.d x19, f19, f15
csrrs x13, fflags, x0
fcvt.d.w f19, x20
csrrs x20, fflags, x0
remu x19, x18, x13
sh3add.uw x15, x13, x13
fsgnjn.s f20, f18, f18
csrrs x14, fflags, x0
c.xor x14, x14
c.addw x14, x13
li x12, 2415919036
lh x18, 8(x12)
ori x17, x14, 218
li x11, 2415919058
amoand.w.rl x14, x16, (x11)
fli.s f14, 256.0
csrrs x14, fflags, x0
zext.h x13, x15
subw x17, x16, x16
srliw x14, x17, 1
sltiu x19, x20, -806
c.slli x17, 15
c.slli x18, 49
add x13, x18, x17
li x8, 2415919054
c.sw x13, 0(x8)
bset x19, x19, x18
fleq.s x16, f13, f15
csrrs x13, fflags, x0
li x12, 2415919049
amomaxu.w.aq x18, x13, (x12)
xor x15, x20, x18
fcvt.w.d x19, f17, rmm
csrrs x13, fflags, x0
sh2add.uw x14, x16, x20
mul x18, x18, x14
fmsub.d f19, f17, f14, f15, rdn
csrrs x17, fflags, x0
li x12, 2415919039
c.sw x15, 0(x12)
rem x13, x20, x19
slti x19, x20, 133
fsgnj.s f17, f15, f18
csrrs x17, fflags, x0
fadd.d f20, f17, f14, rup
csrrs x20, fflags, x0
feq.s x13, f13, f15
csrrs x19, fflags, x0
fcvt.w.s x15, f15, rmm
csrrs x20, fflags, x0
fcvt.s.w f17, x17, rdn
csrrs x20, fflags, x0
fmul.d f15, f20, f14, rne
csrrs x17, fflags, x0
froundnx.d f19, f19, dyn
csrrs x15, fflags, x0
bseti x20, x18, 39
c.andi x13, 16
mul x18, x19, x16
c.srai x13, 61
bseti x17, x20, 13
bext x14, x17, x17
li x11, 2415919046
sw x14, 3(x11)
fdiv.d f15, f18, f16, rmm
csrrs x13, fflags, x0
c.and x14, x15
flt.s x14, f16, f17
csrrs x19, fflags, x0
xori x14, x17, 1240
fli.d f13, 0.5
csrrs x14, fflags, x0
fence.i
li x9, 2415919039
amoand.d.rl x13, x18, (x9)
li x8, 2415919055
lwu x20, 14(x8)
li x10, 2415919063
c.lw x15, 12(x10)
fle.s x14, f13, f17
csrrs x20, fflags, x0
fcvt.lu.s x15, f15, rne
csrrs x18, fflags, x0
fminm.d f14, f18, f20
csrrs x20, fflags, x0
fmax.s f16, f14, f13
csrrs x14, fflags, x0
li x10, 2415919071
amoor.w.aq x20, x20, (x10)
li x12, 2415919063
amoswap.w.rl x14, x13, (x12)
li x8, 2415919052
amominu.w.rl x16, x15, (x8)
li x2, 2415919054
c.lwsp x16, 4(sp)
fclass.d x17, f20
csrrs x16, fflags, x0
li x12, 2415919050
lb x19, 15(x12)
fleq.d x15, f20, f20
csrrs x16, fflags, x0
sh3add x19, x20, x20
sltiu x13, x16, 1722
ctz x19, x20
c.srli x13, 60
li x10, 2415919057
amoxor.w.rl x14, x20, (x10)
binvi x20, x14, 51
cpop x17, x16
bseti x19, x16, 41
fcvt.s.lu f13, x18, rne
csrrs x18, fflags, x0
andi x18, x17, 1556
fsgnjx.d f18, f18, f20
csrrs x13, fflags, x0
sll x18, x13, x19
fcvt.s.l f14, x14, rdn
csrrs x18, fflags, x0
divw x16, x15, x13
fcvt.l.d x19, f16, rne
csrrs x15, fflags, x0
minu x15, x18, x13
ctz x17, x20
fmv.x.d x20, f14
csrrs x13, fflags, x0
orc.b x20, x16
xor x16, x16, x18
fround.s f20, f13, rne
csrrs x18, fflags, x0
fcvt.w.s x19, f15, rdn
csrrs x17, fflags, x0
c.xor x13, x15
bclr x13, x20, x14
slt x15, x17, x20
c.srli x13, 40
li x12, 2415919068
sd x13, 2(x12)
c.addi x17, -1
fmaxm.s f13, f20, f14
csrrs x19, fflags, x0
feq.s x14, f17, f19
csrrs x14, fflags, x0
divw x18, x17, x18
c.lui x16, 0x1a
mulw x18, x18, x18
li x12, 2415919049
amoxor.w.aq x18, x18, (x12)
cpop x18, x16
fence or, i
bext x15, x16, x19
sraw x18, x19, x13
binv x13, x17, x18
fli.s f13, 1.75
csrrs x13, fflags, x0
sltiu x16, x18, -767
remu x19, x20, x18
slt x15, x13, x20
bext x14, x17, x13
sh2add x19, x15, x19
fsgnjx.s f17, f15, f16
csrrs x16, fflags, x0
fnmsub.d f14, f16, f13, f16, rne
csrrs x13, fflags, x0
mulhu x20, x13, x16
fsgnj.s f20, f16, f19
csrrs x15, fflags, x0
fmv.d.x f18, x17
csrrs x17, fflags, x0
fence.i
li x11, 2415919043
fsd f17, 11(x11)
csrrs x15, fflags, x0
li x11, 2415919052
lb x20, 7(x11)
divuw x19, x16, x17
max x15, x14, x14
csrrwi x18, mtval, 10
fence.tso
li x9, 2415919050
sw x17, 1(x9)
srlw x14, x18, x13
mulh x13, x20, x16
fsgnjn.d f17, f15, f14
csrrs x20, fflags, x0
fminm.d f18, f17, f17
csrrs x15, fflags, x0
c.and x13, x14
fmin.d f13, f18, f16
csrrs x14, fflags, x0
li x2, 2415919041
c.lwsp x18, 4(sp)
slliw x14, x20, 10
addiw x19, x14, 1762
li x12, 2415919065
lwu x18, 6(x12)
divw x16, x18, x18
froundnx.s f19, f20, rne
csrrs x14, fflags, x0
srai x18, x15, 58
c.mv x16, x15
max x18, x17, x15
sll x18, x17, x19
bexti x19, x19, 11
remw x20, x18, x18
fcvt.d.w f18, x15
csrrs x15, fflags, x0
min x18, x16, x18
fsub.s f17, f19, f17, dyn
csrrs x17, fflags, x0
bclri x20, x14, 63
sh3add x15, x16, x17
li x11, 2415919034
fsd f17, 3(x11)
csrrs x16, fflags, x0
li x10, 2415919036
amomaxu.w.rl x13, x20, (x10)
c.lui x14, 0xffff4
li x2, 2415919036
c.lwsp x14, 12(sp)
li x8, 2415919063
amominu.w.aqrl x14, x14, (x8)
li x12, 2415919054
amoswap.d.rl x17, x15, (x12)
xori x17, x14, -778
li x11, 2415919050
sh x16, 9(x11)
mulh x13, x13, x14
li x9, 2415919058
amominu.d.aqrl x17, x15, (x9)
fminm.d f17, f20, f18
csrrs x17, fflags, x0
li x9, 2415919066
lb x19, 7(x9)
sll x17, x18, x15
fli.s f14, nan
csrrs x17, fflags, x0
li x10, 2415919043
amoxor.w.aqrl x19, x18, (x10)
c.addw x14, x15
fsgnj.s f14, f14, f20
csrrs x18, fflags, x0
c.lui x20, 0xfffe1
fence.i
mulhsu x15, x18, x15
fnmadd.s f15, f19, f16, f14, rup
csrrs x19, fflags, x0
fadd.s f20, f20, f13, rne
csrrs x17, fflags, x0
c.andi x13, -26
fcvt.d.l f13, x15, rdn
csrrs x19, fflags, x0
li x11, 2415919041
c.ld x14, 0(x11)
c.xor x14, x14
li x10, 2415919065
c.lw x13, 0(x10)
li x2, 2415919049
c.ldsp x16, 0(sp)
sllw x18, x19, x20
fence.i
addw x13, x15, x15
fcvt.w.s x17, f13, rmm
csrrs x18, fflags, x0
fclass.s x16, f14
csrrs x14, fflags, x0
li x9, 2415919067
amomin.d.rl x13, x13, (x9)
li x8, 2415919072
amomax.w.aq x13, x16, (x8)
fcvt.d.wu f20, x18
csrrs x14, fflags, x0
fcvt.s.lu f13, x13, rmm
csrrs x16, fflags, x0
slli x17, x20, 34
fsgnjn.s f18, f14, f19
csrrs x19, fflags, x0
fmax.d f19, f17, f18
csrrs x17, fflags, x0
li x10, 2415919053
c.sd x14, 0(x10)
li x11, 2415919070
lw x16, 11(x11)
addiw x19, x16, 967
fence.i
fmv.x.w x14, f17
csrrs x15, fflags, x0
add.uw x16, x17, x15
sh1add x18, x15, x14
li x20, 2691057283261046820
csrrs x16, dpc, x20
fmv.x.w x20, f19
csrrs x18, fflags, x0
fcvt.w.s x18, f14, rmm
csrrs x16, fflags, x0
clzw x14, x20
orc.b x17, x15
and x13, x17, x15
addiw x15, x20, -845
sh2add.uw x14, x15, x15
fleq.s x15, f16, f14
csrrs x17, fflags, x0
li x10, 2415919065
lbu x13, 13(x10)
sh3add x14, x16, x14
li x8, 2415919062
amoand.w.aq x19, x16, (x8)
fcvt.s.wu f20, x17, dyn
csrrs x20, fflags, x0
sh2add.uw x17, x16, x15
fsgnjn.d f18, f14, f19
csrrs x20, fflags, x0
li x11, 2415919039
amoor.w.aqrl x18, x17, (x11)
divu x15, x14, x18
fround.d f14, f14, dyn
csrrs x20, fflags, x0
mulhu x18, x14, x19
mulw x16, x14, x14
c.sub x13, x15
fence.i
fmax.s f13, f20, f17
csrrs x18, fflags, x0
add x18, x18, x18
c.ebreak
sh2add.uw x14, x15, x13
fsub.s f20, f15, f15, dyn
csrrs x15, fflags, x0
fcvt.d.wu f19, x16
csrrs x15, fflags, x0
li x2, 2415919042
c.lwsp x19, 0(sp)
li x9, 2415919050
amomin.w x20, x15, (x9)
fmaxm.d f20, f18, f16
csrrs x14, fflags, x0
sext.h x15, x16
mulw x15, x19, x14
li x12, 2415919052
amomin.d.aqrl x13, x13, (x12)
li x8, 2415919032
amomax.w.aq x16, x13, (x8)
subw x16, x16, x13
subw x18, x17, x19
li x2, 2415919053
c.swsp x17, 4(sp)
fmadd.s f16, f15, f20, f13, dyn
csrrs x20, fflags, x0
sh2add x15, x15, x16
remuw x16, x17, x17
li x11, 2415919059
amoadd.w x20, x18, (x11)
fltq.d x14, f17, f18
csrrs x17, fflags, x0
li x11, 2415919042
sh x20, 6(x11)
fltq.s x14, f16, f19
csrrs x17, fflags, x0
sra x14, x16, x16
li x8, 2415919039
fsw f18, 16(x8)
csrrs x16, fflags, x0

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