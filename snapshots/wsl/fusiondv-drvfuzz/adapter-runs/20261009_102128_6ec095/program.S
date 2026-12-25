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
li x13, 0x1e20c7cc07d3e9a2
li x14, 0x81232ebee8fb4fb6
li x15, 0x5d4862fb8e54d618
li x16, 0xb3b22d710ba4b945
li x17, 0xd04737123b866c45
li x18, 0x3a04da5847c6c426
li x19, 0x78b7af04eaccb51e
li x20, 0xaa7e0de0458858a2
li x8, 0xf3f64084b9f83a16
fmv.d.x f13, x8
li x8, 0x5cfe8eb2ad4194c0
fmv.d.x f14, x8
li x8, 0xe7c7a95971a7f2cc
fmv.d.x f15, x8
li x8, 0xda0423b3f7ab2e03
fmv.d.x f16, x8
li x8, 0x3cc8cbc75457b28c
fmv.d.x f17, x8
li x8, 0xfc720f62b95c7798
fmv.d.x f18, x8
li x8, 0x89978f4f00b410e3
fmv.d.x f19, x8
li x8, 0xec2df1f4881165ad
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe4ee358e7e9c9e00
sd x10, 0(x9)
li x10, 0xc94909c392cf2a60
sd x10, 8(x9)
li x10, 0x9482b8d8c290ac94
sd x10, 16(x9)
li x10, 0x467dea4a61fa1a7a
sd x10, 24(x9)
li x10, 0xb652d6725c06ba37
sd x10, 32(x9)
li x10, 0x802efcb515dec65d
sd x10, 40(x9)
li x10, 0x6dde7211e1151604
sd x10, 48(x9)
li x10, 0x2dee0197862e1004
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmaxm.d f18, f15, f19
csrrs x18, fflags, x0
c.subw x13, x15
binv x19, x18, x16
fmin.s f20, f14, f13
csrrs x14, fflags, x0
cpopw x14, x13
slli.uw x14, x17, 17
li x8, 2415919067
lb x16, 10(x8)
fclass.d x19, f17
csrrs x14, fflags, x0
li x8, 2415919058
amomax.w x17, x20, (x8)
minu x14, x15, x17
li x2, 2415919038
c.ldsp x14, 16(sp)
li x10, 2415919033
amomin.w.rl x20, x13, (x10)
bexti x15, x14, 62
fminm.s f16, f20, f15
csrrs x17, fflags, x0
fmaxm.s f15, f20, f18
csrrs x16, fflags, x0
xori x14, x14, 113
slli x16, x18, 30
li x9, 2415919067
amoor.d.rl x14, x13, (x9)
li x11, 2415919041
flw f14, 8(x11)
csrrs x16, fflags, x0
fence.i
binv x16, x19, x19
fleq.d x16, f18, f18
csrrs x19, fflags, x0
li x8, 2415919056
amoadd.d x16, x18, (x8)
sraw x20, x16, x14
min x17, x19, x17
fsgnj.s f20, f13, f16
csrrs x16, fflags, x0
li x11, 2415919055
sd x15, 1(x11)
fminm.d f18, f20, f19
csrrs x15, fflags, x0
bexti x18, x18, 6
fcvt.l.s x20, f16, rne
csrrs x15, fflags, x0
feq.d x16, f14, f18
csrrs x19, fflags, x0
slt x15, x20, x15
li x8, 2415919069
c.lw x13, 0(x8)
div x17, x14, x14
fcvt.s.lu f15, x18, rmm
csrrs x17, fflags, x0
max x13, x15, x20
li x9, 2415919072
amominu.w.aqrl x15, x19, (x9)
fcvt.l.d x20, f15, rup
csrrs x19, fflags, x0
li x12, 2415919053
lhu x14, 7(x12)
li x10, 2415919035
c.ld x14, 16(x10)
fli.d f14, 0.875
csrrs x14, fflags, x0
flt.s x15, f20, f13
csrrs x19, fflags, x0
flt.d x18, f14, f17
csrrs x18, fflags, x0
addi x15, x13, 911
ctzw x19, x17
sll x20, x15, x18
c.addiw x15, 21
ctzw x16, x19
li x9, 2415919067
sb x15, 1(x9)
c.addi x17, -12
fcvt.s.w f13, x19, rmm
csrrs x13, fflags, x0
ctzw x19, x16
li x9, 2415919033
amoand.w.rl x17, x20, (x9)
sext.h x17, x17
slli.uw x13, x13, 14
srli x20, x13, 3
mulw x20, x14, x16
froundnx.d f18, f15, rtz
csrrs x13, fflags, x0
li x8, 2415919059
sh x20, 0(x8)
add x13, x14, x14
li x2, 2415919056
c.swsp x19, 0(sp)
srliw x19, x19, 0
fcvt.lu.s x15, f17, rup
csrrs x17, fflags, x0
fence.tso
orc.b x19, x16
lui x13, 98304
li x10, 2415919040
sb x19, 5(x10)
fence.i
fence.i
fcvt.d.lu f18, x17, rup
csrrs x18, fflags, x0
c.or x13, x15
li x12, 2415919038
amominu.d.rl x15, x13, (x12)
sext.b x18, x20
fmul.s f13, f17, f18, dyn
csrrs x13, fflags, x0
c.addiw x15, -15
fmin.d f17, f19, f16
csrrs x19, fflags, x0
li x12, 2415919037
amomaxu.d x20, x20, (x12)
fcvt.w.d x15, f14, rup
csrrs x16, fflags, x0
fcvt.l.s x17, f14, dyn
csrrs x14, fflags, x0
fmul.d f16, f14, f20, rmm
csrrs x20, fflags, x0
fclass.s x15, f17
csrrs x18, fflags, x0
sext.h x19, x18
mul x15, x18, x16
xori x17, x17, -245
sll x13, x19, x13
subw x13, x14, x15
cpop x15, x13
li x9, 2415919036
amominu.d.rl x18, x17, (x9)
li x2, 2415919040
c.lwsp x16, 0(sp)
addi x17, x14, -746
li x9, 2415919053
lb x18, 5(x9)
c.srai x14, 13
fround.d f14, f13, rtz
csrrs x15, fflags, x0
li x9, 2415919033
amoxor.d x18, x13, (x9)
fadd.s f20, f19, f19, rmm
csrrs x17, fflags, x0
fmax.d f18, f15, f19
csrrs x19, fflags, x0
c.addi x17, 4
c.slli x13, 31
li x9, 2415919067
lwu x18, 15(x9)
fminm.d f18, f16, f18
csrrs x15, fflags, x0
bclr x15, x17, x18
bseti x20, x13, 38
fli.d f20, 0.5
csrrs x19, fflags, x0
fcvt.s.wu f17, x18, dyn
csrrs x17, fflags, x0
c.and x14, x14
li x11, 2415919069
c.ld x13, 0(x11)
sh1add.uw x15, x14, x18
fence.i
fround.d f15, f13, dyn
csrrs x16, fflags, x0
rem x14, x15, x17
li x2, 2415919044
c.lwsp x20, 12(sp)
addi x18, x20, 590
fcvt.s.lu f14, x20, dyn
csrrs x13, fflags, x0
cpopw x18, x19
fence.i
li x13, 769808710279011023
csrrw x20, dscratch0, x13
li x8, 2415919067
amomax.w.aqrl x20, x17, (x8)
fcvtmod.w.d x19, f20, rtz
csrrs x14, fflags, x0
xor x15, x13, x14
li x8, 2415919045
lw x18, 1(x8)
li x12, 2415919050
lh x20, 16(x12)
li x2, 2415919060
c.swsp x18, 16(sp)
li x10, 2415919067
fld f13, 15(x10)
csrrs x18, fflags, x0
fltq.s x20, f19, f19
csrrs x20, fflags, x0
li x8, 2415919039
amoand.d.aq x13, x13, (x8)
fmaxm.s f13, f16, f15
csrrs x16, fflags, x0
bclri x15, x15, 33
li x11, 2415919072
c.lw x15, 4(x11)
fltq.s x14, f15, f16
csrrs x19, fflags, x0
clz x13, x20
li x12, 2415919065
ld x14, 7(x12)
csrrci x13, mtval2, 23
fsgnjn.d f17, f13, f20
csrrs x15, fflags, x0
fadd.d f15, f20, f18, rdn
csrrs x15, fflags, x0
slti x13, x13, -281
fsub.s f20, f15, f16, dyn
csrrs x18, fflags, x0
sllw x19, x19, x16
fence.i
li x12, 2415919040
lb x14, 13(x12)
fmv.d.x f17, x19
csrrs x19, fflags, x0
c.subw x15, x13
fmaxm.s f13, f19, f15
csrrs x14, fflags, x0
fsgnj.s f18, f19, f19
csrrs x17, fflags, x0
sraw x18, x16, x18
slt x17, x17, x15
feq.s x20, f13, f13
csrrs x17, fflags, x0
fltq.d x13, f18, f14
csrrs x17, fflags, x0
fmsub.d f18, f17, f13, f16, dyn
csrrs x13, fflags, x0
or x18, x18, x20
li x12, 2415919032
amominu.d.aq x17, x17, (x12)
li x8, 2415919063
amoadd.w.rl x14, x19, (x8)
srliw x19, x17, 2
orc.b x19, x14
c.srai x15, 14
fcvt.s.d f19, f19, rdn
csrrs x16, fflags, x0
divu x13, x13, x16
fsgnjx.d f17, f15, f15
csrrs x18, fflags, x0
ctzw x16, x16
li x9, 2415919033
lh x16, 15(x9)
li x9, 2415919034
fsd f13, 0(x9)
csrrs x17, fflags, x0
fcvt.wu.d x13, f13, rmm
csrrs x20, fflags, x0
li x9, 2415919060
lw x16, 14(x9)
zext.h x14, x14
srl x16, x17, x19
subw x17, x17, x17
fmadd.d f14, f18, f17, f13, dyn
csrrs x14, fflags, x0
fmaxm.s f13, f16, f20
csrrs x17, fflags, x0
binvi x18, x18, 39
slliw x20, x18, 12
slli x15, x17, 9
max x16, x20, x15
fadd.s f18, f14, f20, rne
csrrs x20, fflags, x0
divw x14, x15, x19
li x12, 2415919037
amomaxu.d.aqrl x16, x14, (x12)
fsgnjn.s f15, f15, f19
csrrs x14, fflags, x0
add x17, x14, x15
li x11, 2415919048
sw x16, 12(x11)
sltu x18, x17, x17
slliw x14, x13, 10
fminm.d f13, f18, f16
csrrs x13, fflags, x0
fcvt.w.d x15, f20, dyn
csrrs x20, fflags, x0
fcvt.d.w f13, x17
csrrs x16, fflags, x0
c.nop
li x9, 2415919072
amomaxu.d.rl x20, x19, (x9)
c.srai x13, 7
fcvt.s.w f13, x13, rup
csrrs x18, fflags, x0
addi x19, x16, 60
fmul.d f20, f18, f15, rdn
csrrs x18, fflags, x0
fsub.s f17, f15, f16, dyn
csrrs x16, fflags, x0
li x12, 2415919070
amominu.d.aq x16, x14, (x12)
c.add x17, x17
mul x17, x19, x13
fleq.s x14, f16, f13
csrrs x15, fflags, x0
feq.d x15, f20, f14
csrrs x19, fflags, x0
bclr x20, x17, x18
fcvt.lu.d x13, f14, dyn
csrrs x14, fflags, x0
slli.uw x20, x18, 15
flt.d x19, f14, f16
csrrs x19, fflags, x0
li x2, 2415919040
c.sdsp x19, 16(sp)
min x13, x19, x19
fmul.d f17, f17, f14, rmm
csrrs x19, fflags, x0
li x11, 2415919054
c.sw x13, 4(x11)
fmax.d f18, f18, f13
csrrs x18, fflags, x0
subw x15, x14, x15
li x12, 2415919055
amoxor.d x15, x17, (x12)
sh1add.uw x13, x13, x17
remw x17, x19, x20
li x2, 2415919048
c.ldsp x19, 0(sp)
c.addw x13, x15
srliw x18, x19, 27
c.andi x14, 10
c.srli x13, 52
slt x15, x18, x19
li x2, 2415919036
c.swsp x17, 16(sp)
sll x17, x20, x20
li x12, 2415919058
amoand.w x16, x18, (x12)
sext.h x15, x16
li x10, 2415919051
amomin.w x17, x13, (x10)
fsgnjx.s f15, f17, f15
csrrs x18, fflags, x0
li x10, 2415919069
lw x14, 14(x10)
maxu x18, x15, x14
li x2, 2415919071
c.ldsp x20, 16(sp)
fcvt.d.l f14, x18, dyn
csrrs x17, fflags, x0
fsub.s f16, f17, f18, rne
csrrs x20, fflags, x0
fmaxm.d f13, f13, f14
csrrs x13, fflags, x0
fsub.s f19, f14, f15, rdn
csrrs x20, fflags, x0
fence.i
fle.s x19, f17, f17
csrrs x20, fflags, x0
fcvt.l.s x13, f16, rdn
csrrs x13, fflags, x0
c.sub x13, x14
mul x15, x17, x19
fltq.d x16, f18, f14
csrrs x14, fflags, x0
c.ebreak
clzw x14, x17
slli.uw x13, x19, 27
fcvt.lu.s x20, f16, rtz
csrrs x16, fflags, x0
li x9, 2415919060
sb x14, 10(x9)
sraw x17, x19, x19
li x12, 2415919056
sd x18, 0(x12)
li x9, 2415919044
amomax.w.aq x14, x16, (x9)
sltiu x15, x17, 1108
fcvt.lu.d x13, f13, rmm
csrrs x16, fflags, x0
srl x20, x15, x20
li x11, 2415919067
fld f14, 11(x11)
csrrs x18, fflags, x0
slli x16, x15, 54
and x14, x15, x16
li x8, 2415919057
amoor.d x14, x19, (x8)
sraiw x13, x19, 21
fence.i
sh2add x17, x16, x16
fsgnjx.d f20, f14, f20
csrrs x20, fflags, x0
c.addw x13, x15
srl x16, x17, x16
froundnx.d f19, f19, dyn
csrrs x15, fflags, x0
fsgnjn.s f16, f13, f17
csrrs x17, fflags, x0
slli x16, x19, 55
mulhu x17, x17, x13
li x11, 2415919057
amoadd.w.aq x20, x18, (x11)
li x9, 2415919069
amoxor.d.rl x13, x16, (x9)
li x2, 2415919067
c.sdsp x15, 8(sp)
fdiv.s f13, f14, f19, rmm
csrrs x15, fflags, x0
fmax.d f18, f13, f15
csrrs x18, fflags, x0
li x8, 2415919032
c.ld x15, 0(x8)
fminm.s f17, f16, f16
csrrs x17, fflags, x0
fadd.s f19, f15, f14, rne
csrrs x14, fflags, x0
fmul.s f14, f16, f15, rup
csrrs x16, fflags, x0
fmin.d f19, f16, f15
csrrs x20, fflags, x0
fleq.d x18, f16, f19
csrrs x18, fflags, x0
fsgnjx.s f13, f16, f20
csrrs x14, fflags, x0
li x2, 2415919068
c.sdsp x16, 16(sp)
li x9, 2415919053
lwu x17, 8(x9)
fnmadd.d f19, f17, f17, f20, rne
csrrs x14, fflags, x0
li x10, 2415919032
c.ld x15, 16(x10)
mul x15, x14, x15
fsgnjx.s f13, f14, f14
csrrs x14, fflags, x0
sltiu x16, x18, -178
sh2add x13, x18, x17
fltq.d x20, f16, f17
csrrs x18, fflags, x0
fence.i
li x9, 2415919069
amoand.w.aq x16, x15, (x9)
li x2, 2415919039
c.sdsp x18, 8(sp)
fsqrt.d f19, f16, dyn
csrrs x13, fflags, x0
fnmsub.s f17, f15, f15, f17, rup
csrrs x17, fflags, x0
li x8, 2415919033
amominu.w.rl x16, x17, (x8)
li x10, 2415919044
amomaxu.d x14, x20, (x10)
and x19, x14, x18
fle.d x13, f13, f19
csrrs x15, fflags, x0
mulw x16, x19, x16
fcvt.d.wu f14, x17
csrrs x19, fflags, x0
fcvtmod.w.d x19, f13, rtz
csrrs x16, fflags, x0
fcvt.d.l f20, x20, rtz
csrrs x18, fflags, x0
slt x13, x14, x13
sltiu x18, x13, -1448
li x11, 2415919034
fld f17, 2(x11)
csrrs x14, fflags, x0
li x8, 2415919045
lb x16, 1(x8)
sh3add.uw x19, x20, x17
fle.s x19, f15, f20
csrrs x14, fflags, x0
fmadd.s f16, f17, f16, f13, dyn
csrrs x18, fflags, x0
slti x14, x17, -242
li x12, 2415919039
amomax.d.aqrl x19, x20, (x12)
fcvt.s.lu f15, x20, rup
csrrs x15, fflags, x0
fround.d f16, f16, dyn
csrrs x20, fflags, x0
divu x15, x13, x15
fmul.s f13, f20, f17, rmm
csrrs x18, fflags, x0
andi x13, x19, -368
fence.tso
div x13, x13, x13
fence.i
feq.s x18, f18, f15
csrrs x20, fflags, x0
fence.i
li x11, 2415919063
amoor.d x13, x20, (x11)
srlw x15, x13, x16
bexti x13, x17, 36
fmul.d f17, f14, f17, rne
csrrs x15, fflags, x0
li x10, 2415919055
fsw f20, 10(x10)
csrrs x16, fflags, x0
fleq.d x14, f14, f19
csrrs x17, fflags, x0
li x8, 2415919036
lhu x18, 0(x8)
fcvt.s.lu f13, x20, rtz
csrrs x20, fflags, x0
ctz x16, x20
sh2add.uw x17, x19, x20
fcvt.l.s x20, f18, rtz
csrrs x13, fflags, x0
li x8, 2415919057
amoor.w.aq x19, x16, (x8)
sraiw x14, x13, 17
bext x13, x17, x16
fcvt.d.s f15, f19
csrrs x17, fflags, x0
fmadd.d f17, f17, f17, f18, dyn
csrrs x15, fflags, x0
fsgnj.d f19, f17, f13
csrrs x17, fflags, x0
fsgnjx.d f19, f18, f20
csrrs x17, fflags, x0
fmul.s f19, f13, f14, rne
csrrs x15, fflags, x0
fence.i
fcvt.wu.d x18, f13, rup
csrrs x18, fflags, x0
ctzw x18, x18
c.lui x16, 0xa
fdiv.s f13, f16, f18, rtz
csrrs x17, fflags, x0
froundnx.d f18, f16, dyn
csrrs x14, fflags, x0
c.srai x14, 29
li x12, 2415919032
amoadd.w.aq x19, x18, (x12)
sh2add x18, x19, x13
fmul.d f15, f20, f17, rne
csrrs x13, fflags, x0
li x10, 2415919059
amoxor.d.rl x19, x18, (x10)
c.subw x15, x13
binv x14, x15, x18
mulhu x16, x18, x15
rem x15, x15, x15
li x10, 2415919046
fld f19, 5(x10)
csrrs x15, fflags, x0
fence.i
fleq.d x16, f16, f16
csrrs x15, fflags, x0
slt x17, x13, x17
c.addiw x16, 14
fence.i
li x2, 2415919062
c.ldsp x15, 8(sp)
c.li x15, 2
c.lui x15, 0xa
add x13, x14, x20
fleq.d x13, f13, f13
csrrs x15, fflags, x0
li x10, 2415919049
c.sd x14, 0(x10)
clzw x20, x19
slliw x20, x15, 31
fmadd.d f14, f13, f15, f18, rmm
csrrs x15, fflags, x0
remu x16, x17, x20
sh1add x14, x14, x14
c.or x14, x14
fcvt.d.lu f19, x13, rtz
csrrs x16, fflags, x0
mulw x15, x16, x18
sh3add x14, x17, x16
fsub.s f20, f15, f18, rup
csrrs x16, fflags, x0
li x2, 2415919061
c.sdsp x13, 16(sp)
li x9, 2415919069
amoxor.w.aq x18, x16, (x9)
slti x15, x13, 909
rem x14, x14, x14
fmv.x.w x20, f18
csrrs x18, fflags, x0
c.andi x13, -21
divw x13, x13, x13
xori x13, x13, 1252
lui x18, 483328
fcvt.d.lu f20, x13, rtz
csrrs x20, fflags, x0
sh1add x13, x13, x13
li x20, -727453844985784710
csrrc x20, cycle, x20
sh1add.uw x19, x15, x19
fclass.s x14, f17
csrrs x20, fflags, x0
sh3add.uw x17, x17, x14
bext x17, x16, x18
remw x16, x17, x13
fsgnj.s f19, f14, f20
csrrs x18, fflags, x0
li x9, 2415919037
ld x17, 6(x9)
zext.h x13, x19
fadd.d f13, f17, f14, rdn
csrrs x20, fflags, x0
lui x18, 413696
fmadd.d f19, f14, f20, f19, rtz
csrrs x18, fflags, x0
clzw x14, x14
binv x13, x16, x17
fleq.d x14, f13, f20
csrrs x16, fflags, x0
sh1add x19, x16, x13
fence.i
c.subw x14, x15
zext.h x19, x17
feq.d x16, f20, f17
csrrs x13, fflags, x0
fcvt.wu.d x19, f20, dyn
csrrs x17, fflags, x0
fcvtmod.w.d x14, f16, rtz
csrrs x18, fflags, x0
c.nop
froundnx.d f15, f13, rne
csrrs x14, fflags, x0
flt.d x13, f15, f18
csrrs x15, fflags, x0
fclass.s x18, f18
csrrs x17, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x14, fflags, x0
fle.s x13, f15, f19
csrrs x15, fflags, x0
fcvt.s.l f18, x14, rtz
csrrs x17, fflags, x0
flt.s x16, f20, f14
csrrs x17, fflags, x0
fcvt.lu.d x19, f13, rdn
csrrs x20, fflags, x0
fmadd.s f13, f20, f20, f13, dyn
csrrs x18, fflags, x0
srli x20, x18, 52
li x2, 2415919047
c.swsp x15, 0(sp)
li x2, 2415919056
c.swsp x19, 0(sp)
c.addiw x18, 29
bext x19, x18, x17
srl x15, x20, x14
fcvt.l.s x16, f18, rmm
csrrs x19, fflags, x0
fcvtmod.w.d x15, f16, rtz
csrrs x16, fflags, x0
c.sub x13, x13
li x8, 2415919039
sh x15, 10(x8)
fcvt.w.s x14, f18, rne
csrrs x18, fflags, x0
fcvt.s.lu f19, x13, rup
csrrs x16, fflags, x0
addw x16, x14, x20
fli.s f14, 0.625
csrrs x18, fflags, x0
rem x18, x20, x20
binv x19, x19, x19
fround.s f18, f15, rup
csrrs x18, fflags, x0
fmax.s f18, f18, f20
csrrs x17, fflags, x0
addi x18, x14, -1651
srliw x17, x15, 31
divuw x15, x19, x19
c.add x15, x16
froundnx.s f20, f13, rmm
csrrs x13, fflags, x0
fsgnj.s f19, f14, f15
csrrs x17, fflags, x0
fence.i
fadd.d f16, f17, f20, rdn
csrrs x15, fflags, x0
li x2, 2415919034
c.lwsp x19, 12(sp)
fence.i
li x2, 2415919049
c.swsp x13, 4(sp)
fsub.s f20, f14, f14, dyn
csrrs x18, fflags, x0
fence.i
li x8, 2415919054
amoadd.d x16, x13, (x8)
c.or x13, x13
li x10, 2415919045
amoswap.d.rl x14, x15, (x10)
fcvt.wu.s x20, f19, dyn
csrrs x14, fflags, x0
fence or, or
feq.d x14, f19, f14
csrrs x13, fflags, x0
bclri x17, x13, 21
fle.d x19, f15, f14
csrrs x13, fflags, x0
fmul.d f14, f19, f18, rtz
csrrs x16, fflags, x0
fsqrt.s f20, f17, rup
csrrs x19, fflags, x0
li x8, 2415919054
amomaxu.d x13, x17, (x8)
clzw x15, x15
li x8, 2415919065
amomax.d.aq x13, x14, (x8)
li x9, 2415919056
fsw f20, 6(x9)
csrrs x13, fflags, x0
fltq.d x19, f15, f19
csrrs x14, fflags, x0
fsqrt.s f18, f17, dyn
csrrs x14, fflags, x0
slliw x19, x15, 20
sraiw x16, x14, 15
fnmsub.d f18, f16, f16, f15, dyn
csrrs x19, fflags, x0
fnmsub.s f19, f17, f14, f14, rne
csrrs x14, fflags, x0
fnmsub.d f13, f18, f15, f14, rtz
csrrs x13, fflags, x0
fcvt.d.wu f19, x20
csrrs x18, fflags, x0
divuw x16, x15, x14
fcvt.d.w f19, x17
csrrs x17, fflags, x0
fence.i
c.addw x15, x13
fence.tso
fmul.s f20, f15, f16, dyn
csrrs x14, fflags, x0
fnmadd.s f13, f19, f15, f14, rmm
csrrs x15, fflags, x0
fle.d x20, f18, f15
csrrs x18, fflags, x0
fadd.d f18, f19, f18, rne
csrrs x18, fflags, x0
slliw x14, x15, 14
ori x18, x20, -2047
mul x14, x16, x16
mulhsu x19, x15, x20
mulw x17, x13, x16
flt.d x14, f13, f18
csrrs x18, fflags, x0
c.ebreak
remuw x14, x19, x18
sh3add x17, x15, x15
c.nop
li x2, 2415919060
c.swsp x18, 16(sp)
sh3add.uw x18, x13, x14
li x12, 2415919036
c.sw x14, 12(x12)
fmax.s f13, f17, f17
csrrs x14, fflags, x0
orc.b x16, x19
c.slli x13, 10
sh1add.uw x19, x20, x19
li x2, 2415919055
c.ldsp x20, 8(sp)
addw x16, x14, x13
fcvt.l.s x18, f18, rtz
csrrs x14, fflags, x0
li x10, 2415919065
amomin.d.aq x16, x13, (x10)
mulw x17, x16, x20
c.li x15, -13
cpopw x18, x19
bclri x18, x16, 40
li x10, 2415919072
amomaxu.d.rl x15, x19, (x10)
c.slli x15, 30
fcvt.lu.s x17, f17, rdn
csrrs x20, fflags, x0
sub x18, x15, x15
li x8, 2415919070
sh x18, 7(x8)
fmul.s f15, f18, f20, rmm
csrrs x20, fflags, x0
c.subw x13, x13
fmin.d f16, f17, f15
csrrs x19, fflags, x0
fround.s f16, f18, dyn
csrrs x18, fflags, x0
sext.b x17, x14
fsgnjx.s f20, f17, f13
csrrs x17, fflags, x0
mulw x18, x16, x16
remuw x13, x13, x16
rem x14, x19, x19
li x8, 2415919056
amoadd.d.aq x16, x14, (x8)
bset x20, x17, x18
fcvt.lu.s x20, f13, dyn
csrrs x18, fflags, x0
fcvt.s.d f15, f16, dyn
csrrs x15, fflags, x0
li x11, 2415919071
lbu x15, 1(x11)
divuw x15, x17, x20
sh3add.uw x14, x19, x20
li x12, 2415919042
amomax.d x20, x18, (x12)
fround.s f16, f15, rdn
csrrs x16, fflags, x0
li x9, 2415919059
amoxor.w.aq x19, x19, (x9)
fence.i
li x10, 2415919057
sh x13, 11(x10)
slli x16, x13, 52
xor x18, x17, x18
srli x13, x14, 43
fcvt.lu.s x13, f17, rdn
csrrs x15, fflags, x0
xori x17, x13, 1027
sext.b x14, x14
c.addi16sp sp, 16
fcvt.w.s x17, f14, rne
csrrs x13, fflags, x0
li x11, 2415919060
lbu x13, 13(x11)
bset x16, x13, x14
fcvt.d.lu f20, x19, rne
csrrs x20, fflags, x0
li x9, 2415919063
amoswap.w.rl x19, x15, (x9)
lui x16, 401408
c.mv x18, x16
fcvtmod.w.d x19, f16, rtz
csrrs x16, fflags, x0
xor x18, x15, x20
min x16, x14, x16
li x2, 2415919042
c.sdsp x18, 16(sp)
minu x15, x20, x18
fmin.s f18, f14, f14
csrrs x17, fflags, x0
sltu x16, x17, x20
fmsub.d f18, f19, f14, f20, rdn
csrrs x13, fflags, x0
div x15, x16, x13
li x10, 2415919033
amomax.d x15, x18, (x10)
sext.h x15, x20
li x9, 2415919043
sw x16, 15(x9)
fclass.d x13, f16
csrrs x13, fflags, x0
sraw x18, x20, x20
mulh x17, x15, x13
fmv.x.w x13, f20
csrrs x18, fflags, x0
li x9, 2415919044
ld x15, 5(x9)
fclass.s x17, f17
csrrs x16, fflags, x0
li x2, 2415919058
c.sdsp x16, 0(sp)
sltiu x16, x19, 781
froundnx.d f20, f18, dyn
csrrs x14, fflags, x0
c.or x13, x15
fli.d f13, 0.75
csrrs x15, fflags, x0
cpop x17, x14
li x8, 2415919049
amoxor.w x17, x18, (x8)
cpopw x13, x19
srlw x13, x14, x15
subw x20, x17, x14
sext.b x20, x13
fsub.s f16, f15, f15, dyn
csrrs x16, fflags, x0
xor x19, x16, x20
fsgnjn.s f20, f19, f19
csrrs x18, fflags, x0
li x10, 2415919064
amoand.w.aq x19, x14, (x10)
feq.d x16, f17, f16
csrrs x15, fflags, x0
subw x17, x20, x20
remu x13, x16, x16
li x2, 2415919034
c.ldsp x14, 16(sp)
li x2, 2415919068
c.lwsp x15, 0(sp)
fcvt.d.lu f14, x20, rtz
csrrs x20, fflags, x0
fcvt.s.w f20, x18, dyn
csrrs x15, fflags, x0
fclass.d x14, f20
csrrs x13, fflags, x0
slli.uw x13, x20, 39
fround.d f20, f13, rne
csrrs x15, fflags, x0
li x12, 2415919069
sd x20, 13(x12)
bext x13, x17, x13
sra x20, x18, x13
fmv.x.d x16, f17
csrrs x15, fflags, x0
fcvt.s.d f19, f14, dyn
csrrs x16, fflags, x0
li x8, 2415919043
amoswap.w.rl x20, x16, (x8)
fsub.s f20, f14, f20, dyn
csrrs x14, fflags, x0
addw x18, x14, x15
slliw x20, x14, 2
li x10, 2415919067
lw x17, 4(x10)
and x18, x16, x14
slt x18, x18, x17
or x19, x17, x14
fcvt.s.d f14, f15, dyn
csrrs x17, fflags, x0
zext.h x17, x16
addiw x18, x16, -556
fmsub.s f14, f18, f17, f18, rmm
csrrs x13, fflags, x0
fle.s x16, f17, f15
csrrs x18, fflags, x0
bexti x18, x13, 12
li x11, 2415919038
amoand.d.rl x16, x13, (x11)
ori x13, x18, 1542
sraiw x14, x15, 29
fsgnjx.s f13, f16, f15
csrrs x16, fflags, x0
li x8, 2415919033
lb x19, 15(x8)
fmax.d f14, f13, f20
csrrs x14, fflags, x0
fmin.s f20, f13, f14
csrrs x13, fflags, x0
fmv.d.x f17, x14
csrrs x20, fflags, x0
li x8, 2415919052
amomax.d.aqrl x14, x16, (x8)
li x9, 2415919045
amoand.d.aqrl x18, x17, (x9)
sraw x17, x20, x17
li x8, 2415919033
lh x19, 12(x8)
c.nop
zext.h x19, x14
binv x15, x18, x14
fcvt.l.s x14, f17, dyn
csrrs x13, fflags, x0
div x20, x14, x18
li x9, 2415919049
c.lw x13, 4(x9)
li x12, 2415919064
fsw f19, 10(x12)
csrrs x16, fflags, x0
fle.s x19, f18, f13
csrrs x18, fflags, x0
li x11, 2415919032
c.ld x14, 0(x11)
fle.d x18, f15, f16
csrrs x14, fflags, x0
fround.d f19, f19, dyn
csrrs x20, fflags, x0
fsub.s f19, f16, f20, dyn
csrrs x14, fflags, x0
sh3add.uw x13, x13, x20
li x10, 2415919051
c.ld x13, 8(x10)
fmsub.s f14, f15, f16, f13, dyn
csrrs x19, fflags, x0
c.subw x15, x14
fcvt.w.s x20, f16, dyn
csrrs x15, fflags, x0
li x12, 2415919045
amoadd.d x18, x20, (x12)
minu x13, x18, x20
fleq.s x19, f13, f13
csrrs x19, fflags, x0
fmul.s f19, f18, f18, rup
csrrs x18, fflags, x0
fnmadd.d f17, f18, f14, f13, rup
csrrs x17, fflags, x0
sh2add x14, x20, x19
srliw x16, x20, 22
li x12, 2415919056
sw x13, 10(x12)
slti x20, x15, -1821
li x9, 2415919059
ld x15, 7(x9)
fmv.w.x f18, x13
csrrs x13, fflags, x0
fsgnjx.s f13, f19, f13
csrrs x15, fflags, x0
li x11, 2415919056
amoswap.d.rl x16, x20, (x11)
fcvt.l.d x20, f15, rdn
csrrs x18, fflags, x0
div x15, x19, x17
fleq.d x15, f17, f20
csrrs x18, fflags, x0
c.subw x15, x13
srai x13, x16, 15
xor x13, x14, x13
fmv.d.x f16, x18
csrrs x17, fflags, x0
li x10, 2415919050
amoadd.w.aq x17, x13, (x10)
c.or x14, x13
fleq.s x14, f16, f17
csrrs x17, fflags, x0
c.subw x15, x13
csrrsi x13, dscratch0, 7
fmax.s f14, f14, f16
csrrs x14, fflags, x0
bseti x14, x20, 8
divw x18, x13, x20
fli.d f19, 256.0
csrrs x18, fflags, x0
li x9, 2415919068
amoswap.w.aqrl x14, x17, (x9)
li x15, 0
csrrc x13, frm, x15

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