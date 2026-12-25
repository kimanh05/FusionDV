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
li x13, 0xab3d755d427f300
li x14, 0xdade68970183b1ab
li x15, 0x1e5e98d34f4888c4
li x16, 0xb568637a791fc598
li x17, 0xadd6fec0485d5e30
li x18, 0xb2791e121954f7bf
li x19, 0x967dc92b8e0fc2c6
li x20, 0xc78121bc00556f6b
li x8, 0x431fa94672bd543f
fmv.d.x f13, x8
li x8, 0x80637d4b6d6752d
fmv.d.x f14, x8
li x8, 0xc4e282da87c5431c
fmv.d.x f15, x8
li x8, 0x2392dc1cffcc6592
fmv.d.x f16, x8
li x8, 0xcdb20b8c703d4be3
fmv.d.x f17, x8
li x8, 0xd3a629348b5591be
fmv.d.x f18, x8
li x8, 0xe52110b64f03065e
fmv.d.x f19, x8
li x8, 0xaa0739a6e22dbce3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x90ecadf72e5e557
sd x10, 0(x9)
li x10, 0x47187badcccc3bae
sd x10, 8(x9)
li x10, 0xd5c1bae9945e551d
sd x10, 16(x9)
li x10, 0x42cef005ceb1b01b
sd x10, 24(x9)
li x10, 0xf39af2b0c8322083
sd x10, 32(x9)
li x10, 0x4f3038a07c3a9854
sd x10, 40(x9)
li x10, 0xb033e18ebaeceb48
sd x10, 48(x9)
li x10, 0x7d68ad25792d8dd8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fltq.s x16, f14, f19
csrrs x16, fflags, x0
li x8, 2415919037
sd x16, 2(x8)
li x11, 2415919070
amoswap.w.aq x13, x14, (x11)
c.and x15, x14
fsqrt.s f15, f13, rne
csrrs x16, fflags, x0
minu x16, x16, x14
srliw x18, x16, 25
fsgnjn.s f17, f19, f15
csrrs x18, fflags, x0
cpopw x18, x13
fence ir, iorw
fsub.d f17, f15, f19, rup
csrrs x13, fflags, x0
fcvt.s.lu f16, x20, rmm
csrrs x20, fflags, x0
fmadd.d f19, f13, f15, f20, rup
csrrs x20, fflags, x0
min x18, x19, x14
li x8, 2415919065
c.lw x14, 4(x8)
c.lui x14, 0x16
li x10, 2415919033
amoadd.w x15, x17, (x10)
srli x19, x20, 22
fli.s f16, 256.0
csrrs x16, fflags, x0
or x15, x13, x14
li x10, 2415919054
lhu x14, 2(x10)
mulh x13, x18, x20
li x9, 2415919068
lh x14, 3(x9)
c.or x15, x14
froundnx.s f14, f20, rup
csrrs x16, fflags, x0
sltiu x13, x17, 1162
li x9, 2415919057
amoand.w.rl x13, x16, (x9)
fence.i
sh2add.uw x16, x16, x13
li x11, 2415919042
lw x14, 15(x11)
fence.i
fence.i
li x11, 2415919033
c.sw x15, 16(x11)
fmadd.s f17, f18, f14, f14, dyn
csrrs x19, fflags, x0
sh3add.uw x20, x18, x14
sll x17, x14, x18
divuw x16, x19, x19
li x8, 2415919047
amoxor.w.rl x14, x18, (x8)
fcvt.l.s x14, f14, rdn
csrrs x17, fflags, x0
c.srai x14, 33
c.nop
slli x18, x14, 2
ctz x19, x15
fence.i
fcvt.w.s x20, f19, rdn
csrrs x14, fflags, x0
sraiw x18, x19, 3
fmax.s f15, f13, f18
csrrs x19, fflags, x0
fcvt.wu.d x20, f13, dyn
csrrs x17, fflags, x0
orc.b x16, x15
fltq.d x17, f18, f17
csrrs x15, fflags, x0
sh2add x16, x17, x14
fcvt.s.wu f17, x16, rup
csrrs x18, fflags, x0
c.and x13, x13
c.srai x14, 49
and x18, x16, x17
fclass.s x15, f13
csrrs x16, fflags, x0
c.xor x13, x15
li x8, 2415919034
sw x20, 5(x8)
slli.uw x15, x14, 43
fminm.d f15, f18, f20
csrrs x20, fflags, x0
sraiw x14, x17, 18
c.lui x17, 0xffff3
sub x18, x14, x18
addw x17, x19, x18
ctzw x20, x18
bclr x20, x13, x16
sh1add.uw x13, x14, x14
mulhu x19, x15, x19
fcvt.l.s x17, f17, dyn
csrrs x14, fflags, x0
li x12, 2415919032
amoand.d.rl x17, x16, (x12)
mulh x19, x14, x17
froundnx.d f15, f19, dyn
csrrs x15, fflags, x0
srl x16, x19, x18
bclri x14, x17, 16
max x18, x14, x18
fleq.s x18, f15, f15
csrrs x18, fflags, x0
divuw x15, x19, x14
srli x14, x20, 14
fence.i
fence.i
fmv.x.d x13, f13
csrrs x14, fflags, x0
fcvt.wu.s x17, f16, rdn
csrrs x17, fflags, x0
srlw x14, x13, x15
li x11, 2415919033
amomaxu.d x18, x14, (x11)
li x10, 2415919035
lhu x16, 1(x10)
sraw x15, x16, x14
c.srai x15, 44
li x9, 2415919069
c.ld x15, 8(x9)
c.addiw x20, 21
sh2add x20, x17, x15
addi x14, x20, -932
fnmadd.s f17, f19, f15, f15, dyn
csrrs x20, fflags, x0
fclass.d x17, f14
csrrs x19, fflags, x0
fcvt.d.wu f14, x16
csrrs x20, fflags, x0
bclr x18, x14, x20
li x10, 2415919051
fld f17, 1(x10)
csrrs x19, fflags, x0
fnmsub.d f16, f16, f14, f18, rmm
csrrs x20, fflags, x0
fdiv.s f16, f20, f18, dyn
csrrs x15, fflags, x0
max x19, x20, x20
fmul.d f14, f14, f18, dyn
csrrs x18, fflags, x0
srai x17, x16, 12
fadd.s f13, f14, f16, rne
csrrs x19, fflags, x0
li x11, 2415919057
lwu x19, 12(x11)
c.addi16sp sp, 16
li x8, 2415919060
amominu.d.aqrl x15, x20, (x8)
addw x16, x19, x17
c.subw x14, x14
li x8, 2415919045
fsd f17, 13(x8)
csrrs x19, fflags, x0
sraw x14, x15, x15
lui x13, 524288
fcvt.d.w f14, x19
csrrs x15, fflags, x0
fcvt.d.w f19, x16
csrrs x17, fflags, x0
li x10, 2415919034
fsw f15, 10(x10)
csrrs x15, fflags, x0
li x8, 2415919054
amomax.w.aqrl x14, x16, (x8)
sllw x20, x14, x20
mulhu x18, x18, x17
bexti x20, x16, 61
fcvt.d.wu f17, x20
csrrs x18, fflags, x0
fmsub.s f16, f20, f13, f17, dyn
csrrs x15, fflags, x0
fence.i
fdiv.s f19, f17, f15, rmm
csrrs x18, fflags, x0
clzw x20, x18
cpopw x18, x15
add x20, x15, x20
divu x20, x15, x13
sext.b x19, x18
fmin.s f20, f16, f15
csrrs x18, fflags, x0
fnmsub.d f18, f16, f18, f14, dyn
csrrs x16, fflags, x0
li x12, 2415919067
amomaxu.w.rl x15, x18, (x12)
fsgnjx.d f17, f16, f16
csrrs x14, fflags, x0
bexti x15, x17, 59
fmaxm.s f18, f19, f17
csrrs x13, fflags, x0
flt.s x17, f17, f15
csrrs x17, fflags, x0
fence.i
fcvt.d.l f15, x19, rmm
csrrs x19, fflags, x0
froundnx.s f19, f18, rtz
csrrs x19, fflags, x0
cpopw x17, x17
froundnx.d f18, f19, rdn
csrrs x15, fflags, x0
sh2add x19, x18, x18
add.uw x16, x15, x16
maxu x14, x17, x18
sltu x17, x17, x14
li x8, 2415919048
amoswap.w.aqrl x18, x14, (x8)
feq.s x19, f18, f14
csrrs x16, fflags, x0
add x18, x20, x14
li x8, 2415919039
sd x19, 16(x8)
fcvt.d.lu f14, x17, rmm
csrrs x20, fflags, x0
li x11, 2415919067
sb x20, 1(x11)
fsgnjn.d f18, f13, f17
csrrs x15, fflags, x0
fcvt.d.lu f14, x15, rmm
csrrs x19, fflags, x0
fsgnjx.s f13, f16, f20
csrrs x20, fflags, x0
li x11, 2415919043
lhu x14, 6(x11)
minu x18, x18, x17
srli x16, x18, 60
and x18, x17, x18
fcvt.d.s f13, f20
csrrs x20, fflags, x0
sext.b x15, x19
fsub.d f15, f20, f19, rtz
csrrs x14, fflags, x0
fnmadd.d f18, f15, f17, f19, rdn
csrrs x20, fflags, x0
fmadd.d f19, f18, f18, f13, dyn
csrrs x15, fflags, x0
fmsub.s f20, f14, f19, f19, rup
csrrs x18, fflags, x0
fmul.d f13, f18, f19, rdn
csrrs x16, fflags, x0
c.addi16sp sp, 16
c.sub x13, x13
li x2, 2415919067
c.swsp x18, 12(sp)
fsqrt.s f20, f19, rtz
csrrs x15, fflags, x0
fcvt.wu.d x19, f18, rup
csrrs x16, fflags, x0
bclr x20, x20, x18
c.add x14, x18
li x12, 2415919033
fld f15, 13(x12)
csrrs x20, fflags, x0
fminm.s f16, f16, f18
csrrs x13, fflags, x0
divuw x14, x20, x18
fround.s f14, f16, rup
csrrs x13, fflags, x0
li x10, 2415919036
c.sw x14, 12(x10)
c.and x14, x15
fence.i
c.nop
li x11, 2415919064
c.sd x15, 0(x11)
srl x17, x17, x14
fmsub.d f19, f13, f13, f18, rdn
csrrs x15, fflags, x0
fltq.d x14, f17, f14
csrrs x18, fflags, x0
li x8, 2415919063
amoor.w x17, x15, (x8)
min x13, x20, x14
fcvt.d.w f19, x14
csrrs x13, fflags, x0
c.li x17, -30
fltq.d x20, f14, f18
csrrs x14, fflags, x0
li x2, 2415919051
c.lwsp x15, 8(sp)
srliw x18, x19, 13
fli.d f13, 2.5
csrrs x17, fflags, x0
fmadd.s f14, f13, f17, f18, dyn
csrrs x13, fflags, x0
bclr x13, x18, x13
clz x19, x19
sext.b x18, x18
fcvt.l.d x15, f18, rtz
csrrs x19, fflags, x0
fdiv.s f17, f17, f20, rdn
csrrs x13, fflags, x0
li x8, 2415919034
amoadd.w.aq x20, x18, (x8)
bclri x14, x17, 28
sh3add.uw x20, x18, x17
fmin.d f18, f15, f13
csrrs x19, fflags, x0
c.addiw x13, -8
li x12, 2415919055
lbu x19, 15(x12)
lui x17, 851968
li x12, 2415919041
amomaxu.w.aqrl x17, x18, (x12)
sext.h x15, x17
li x9, 2415919063
lw x20, 7(x9)
divu x16, x19, x20
fle.s x14, f14, f14
csrrs x18, fflags, x0
li x8, 2415919066
c.lw x14, 16(x8)
li x10, 2415919037
amoswap.w x13, x16, (x10)
fle.d x19, f19, f20
csrrs x13, fflags, x0
fmv.w.x f16, x18
csrrs x14, fflags, x0
li x16, -5474884076662037110
csrrc x20, instret, x16
min x13, x19, x18
fence.i
mulw x14, x13, x14
fmv.d.x f17, x19
csrrs x18, fflags, x0
fnmadd.d f19, f14, f13, f19, rne
csrrs x16, fflags, x0
rem x13, x15, x13
fcvt.l.s x15, f17, rtz
csrrs x20, fflags, x0
srai x18, x14, 57
sh1add.uw x19, x15, x13
fmadd.d f14, f14, f17, f18, dyn
csrrs x13, fflags, x0
c.ebreak
fclass.d x18, f17
csrrs x14, fflags, x0
fmaxm.d f19, f20, f15
csrrs x20, fflags, x0
li x11, 2415919067
amoand.d.aqrl x13, x19, (x11)
fle.d x20, f13, f19
csrrs x16, fflags, x0
li x10, 2415919068
lw x13, 9(x10)
ctzw x15, x19
srli x18, x15, 36
li x9, 2415919060
amomaxu.w.rl x15, x14, (x9)
maxu x14, x19, x20
fence.i
fcvtmod.w.d x18, f15, rtz
csrrs x14, fflags, x0
fcvt.d.s f16, f16
csrrs x19, fflags, x0
li x11, 2415919061
lw x14, 3(x11)
fsgnj.s f14, f14, f20
csrrs x15, fflags, x0
xor x19, x13, x13
zext.h x18, x13
li x10, 2415919068
amoadd.w.rl x18, x16, (x10)
li x9, 2415919039
sw x16, 15(x9)
fcvt.d.w f19, x19
csrrs x17, fflags, x0
andi x15, x15, 595
sraw x18, x14, x16
and x18, x14, x18
divuw x16, x18, x13
li x10, 2415919041
amomaxu.w.rl x19, x13, (x10)
fcvt.s.w f18, x18, dyn
csrrs x15, fflags, x0
fltq.d x14, f15, f18
csrrs x16, fflags, x0
fmsub.d f13, f19, f19, f16, dyn
csrrs x16, fflags, x0
fmin.s f15, f18, f19
csrrs x17, fflags, x0
c.srai x15, 26
bext x16, x16, x18
fclass.d x19, f17
csrrs x19, fflags, x0
flt.s x19, f15, f17
csrrs x13, fflags, x0
fsgnjn.d f20, f15, f14
csrrs x13, fflags, x0
fsqrt.d f16, f13, rup
csrrs x13, fflags, x0
fdiv.s f15, f13, f15, dyn
csrrs x15, fflags, x0
mulw x15, x16, x17
c.addi16sp sp, 16
sraiw x15, x20, 8
fmadd.s f15, f19, f16, f13, dyn
csrrs x14, fflags, x0
divw x16, x19, x16
li x10, 2415919054
sh x13, 7(x10)
li x11, 2415919065
lw x19, 15(x11)
fsgnjn.d f17, f20, f18
csrrs x20, fflags, x0
bext x14, x20, x17
fcvt.s.wu f16, x17, rtz
csrrs x13, fflags, x0
fsub.s f18, f14, f16, rmm
csrrs x16, fflags, x0
slli.uw x20, x16, 44
fcvt.l.s x17, f20, dyn
csrrs x14, fflags, x0
fcvt.s.wu f13, x17, rne
csrrs x16, fflags, x0
fence.i
fnmsub.s f13, f13, f14, f18, rdn
csrrs x14, fflags, x0
fmv.x.d x15, f19
csrrs x16, fflags, x0
li x11, 2415919047
c.sw x13, 12(x11)
fcvt.s.lu f18, x14, dyn
csrrs x18, fflags, x0
srli x14, x20, 3
fli.s f18, 256.0
csrrs x15, fflags, x0
fnmadd.d f20, f19, f14, f18, rmm
csrrs x15, fflags, x0
fnmadd.d f18, f17, f13, f17, rup
csrrs x19, fflags, x0
c.or x14, x15
fle.s x20, f14, f15
csrrs x20, fflags, x0
li x11, 2415919044
amoand.w.aq x13, x18, (x11)
fence.i
sltiu x19, x16, 1811
li x17, 1141549384
csrrw x18, dcsr, x17
fence i, ow
or x16, x20, x14
li x9, 2415919042
lhu x15, 0(x9)
fdiv.d f20, f17, f18, rup
csrrs x15, fflags, x0
li x8, 2415919037
c.ld x15, 8(x8)
sraw x15, x19, x16
fence.i
fence.i
and x13, x16, x14
li x10, 2415919038
amoadd.w x14, x19, (x10)
fsgnjx.s f14, f15, f13
csrrs x13, fflags, x0
sllw x19, x19, x17
sh2add.uw x14, x18, x18
mulhsu x16, x16, x17
li x12, 2415919062
c.sw x13, 16(x12)
and x14, x20, x14
fcvt.s.d f13, f14, dyn
csrrs x20, fflags, x0
fmv.w.x f20, x20
csrrs x14, fflags, x0
fmv.x.w x20, f18
csrrs x20, fflags, x0
c.addi x17, -6
c.xor x13, x14
li x9, 2415919043
amoand.d.aqrl x19, x14, (x9)
ori x16, x14, 565
li x8, 2415919049
fsd f19, 7(x8)
csrrs x16, fflags, x0
srli x17, x18, 17
fcvt.l.s x13, f14, dyn
csrrs x20, fflags, x0
li x11, 2415919036
amomax.d x17, x14, (x11)
li x9, 2415919051
amoadd.w.aq x15, x16, (x9)
fence.i
ctzw x19, x16
sraiw x18, x15, 3
sltiu x20, x13, 1301
fle.d x15, f20, f14
csrrs x15, fflags, x0
li x9, 2415919072
amomin.d.aqrl x17, x18, (x9)
bseti x20, x16, 22
mulhsu x17, x17, x18
bext x18, x15, x14
feq.s x19, f19, f14
csrrs x14, fflags, x0
lui x14, 872448
addi x16, x13, -27
fnmsub.d f17, f19, f14, f17, rtz
csrrs x16, fflags, x0
fence.i
c.li x19, 25
c.andi x15, 27
remu x17, x18, x20
fli.s f19, nan
csrrs x20, fflags, x0
li x9, 2415919066
lb x20, 6(x9)
li x10, 2415919049
amoadd.d.rl x16, x18, (x10)
li x9, 2415919042
amoswap.d.aq x13, x15, (x9)
fsub.d f14, f20, f14, rdn
csrrs x19, fflags, x0
fli.s f20, 16.0
csrrs x17, fflags, x0
cpopw x14, x19
fsgnj.s f20, f13, f16
csrrs x14, fflags, x0
srai x18, x15, 21
fminm.d f13, f18, f13
csrrs x16, fflags, x0
li x8, 2415919040
amoxor.d.aq x20, x19, (x8)
li x11, 2415919035
fld f13, 0(x11)
csrrs x18, fflags, x0
c.xor x15, x14
slliw x13, x17, 14
c.li x15, 1
fcvt.lu.s x15, f17, dyn
csrrs x16, fflags, x0
flt.s x14, f20, f19
csrrs x14, fflags, x0
slti x17, x18, 1492
li x8, 2415919047
fld f18, 10(x8)
csrrs x14, fflags, x0
li x11, 2415919062
flw f20, 16(x11)
csrrs x17, fflags, x0
li x2, 2415919057
c.ldsp x17, 0(sp)
add x17, x13, x14
clz x19, x15
orc.b x13, x16
fmin.s f18, f20, f15
csrrs x17, fflags, x0
li x11, 2415919036
sd x18, 0(x11)
fcvt.lu.s x17, f13, rtz
csrrs x13, fflags, x0
fnmadd.d f14, f16, f20, f14, dyn
csrrs x15, fflags, x0
fmin.d f20, f14, f15
csrrs x13, fflags, x0
divuw x19, x14, x13
fleq.s x15, f14, f13
csrrs x15, fflags, x0
bext x17, x19, x17
fence.i
fminm.s f20, f17, f18
csrrs x17, fflags, x0
clzw x15, x16
mulw x20, x17, x17
c.sub x14, x13
fltq.d x13, f14, f20
csrrs x18, fflags, x0
fdiv.d f18, f14, f14, dyn
csrrs x15, fflags, x0
min x20, x13, x15
li x12, 2415919054
sh x20, 4(x12)
xori x15, x17, 337
addi x19, x19, 254
fmin.d f13, f18, f20
csrrs x17, fflags, x0
fleq.s x15, f18, f16
csrrs x15, fflags, x0
fmul.d f19, f16, f14, rdn
csrrs x20, fflags, x0
c.slli x20, 61
sll x13, x14, x19
ori x18, x13, 1608
li x2, 2415919059
c.sdsp x14, 16(sp)
mulw x18, x15, x20
li x10, 2415919043
sw x18, 5(x10)
sll x17, x14, x15
froundnx.s f17, f16, rne
csrrs x19, fflags, x0
fmv.w.x f15, x19
csrrs x19, fflags, x0
li x8, 2415919047
lbu x15, 4(x8)
li x12, 2415919046
amomin.w.aq x14, x17, (x12)
remu x18, x15, x15
clzw x17, x20
fround.d f18, f17, dyn
csrrs x13, fflags, x0
flt.s x17, f16, f16
csrrs x19, fflags, x0
li x12, 2415919066
lhu x17, 11(x12)
c.addi x13, 28
li x9, 2415919040
amoor.w x14, x15, (x9)
li x10, 2415919061
c.lw x14, 16(x10)
li x10, 2415919049
amoswap.d.rl x15, x13, (x10)
c.ebreak
fmaxm.s f17, f13, f19
csrrs x14, fflags, x0
fle.s x18, f20, f13
csrrs x13, fflags, x0
froundnx.d f18, f13, rup
csrrs x20, fflags, x0
andi x17, x19, 1984
fround.s f20, f18, dyn
csrrs x16, fflags, x0
fnmsub.s f15, f13, f16, f19, rtz
csrrs x20, fflags, x0
c.or x13, x15
sh1add x17, x20, x20
sh2add x15, x19, x19
li x2, 2415919070
c.ldsp x14, 0(sp)
fcvt.s.lu f20, x18, rdn
csrrs x15, fflags, x0
mulw x16, x18, x14
fmul.s f18, f19, f15, dyn
csrrs x18, fflags, x0
fcvt.d.s f14, f15
csrrs x16, fflags, x0
or x18, x16, x18
fmv.d.x f20, x16
csrrs x17, fflags, x0
clz x14, x18
bseti x14, x19, 12
li x10, 2415919045
amoxor.w.aq x20, x18, (x10)
fminm.d f17, f16, f15
csrrs x14, fflags, x0
sh2add x13, x14, x18
remuw x14, x14, x18
fminm.d f14, f16, f17
csrrs x14, fflags, x0
li x12, 2415919072
c.lw x14, 0(x12)
li x11, 2415919045
lwu x14, 4(x11)
c.addi16sp sp, 16
c.ebreak
li x2, 2415919040
c.lwsp x17, 8(sp)
fcvt.w.d x16, f18, rup
csrrs x16, fflags, x0
bset x14, x14, x14
binvi x14, x17, 42
fcvt.s.w f15, x16, rtz
csrrs x16, fflags, x0
li x9, 2415919060
amominu.w x13, x16, (x9)
fsgnjx.s f19, f19, f16
csrrs x15, fflags, x0
li x10, 2415919057
amoor.d.aqrl x19, x13, (x10)
fcvt.l.s x16, f19, rne
csrrs x17, fflags, x0
clzw x19, x16
froundnx.d f17, f19, rmm
csrrs x20, fflags, x0
li x12, 2415919062
amomin.d.rl x13, x14, (x12)
fcvtmod.w.d x17, f18, rtz
csrrs x18, fflags, x0
sltiu x14, x14, 1785
li x8, 2415919070
amoor.w.rl x19, x13, (x8)
fle.d x14, f17, f16
csrrs x19, fflags, x0
c.addi x13, 23
fdiv.d f13, f16, f16, rup
csrrs x20, fflags, x0
li x9, 2415919057
amomax.w.rl x18, x18, (x9)
c.addi x17, -5
sh3add.uw x13, x20, x17
fmv.x.d x16, f18
csrrs x13, fflags, x0
c.subw x14, x15
mulw x18, x17, x20
slli.uw x13, x19, 38
bset x20, x13, x19
fcvt.wu.d x16, f18, rmm
csrrs x17, fflags, x0
srai x18, x17, 19
c.li x20, -13
srliw x17, x15, 31
li x11, 2415919063
sh x19, 14(x11)
bclri x14, x18, 61
c.slli x14, 3
c.ebreak
fmadd.d f17, f19, f14, f17, rdn
csrrs x15, fflags, x0
li x11, 2415919066
amominu.d.rl x19, x20, (x11)
sh2add.uw x17, x18, x16
fmsub.s f18, f17, f18, f13, dyn
csrrs x14, fflags, x0
li x12, 2415919063
lwu x19, 2(x12)
fmax.s f20, f16, f18
csrrs x20, fflags, x0
fcvt.s.l f17, x14, rtz
csrrs x16, fflags, x0
li x2, 2415919038
c.ldsp x19, 8(sp)
li x11, 2415919034
amomin.w.aqrl x17, x15, (x11)
fcvt.s.lu f20, x19, rne
csrrs x15, fflags, x0
fsqrt.d f20, f15, dyn
csrrs x19, fflags, x0
slt x19, x18, x18
fmul.d f18, f13, f17, dyn
csrrs x15, fflags, x0
sh3add x18, x20, x19
fle.s x20, f19, f15
csrrs x19, fflags, x0
li x12, 2415919037
amoadd.d.aq x20, x14, (x12)
div x16, x16, x15
rem x14, x20, x17
fcvt.lu.d x14, f19, rup
csrrs x19, fflags, x0
c.srli x14, 41
fmin.s f20, f14, f17
csrrs x13, fflags, x0
c.add x16, x15
fdiv.d f15, f14, f18, rtz
csrrs x13, fflags, x0
sltu x16, x14, x19
fleq.d x19, f16, f20
csrrs x20, fflags, x0
sext.b x15, x16
fli.d f19, 0.625
csrrs x13, fflags, x0
c.addiw x14, 2
rem x14, x20, x17
li x12, 2415919038
amoand.w x20, x17, (x12)
li x8, 2415919057
amominu.d.rl x17, x18, (x8)
fminm.s f17, f20, f13
csrrs x16, fflags, x0
c.mv x18, x15
fsgnj.d f18, f20, f19
csrrs x18, fflags, x0
froundnx.d f20, f14, rne
csrrs x19, fflags, x0
flt.s x14, f15, f13
csrrs x20, fflags, x0
zext.h x14, x17
srl x19, x13, x15
li x9, 2415919072
amoxor.w x14, x13, (x9)
bclri x14, x17, 27
fclass.d x14, f13
csrrs x18, fflags, x0
or x15, x20, x16
c.xor x13, x15
fsub.s f16, f16, f13, rne
csrrs x14, fflags, x0
bclri x20, x17, 25
fsgnj.d f15, f15, f16
csrrs x17, fflags, x0
remuw x14, x16, x13
fmul.d f19, f15, f16, dyn
csrrs x18, fflags, x0
fnmsub.d f18, f13, f17, f20, dyn
csrrs x14, fflags, x0
li x12, 2415919042
amoand.d x13, x13, (x12)
bset x17, x17, x18
li x12, 2415919061
amomaxu.d.aq x19, x18, (x12)
fmin.s f14, f18, f19
csrrs x15, fflags, x0
sraw x17, x15, x19
li x11, 2415919068
amoswap.w.rl x14, x16, (x11)
fclass.s x15, f17
csrrs x20, fflags, x0
fround.s f19, f16, rdn
csrrs x19, fflags, x0
andi x13, x13, -317
li x11, 2415919048
amomaxu.w.rl x13, x17, (x11)
fcvt.s.d f13, f18, rdn
csrrs x13, fflags, x0
fsqrt.d f16, f17, rtz
csrrs x17, fflags, x0
orc.b x20, x15
c.addw x14, x13
li x12, 2415919040
amominu.d.rl x15, x20, (x12)
fsub.s f20, f19, f13, rtz
csrrs x20, fflags, x0
c.addi x13, -11
mulhu x19, x16, x16
fnmsub.s f19, f15, f15, f15, dyn
csrrs x14, fflags, x0
addi x16, x15, 1082
slli.uw x20, x14, 8
fclass.d x13, f14
csrrs x17, fflags, x0
divuw x19, x15, x19
fcvt.d.wu f14, x19
csrrs x19, fflags, x0
fcvt.d.l f14, x14, rdn
csrrs x20, fflags, x0
fmsub.s f19, f16, f14, f14, dyn
csrrs x14, fflags, x0
slli.uw x20, x20, 14
sll x18, x18, x14
sub x18, x15, x16
fence.i
li x12, 2415919045
lh x17, 6(x12)
froundnx.s f13, f17, rmm
csrrs x16, fflags, x0
maxu x18, x17, x16
zext.h x19, x18
add x16, x17, x15
li x11, 2415919038
amomaxu.w x16, x18, (x11)
fmadd.d f20, f13, f17, f20, dyn
csrrs x15, fflags, x0
froundnx.d f13, f20, rne
csrrs x16, fflags, x0
slt x14, x13, x16
li x10, 2415919056
amoand.w.aq x19, x19, (x10)
sh2add x14, x18, x17
fsgnjn.d f18, f13, f16
csrrs x18, fflags, x0
sllw x16, x19, x19
li x10, 2415919069
c.lw x13, 16(x10)
li x9, 2415919047
amoxor.d.rl x18, x14, (x9)
subw x16, x13, x18
c.ebreak
li x8, 2415919039
sh x17, 13(x8)
or x18, x16, x14
fcvt.d.w f19, x15
csrrs x16, fflags, x0
li x12, 2415919055
amomaxu.d.aqrl x19, x18, (x12)
li x11, 2415919052
lw x17, 10(x11)
srliw x16, x20, 15
xori x19, x15, -1725
bexti x18, x14, 21
bset x18, x15, x16
li x12, 2415919061
flw f19, 11(x12)
csrrs x19, fflags, x0
addw x17, x13, x18
fli.d f20, 32768.0
csrrs x20, fflags, x0
li x8, 2415919054
lh x15, 8(x8)
subw x13, x18, x16
remuw x16, x19, x19
fsgnjx.d f19, f15, f14
csrrs x14, fflags, x0
li x8, 2415919072
c.sd x14, 0(x8)
fsgnj.s f18, f16, f17
csrrs x15, fflags, x0
fle.s x16, f16, f18
csrrs x15, fflags, x0
remu x13, x15, x15
fmul.s f16, f16, f15, rdn
csrrs x14, fflags, x0
froundnx.s f19, f20, rmm
csrrs x18, fflags, x0
c.subw x15, x15
li x2, 2415919072
c.lwsp x18, 12(sp)
c.addi x13, 28
fmaxm.d f18, f16, f18
csrrs x17, fflags, x0
fence.i
lui x20, 696320
max x19, x20, x18
fcvt.l.d x19, f15, rmm
csrrs x16, fflags, x0
fnmadd.d f14, f15, f20, f20, rtz
csrrs x15, fflags, x0
fclass.s x15, f17
csrrs x17, fflags, x0
divu x17, x14, x17
divuw x13, x19, x16
sext.b x16, x14
li x15, -7312365122947460640
csrrs x20, dpc, x15
c.xor x14, x15
cpop x13, x13
fcvt.s.wu f16, x15, rne
csrrs x20, fflags, x0
fmv.w.x f18, x19
csrrs x17, fflags, x0
ori x20, x18, 242
c.xor x14, x14
flt.d x20, f16, f18
csrrs x13, fflags, x0
divuw x16, x13, x13
fnmadd.d f20, f13, f19, f15, dyn
csrrs x20, fflags, x0
c.ebreak
xori x14, x13, -1820
sub x19, x19, x13
c.xor x13, x14
fcvtmod.w.d x18, f15, rtz
csrrs x16, fflags, x0
sh2add x13, x14, x16
slliw x16, x19, 15
fsgnjx.s f14, f18, f20
csrrs x18, fflags, x0
remuw x16, x18, x15
divu x20, x19, x13
li x12, 2415919039
amoswap.w.rl x15, x19, (x12)
andi x18, x18, -1187
fcvt.l.s x20, f15, rmm
csrrs x18, fflags, x0
sltiu x15, x17, -135
divw x19, x14, x15
li x12, 2415919060
sh x14, 16(x12)
andi x15, x16, 1332
add.uw x13, x16, x14
li x9, 2415919053
amoxor.w.aqrl x17, x14, (x9)
fle.d x13, f19, f18
csrrs x20, fflags, x0
ori x19, x19, 1245
c.li x14, 29
ctz x19, x17
fcvt.wu.s x13, f13, rdn
csrrs x18, fflags, x0
li x12, 2415919047
lbu x13, 11(x12)
c.xor x13, x13
binv x19, x18, x17
fmadd.d f16, f14, f15, f14, rne
csrrs x14, fflags, x0
fclass.s x20, f18
csrrs x17, fflags, x0
c.addiw x15, 24
fcvt.l.d x20, f16, rne
csrrs x17, fflags, x0
fsub.s f16, f13, f16, dyn
csrrs x14, fflags, x0
fle.s x13, f13, f14
csrrs x20, fflags, x0
fsgnj.d f16, f17, f14
csrrs x20, fflags, x0
mulhu x17, x20, x19
ctz x18, x19
fsgnjx.d f18, f17, f18
csrrs x20, fflags, x0
fcvt.w.s x14, f15, dyn
csrrs x13, fflags, x0
li x8, 2415919070
amoadd.w.rl x20, x15, (x8)
fleq.d x16, f20, f15
csrrs x20, fflags, x0
fmadd.s f13, f15, f13, f16, rmm
csrrs x13, fflags, x0
fmaxm.s f14, f14, f16
csrrs x18, fflags, x0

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