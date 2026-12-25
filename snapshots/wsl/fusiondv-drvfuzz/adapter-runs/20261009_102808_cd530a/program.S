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
li x13, 0xb2c6085f61c9c3a7
li x14, 0x49466e150637fd57
li x15, 0x172fb76f0a654eba
li x16, 0x5dcacee86609e339
li x17, 0x8221adb810721830
li x18, 0x341a0a9f0de6592e
li x19, 0xa5dbdac4739cf5b0
li x20, 0x6c41a4e463c96714
li x8, 0x3b2e3db6993f9adf
fmv.d.x f13, x8
li x8, 0x558bb993b4931149
fmv.d.x f14, x8
li x8, 0xb09c22287fbff547
fmv.d.x f15, x8
li x8, 0xc4115fbe03aa05d2
fmv.d.x f16, x8
li x8, 0xbcfbedee5a3044fe
fmv.d.x f17, x8
li x8, 0xfc509bf95369717d
fmv.d.x f18, x8
li x8, 0xb26c5505c639e20b
fmv.d.x f19, x8
li x8, 0xff4bd078b6feb395
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3e1abc4657d63c7
sd x10, 0(x9)
li x10, 0x1b4569b0f66b006e
sd x10, 8(x9)
li x10, 0x6bc612d34885c457
sd x10, 16(x9)
li x10, 0x1e4662bb51292aa1
sd x10, 24(x9)
li x10, 0x1655f18245c45178
sd x10, 32(x9)
li x10, 0x13f6f2c9e6d92a50
sd x10, 40(x9)
li x10, 0x1212d5dcb577a68
sd x10, 48(x9)
li x10, 0x7cd052a6cc1fcd0c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
sh3add x13, x13, x20
addw x19, x16, x20
froundnx.d f17, f20, rmm
csrrs x19, fflags, x0
fli.s f20, 1.0
csrrs x16, fflags, x0
li x9, 2415919064
amoor.d.aq x17, x14, (x9)
fmax.d f16, f17, f18
csrrs x19, fflags, x0
fsqrt.s f17, f19, rtz
csrrs x13, fflags, x0
froundnx.s f18, f18, rne
csrrs x19, fflags, x0
addi x13, x15, 853
li x9, 2415919035
lw x18, 8(x9)
remuw x17, x15, x18
fmin.s f15, f16, f17
csrrs x13, fflags, x0
sh1add x13, x15, x17
remuw x19, x20, x19
fsqrt.s f14, f20, rtz
csrrs x13, fflags, x0
fminm.s f17, f17, f14
csrrs x15, fflags, x0
sh3add x16, x17, x19
fcvt.wu.d x19, f14, dyn
csrrs x20, fflags, x0
flt.d x14, f18, f18
csrrs x15, fflags, x0
divu x18, x14, x16
fsgnjn.s f18, f15, f15
csrrs x14, fflags, x0
fmsub.s f17, f17, f14, f19, dyn
csrrs x16, fflags, x0
slt x19, x20, x18
fmadd.d f15, f19, f18, f14, dyn
csrrs x20, fflags, x0
c.xor x15, x15
fcvt.d.s f13, f15
csrrs x18, fflags, x0
ori x16, x16, 428
fcvt.d.wu f14, x15
csrrs x20, fflags, x0
froundnx.s f19, f15, dyn
csrrs x14, fflags, x0
feq.d x20, f14, f17
csrrs x16, fflags, x0
orc.b x15, x17
binvi x16, x14, 13
divuw x15, x20, x17
fsgnjn.d f19, f13, f16
csrrs x17, fflags, x0
li x11, 2415919037
amoxor.w x14, x13, (x11)
li x9, 2415919042
amomin.w.rl x18, x20, (x9)
sh3add.uw x19, x20, x16
fence.i
fnmadd.d f17, f13, f19, f13, rne
csrrs x16, fflags, x0
sltiu x16, x14, -276
fence.i
ctzw x14, x13
fcvt.w.s x17, f20, rup
csrrs x13, fflags, x0
li x8, 2415919035
amoand.d.rl x16, x20, (x8)
fle.s x17, f19, f15
csrrs x17, fflags, x0
fence.i
sltiu x16, x13, -169
sh3add.uw x19, x19, x18
srai x19, x15, 24
fmax.d f15, f13, f20
csrrs x17, fflags, x0
sllw x16, x20, x16
li x10, 2415919046
sd x20, 4(x10)
c.andi x13, 12
fcvt.wu.d x20, f14, rdn
csrrs x17, fflags, x0
c.slli x18, 58
fcvt.s.d f15, f16, rdn
csrrs x17, fflags, x0
c.subw x13, x14
feq.s x20, f19, f18
csrrs x20, fflags, x0
or x17, x13, x20
froundnx.s f16, f16, dyn
csrrs x18, fflags, x0
li x12, 2415919055
amomax.w.aq x17, x17, (x12)
fsgnjx.s f16, f14, f18
csrrs x17, fflags, x0
bclri x17, x15, 24
fcvtmod.w.d x16, f20, rtz
csrrs x18, fflags, x0
sltu x18, x18, x20
fcvt.s.l f16, x15, rne
csrrs x16, fflags, x0
fmsub.s f20, f14, f14, f13, rne
csrrs x13, fflags, x0
li x10, 2415919033
sb x16, 12(x10)
li x10, 2415919037
lhu x13, 12(x10)
fclass.s x13, f18
csrrs x18, fflags, x0
maxu x14, x15, x18
li x12, 2415919050
lh x13, 7(x12)
ctzw x19, x16
li x2, 2415919050
c.ldsp x13, 0(sp)
li x2, 2415919070
c.ldsp x19, 16(sp)
divuw x17, x14, x15
fnmadd.d f16, f13, f20, f19, dyn
csrrs x19, fflags, x0
froundnx.s f18, f17, rdn
csrrs x14, fflags, x0
fsgnjx.d f19, f20, f20
csrrs x14, fflags, x0
ctz x14, x18
rem x15, x16, x19
c.srli x13, 11
li x12, 2415919070
amoswap.w.aq x15, x18, (x12)
li x9, 2415919065
amoand.d.aqrl x20, x13, (x9)
fcvt.d.s f20, f13
csrrs x17, fflags, x0
c.andi x13, 12
fmv.x.w x20, f20
csrrs x17, fflags, x0
mulhsu x16, x13, x17
feq.d x14, f13, f17
csrrs x13, fflags, x0
srl x18, x14, x13
fnmadd.d f19, f18, f20, f17, rne
csrrs x15, fflags, x0
fmaxm.s f17, f18, f20
csrrs x19, fflags, x0
binvi x13, x20, 58
fsgnjx.d f17, f15, f18
csrrs x19, fflags, x0
fadd.s f17, f20, f17, rup
csrrs x14, fflags, x0
fround.s f16, f16, dyn
csrrs x16, fflags, x0
bext x17, x20, x16
fsgnjn.s f16, f18, f13
csrrs x14, fflags, x0
li x10, 2415919066
lw x20, 11(x10)
fmv.x.w x17, f18
csrrs x13, fflags, x0
cpop x19, x15
fcvt.l.d x19, f13, rtz
csrrs x17, fflags, x0
fclass.d x16, f16
csrrs x20, fflags, x0
sh3add.uw x20, x13, x16
div x17, x19, x15
bseti x19, x18, 42
li x9, 2415919053
c.lw x14, 0(x9)
li x9, 2415919037
amoswap.w x14, x18, (x9)
li x9, 2415919064
amominu.d.rl x20, x20, (x9)
fmax.s f14, f18, f17
csrrs x17, fflags, x0
fltq.s x19, f19, f15
csrrs x13, fflags, x0
c.subw x13, x14
fleq.d x16, f17, f13
csrrs x14, fflags, x0
divuw x19, x20, x15
froundnx.d f18, f15, rdn
csrrs x14, fflags, x0
sext.h x13, x17
fcvt.s.wu f17, x16, rdn
csrrs x14, fflags, x0
fcvt.l.s x20, f18, rne
csrrs x16, fflags, x0
c.andi x13, 23
li x2, 2415919035
c.sdsp x15, 0(sp)
max x18, x19, x19
fround.d f18, f17, rmm
csrrs x18, fflags, x0
c.lui x13, 0x10
li x10, 2415919032
sh x18, 9(x10)
fence.i
li x8, 2415919034
amoand.w.aq x20, x13, (x8)
li x2, 2415919034
c.lwsp x15, 8(sp)
fence.i
addiw x17, x13, -534
flt.d x14, f13, f13
csrrs x14, fflags, x0
fnmadd.d f15, f16, f14, f15, dyn
csrrs x19, fflags, x0
c.li x14, 21
fmin.s f18, f19, f20
csrrs x14, fflags, x0
ctzw x19, x20
and x15, x13, x15
li x11, 2415919049
amoor.d.aq x20, x17, (x11)
sh2add x14, x16, x16
bseti x17, x20, 28
fclass.s x14, f16
csrrs x20, fflags, x0
fclass.s x15, f14
csrrs x18, fflags, x0
fmul.d f18, f16, f14, dyn
csrrs x15, fflags, x0
fadd.s f17, f16, f13, rup
csrrs x15, fflags, x0
fltq.d x19, f15, f15
csrrs x14, fflags, x0
fcvt.wu.s x20, f16, dyn
csrrs x14, fflags, x0
maxu x19, x19, x16
fcvt.lu.d x20, f20, dyn
csrrs x17, fflags, x0
andi x19, x19, -1488
fmax.s f20, f16, f17
csrrs x17, fflags, x0
fle.d x13, f13, f14
csrrs x16, fflags, x0
minu x14, x16, x14
fsgnj.d f16, f19, f19
csrrs x15, fflags, x0
c.li x19, -32
li x9, 2415919057
lw x18, 10(x9)
li x10, 2415919035
c.lw x14, 4(x10)
li x11, 2415919043
amoor.w.aqrl x16, x20, (x11)
li x10, 2415919033
amoor.d.aqrl x16, x13, (x10)
fcvt.d.lu f16, x19, rmm
csrrs x13, fflags, x0
ctz x19, x17
fltq.s x20, f13, f16
csrrs x14, fflags, x0
c.add x15, x17
c.and x13, x13
c.mv x19, x16
sltu x17, x13, x19
div x14, x18, x14
fsgnjn.d f17, f16, f20
csrrs x16, fflags, x0
addiw x16, x18, -1892
sh1add.uw x17, x15, x18
maxu x17, x17, x17
li x10, 2415919040
lh x16, 2(x10)
fence.i
bseti x18, x13, 36
xori x17, x13, -1411
c.or x14, x13
c.nop
li x8, 2415919050
lbu x18, 9(x8)
fadd.s f20, f15, f14, rdn
csrrs x16, fflags, x0
li x9, 2415919069
sb x19, 15(x9)
c.addw x14, x14
li x10, 2415919046
flw f20, 15(x10)
csrrs x19, fflags, x0
fcvt.d.s f17, f16
csrrs x18, fflags, x0
zext.h x17, x20
li x11, 2415919055
fsw f16, 16(x11)
csrrs x17, fflags, x0
binv x20, x15, x18
fsgnj.s f14, f13, f20
csrrs x14, fflags, x0
feq.d x20, f14, f14
csrrs x18, fflags, x0
li x9, 2415919061
amoor.d.rl x13, x16, (x9)
maxu x13, x20, x18
fsub.s f15, f16, f18, rup
csrrs x16, fflags, x0
remu x14, x20, x13
li x9, 2415919064
amominu.w.aq x16, x16, (x9)
bexti x15, x14, 63
li x12, 2415919057
amominu.w.rl x13, x15, (x12)
li x9, 2415919055
ld x14, 13(x9)
li x12, 2415919065
flw f16, 9(x12)
csrrs x14, fflags, x0
fadd.d f15, f17, f14, rmm
csrrs x18, fflags, x0
fnmadd.s f19, f13, f17, f15, rdn
csrrs x20, fflags, x0
fcvt.l.s x18, f19, dyn
csrrs x14, fflags, x0
li x2, 2415919065
c.sdsp x15, 8(sp)
div x18, x14, x20
fmin.s f16, f13, f19
csrrs x20, fflags, x0
fcvt.l.d x15, f17, rmm
csrrs x20, fflags, x0
c.srai x15, 55
fcvt.s.l f14, x13, rup
csrrs x16, fflags, x0
fence.i
fmadd.d f17, f16, f17, f20, dyn
csrrs x18, fflags, x0
fcvt.d.lu f14, x13, rtz
csrrs x14, fflags, x0
fcvt.s.d f20, f18, rup
csrrs x18, fflags, x0
sll x17, x15, x20
bseti x17, x17, 1
fcvt.l.s x17, f18, rtz
csrrs x18, fflags, x0
li x8, 2415919068
sb x20, 6(x8)
li x9, 2415919035
amoxor.w.aq x17, x14, (x9)
li x12, 2415919049
sw x13, 2(x12)
li x8, 2415919061
c.lw x15, 8(x8)
li x2, 2415919045
c.sdsp x18, 0(sp)
fmv.w.x f18, x20
csrrs x19, fflags, x0
li x10, 2415919046
lhu x16, 10(x10)
fmv.w.x f14, x14
csrrs x13, fflags, x0
addiw x15, x19, 496
li x12, 2415919070
lw x16, 5(x12)
fence.i
c.addi x13, -17
fcvt.s.w f14, x19, rdn
csrrs x18, fflags, x0
fence.i
fmsub.s f14, f16, f20, f17, rup
csrrs x16, fflags, x0
li x10, 2415919053
amoadd.d.aqrl x14, x18, (x10)
c.li x14, -18
divw x16, x15, x13
bclr x18, x17, x14
fmin.s f20, f15, f20
csrrs x19, fflags, x0
li x8, 2415919034
amoor.d.aq x19, x20, (x8)
lui x19, 479232
bclri x18, x18, 34
cpopw x14, x18
sext.b x15, x20
li x10, 2415919070
amomin.w.aq x20, x13, (x10)
li x8, 2415919067
lb x15, 4(x8)
fence.i
andi x20, x17, -1066
sub x13, x18, x18
fadd.s f14, f17, f13, dyn
csrrs x20, fflags, x0
addw x13, x15, x17
mul x18, x18, x20
mul x14, x15, x20
li x10, 2415919067
amomaxu.d x19, x15, (x10)
li x9, 2415919045
amomaxu.d x14, x18, (x9)
slt x18, x15, x17
c.xor x14, x15
c.addi x13, -31
fsgnj.d f20, f15, f20
csrrs x19, fflags, x0
fcvt.d.w f20, x19
csrrs x18, fflags, x0
fround.d f15, f19, rdn
csrrs x18, fflags, x0
fcvtmod.w.d x15, f13, rtz
csrrs x14, fflags, x0
fle.d x20, f17, f18
csrrs x17, fflags, x0
fcvtmod.w.d x15, f19, rtz
csrrs x13, fflags, x0
bseti x20, x18, 7
fcvt.l.d x13, f17, rmm
csrrs x18, fflags, x0
li x9, 2415919061
lb x20, 7(x9)
froundnx.s f14, f18, rup
csrrs x16, fflags, x0
sh1add.uw x14, x14, x20
fmaxm.d f17, f20, f18
csrrs x17, fflags, x0
clz x19, x18
fminm.d f17, f17, f18
csrrs x13, fflags, x0
feq.d x14, f13, f16
csrrs x17, fflags, x0
fcvt.s.wu f17, x17, dyn
csrrs x14, fflags, x0
fclass.s x20, f17
csrrs x16, fflags, x0
li x9, 2415919058
lhu x13, 16(x9)
li x11, 2415919044
amoswap.w.aqrl x16, x17, (x11)
li x11, 2415919058
flw f15, 5(x11)
csrrs x17, fflags, x0
fcvt.d.w f20, x18
csrrs x14, fflags, x0
ctz x14, x17
c.lui x15, 0xffff1
bclr x16, x15, x20
li x12, 2415919061
lh x19, 12(x12)
li x11, 2415919033
ld x16, 16(x11)
fmsub.d f15, f18, f18, f13, dyn
csrrs x15, fflags, x0
li x11, 2415919033
fld f18, 4(x11)
csrrs x18, fflags, x0
sh3add x13, x19, x13
c.xor x14, x13
slti x16, x15, 1054
c.li x20, 2
fcvt.w.s x13, f16, dyn
csrrs x14, fflags, x0
c.lui x18, 0xffff9
remuw x13, x15, x15
li x12, 2415919065
sw x16, 16(x12)
sh3add x17, x16, x14
li x2, 2415919063
c.ldsp x20, 16(sp)
li x11, 2415919032
amomax.d.aq x13, x18, (x11)
andi x14, x13, -880
li x12, 2415919056
amoor.d.aqrl x17, x20, (x12)
sra x14, x13, x20
fcvt.d.l f20, x19, dyn
csrrs x18, fflags, x0
c.lui x15, 0x5
orc.b x14, x18
xori x14, x17, 1945
li x2, 2415919043
c.ldsp x17, 16(sp)
li x9, 2415919043
amoor.w.aqrl x17, x19, (x9)
c.addw x14, x15
mulw x19, x13, x15
fcvt.s.lu f13, x17, rtz
csrrs x13, fflags, x0
li x8, 2415919033
amomax.d.aq x16, x19, (x8)
fmv.x.w x18, f19
csrrs x20, fflags, x0
li x9, 2415919058
amoor.d.aq x13, x14, (x9)
fmul.s f14, f13, f15, rne
csrrs x19, fflags, x0
mulw x15, x15, x13
li x2, 2415919063
c.swsp x17, 8(sp)
li x11, 2415919037
lw x13, 13(x11)
divw x13, x20, x19
fminm.d f17, f19, f14
csrrs x15, fflags, x0
fmv.x.d x16, f14
csrrs x20, fflags, x0
li x12, 2415919058
sd x16, 5(x12)
fence.i
slli.uw x13, x17, 51
li x8, 2415919056
amoand.w x16, x17, (x8)
fsgnj.d f13, f13, f16
csrrs x15, fflags, x0
li x9, 2415919040
amoxor.w.rl x17, x13, (x9)
fadd.d f18, f14, f17, rup
csrrs x16, fflags, x0
mulw x13, x18, x19
sh3add x18, x17, x20
ctz x14, x20
srliw x19, x14, 29
clz x16, x17
fleq.d x14, f17, f18
csrrs x13, fflags, x0
sraiw x19, x19, 28
li x8, 2415919045
amoand.w.rl x20, x20, (x8)
fcvt.w.d x19, f17, rmm
csrrs x20, fflags, x0
fli.d f13, 0.25
csrrs x16, fflags, x0
divw x14, x16, x17
c.nop
bseti x18, x14, 41
and x20, x13, x13
divuw x20, x19, x17
cpopw x16, x19
fcvt.wu.d x14, f18, rdn
csrrs x15, fflags, x0
fmadd.s f16, f14, f16, f15, rne
csrrs x13, fflags, x0
fclass.d x20, f16
csrrs x16, fflags, x0
fcvt.wu.s x17, f20, rmm
csrrs x14, fflags, x0
srli x19, x13, 59
fnmsub.d f17, f16, f19, f18, rdn
csrrs x14, fflags, x0
bclr x19, x20, x16
divuw x13, x18, x13
li x8, 2415919046
sb x13, 1(x8)
ctzw x15, x19
fleq.s x14, f14, f18
csrrs x17, fflags, x0
xori x17, x20, 1350
sub x19, x14, x17
li x2, 2415919034
c.ldsp x17, 16(sp)
fclass.s x19, f13
csrrs x16, fflags, x0
sll x17, x15, x13
fence ior, or
fcvt.s.lu f15, x17, rmm
csrrs x16, fflags, x0
li x10, 2415919049
amoor.d x17, x17, (x10)
c.add x17, x14
cpopw x15, x15
rem x14, x16, x19
li x12, 2415919046
sw x17, 6(x12)
and x20, x16, x20
srlw x17, x20, x14
li x10, 2415919049
amoxor.w.rl x14, x18, (x10)
feq.s x18, f17, f14
csrrs x14, fflags, x0
li x9, 2415919038
lwu x19, 4(x9)
c.addi16sp sp, 16
srl x14, x20, x15
fltq.s x17, f19, f16
csrrs x17, fflags, x0
or x14, x19, x15
fcvt.d.lu f14, x16, dyn
csrrs x19, fflags, x0
fmaxm.d f17, f14, f17
csrrs x14, fflags, x0
ori x20, x14, 81
fsgnjx.s f17, f19, f15
csrrs x19, fflags, x0
fminm.s f18, f20, f20
csrrs x16, fflags, x0
fleq.d x16, f17, f18
csrrs x16, fflags, x0
fadd.d f20, f16, f16, rdn
csrrs x18, fflags, x0
fmv.x.d x13, f15
csrrs x18, fflags, x0
rem x18, x16, x13
li x8, 2415919035
amoadd.d.aq x19, x14, (x8)
divuw x17, x18, x15
li x8, 2415919049
ld x15, 8(x8)
fmsub.d f20, f13, f14, f15, rtz
csrrs x13, fflags, x0
fence ior, w
fcvt.w.d x14, f20, rtz
csrrs x13, fflags, x0
fcvt.lu.s x16, f18, rmm
csrrs x19, fflags, x0
fcvt.wu.s x19, f16, dyn
csrrs x20, fflags, x0
li x11, 2415919058
amominu.d.aq x16, x18, (x11)
sh3add x18, x16, x17
c.andi x13, -32
fsqrt.d f18, f18, rdn
csrrs x13, fflags, x0
sh2add.uw x15, x14, x14
c.addiw x13, 9
ctzw x15, x14
fsgnjx.s f16, f13, f17
csrrs x18, fflags, x0
li x12, 2415919039
sh x17, 1(x12)
li x10, 2415919038
amoor.w x19, x16, (x10)
sh3add.uw x17, x20, x18
and x17, x15, x13
fminm.d f16, f13, f16
csrrs x19, fflags, x0
fcvt.d.l f18, x19, rtz
csrrs x15, fflags, x0
fnmadd.d f13, f19, f15, f16, rtz
csrrs x14, fflags, x0
clzw x17, x15
li x12, 2415919034
amoadd.d x14, x13, (x12)
sraiw x13, x13, 8
li x2, 2415919036
c.sdsp x19, 16(sp)
li x10, 2415919036
lhu x16, 11(x10)
li x8, 2415919069
c.sw x13, 16(x8)
c.subw x13, x13
fcvt.lu.s x17, f20, rtz
csrrs x14, fflags, x0
fence.i
fcvt.d.l f16, x17, rup
csrrs x20, fflags, x0
slt x17, x20, x20
flt.d x16, f20, f17
csrrs x14, fflags, x0
fcvt.s.w f19, x19, dyn
csrrs x14, fflags, x0
bexti x18, x17, 32
li x9, 2415919056
lhu x18, 16(x9)
fleq.s x14, f13, f16
csrrs x19, fflags, x0
li x11, 2415919042
amoxor.d.aqrl x18, x15, (x11)
fence.i
fround.d f19, f14, dyn
csrrs x14, fflags, x0
rem x18, x15, x16
froundnx.d f20, f15, rne
csrrs x13, fflags, x0
froundnx.s f14, f18, dyn
csrrs x19, fflags, x0
li x2, 2415919047
c.swsp x15, 8(sp)
srli x19, x13, 51
fence.i
remuw x13, x17, x16
feq.s x13, f13, f16
csrrs x14, fflags, x0
li x2, 2415919050
c.swsp x18, 16(sp)
fcvt.d.wu f15, x20
csrrs x18, fflags, x0
li x12, 2415919071
sb x17, 0(x12)
addw x16, x18, x18
c.ebreak
sraw x20, x16, x15
fmadd.s f15, f18, f13, f19, rtz
csrrs x13, fflags, x0
fdiv.d f18, f13, f18, dyn
csrrs x13, fflags, x0
fli.d f20, 2.0
csrrs x20, fflags, x0
c.add x15, x18
fcvtmod.w.d x15, f15, rtz
csrrs x20, fflags, x0
or x15, x17, x14
li x12, 2415919040
lb x19, 1(x12)
sh3add.uw x18, x19, x18
cpop x17, x16
fence rw, ir
feq.s x18, f19, f15
csrrs x17, fflags, x0
div x20, x13, x19
cpop x17, x13
fleq.d x19, f13, f16
csrrs x17, fflags, x0
sll x19, x14, x20
li x2, 2415919060
c.ldsp x20, 8(sp)
li x8, 2415919054
fsw f17, 14(x8)
csrrs x15, fflags, x0
fmsub.s f16, f18, f14, f17, rdn
csrrs x17, fflags, x0
sext.h x15, x18
fadd.d f16, f16, f17, rmm
csrrs x17, fflags, x0
fsub.d f14, f20, f20, rne
csrrs x16, fflags, x0
li x9, 2415919063
amomaxu.w x13, x13, (x9)
sh2add x19, x17, x20
fence.i
fsub.s f15, f17, f14, rne
csrrs x15, fflags, x0
or x17, x15, x20
fcvt.l.d x17, f16, dyn
csrrs x17, fflags, x0
fsub.d f19, f16, f14, rdn
csrrs x18, fflags, x0
bext x16, x19, x20
fcvt.s.d f20, f14, dyn
csrrs x16, fflags, x0
clz x13, x20
lui x19, 671744
li x2, 2415919035
c.lwsp x18, 4(sp)
fcvtmod.w.d x19, f14, rtz
csrrs x15, fflags, x0
fnmadd.d f20, f18, f13, f17, dyn
csrrs x16, fflags, x0
fle.s x17, f17, f18
csrrs x20, fflags, x0
li x10, 2415919062
c.ld x13, 0(x10)
sext.b x17, x19
max x16, x19, x20
sh1add x18, x14, x16
li x8, 2415919034
fld f17, 3(x8)
csrrs x14, fflags, x0
fmaxm.d f19, f13, f19
csrrs x13, fflags, x0
div x13, x16, x19
remw x14, x13, x14
fle.d x19, f14, f17
csrrs x19, fflags, x0
fli.d f19, 8.0
csrrs x17, fflags, x0
c.lui x18, 0xffff5
sltiu x16, x13, 1576
fclass.s x16, f20
csrrs x20, fflags, x0
sh3add x17, x17, x18
fence.tso
c.subw x14, x14
li x2, 2415919055
c.ldsp x17, 0(sp)
li x8, 2415919047
ld x14, 15(x8)
li x8, 2415919053
amomaxu.w.aq x20, x16, (x8)
fnmsub.s f13, f14, f19, f18, rup
csrrs x13, fflags, x0
li x10, 2415919067
flw f13, 4(x10)
csrrs x18, fflags, x0
c.xor x15, x14
fcvt.wu.s x15, f16, rtz
csrrs x18, fflags, x0
fmadd.s f16, f20, f20, f18, rdn
csrrs x16, fflags, x0
fmsub.d f15, f20, f16, f18, rdn
csrrs x16, fflags, x0
sraiw x17, x16, 18
fround.d f13, f20, rne
csrrs x18, fflags, x0
fmaxm.s f19, f15, f13
csrrs x18, fflags, x0
fcvt.s.lu f17, x14, rup
csrrs x16, fflags, x0
sext.h x20, x15
li x12, 2415919058
sh x19, 9(x12)
binvi x19, x19, 6
li x9, 2415919036
amominu.w.aqrl x14, x16, (x9)
sltu x18, x19, x20
lui x13, 24576
li x8, 2415919059
amomax.d.aqrl x20, x19, (x8)
fleq.s x14, f17, f15
csrrs x16, fflags, x0
fsub.d f18, f15, f15, rne
csrrs x13, fflags, x0
fence.i
c.li x18, 9
c.xor x14, x13
fadd.d f18, f18, f16, dyn
csrrs x17, fflags, x0
fence irw, o
fminm.s f20, f18, f20
csrrs x13, fflags, x0
fcvt.lu.s x18, f18, rmm
csrrs x19, fflags, x0
slt x15, x16, x19
fsgnjx.s f18, f18, f17
csrrs x14, fflags, x0
fence.i
min x17, x20, x19
add.uw x19, x13, x20
c.addw x13, x15
ctz x14, x15
slti x14, x16, 1418
li x9, 2415919052
amoxor.w x17, x13, (x9)
li x12, 2415919054
amoadd.w.rl x14, x18, (x12)
li x12, 2415919041
lh x14, 6(x12)
li x12, 2415919032
amoor.w x15, x15, (x12)
fminm.d f14, f13, f13
csrrs x16, fflags, x0
c.or x15, x15
c.xor x13, x14
fsqrt.s f18, f19, rmm
csrrs x14, fflags, x0
c.addiw x17, -21
fence.i
add.uw x17, x17, x18
fmsub.s f14, f16, f15, f19, rdn
csrrs x18, fflags, x0
c.lui x15, 0x19
c.ebreak
fnmsub.d f20, f14, f15, f15, rmm
csrrs x17, fflags, x0
c.xor x13, x14
fround.s f15, f15, rdn
csrrs x16, fflags, x0
fsgnj.d f20, f16, f18
csrrs x16, fflags, x0
sh3add.uw x14, x19, x18
fdiv.d f13, f17, f15, rmm
csrrs x19, fflags, x0
cpop x16, x18
rem x15, x17, x20
li x10, 2415919069
c.sd x14, 0(x10)
li x9, 2415919046
amomax.d.aq x16, x17, (x9)
li x8, 2415919045
lw x16, 16(x8)
divu x13, x16, x14
binvi x13, x18, 45
divu x17, x16, x20
srli x15, x19, 23
zext.h x20, x14
c.addi16sp sp, 16
fcvt.lu.d x19, f20, dyn
csrrs x17, fflags, x0
sh1add.uw x20, x14, x17
fence.i
li x9, 2415919045
amomax.w x20, x14, (x9)
li x10, 2415919045
amoxor.w.aq x15, x13, (x10)
li x12, 2415919044
lw x15, 0(x12)
bset x17, x14, x15
divw x19, x16, x13
fmv.d.x f19, x19
csrrs x15, fflags, x0
fence.i
divw x20, x17, x20
li x8, 2415919058
amoadd.d.rl x19, x20, (x8)
li x8, 2415919042
amominu.w.aqrl x16, x19, (x8)
fcvt.l.d x17, f19, rne
csrrs x13, fflags, x0
lui x17, 720896
fcvt.w.d x18, f18, rmm
csrrs x20, fflags, x0
slt x13, x14, x14
fdiv.d f14, f17, f19, dyn
csrrs x17, fflags, x0
c.or x14, x14
ctz x14, x18
fcvt.s.l f19, x19, dyn
csrrs x13, fflags, x0
mul x19, x14, x16
c.and x13, x13
add x14, x14, x18
fcvt.s.lu f15, x13, rne
csrrs x14, fflags, x0
bclri x17, x19, 16
fmv.x.w x17, f13
csrrs x20, fflags, x0
fmv.d.x f13, x20
csrrs x14, fflags, x0
li x8, 2415919042
amoor.d.rl x19, x17, (x8)
sraw x19, x13, x17
mulh x14, x18, x15
fcvt.s.d f13, f16, rne
csrrs x14, fflags, x0
li x12, 2415919035
fld f17, 7(x12)
csrrs x14, fflags, x0
fdiv.s f20, f15, f17, rup
csrrs x13, fflags, x0
fcvt.d.w f17, x18
csrrs x15, fflags, x0
fmax.s f20, f17, f13
csrrs x17, fflags, x0
li x10, 2415919059
amominu.d.aq x18, x18, (x10)
li x8, 2415919035
amominu.d.aqrl x13, x13, (x8)
li x10, 2415919043
sb x19, 3(x10)
fcvt.wu.s x20, f14, rtz
csrrs x19, fflags, x0
li x9, 2415919052
lw x17, 1(x9)
cpop x17, x17
fmaxm.d f14, f19, f18
csrrs x19, fflags, x0
fclass.d x18, f13
csrrs x19, fflags, x0
fmv.w.x f16, x20
csrrs x14, fflags, x0
li x12, 2415919039
flw f14, 16(x12)
csrrs x15, fflags, x0
fsgnjn.s f15, f17, f14
csrrs x15, fflags, x0
fli.s f14, -1.0
csrrs x16, fflags, x0
fcvt.s.d f20, f18, rdn
csrrs x19, fflags, x0
c.sub x15, x14
and x15, x15, x14
addiw x19, x16, 1801
cpopw x18, x15
fminm.d f15, f18, f13
csrrs x16, fflags, x0
fle.d x14, f16, f19
csrrs x14, fflags, x0
li x10, 2415919072
fsw f17, 13(x10)
csrrs x14, fflags, x0
or x17, x13, x17
c.addiw x19, -4
fcvt.lu.s x19, f17, rne
csrrs x16, fflags, x0
fmaxm.d f13, f18, f14
csrrs x18, fflags, x0
fcvt.lu.s x15, f20, rup
csrrs x20, fflags, x0
li x9, 2415919068
sw x14, 3(x9)
xor x15, x19, x18
bclri x15, x18, 59
sub x16, x16, x13
froundnx.d f15, f20, rne
csrrs x13, fflags, x0
fence w, ir
li x12, 2415919060
amomaxu.d x19, x17, (x12)
clzw x18, x18
fcvt.s.wu f20, x16, dyn
csrrs x13, fflags, x0
remu x14, x19, x18
bclr x14, x13, x19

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