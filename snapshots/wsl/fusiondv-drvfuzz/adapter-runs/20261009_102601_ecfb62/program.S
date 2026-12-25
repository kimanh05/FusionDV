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
li x13, 0xe2885d22368e5c6d
li x14, 0x704ac207bf30d7dd
li x15, 0xc89648227fe47993
li x16, 0xd4c58a622997b313
li x17, 0xed59eede0d93003
li x18, 0x5c93c5d1bcd9e76c
li x19, 0xe4cf9345cfcd650c
li x20, 0xbf7afd26c05631bb
li x8, 0xa1fd3618785fec1a
fmv.d.x f13, x8
li x8, 0xf65c20358aa15636
fmv.d.x f14, x8
li x8, 0x1e1b8b17da6318ce
fmv.d.x f15, x8
li x8, 0x4f0cf64f09fc5fdf
fmv.d.x f16, x8
li x8, 0x100c59f87386d668
fmv.d.x f17, x8
li x8, 0x77bc3e46f5c1c13
fmv.d.x f18, x8
li x8, 0x3cd1c51045940fa4
fmv.d.x f19, x8
li x8, 0x3503f561e65ccda9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x268e98c93ed492de
sd x10, 0(x9)
li x10, 0x2ac78c06ed5e7aef
sd x10, 8(x9)
li x10, 0x9ef97f34846eec26
sd x10, 16(x9)
li x10, 0x5b638ac49a6b96f5
sd x10, 24(x9)
li x10, 0xf6e6cc22cd601356
sd x10, 32(x9)
li x10, 0x18cfdeb2e8349ce3
sd x10, 40(x9)
li x10, 0x440d445f94ad9092
sd x10, 48(x9)
li x10, 0x373cebf01d4f28b0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srai x15, x15, 22
bseti x19, x17, 29
fmsub.s f20, f15, f14, f13, dyn
csrrs x19, fflags, x0
fsqrt.d f15, f16, rup
csrrs x18, fflags, x0
add.uw x19, x16, x18
minu x16, x15, x15
fcvt.d.l f18, x19, rne
csrrs x18, fflags, x0
binvi x17, x19, 39
fcvt.l.d x19, f20, rtz
csrrs x20, fflags, x0
li x9, 2415919061
ld x15, 0(x9)
li x12, 2415919042
amoswap.d x15, x17, (x12)
li x8, 2415919064
lb x18, 11(x8)
slti x16, x18, -52
fdiv.s f13, f14, f15, dyn
csrrs x15, fflags, x0
fcvt.s.lu f20, x18, rne
csrrs x13, fflags, x0
fence.i
fminm.d f13, f14, f17
csrrs x15, fflags, x0
lui x14, 163840
fround.d f13, f20, rmm
csrrs x16, fflags, x0
froundnx.s f20, f17, rmm
csrrs x16, fflags, x0
fround.s f17, f13, dyn
csrrs x13, fflags, x0
fmsub.s f17, f18, f18, f19, dyn
csrrs x19, fflags, x0
fsub.s f15, f19, f18, dyn
csrrs x15, fflags, x0
li x10, 2415919057
c.sw x14, 16(x10)
c.subw x14, x14
c.andi x14, 12
li x9, 2415919049
flw f20, 15(x9)
csrrs x20, fflags, x0
fmin.d f17, f20, f18
csrrs x20, fflags, x0
mulh x18, x14, x18
addi x17, x16, -1058
fsgnj.s f17, f20, f20
csrrs x20, fflags, x0
fclass.d x17, f13
csrrs x18, fflags, x0
fdiv.s f15, f19, f18, rne
csrrs x15, fflags, x0
fmadd.d f14, f14, f19, f19, rmm
csrrs x19, fflags, x0
xor x17, x18, x17
srlw x18, x20, x14
mulh x15, x14, x16
c.srli x15, 25
ctzw x19, x19
slli x16, x19, 54
fcvt.w.d x19, f17, rne
csrrs x19, fflags, x0
slli.uw x18, x16, 55
fltq.d x20, f13, f17
csrrs x19, fflags, x0
fmsub.d f19, f15, f15, f19, rtz
csrrs x19, fflags, x0
li x12, 2415919053
sb x15, 8(x12)
maxu x17, x20, x16
sext.h x18, x17
sh1add x20, x18, x17
li x12, 2415919034
flw f15, 11(x12)
csrrs x13, fflags, x0
binvi x13, x18, 28
fence.tso
li x8, 2415919065
fsd f18, 5(x8)
csrrs x15, fflags, x0
fmax.d f14, f20, f13
csrrs x19, fflags, x0
fminm.d f15, f15, f20
csrrs x13, fflags, x0
feq.s x13, f18, f18
csrrs x19, fflags, x0
fmv.x.w x15, f17
csrrs x19, fflags, x0
c.add x18, x20
c.or x13, x15
li x9, 2415919052
amoadd.w.aq x15, x16, (x9)
sllw x16, x14, x16
fcvt.s.l f14, x15, rtz
csrrs x13, fflags, x0
ori x20, x15, 1438
fle.d x14, f18, f18
csrrs x15, fflags, x0
c.srli x13, 60
remw x14, x14, x13
addiw x20, x20, 2012
fdiv.s f18, f16, f16, dyn
csrrs x16, fflags, x0
addw x19, x20, x13
bext x15, x15, x16
divw x20, x20, x16
csrrsi x14, cycle, 20
fsgnjn.d f15, f14, f17
csrrs x14, fflags, x0
c.subw x13, x15
li x17, 5234440565386027592
csrrs x19, time, x17
minu x15, x14, x18
min x14, x13, x15
li x12, 2415919058
amoswap.d.aq x18, x18, (x12)
divuw x20, x14, x14
li x8, 2415919035
flw f14, 2(x8)
csrrs x20, fflags, x0
and x17, x16, x19
li x8, 2415919046
c.lw x15, 4(x8)
fence.i
fmv.x.d x19, f17
csrrs x15, fflags, x0
and x20, x16, x13
li x11, 2415919038
amomax.d x17, x19, (x11)
c.li x17, 16
li x2, 2415919050
c.sdsp x19, 16(sp)
fclass.d x20, f18
csrrs x13, fflags, x0
fcvt.l.d x20, f14, rne
csrrs x20, fflags, x0
c.lui x18, 0x8
li x9, 2415919043
lwu x19, 12(x9)
bseti x15, x13, 33
fsqrt.d f19, f19, dyn
csrrs x17, fflags, x0
li x12, 2415919067
flw f16, 0(x12)
csrrs x16, fflags, x0
c.addiw x17, 20
fnmsub.s f16, f19, f16, f16, dyn
csrrs x17, fflags, x0
li x9, 2415919050
fsd f19, 14(x9)
csrrs x19, fflags, x0
slli.uw x14, x13, 11
div x18, x13, x17
sub x18, x14, x20
fcvt.w.d x18, f16, rmm
csrrs x18, fflags, x0
c.sub x14, x13
c.li x14, 7
fcvt.lu.d x15, f18, rtz
csrrs x20, fflags, x0
slliw x18, x20, 4
fence.i
mulh x19, x16, x15
fmax.d f17, f20, f19
csrrs x20, fflags, x0
sllw x20, x18, x19
sllw x14, x13, x16
feq.d x15, f15, f17
csrrs x14, fflags, x0
fcvt.s.wu f16, x16, rmm
csrrs x16, fflags, x0
fmin.s f16, f18, f13
csrrs x19, fflags, x0
sh3add x16, x16, x17
fence.i
fcvt.s.w f16, x20, dyn
csrrs x14, fflags, x0
li x8, 2415919033
amoor.w.aq x20, x18, (x8)
fnmadd.d f16, f17, f17, f20, dyn
csrrs x16, fflags, x0
min x19, x13, x16
mulhu x14, x18, x13
sltiu x20, x17, -1233
fmaxm.s f13, f17, f16
csrrs x18, fflags, x0
c.and x14, x15
li x8, 2415919048
fsw f16, 16(x8)
csrrs x14, fflags, x0
clzw x15, x13
li x8, 2415919046
amomin.d x15, x18, (x8)
binvi x15, x15, 26
fcvt.s.l f13, x18, dyn
csrrs x13, fflags, x0
fcvt.l.d x19, f18, dyn
csrrs x20, fflags, x0
fmax.d f18, f17, f19
csrrs x17, fflags, x0
feq.s x14, f13, f13
csrrs x18, fflags, x0
fence.i
fmadd.s f16, f18, f18, f20, dyn
csrrs x20, fflags, x0
slli.uw x16, x20, 1
c.mv x20, x17
li x11, 2415919056
amoand.d.aqrl x20, x20, (x11)
li x9, 2415919038
amomax.w.aqrl x13, x20, (x9)
bclri x19, x20, 1
fnmsub.d f17, f13, f18, f14, dyn
csrrs x14, fflags, x0
li x11, 2415919071
amominu.w.rl x13, x13, (x11)
remw x18, x19, x19
bclri x14, x15, 63
li x2, 2415919047
c.ldsp x19, 0(sp)
fence.i
li x10, 2415919046
amoand.d.aqrl x20, x14, (x10)
andi x15, x13, -2032
fmaxm.d f17, f19, f17
csrrs x19, fflags, x0
li x10, 2415919070
amoadd.d.aq x15, x16, (x10)
slli.uw x18, x16, 25
and x17, x20, x17
divw x19, x20, x18
fsub.d f20, f16, f13, rup
csrrs x15, fflags, x0
fdiv.s f16, f16, f16, dyn
csrrs x20, fflags, x0
fcvtmod.w.d x13, f13, rtz
csrrs x13, fflags, x0
and x17, x20, x14
li x12, 2415919042
amoadd.d.aqrl x20, x20, (x12)
fleq.s x13, f14, f16
csrrs x14, fflags, x0
sh2add.uw x17, x13, x18
sra x13, x14, x14
fminm.d f14, f16, f15
csrrs x13, fflags, x0
fcvt.w.s x17, f20, dyn
csrrs x16, fflags, x0
fclass.d x18, f17
csrrs x18, fflags, x0
fclass.s x20, f16
csrrs x20, fflags, x0
li x2, 2415919056
c.ldsp x19, 0(sp)
fround.s f14, f13, rdn
csrrs x17, fflags, x0
li x8, 2415919053
flw f14, 15(x8)
csrrs x14, fflags, x0
c.nop
fence.tso
li x8, 2415919035
flw f13, 5(x8)
csrrs x18, fflags, x0
li x9, 2415919071
amomaxu.w.rl x16, x20, (x9)
fcvt.d.wu f16, x20
csrrs x13, fflags, x0
sraw x14, x20, x13
c.srli x14, 51
c.mv x15, x20
remw x14, x16, x15
li x18, 260635838112650550
csrrc x14, cycle, x18
divu x19, x13, x14
c.slli x18, 8
fadd.s f18, f18, f14, dyn
csrrs x15, fflags, x0
sext.h x13, x19
fminm.s f20, f17, f16
csrrs x14, fflags, x0
srl x15, x13, x15
li x20, -6908326744828037676
csrrw x13, dpc, x20
fcvt.d.lu f17, x18, rdn
csrrs x14, fflags, x0
fclass.s x20, f13
csrrs x15, fflags, x0
orc.b x17, x14
fclass.d x20, f20
csrrs x15, fflags, x0
li x9, 2415919037
amominu.w.rl x17, x17, (x9)
fence.i
li x8, 2415919032
lb x20, 14(x8)
fsub.d f15, f13, f20, rdn
csrrs x20, fflags, x0
c.andi x15, 22
c.addi16sp sp, 16
subw x17, x15, x19
froundnx.d f15, f20, dyn
csrrs x17, fflags, x0
fmv.d.x f16, x14
csrrs x19, fflags, x0
fence.i
li x10, 2415919058
amoor.w.rl x19, x19, (x10)
clz x14, x17
fli.s f17, 0.375
csrrs x20, fflags, x0
srlw x18, x13, x20
fcvt.s.l f19, x16, rmm
csrrs x18, fflags, x0
li x11, 2415919047
amoadd.w.aq x16, x17, (x11)
fdiv.d f16, f15, f16, rup
csrrs x18, fflags, x0
fmv.x.w x15, f15
csrrs x19, fflags, x0
clzw x14, x16
fcvt.l.s x15, f20, dyn
csrrs x16, fflags, x0
fli.s f20, 128.0
csrrs x20, fflags, x0
slt x20, x20, x19
fcvt.s.lu f17, x20, rne
csrrs x16, fflags, x0
c.ebreak
c.ebreak
fnmadd.s f14, f17, f17, f19, dyn
csrrs x13, fflags, x0
fround.s f15, f20, dyn
csrrs x20, fflags, x0
remuw x16, x15, x16
sext.h x15, x18
c.srai x13, 21
fmul.d f16, f13, f14, rmm
csrrs x14, fflags, x0
sraw x18, x18, x14
fmax.s f18, f16, f19
csrrs x17, fflags, x0
clzw x15, x18
c.addw x14, x15
bseti x20, x17, 3
c.nop
li x9, 2415919063
amoxor.w.rl x15, x18, (x9)
sext.b x13, x15
c.slli x18, 21
li x9, 2415919058
amoor.w x19, x20, (x9)
fmadd.d f16, f18, f19, f18, rne
csrrs x16, fflags, x0
fdiv.d f18, f16, f20, dyn
csrrs x14, fflags, x0
c.nop
fsgnjn.s f19, f20, f13
csrrs x20, fflags, x0
flt.d x15, f17, f14
csrrs x15, fflags, x0
flt.d x15, f13, f17
csrrs x16, fflags, x0
li x11, 2415919035
lbu x15, 7(x11)
fence.i
li x11, 2415919054
sw x18, 11(x11)
fmv.x.d x14, f20
csrrs x18, fflags, x0
fence.i
ori x19, x18, 1164
li x10, 2415919067
fld f15, 6(x10)
csrrs x18, fflags, x0
mulw x16, x18, x14
remw x15, x17, x20
sext.h x16, x13
fclass.d x18, f13
csrrs x17, fflags, x0
fence.i
li x12, 2415919047
fsw f20, 10(x12)
csrrs x19, fflags, x0
min x13, x17, x18
srai x14, x14, 39
sltiu x19, x17, 906
bexti x17, x16, 39
fsgnjx.d f18, f18, f13
csrrs x15, fflags, x0
fround.d f13, f16, dyn
csrrs x20, fflags, x0
srli x15, x19, 19
fcvt.wu.d x17, f13, dyn
csrrs x20, fflags, x0
li x11, 2415919046
lh x20, 10(x11)
li x11, 2415919036
amoor.w.rl x18, x15, (x11)
li x12, 2415919032
amominu.w.aq x16, x20, (x12)
slli x15, x20, 36
li x9, 2415919044
lw x19, 3(x9)
fnmsub.d f13, f16, f18, f18, rne
csrrs x18, fflags, x0
li x12, 2415919072
fsw f16, 9(x12)
csrrs x16, fflags, x0
c.addi x16, -23
fcvt.w.s x16, f14, rup
csrrs x20, fflags, x0
min x15, x15, x20
fltq.s x18, f16, f17
csrrs x14, fflags, x0
fnmadd.s f20, f15, f17, f14, rne
csrrs x13, fflags, x0
andi x17, x19, -756
c.addi x15, 18
feq.s x13, f13, f17
csrrs x13, fflags, x0
bext x16, x16, x18
sltiu x19, x15, -798
xor x17, x20, x19
li x11, 2415919043
sb x16, 8(x11)
c.addi x13, -15
c.mv x18, x16
fence.tso
li x12, 2415919070
fld f20, 6(x12)
csrrs x14, fflags, x0
li x9, 2415919070
c.sd x14, 8(x9)
subw x13, x18, x19
bseti x14, x18, 3
fsqrt.s f15, f15, rne
csrrs x16, fflags, x0
li x2, 2415919036
c.sdsp x18, 0(sp)
clz x18, x16
c.add x13, x18
li x10, 2415919068
amoswap.w x13, x15, (x10)
slt x20, x18, x17
li x2, 2415919054
c.swsp x20, 12(sp)
minu x16, x19, x19
fcvt.s.wu f15, x16, dyn
csrrs x15, fflags, x0
fmadd.d f19, f14, f16, f13, rmm
csrrs x14, fflags, x0
remu x19, x15, x16
fmin.d f17, f20, f15
csrrs x15, fflags, x0
li x9, 2415919056
lwu x17, 10(x9)
c.xor x13, x14
ori x13, x19, -1922
fsgnjn.s f18, f16, f17
csrrs x13, fflags, x0
add.uw x19, x20, x17
ori x16, x16, -216
div x18, x19, x15
mul x19, x20, x19
li x12, 2415919051
amoand.d.aqrl x16, x20, (x12)
addi x15, x20, -1149
li x12, 2415919061
amoswap.d.aq x19, x16, (x12)
binv x15, x13, x17
li x11, 2415919049
sh x15, 1(x11)
li x12, 2415919034
amoor.w.aq x19, x16, (x12)
slt x19, x17, x16
fcvt.s.wu f15, x19, dyn
csrrs x18, fflags, x0
sub x18, x18, x19
li x9, 2415919070
sh x20, 9(x9)
fdiv.d f16, f20, f16, rne
csrrs x20, fflags, x0
li x10, 2415919058
amoor.d.rl x17, x13, (x10)
fmin.s f19, f20, f15
csrrs x13, fflags, x0
c.xor x15, x14
fence.i
fence ior, ior
fmsub.s f15, f13, f16, f20, rup
csrrs x18, fflags, x0
li x2, 2415919058
c.swsp x19, 4(sp)
li x10, 2415919057
amoxor.w.aq x17, x14, (x10)
fmsub.d f19, f14, f14, f13, dyn
csrrs x20, fflags, x0
sext.h x13, x19
clzw x17, x13
li x8, 2415919060
sh x17, 10(x8)
mulhu x19, x19, x15
c.li x14, 25
fdiv.d f13, f20, f15, rmm
csrrs x13, fflags, x0
fcvt.lu.d x15, f17, dyn
csrrs x19, fflags, x0
andi x15, x13, -285
sub x13, x15, x18
li x20, 8342011278678254236
csrrc x19, mscratch, x20
slti x20, x20, -285
c.ebreak
li x12, 2415919047
amomin.d.rl x19, x16, (x12)
sra x18, x17, x20
sraiw x16, x17, 31
c.addw x14, x14
sra x13, x16, x16
c.nop
mulh x17, x18, x16
fleq.d x16, f19, f17
csrrs x20, fflags, x0
mulhu x17, x14, x17
fclass.s x19, f20
csrrs x20, fflags, x0
mulhsu x18, x19, x14
fsgnj.d f18, f13, f17
csrrs x19, fflags, x0
xori x16, x20, 1128
li x2, 2415919057
c.ldsp x16, 16(sp)
sh1add.uw x20, x16, x15
mulw x18, x14, x18
li x11, 2415919047
lhu x16, 9(x11)
li x12, 2415919071
amoxor.d x17, x17, (x12)
fltq.s x18, f15, f19
csrrs x15, fflags, x0
fmadd.s f18, f17, f14, f19, dyn
csrrs x17, fflags, x0
fcvt.d.wu f18, x13
csrrs x13, fflags, x0
sh1add x15, x14, x20
cpop x16, x19
c.addiw x17, 21
feq.d x15, f14, f13
csrrs x14, fflags, x0
orc.b x14, x14
c.ebreak
ori x16, x14, -344
c.andi x14, -10
fsgnjx.d f14, f17, f13
csrrs x15, fflags, x0
zext.h x20, x17
fcvt.d.w f17, x18
csrrs x17, fflags, x0
addi x16, x19, 400
li x10, 2415919051
lbu x13, 16(x10)
fsub.s f13, f17, f14, rmm
csrrs x14, fflags, x0
li x11, 2415919046
amomaxu.w x13, x17, (x11)
bclri x17, x14, 32
fsub.s f18, f14, f14, rtz
csrrs x16, fflags, x0
sext.h x18, x19
c.nop
fcvt.s.w f20, x17, rup
csrrs x13, fflags, x0
fround.d f16, f18, rne
csrrs x17, fflags, x0
c.mv x15, x17
sext.b x13, x17
sraw x14, x18, x15
sltu x16, x19, x20
fcvt.w.s x17, f13, rdn
csrrs x16, fflags, x0
or x13, x18, x17
flt.d x13, f19, f15
csrrs x18, fflags, x0
fle.s x17, f20, f14
csrrs x19, fflags, x0
rem x20, x18, x20
xori x13, x14, -1081
binvi x18, x15, 0
c.mv x17, x13
li x9, 2415919041
amoand.w.aqrl x19, x20, (x9)
li x9, 2415919070
flw f13, 15(x9)
csrrs x16, fflags, x0
li x10, 2415919035
amomin.w.aq x14, x19, (x10)
ctzw x16, x18
fadd.s f20, f16, f17, dyn
csrrs x17, fflags, x0
li x12, 2415919067
amomax.d.aq x19, x17, (x12)
fadd.d f20, f14, f18, dyn
csrrs x16, fflags, x0
fsqrt.d f15, f14, dyn
csrrs x20, fflags, x0
fmadd.d f19, f18, f18, f14, rne
csrrs x20, fflags, x0
c.srai x14, 63
sh2add.uw x13, x15, x18
cpopw x20, x19
fcvtmod.w.d x13, f18, rtz
csrrs x15, fflags, x0
fence.i
div x17, x18, x14
fence.i
fmv.x.w x19, f13
csrrs x16, fflags, x0
fnmsub.d f13, f16, f13, f13, rtz
csrrs x15, fflags, x0
add x20, x16, x18
sh2add x15, x16, x14
sh1add.uw x17, x13, x15
sh1add x16, x14, x15
fcvt.s.wu f15, x13, dyn
csrrs x19, fflags, x0
fnmadd.d f16, f15, f15, f19, dyn
csrrs x18, fflags, x0
li x8, 2415919058
amomax.w.rl x15, x20, (x8)
li x8, 2415919046
sb x15, 1(x8)
fsgnjn.s f18, f17, f19
csrrs x17, fflags, x0
bclr x18, x13, x20
li x12, 2415919051
sb x18, 9(x12)
slti x13, x20, -1922
binvi x14, x19, 57
bext x17, x19, x15
fmadd.s f17, f13, f13, f18, rdn
csrrs x13, fflags, x0
fcvt.d.wu f16, x19
csrrs x18, fflags, x0
div x19, x20, x15
slliw x17, x16, 0
fmin.s f17, f18, f18
csrrs x20, fflags, x0
fmsub.d f15, f13, f13, f16, rne
csrrs x14, fflags, x0
c.andi x15, -21
li x12, 2415919043
c.sd x15, 0(x12)
fence.i
slt x13, x16, x16
li x10, 2415919050
amoadd.d.aqrl x20, x15, (x10)
fcvtmod.w.d x16, f15, rtz
csrrs x15, fflags, x0
c.xor x14, x13
c.addi16sp sp, 16
li x8, 2415919071
amoxor.d.aqrl x20, x13, (x8)
xor x16, x14, x17
li x8, 2415919054
amoand.d.aqrl x18, x13, (x8)
binv x16, x18, x14
c.slli x16, 27
div x13, x19, x16
divuw x19, x13, x13
c.addi x15, -28
clz x20, x18
lui x19, 266240
slli x20, x18, 58
li x10, 2415919037
amomin.w.rl x16, x18, (x10)
divu x16, x19, x17
fcvt.w.d x20, f19, rup
csrrs x17, fflags, x0
li x2, 2415919068
c.ldsp x16, 0(sp)
c.addi16sp sp, 16
fround.d f18, f18, rup
csrrs x16, fflags, x0
li x8, 2415919042
c.ld x15, 16(x8)
sext.h x17, x15
sext.b x19, x16
fmv.w.x f15, x17
csrrs x19, fflags, x0
sh1add x15, x16, x20
cpopw x15, x14
csrrsi x16, dpc, 3
fle.d x18, f19, f15
csrrs x19, fflags, x0
orc.b x20, x20
li x12, 2415919034
amoand.w.rl x14, x20, (x12)
divuw x14, x13, x13
fcvt.d.s f18, f20
csrrs x14, fflags, x0
max x17, x17, x16
zext.h x16, x16
fence.i
and x14, x15, x17
li x11, 2415919047
lbu x14, 16(x11)
fsgnj.s f18, f17, f17
csrrs x18, fflags, x0
fcvt.lu.s x19, f15, rne
csrrs x14, fflags, x0
binv x15, x20, x19
divuw x19, x13, x13
fcvt.d.w f13, x20
csrrs x15, fflags, x0
fcvt.s.l f14, x17, dyn
csrrs x15, fflags, x0
fle.s x15, f16, f18
csrrs x13, fflags, x0
li x8, 2415919049
lb x20, 3(x8)
div x15, x20, x19
ori x14, x18, 317
li x10, 2415919057
amomaxu.w.rl x19, x19, (x10)
li x11, 2415919056
lh x18, 12(x11)
li x12, 2415919046
lwu x17, 1(x12)
fmax.d f18, f16, f16
csrrs x17, fflags, x0
li x8, 2415919033
amomin.d.aq x18, x15, (x8)
sraiw x20, x17, 6
fmsub.s f15, f20, f19, f15, rne
csrrs x16, fflags, x0
fmaxm.d f18, f15, f20
csrrs x13, fflags, x0
fsgnjx.d f14, f17, f16
csrrs x13, fflags, x0
fsub.d f15, f15, f13, rne
csrrs x13, fflags, x0
fle.s x14, f17, f18
csrrs x18, fflags, x0
fmsub.s f14, f14, f19, f16, rmm
csrrs x13, fflags, x0
li x8, 2415919069
fsd f18, 6(x8)
csrrs x19, fflags, x0
li x2, 2415919068
c.lwsp x20, 0(sp)
fcvt.s.w f17, x18, rup
csrrs x16, fflags, x0
srai x17, x17, 22
sext.h x17, x14
fle.d x19, f14, f19
csrrs x14, fflags, x0
maxu x16, x19, x13
c.add x16, x14
li x10, 2415919038
ld x19, 10(x10)
remu x15, x16, x17
fmv.x.w x18, f19
csrrs x20, fflags, x0
srlw x15, x20, x15
fsub.s f18, f14, f15, dyn
csrrs x18, fflags, x0
li x12, 2415919042
amomax.w.rl x17, x14, (x12)
flt.s x18, f16, f13
csrrs x13, fflags, x0
li x9, 2415919064
amomaxu.w.aqrl x20, x14, (x9)
fcvt.w.d x14, f14, dyn
csrrs x17, fflags, x0
fcvt.lu.s x19, f16, rmm
csrrs x18, fflags, x0
xor x18, x19, x19
li x20, -7759061158278836542
csrrs x13, dscratch0, x20
srai x13, x19, 16
binvi x17, x16, 45
li x12, 2415919072
flw f18, 16(x12)
csrrs x19, fflags, x0
li x2, 2415919070
c.sdsp x15, 0(sp)
xor x19, x17, x13
li x11, 2415919053
c.lw x14, 0(x11)
fcvt.s.l f19, x15, dyn
csrrs x20, fflags, x0
ctzw x20, x14
sll x17, x13, x18
fcvt.s.l f16, x18, dyn
csrrs x13, fflags, x0
fsgnj.d f17, f19, f13
csrrs x19, fflags, x0
div x15, x17, x14
li x11, 2415919042
amomax.w.rl x17, x13, (x11)
li x10, 2415919060
amominu.w x16, x20, (x10)
div x20, x15, x20
c.srai x15, 53
c.addi16sp sp, 16
fcvt.s.d f17, f20, dyn
csrrs x20, fflags, x0
sh3add.uw x17, x16, x19
bset x19, x19, x18
li x10, 2415919062
amominu.w x20, x13, (x10)
and x20, x14, x19
li x11, 2415919061
sd x20, 2(x11)
c.addiw x13, -2
mulhsu x15, x14, x13
sh3add.uw x16, x15, x18
xori x18, x18, -1238
fle.d x14, f14, f18
csrrs x16, fflags, x0
li x9, 2415919072
amoand.w.aq x13, x17, (x9)
fence.i
xor x18, x20, x14
c.lui x13, 0xd
fcvt.s.lu f18, x19, rne
csrrs x20, fflags, x0
xor x14, x18, x18
fleq.s x15, f18, f18
csrrs x15, fflags, x0
li x9, 2415919034
amoand.w.aqrl x19, x18, (x9)
fmaxm.d f16, f15, f19
csrrs x20, fflags, x0
li x10, 2415919049
amomax.d.aqrl x14, x14, (x10)
sll x17, x16, x14
divu x19, x19, x13
fence.i
fleq.d x20, f18, f17
csrrs x19, fflags, x0
li x16, 9
csrrs x15, fflags, x16
c.subw x14, x15
sh2add x20, x14, x18
sllw x18, x20, x19
c.addi x14, 19
sra x16, x20, x13
fcvt.wu.d x20, f18, dyn
csrrs x16, fflags, x0
sh3add x18, x13, x13
clzw x15, x13
srlw x17, x20, x13
fmv.d.x f13, x16
csrrs x17, fflags, x0
sraw x20, x17, x17
fcvt.s.w f13, x19, rup
csrrs x15, fflags, x0
li x9, 2415919059
c.sd x13, 8(x9)
li x10, 2415919061
flw f20, 1(x10)
csrrs x13, fflags, x0
li x11, 2415919059
ld x16, 0(x11)
li x8, 2415919059
sb x16, 13(x8)
fcvt.d.wu f17, x19
csrrs x18, fflags, x0
fclass.d x18, f16
csrrs x15, fflags, x0
fcvt.lu.d x13, f14, dyn
csrrs x16, fflags, x0
maxu x18, x15, x15
fclass.s x15, f20
csrrs x13, fflags, x0
fmin.d f16, f17, f17
csrrs x14, fflags, x0
remuw x16, x17, x16
li x12, 2415919060
amoor.w x17, x15, (x12)
xor x14, x20, x13
c.and x13, x13
fround.s f19, f20, rup
csrrs x16, fflags, x0
froundnx.d f13, f15, dyn
csrrs x15, fflags, x0
fmin.s f14, f17, f20
csrrs x20, fflags, x0
li x12, 2415919061
lw x15, 8(x12)
fsgnjn.s f14, f19, f17
csrrs x20, fflags, x0
li x8, 2415919070
amomaxu.d.aq x17, x20, (x8)
li x11, 2415919047
amomaxu.d x18, x13, (x11)
flt.d x19, f20, f20
csrrs x15, fflags, x0
xori x15, x18, 1243
fminm.s f16, f17, f19
csrrs x15, fflags, x0
li x11, 2415919032
lb x19, 3(x11)
sltiu x20, x20, 580
froundnx.d f16, f15, dyn
csrrs x19, fflags, x0
c.subw x14, x14
slli.uw x17, x16, 9
slli.uw x16, x14, 39
binv x17, x20, x18
addiw x14, x16, -593
fmin.d f17, f15, f17
csrrs x15, fflags, x0
fmv.d.x f16, x19
csrrs x17, fflags, x0
sltu x18, x20, x20
li x9, 2415919057
amominu.w.aqrl x19, x13, (x9)
fmv.d.x f14, x17
csrrs x15, fflags, x0
fcvt.d.lu f17, x17, rne
csrrs x18, fflags, x0
fmv.x.w x15, f20
csrrs x17, fflags, x0
li x9, 2415919056
fsd f18, 5(x9)
csrrs x17, fflags, x0
fmsub.d f13, f18, f19, f20, rmm
csrrs x18, fflags, x0
fcvt.l.s x14, f14, dyn
csrrs x20, fflags, x0
fdiv.s f20, f13, f19, rdn
csrrs x19, fflags, x0
c.subw x14, x13
fsqrt.s f13, f17, rtz
csrrs x18, fflags, x0
cpop x14, x13
sh1add.uw x14, x19, x14
addi x14, x20, -1632
flt.d x19, f18, f19
csrrs x14, fflags, x0
li x11, 2415919044
fsw f19, 3(x11)
csrrs x17, fflags, x0
fmv.d.x f17, x19
csrrs x15, fflags, x0
fsgnj.s f19, f14, f18
csrrs x15, fflags, x0
flt.d x14, f16, f18
csrrs x18, fflags, x0
fcvt.w.d x19, f18, dyn
csrrs x20, fflags, x0
fle.s x17, f20, f16
csrrs x14, fflags, x0
fmv.x.w x14, f13
csrrs x13, fflags, x0
fcvt.d.wu f14, x18
csrrs x14, fflags, x0
li x11, 2415919046
lw x19, 13(x11)
froundnx.d f13, f19, dyn
csrrs x18, fflags, x0
fround.s f15, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919048
fld f20, 4(x12)
csrrs x17, fflags, x0
li x8, 2415919037
amoor.w.rl x16, x19, (x8)
li x2, 2415919043
c.lwsp x14, 4(sp)
fence.i
fltq.s x20, f16, f15
csrrs x20, fflags, x0
binv x17, x16, x15
li x9, 2415919048
c.sw x13, 8(x9)
fmul.s f13, f16, f14, rne
csrrs x18, fflags, x0
sh2add.uw x13, x13, x18
li x11, 2415919071
amoand.w x15, x18, (x11)
fcvt.l.d x15, f13, rne
csrrs x18, fflags, x0
fdiv.d f18, f15, f14, dyn
csrrs x19, fflags, x0
fcvt.d.wu f20, x20
csrrs x17, fflags, x0
fence.i
fsgnjx.s f16, f16, f16
csrrs x16, fflags, x0
rem x14, x16, x15
fle.s x19, f14, f19
csrrs x19, fflags, x0
sub x16, x15, x17
lui x19, 352256
fmadd.d f14, f19, f18, f19, rne
csrrs x14, fflags, x0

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