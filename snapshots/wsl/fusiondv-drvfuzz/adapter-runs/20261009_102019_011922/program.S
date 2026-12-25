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
li x13, 0xacac4bf3bf18c8d8
li x14, 0xd7ab4ebbab6b42c5
li x15, 0xd39904dc86bf3850
li x16, 0xba40a704456dbb76
li x17, 0x566afdbd6f2f71db
li x18, 0x4bf3d7b6de08ce29
li x19, 0x3c342237deb5658e
li x20, 0xdc78c8e2ae1c6eab
li x8, 0xbdc0d4d3118d11bb
fmv.d.x f13, x8
li x8, 0x8b57afc7c2faef9a
fmv.d.x f14, x8
li x8, 0xd44ecfd2ace140e3
fmv.d.x f15, x8
li x8, 0xa34404f72fbcfb9e
fmv.d.x f16, x8
li x8, 0x9dd1758430734d56
fmv.d.x f17, x8
li x8, 0x3a6e13115ec5d667
fmv.d.x f18, x8
li x8, 0xa487b232c5c0bfad
fmv.d.x f19, x8
li x8, 0x25748d69c4332c46
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeb6a998002b1132
sd x10, 0(x9)
li x10, 0x4bc29ea01fe49c09
sd x10, 8(x9)
li x10, 0x6220f09044104475
sd x10, 16(x9)
li x10, 0x8fd9409af653fc38
sd x10, 24(x9)
li x10, 0x219e2b95e22ca4a3
sd x10, 32(x9)
li x10, 0x242dfb2908c54991
sd x10, 40(x9)
li x10, 0xb1e28fa8f1e858a2
sd x10, 48(x9)
li x10, 0xe71327fb2ecd3b5a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.addiw x13, -30
li x12, 2415919034
amoadd.w.aqrl x16, x16, (x12)
subw x14, x13, x20
fnmsub.s f15, f16, f20, f14, dyn
csrrs x15, fflags, x0
c.li x15, 15
fcvt.s.d f15, f19, dyn
csrrs x13, fflags, x0
fmsub.d f18, f17, f16, f16, dyn
csrrs x13, fflags, x0
bseti x13, x16, 46
li x11, 2415919049
c.ld x13, 0(x11)
xor x15, x18, x19
sub x20, x17, x20
li x8, 2415919039
sb x14, 8(x8)
li x16, 5828664821124928823
csrrs x16, mtval2, x16
srl x18, x13, x13
li x12, 2415919065
fsw f16, 1(x12)
csrrs x20, fflags, x0
bclri x20, x16, 51
li x9, 2415919042
amominu.d.rl x20, x13, (x9)
c.and x14, x13
fsub.s f18, f13, f15, dyn
csrrs x16, fflags, x0
fmsub.d f20, f15, f18, f17, rup
csrrs x16, fflags, x0
li x2, 2415919067
c.sdsp x20, 0(sp)
c.and x13, x15
fli.d f15, 1.25
csrrs x15, fflags, x0
slliw x18, x18, 9
fle.d x15, f19, f14
csrrs x18, fflags, x0
sraiw x16, x16, 27
fcvt.d.l f15, x16, dyn
csrrs x13, fflags, x0
fsgnjx.d f15, f16, f20
csrrs x18, fflags, x0
li x12, 2415919052
amoadd.d.aqrl x18, x16, (x12)
li x12, 2415919066
amoswap.w.aq x17, x18, (x12)
fcvt.w.d x16, f15, dyn
csrrs x14, fflags, x0
fleq.s x13, f15, f19
csrrs x18, fflags, x0
sh2add x14, x16, x18
c.and x15, x13
bclri x15, x19, 19
srlw x13, x15, x18
fminm.s f20, f19, f14
csrrs x20, fflags, x0
li x12, 2415919045
amoor.d.rl x20, x17, (x12)
sh1add.uw x13, x17, x17
fadd.s f18, f14, f17, rtz
csrrs x16, fflags, x0
fcvt.lu.s x19, f19, dyn
csrrs x18, fflags, x0
fmaxm.s f15, f15, f14
csrrs x18, fflags, x0
fround.d f19, f17, rup
csrrs x20, fflags, x0
fmadd.d f20, f17, f14, f20, rdn
csrrs x14, fflags, x0
sext.h x13, x16
mulhsu x14, x13, x19
sh1add x16, x18, x20
minu x15, x18, x19
fleq.s x17, f20, f16
csrrs x13, fflags, x0
fcvt.d.s f14, f17
csrrs x13, fflags, x0
fli.s f16, 0x1.0p-3
csrrs x19, fflags, x0
csrrsi x13, mscratch, 9
fmv.x.w x13, f17
csrrs x19, fflags, x0
c.li x15, 0
mulh x19, x16, x15
fdiv.d f15, f13, f18, rtz
csrrs x19, fflags, x0
or x15, x17, x19
fmsub.d f19, f17, f20, f18, rne
csrrs x13, fflags, x0
fence.i
fcvt.d.w f17, x20
csrrs x14, fflags, x0
c.ebreak
fence ir, iw
li x8, 2415919037
amominu.d x15, x18, (x8)
sh1add x16, x15, x20
sraw x19, x16, x13
ori x14, x19, 370
fence.tso
max x13, x19, x14
lui x17, 778240
c.addiw x18, 12
c.slli x16, 49
li x12, 2415919059
c.lw x15, 16(x12)
bclr x16, x18, x17
slti x14, x19, 1773
fleq.s x16, f15, f14
csrrs x18, fflags, x0
li x9, 2415919069
c.sd x13, 0(x9)
fmsub.s f14, f17, f17, f20, dyn
csrrs x15, fflags, x0
sub x16, x20, x18
ctzw x15, x16
li x11, 2415919056
lhu x18, 11(x11)
zext.h x15, x13
fsgnjn.d f19, f19, f15
csrrs x16, fflags, x0
sllw x15, x16, x13
fsub.s f17, f19, f15, dyn
csrrs x18, fflags, x0
li x2, 2415919055
c.sdsp x20, 8(sp)
sub x20, x16, x14
fmul.d f16, f18, f18, dyn
csrrs x15, fflags, x0
fence.i
froundnx.d f17, f16, rup
csrrs x20, fflags, x0
c.add x15, x13
remuw x13, x20, x13
fcvt.s.d f13, f17, rne
csrrs x17, fflags, x0
c.nop
fsgnj.d f13, f13, f17
csrrs x13, fflags, x0
c.ebreak
cpopw x19, x13
xori x18, x16, -1963
fmadd.s f15, f16, f17, f15, dyn
csrrs x19, fflags, x0
c.nop
c.andi x14, 25
c.addi x19, -24
div x13, x19, x18
csrrci x19, time, 26
mulh x16, x14, x13
fsub.d f18, f19, f17, rtz
csrrs x20, fflags, x0
fcvt.d.lu f17, x20, rne
csrrs x19, fflags, x0
divuw x14, x13, x16
sh3add.uw x17, x18, x15
li x8, 2415919061
amoand.w.rl x20, x15, (x8)
li x10, 2415919066
sw x17, 15(x10)
li x10, 2415919039
c.sw x13, 0(x10)
fmaxm.d f15, f13, f19
csrrs x17, fflags, x0
fsgnjn.d f17, f17, f20
csrrs x18, fflags, x0
csrrci x20, mtval, 31
li x8, 2415919050
lbu x18, 8(x8)
sh1add x18, x18, x16
or x14, x18, x13
fcvt.d.w f16, x18
csrrs x17, fflags, x0
fcvt.s.lu f14, x17, dyn
csrrs x17, fflags, x0
fadd.d f14, f18, f18, rmm
csrrs x14, fflags, x0
fcvtmod.w.d x13, f16, rtz
csrrs x20, fflags, x0
cpopw x16, x19
flt.d x15, f15, f19
csrrs x17, fflags, x0
zext.h x17, x14
fmax.s f19, f13, f19
csrrs x13, fflags, x0
fcvt.w.s x15, f16, rdn
csrrs x13, fflags, x0
fsgnjx.d f19, f16, f14
csrrs x14, fflags, x0
li x9, 2415919033
lw x17, 3(x9)
mul x13, x19, x13
li x2, 2415919051
c.sdsp x19, 8(sp)
li x8, 2415919041
amomaxu.w.rl x15, x18, (x8)
slliw x16, x20, 25
addw x13, x16, x15
fence.i
li x12, 2415919054
amomin.w.aqrl x14, x19, (x12)
fltq.d x17, f19, f15
csrrs x15, fflags, x0
fnmadd.d f15, f15, f13, f20, rtz
csrrs x20, fflags, x0
fclass.s x20, f20
csrrs x18, fflags, x0
fcvtmod.w.d x16, f17, rtz
csrrs x16, fflags, x0
xor x15, x15, x19
fclass.s x17, f16
csrrs x17, fflags, x0
fence.i
mulhu x13, x15, x18
sh1add.uw x18, x17, x13
li x10, 2415919056
fld f16, 5(x10)
csrrs x13, fflags, x0
and x17, x15, x14
fmv.x.w x16, f13
csrrs x17, fflags, x0
fminm.d f15, f13, f15
csrrs x15, fflags, x0
fadd.s f15, f20, f18, dyn
csrrs x16, fflags, x0
srliw x16, x16, 18
fcvt.w.s x18, f17, rdn
csrrs x17, fflags, x0
li x11, 2415919067
lhu x20, 6(x11)
fcvt.wu.s x19, f15, rne
csrrs x18, fflags, x0
fadd.s f18, f16, f20, rdn
csrrs x13, fflags, x0
fcvt.d.wu f14, x14
csrrs x14, fflags, x0
fmadd.d f16, f13, f20, f20, dyn
csrrs x17, fflags, x0
divuw x15, x15, x18
fsqrt.s f14, f15, rmm
csrrs x17, fflags, x0
li x11, 2415919036
sb x20, 11(x11)
fcvt.d.s f15, f15
csrrs x15, fflags, x0
li x8, 2415919045
amomin.w x17, x19, (x8)
fmv.x.d x18, f16
csrrs x18, fflags, x0
sll x14, x14, x20
li x2, 2415919035
c.swsp x16, 16(sp)
fcvt.lu.d x19, f13, dyn
csrrs x14, fflags, x0
divu x17, x18, x17
fence.i
or x13, x14, x14
fsqrt.s f19, f16, dyn
csrrs x14, fflags, x0
fnmsub.d f18, f17, f20, f20, rdn
csrrs x20, fflags, x0
minu x13, x19, x13
binv x13, x15, x16
maxu x20, x20, x17
c.ebreak
froundnx.s f19, f20, rtz
csrrs x16, fflags, x0
addw x15, x15, x17
li x9, 2415919054
lh x15, 9(x9)
mulh x20, x18, x14
fnmsub.d f15, f18, f15, f20, dyn
csrrs x17, fflags, x0
fence.i
li x2, 2415919070
c.lwsp x19, 16(sp)
remw x20, x17, x19
li x12, 2415919061
amomaxu.d.aq x18, x19, (x12)
li x12, 2415919052
amomax.d.rl x19, x15, (x12)
c.addw x15, x15
bexti x15, x17, 17
addiw x18, x18, 263
fence.i
max x13, x18, x16
mulhu x16, x17, x17
srl x19, x16, x19
mulhu x16, x16, x17
flt.d x18, f13, f20
csrrs x15, fflags, x0
froundnx.s f20, f13, rdn
csrrs x14, fflags, x0
bset x19, x16, x16
fcvt.l.s x16, f13, dyn
csrrs x13, fflags, x0
addw x18, x18, x18
fclass.s x14, f18
csrrs x13, fflags, x0
fsgnjx.s f19, f18, f20
csrrs x20, fflags, x0
li x12, 2415919051
amomin.d x16, x17, (x12)
fadd.d f19, f13, f14, rtz
csrrs x13, fflags, x0
andi x17, x20, 938
li x12, 2415919042
amomax.d.aqrl x19, x14, (x12)
mul x13, x15, x19
fltq.s x20, f18, f17
csrrs x13, fflags, x0
c.andi x13, -19
fence.tso
li x11, 2415919037
amoadd.d.aq x18, x15, (x11)
sh3add.uw x15, x16, x14
fence.tso
clz x18, x18
fence.i
cpopw x18, x18
fcvt.lu.d x16, f13, rup
csrrs x15, fflags, x0
fsgnjx.d f18, f19, f17
csrrs x13, fflags, x0
xor x14, x17, x16
li x9, 2415919053
sd x15, 15(x9)
fmaxm.s f13, f15, f13
csrrs x19, fflags, x0
li x10, 2415919055
lh x18, 8(x10)
xor x17, x13, x18
li x9, 2415919062
lwu x18, 13(x9)
fle.d x17, f15, f19
csrrs x18, fflags, x0
fcvt.s.wu f15, x17, dyn
csrrs x14, fflags, x0
fnmsub.s f16, f13, f19, f14, rne
csrrs x17, fflags, x0
sraiw x16, x15, 9
li x8, 2415919062
amoxor.d.aq x17, x19, (x8)
fmaxm.s f17, f17, f19
csrrs x15, fflags, x0
fmv.x.d x13, f18
csrrs x18, fflags, x0
addw x15, x19, x13
li x11, 2415919069
amominu.d.rl x14, x15, (x11)
or x13, x19, x14
sh1add x13, x15, x14
fsgnj.s f20, f16, f14
csrrs x14, fflags, x0
add.uw x16, x17, x18
li x10, 2415919046
amomaxu.w x16, x13, (x10)
xori x18, x14, -1790
add x15, x19, x16
li x2, 2415919032
c.lwsp x15, 0(sp)
sh1add x17, x13, x14
li x12, 2415919050
lb x16, 11(x12)
li x9, 2415919058
amoxor.d.rl x15, x13, (x9)
feq.s x14, f13, f20
csrrs x20, fflags, x0
flt.d x17, f20, f14
csrrs x19, fflags, x0
fcvt.l.d x14, f18, rne
csrrs x19, fflags, x0
fmv.w.x f15, x18
csrrs x13, fflags, x0
fminm.s f17, f19, f20
csrrs x18, fflags, x0
fclass.d x13, f20
csrrs x13, fflags, x0
clzw x15, x15
ori x20, x18, 1455
li x9, 2415919056
sw x19, 16(x9)
xori x14, x20, 21
fcvt.w.s x18, f15, rmm
csrrs x15, fflags, x0
fcvt.s.l f19, x15, rdn
csrrs x16, fflags, x0
fnmadd.d f17, f16, f17, f13, rne
csrrs x17, fflags, x0
li x2, 2415919065
c.lwsp x14, 16(sp)
c.sub x15, x13
sllw x14, x17, x20
min x16, x13, x14
divu x16, x15, x14
li x10, 2415919056
sb x17, 12(x10)
li x12, 2415919067
amomaxu.w.rl x13, x20, (x12)
c.lui x20, 0x1e
fmadd.s f19, f17, f19, f19, dyn
csrrs x19, fflags, x0
fsgnjx.s f15, f15, f18
csrrs x14, fflags, x0
c.lui x19, 0xffff7
sra x16, x14, x18
fcvt.d.l f18, x17, dyn
csrrs x18, fflags, x0
li x14, 1800255144754370623
csrrc x19, mtval, x14
li x8, 2415919056
amominu.d.aq x16, x19, (x8)
li x11, 2415919050
ld x19, 10(x11)
c.li x19, -21
fcvt.d.lu f17, x13, rmm
csrrs x14, fflags, x0
fmaxm.d f13, f14, f14
csrrs x13, fflags, x0
fence.i
li x2, 2415919067
c.sdsp x19, 8(sp)
slli x20, x15, 48
mul x19, x17, x20
fcvt.s.wu f15, x16, rne
csrrs x20, fflags, x0
remuw x19, x20, x20
c.srai x14, 47
li x8, 2415919043
amoand.d.aq x19, x20, (x8)
fcvt.l.d x20, f17, rmm
csrrs x18, fflags, x0
fltq.d x19, f16, f14
csrrs x13, fflags, x0
ctz x14, x17
fround.d f14, f14, dyn
csrrs x17, fflags, x0
c.or x14, x15
li x2, 2415919056
c.sdsp x14, 16(sp)
fcvt.s.d f17, f18, dyn
csrrs x16, fflags, x0
fsub.s f13, f18, f13, rdn
csrrs x13, fflags, x0
c.mv x17, x15
bclri x15, x16, 51
li x9, 2415919039
lbu x19, 1(x9)
li x11, 2415919048
lhu x19, 2(x11)
c.sub x15, x14
divuw x15, x14, x20
li x9, 2415919052
amoor.d.aqrl x14, x13, (x9)
li x10, 2415919038
amoxor.d.rl x13, x19, (x10)
add.uw x13, x16, x15
li x11, 2415919044
amomaxu.d x14, x19, (x11)
fli.s f17, 8.0
csrrs x20, fflags, x0
slli.uw x18, x19, 21
sll x15, x20, x17
li x12, 2415919049
amoand.d.aqrl x13, x17, (x12)
flt.s x17, f20, f20
csrrs x18, fflags, x0
fcvtmod.w.d x20, f20, rtz
csrrs x13, fflags, x0
feq.d x16, f15, f17
csrrs x14, fflags, x0
andi x20, x17, -1227
min x14, x13, x17
sltiu x15, x13, -2030
fcvtmod.w.d x13, f14, rtz
csrrs x17, fflags, x0
bclri x14, x18, 26
fcvt.s.d f16, f19, rdn
csrrs x14, fflags, x0
fdiv.s f15, f15, f15, dyn
csrrs x13, fflags, x0
fcvt.lu.d x13, f18, rdn
csrrs x18, fflags, x0
fdiv.s f17, f20, f16, rtz
csrrs x13, fflags, x0
fcvt.s.lu f20, x13, rmm
csrrs x17, fflags, x0
divuw x15, x18, x19
sllw x16, x17, x14
fmax.s f19, f17, f18
csrrs x15, fflags, x0
divu x13, x13, x20
fround.s f17, f17, rup
csrrs x13, fflags, x0
srai x18, x16, 6
fence.i
fcvt.l.s x16, f18, dyn
csrrs x15, fflags, x0
bset x19, x14, x18
subw x13, x16, x15
c.sub x13, x15
li x12, 2415919033
amoand.w.rl x13, x20, (x12)
andi x16, x16, 1297
li x12, 2415919052
amominu.d.rl x14, x17, (x12)
bseti x14, x17, 63
li x12, 2415919056
amoor.d.rl x15, x13, (x12)
fcvt.d.lu f20, x14, dyn
csrrs x20, fflags, x0
srlw x16, x17, x13
fence or, i
li x9, 2415919064
lb x20, 10(x9)
li x8, 2415919043
lbu x16, 10(x8)
c.subw x13, x15
li x8, 2415919061
flw f13, 7(x8)
csrrs x20, fflags, x0
divuw x16, x18, x14
feq.d x13, f15, f17
csrrs x16, fflags, x0
fcvt.wu.s x14, f13, rdn
csrrs x19, fflags, x0
li x11, 2415919037
fsw f18, 16(x11)
csrrs x19, fflags, x0
c.addw x14, x14
ori x15, x19, -9
c.mv x16, x16
fmv.d.x f14, x19
csrrs x13, fflags, x0
bseti x13, x17, 28
fround.d f20, f18, rmm
csrrs x15, fflags, x0
srai x18, x14, 32
fcvt.s.w f15, x14, dyn
csrrs x16, fflags, x0
fle.d x19, f17, f19
csrrs x14, fflags, x0
li x11, 2415919067
amomaxu.d.aqrl x14, x15, (x11)
zext.h x17, x20
sext.b x18, x17
flt.d x14, f17, f18
csrrs x15, fflags, x0
c.ebreak
c.li x20, 9
fadd.d f15, f15, f18, rtz
csrrs x14, fflags, x0
fleq.d x18, f15, f19
csrrs x17, fflags, x0
srli x15, x16, 41
fcvt.lu.d x14, f19, dyn
csrrs x18, fflags, x0
divw x15, x13, x14
fmsub.s f14, f14, f20, f19, rup
csrrs x13, fflags, x0
fclass.s x18, f15
csrrs x16, fflags, x0
bexti x20, x20, 53
fcvt.lu.s x14, f16, dyn
csrrs x13, fflags, x0
subw x20, x20, x20
andi x19, x13, -296
fleq.d x18, f19, f19
csrrs x13, fflags, x0
li x10, 2415919065
lh x19, 5(x10)
li x11, 2415919060
fsd f14, 14(x11)
csrrs x18, fflags, x0
fcvt.lu.d x15, f14, dyn
csrrs x17, fflags, x0
li x12, 2415919052
amoand.w.rl x20, x14, (x12)
clzw x16, x19
fsub.d f13, f16, f20, rdn
csrrs x17, fflags, x0
li x11, 2415919037
sb x16, 8(x11)
sh1add.uw x20, x13, x20
fence.i
c.slli x16, 46
divw x15, x19, x16
fleq.s x13, f20, f13
csrrs x16, fflags, x0
fnmsub.s f17, f20, f15, f17, rup
csrrs x17, fflags, x0
fle.d x18, f13, f17
csrrs x17, fflags, x0
fmaxm.d f17, f20, f13
csrrs x15, fflags, x0
fcvt.s.lu f14, x14, rne
csrrs x15, fflags, x0
sh2add x17, x14, x14
fsqrt.d f14, f17, dyn
csrrs x19, fflags, x0
c.and x15, x13
bext x19, x20, x15
bseti x18, x18, 29
fltq.s x18, f14, f20
csrrs x17, fflags, x0
div x18, x14, x17
fence io, ior
c.or x15, x13
fcvtmod.w.d x20, f13, rtz
csrrs x15, fflags, x0
c.slli x18, 49
fmv.x.d x19, f17
csrrs x17, fflags, x0
orc.b x19, x20
li x11, 2415919051
amomax.d.aqrl x14, x16, (x11)
fmin.s f14, f17, f13
csrrs x15, fflags, x0
fence.i
c.addw x15, x13
fmv.w.x f14, x20
csrrs x17, fflags, x0
sh1add x14, x17, x14
li x10, 2415919052
amoor.d.aq x14, x18, (x10)
li x12, 2415919058
c.sd x14, 16(x12)
mulh x15, x13, x18
fmsub.s f14, f20, f15, f14, rmm
csrrs x15, fflags, x0
fmsub.d f13, f13, f14, f20, dyn
csrrs x16, fflags, x0
cpop x15, x15
li x11, 2415919062
amoand.w.aqrl x16, x17, (x11)
fle.d x15, f13, f19
csrrs x17, fflags, x0
andi x16, x19, 606
sh1add.uw x17, x15, x18
fmax.s f16, f14, f17
csrrs x15, fflags, x0
fround.s f15, f14, rmm
csrrs x20, fflags, x0
sh2add x16, x18, x15
remu x14, x14, x17
binv x18, x14, x15
fli.s f14, 4.0
csrrs x13, fflags, x0
c.srai x15, 8
bseti x19, x20, 12
fmax.s f19, f20, f19
csrrs x14, fflags, x0
li x12, 2415919041
amoand.d.aqrl x18, x13, (x12)
fli.d f14, 65536.0
csrrs x13, fflags, x0
fcvt.l.s x17, f17, rdn
csrrs x19, fflags, x0
li x8, 2415919072
sd x20, 15(x8)
li x2, 2415919035
c.ldsp x17, 8(sp)
slli x13, x14, 60
fcvtmod.w.d x19, f14, rtz
csrrs x17, fflags, x0
c.xor x14, x14
fence iow, iow
remw x20, x13, x17
li x9, 2415919040
amoor.d.rl x13, x19, (x9)
fmsub.s f14, f17, f20, f17, rmm
csrrs x19, fflags, x0
fcvt.l.s x16, f17, rne
csrrs x18, fflags, x0
fnmsub.s f20, f19, f14, f16, rtz
csrrs x14, fflags, x0
fence.i
li x10, 2415919064
lwu x17, 16(x10)
div x20, x14, x17
fleq.d x20, f19, f15
csrrs x13, fflags, x0
fround.s f14, f19, rtz
csrrs x13, fflags, x0
fnmsub.d f19, f18, f18, f14, rdn
csrrs x20, fflags, x0
c.addi x17, 14
c.slli x17, 2
fence r, iw
slli.uw x19, x14, 21
or x15, x19, x18
li x11, 2415919063
c.sw x14, 8(x11)
fence.i
li x12, 2415919050
amoand.d.aqrl x20, x15, (x12)
flt.s x14, f18, f15
csrrs x17, fflags, x0
li x2, 2415919053
c.swsp x20, 12(sp)
ctz x13, x19
srai x20, x19, 23
li x8, 2415919038
lhu x15, 15(x8)
li x2, 2415919033
c.ldsp x13, 8(sp)
sll x15, x18, x13
fround.s f17, f17, rtz
csrrs x15, fflags, x0
fmaxm.s f15, f16, f19
csrrs x17, fflags, x0
c.li x14, 12
divw x17, x14, x15
li x11, 2415919058
amoxor.d.aqrl x18, x14, (x11)
fmin.s f19, f16, f18
csrrs x17, fflags, x0
c.ebreak
fsgnjn.s f19, f14, f14
csrrs x16, fflags, x0
fence.i
subw x19, x16, x15
bseti x17, x16, 3
addi x13, x19, 455
fleq.d x16, f14, f19
csrrs x16, fflags, x0
li x10, 2415919035
amomaxu.w.aqrl x17, x20, (x10)
sraiw x19, x13, 2
c.addi16sp sp, 16
fence.i
add.uw x19, x13, x18
srlw x20, x13, x13
li x11, 2415919049
amoswap.d.rl x14, x20, (x11)
fmadd.s f14, f15, f13, f19, rmm
csrrs x17, fflags, x0
flt.s x19, f20, f14
csrrs x16, fflags, x0
fmv.x.d x14, f18
csrrs x13, fflags, x0
sll x16, x20, x16
fltq.d x18, f17, f16
csrrs x16, fflags, x0
fnmadd.d f20, f20, f13, f17, rtz
csrrs x17, fflags, x0
zext.h x19, x13
fcvt.s.l f18, x13, rdn
csrrs x19, fflags, x0
fnmsub.s f16, f16, f15, f13, rne
csrrs x13, fflags, x0
fence.i
fnmsub.d f13, f17, f20, f20, dyn
csrrs x18, fflags, x0
li x11, 2415919032
amomax.d x13, x14, (x11)
li x12, 2415919055
fsd f19, 14(x12)
csrrs x15, fflags, x0
cpopw x16, x15
li x11, 2415919052
amomin.w.aqrl x13, x14, (x11)
xor x18, x14, x15
fsgnjx.s f18, f15, f19
csrrs x15, fflags, x0
sext.b x18, x14
li x12, 2415919034
amoand.d.aq x14, x15, (x12)
fcvt.w.d x18, f15, dyn
csrrs x18, fflags, x0
c.mv x13, x16
fence ior, ir
c.addw x15, x13
fence.i
fdiv.s f19, f19, f15, dyn
csrrs x20, fflags, x0
fcvt.s.wu f18, x15, rmm
csrrs x20, fflags, x0
clzw x14, x20
li x12, 2415919050
fsw f18, 5(x12)
csrrs x15, fflags, x0
fmin.d f16, f18, f15
csrrs x18, fflags, x0
srai x16, x14, 49
li x8, 2415919051
amoswap.w x17, x19, (x8)
sltiu x13, x13, -190
fsub.d f20, f19, f13, rmm
csrrs x20, fflags, x0
srlw x14, x14, x18
c.xor x14, x15
c.addiw x20, -20
bclri x20, x14, 49
fadd.s f17, f15, f13, rup
csrrs x15, fflags, x0
sra x20, x16, x15
add x13, x13, x16
fli.s f15, 0.625
csrrs x14, fflags, x0
bset x16, x15, x17
fcvt.s.wu f18, x16, rmm
csrrs x14, fflags, x0
fnmsub.s f18, f20, f15, f14, dyn
csrrs x14, fflags, x0
sltiu x16, x17, 962
fleq.s x18, f13, f18
csrrs x16, fflags, x0
add.uw x19, x13, x17
slti x13, x13, -94
and x17, x19, x20
clzw x17, x18
fsgnjn.s f17, f18, f16
csrrs x15, fflags, x0
sh1add.uw x16, x20, x13
bclr x13, x16, x14
fminm.d f17, f13, f14
csrrs x20, fflags, x0
mul x16, x15, x18
fsqrt.s f13, f15, rne
csrrs x16, fflags, x0
fcvt.l.d x16, f15, dyn
csrrs x19, fflags, x0
fence orw, w
clz x19, x14
cpopw x18, x17
li x9, 2415919040
lwu x13, 1(x9)
divuw x20, x14, x18
fltq.s x19, f18, f15
csrrs x19, fflags, x0
fence.tso
li x10, 2415919043
amomaxu.w x16, x14, (x10)
div x18, x19, x18
fmv.x.d x20, f13
csrrs x20, fflags, x0
li x8, 2415919042
sw x19, 15(x8)
c.add x18, x20
fsgnj.s f13, f17, f20
csrrs x17, fflags, x0
li x9, 2415919056
amominu.w.aq x18, x13, (x9)
fmax.s f20, f13, f18
csrrs x18, fflags, x0
c.lui x20, 0x1f
sll x18, x18, x17
fsgnjn.d f13, f15, f14
csrrs x18, fflags, x0
srli x17, x15, 14
li x11, 2415919058
sh x18, 5(x11)
fence w, rw
divuw x16, x17, x13
li x9, 2415919062
c.sw x14, 16(x9)
froundnx.s f18, f20, rdn
csrrs x13, fflags, x0
li x11, 2415919067
c.ld x14, 0(x11)
bext x14, x14, x20
li x12, 2415919069
c.lw x14, 12(x12)
c.nop
fnmadd.d f14, f19, f15, f19, dyn
csrrs x15, fflags, x0
addi x18, x19, -1443
addi x14, x19, -714
cpop x15, x20
fmul.d f15, f16, f14, rtz
csrrs x17, fflags, x0
fcvt.w.d x14, f18, dyn
csrrs x16, fflags, x0
fcvt.l.d x18, f17, rdn
csrrs x15, fflags, x0
c.addi x17, -1
sub x13, x16, x20
c.srli x14, 34
clzw x19, x16
froundnx.d f14, f13, rmm
csrrs x15, fflags, x0
fcvt.l.s x19, f20, dyn
csrrs x19, fflags, x0
fcvt.s.l f16, x19, rdn
csrrs x15, fflags, x0
li x10, 2415919040
amominu.w x15, x16, (x10)
li x9, 2415919067
amoswap.w.aqrl x17, x17, (x9)
fsqrt.d f17, f19, dyn
csrrs x13, fflags, x0
fmaxm.d f14, f18, f14
csrrs x15, fflags, x0
div x19, x13, x16
li x8, 2415919033
amoand.w x20, x17, (x8)
min x16, x19, x18
fmadd.d f16, f18, f16, f13, dyn
csrrs x20, fflags, x0
divuw x15, x19, x20
fsub.s f18, f15, f18, rtz
csrrs x18, fflags, x0
li x11, 2415919034
amomaxu.d.rl x18, x19, (x11)
slt x19, x14, x13
mul x14, x16, x20
c.andi x15, -28
fcvt.s.d f16, f13, dyn
csrrs x20, fflags, x0
li x10, 2415919046
amoand.d.aq x15, x18, (x10)
min x18, x13, x18
c.addw x15, x13
li x2, 2415919049
c.swsp x20, 0(sp)
fsgnj.s f17, f18, f19
csrrs x20, fflags, x0
mulhu x19, x15, x17
sh2add x13, x18, x17
max x14, x18, x19
fnmsub.d f20, f16, f18, f14, rne
csrrs x14, fflags, x0
feq.d x20, f18, f13
csrrs x18, fflags, x0
li x11, 2415919065
amomax.d.rl x17, x16, (x11)
li x10, 2415919056
c.sw x15, 8(x10)
c.add x16, x20
li x12, 2415919038
amomaxu.d.rl x19, x16, (x12)
clz x15, x20
fcvtmod.w.d x17, f16, rtz
csrrs x14, fflags, x0
fnmsub.d f17, f16, f18, f18, dyn
csrrs x15, fflags, x0
fence.i
fcvt.d.wu f18, x20
csrrs x16, fflags, x0
slt x15, x19, x18
fadd.d f16, f18, f13, dyn
csrrs x13, fflags, x0
froundnx.s f19, f18, dyn
csrrs x20, fflags, x0
c.andi x15, 17
fsgnjx.d f14, f19, f17
csrrs x20, fflags, x0
fmsub.d f16, f13, f19, f16, dyn
csrrs x17, fflags, x0
orc.b x18, x15
fmaxm.s f20, f18, f14
csrrs x13, fflags, x0
c.lui x16, 0x6
froundnx.s f20, f19, dyn
csrrs x13, fflags, x0
ctzw x17, x13
li x12, 2415919037
fsd f20, 13(x12)
csrrs x13, fflags, x0
li x12, 2415919067
fsd f14, 2(x12)
csrrs x14, fflags, x0
fsub.s f18, f17, f16, rup
csrrs x18, fflags, x0
clz x19, x17
lui x16, 999424
mulh x17, x19, x14
c.li x18, 22
addi x13, x20, -1246
srliw x17, x17, 31
srl x16, x18, x16
add.uw x19, x15, x20
min x20, x18, x13
sext.h x16, x18
li x12, 2415919064
c.sw x14, 0(x12)
fle.s x16, f17, f18
csrrs x18, fflags, x0
addiw x18, x20, -1299
fsgnjn.d f13, f18, f16
csrrs x17, fflags, x0
binvi x15, x14, 60
zext.h x13, x17
li x9, 2415919033
fsd f14, 10(x9)
csrrs x17, fflags, x0
bexti x15, x13, 15
c.subw x15, x14
li x11, 2415919054
amomin.d.aqrl x20, x20, (x11)
fence.i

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