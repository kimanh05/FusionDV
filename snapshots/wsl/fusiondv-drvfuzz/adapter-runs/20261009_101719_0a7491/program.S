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
li x13, 0xc59d82e381befc53
li x14, 0x43313904596ca5d6
li x15, 0x8bf48dbf6babc25c
li x16, 0xbc65211b0dd89458
li x17, 0x90849b686b0f7298
li x18, 0x85fe5e300d595fcc
li x19, 0xed7ee4cd5fbfdbf7
li x20, 0x8c670b19a44acf62
li x8, 0xe595f22e3547f633
fmv.d.x f13, x8
li x8, 0xb21b2dfc4bd11cec
fmv.d.x f14, x8
li x8, 0xb164affb1e72946
fmv.d.x f15, x8
li x8, 0xadcd5e9827702db
fmv.d.x f16, x8
li x8, 0xfbaaae4446ea0942
fmv.d.x f17, x8
li x8, 0x7720ba4878a032b0
fmv.d.x f18, x8
li x8, 0xee33f54c038ce32b
fmv.d.x f19, x8
li x8, 0xafc11605c870b70
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe981746e7efe7b98
sd x10, 0(x9)
li x10, 0xa4a21ce445343900
sd x10, 8(x9)
li x10, 0xa2dcef7bd86b4226
sd x10, 16(x9)
li x10, 0x466aea975fbf349e
sd x10, 24(x9)
li x10, 0xf781a7b4966439a8
sd x10, 32(x9)
li x10, 0xc4cf830837ced723
sd x10, 40(x9)
li x10, 0x1c94d2d9bf669592
sd x10, 48(x9)
li x10, 0x574e70eff99b5a7c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
flt.d x14, f19, f18
csrrs x15, fflags, x0
fsgnjx.s f20, f14, f19
csrrs x15, fflags, x0
fcvt.d.l f19, x13, dyn
csrrs x17, fflags, x0
slli.uw x14, x14, 8
c.ebreak
cpop x19, x19
c.srai x13, 37
addi x19, x14, 349
xor x19, x19, x17
li x12, 2415919067
lw x17, 6(x12)
li x8, 2415919040
amomax.d x14, x15, (x8)
ori x15, x17, 580
clz x17, x15
fmax.s f13, f14, f14
csrrs x17, fflags, x0
c.add x20, x14
fcvt.wu.d x16, f19, dyn
csrrs x19, fflags, x0
fcvt.s.lu f18, x20, rdn
csrrs x19, fflags, x0
c.and x14, x13
fli.s f18, inf
csrrs x19, fflags, x0
feq.s x19, f20, f17
csrrs x16, fflags, x0
rem x16, x16, x13
fsgnjx.s f18, f18, f18
csrrs x14, fflags, x0
binvi x16, x20, 32
fsgnjn.d f19, f16, f15
csrrs x18, fflags, x0
fnmadd.d f20, f19, f17, f20, dyn
csrrs x18, fflags, x0
li x9, 2415919042
c.sd x14, 8(x9)
li x12, 2415919051
amominu.w x17, x20, (x12)
minu x14, x18, x20
fence.i
sh1add.uw x16, x14, x14
li x8, 2415919060
amomax.d.rl x19, x19, (x8)
fli.d f20, 0x1.0p-3
csrrs x20, fflags, x0
li x11, 2415919042
lb x15, 4(x11)
li x9, 2415919060
sb x15, 16(x9)
fmin.s f19, f13, f18
csrrs x20, fflags, x0
fsgnj.s f15, f15, f16
csrrs x16, fflags, x0
sext.h x18, x17
add x18, x16, x16
mulhsu x20, x13, x16
bset x20, x14, x15
slli x14, x18, 15
c.mv x14, x20
li x2, 2415919036
c.ldsp x16, 16(sp)
mulw x18, x18, x15
sll x17, x16, x18
sext.h x20, x16
li x2, 2415919070
c.ldsp x18, 16(sp)
c.addi16sp sp, 16
fdiv.d f13, f17, f18, rdn
csrrs x17, fflags, x0
li x12, 2415919069
amoor.w x13, x15, (x12)
sllw x20, x18, x13
li x10, 2415919042
amoor.d.aq x16, x20, (x10)
andi x18, x14, 454
froundnx.d f15, f17, dyn
csrrs x14, fflags, x0
c.or x13, x15
feq.d x17, f13, f16
csrrs x17, fflags, x0
li x8, 2415919058
amoadd.d x19, x18, (x8)
sra x19, x17, x13
c.li x14, 14
fmsub.d f18, f18, f15, f16, rdn
csrrs x14, fflags, x0
rem x14, x17, x14
cpop x18, x19
fsgnjx.d f13, f15, f14
csrrs x16, fflags, x0
sll x19, x13, x16
lui x14, 139264
bext x19, x18, x14
sext.b x15, x19
fsqrt.d f13, f13, rne
csrrs x13, fflags, x0
sraiw x18, x14, 6
ori x18, x14, -393
c.addw x14, x14
addw x20, x14, x15
sh3add.uw x13, x13, x19
li x10, 2415919059
amomin.d.rl x18, x13, (x10)
mulw x15, x17, x14
li x9, 2415919048
amomaxu.d.aq x20, x16, (x9)
fround.s f16, f20, rdn
csrrs x20, fflags, x0
ctzw x18, x15
c.mv x18, x14
li x9, 2415919035
fsw f13, 9(x9)
csrrs x17, fflags, x0
fence.i
addi x15, x15, -15
fcvt.d.w f20, x20
csrrs x16, fflags, x0
c.add x20, x18
addiw x17, x14, 104
clz x15, x19
c.slli x19, 25
fence.i
fdiv.d f20, f19, f18, rtz
csrrs x16, fflags, x0
ctz x20, x19
c.slli x16, 15
csrrsi x18, mcause, 2
fle.s x14, f16, f16
csrrs x14, fflags, x0
fnmsub.s f16, f14, f17, f16, dyn
csrrs x17, fflags, x0
clz x18, x20
fcvt.s.lu f14, x15, dyn
csrrs x15, fflags, x0
fcvt.d.wu f19, x14
csrrs x16, fflags, x0
srli x15, x18, 31
fcvt.w.s x15, f18, dyn
csrrs x19, fflags, x0
rem x17, x19, x15
li x10, 2415919064
sh x18, 7(x10)
mulhsu x19, x15, x17
li x8, 2415919047
fsw f18, 5(x8)
csrrs x18, fflags, x0
min x15, x20, x18
fcvt.d.wu f13, x14
csrrs x16, fflags, x0
fmax.s f16, f18, f20
csrrs x20, fflags, x0
fcvt.lu.d x18, f17, dyn
csrrs x13, fflags, x0
mulhu x19, x19, x16
fminm.d f20, f14, f15
csrrs x17, fflags, x0
fsgnjx.d f14, f17, f20
csrrs x20, fflags, x0
li x12, 2415919052
amoswap.d.rl x17, x14, (x12)
fcvt.lu.d x18, f16, rne
csrrs x13, fflags, x0
li x10, 2415919046
amoor.w.aq x19, x17, (x10)
c.addiw x19, -16
c.add x18, x18
li x9, 2415919062
amomin.w.aqrl x15, x14, (x9)
remu x18, x19, x14
min x15, x17, x15
li x8, 2415919068
c.ld x15, 8(x8)
fclass.d x13, f20
csrrs x17, fflags, x0
remu x19, x14, x19
fle.d x17, f15, f17
csrrs x19, fflags, x0
mul x20, x15, x20
li x9, 2415919032
amoand.w.rl x19, x17, (x9)
fmv.x.w x19, f17
csrrs x15, fflags, x0
srlw x15, x20, x16
li x9, 2415919057
amoswap.w.aq x17, x13, (x9)
fmadd.s f16, f16, f18, f17, dyn
csrrs x19, fflags, x0
li x9, 2415919036
lh x13, 12(x9)
fsgnjx.d f20, f15, f19
csrrs x16, fflags, x0
fltq.d x14, f14, f16
csrrs x14, fflags, x0
fminm.d f17, f19, f14
csrrs x13, fflags, x0
li x12, 2415919052
lbu x16, 11(x12)
fcvt.l.s x16, f19, dyn
csrrs x17, fflags, x0
fcvt.lu.s x16, f17, rtz
csrrs x13, fflags, x0
fcvt.wu.d x19, f13, rdn
csrrs x14, fflags, x0
c.srai x14, 8
fmax.d f18, f13, f13
csrrs x18, fflags, x0
li x9, 2415919066
amominu.w x15, x19, (x9)
fround.d f17, f14, rne
csrrs x17, fflags, x0
li x11, 2415919071
lw x20, 7(x11)
li x9, 2415919065
fsw f17, 14(x9)
csrrs x17, fflags, x0
fsub.s f15, f16, f17, rdn
csrrs x17, fflags, x0
fence.i
fmul.s f19, f18, f14, rup
csrrs x18, fflags, x0
fnmadd.s f18, f20, f18, f20, dyn
csrrs x16, fflags, x0
sext.h x17, x15
fadd.s f16, f15, f17, rdn
csrrs x15, fflags, x0
csrrci x17, mcause, 7
li x8, 2415919064
fld f18, 5(x8)
csrrs x13, fflags, x0
li x9, 2415919053
lw x20, 5(x9)
slliw x15, x15, 25
fcvt.wu.s x15, f13, dyn
csrrs x13, fflags, x0
sh1add x17, x17, x18
c.addiw x17, -18
minu x15, x16, x18
fence.i
cpopw x19, x15
flt.d x17, f20, f19
csrrs x16, fflags, x0
fence iorw, i
addi x13, x20, -613
remu x13, x20, x20
fcvt.d.l f20, x15, rdn
csrrs x17, fflags, x0
fnmadd.d f17, f14, f18, f18, dyn
csrrs x19, fflags, x0
li x8, 2415919050
amoadd.d x19, x19, (x8)
li x11, 2415919070
amomaxu.w x13, x14, (x11)
fcvt.wu.d x13, f20, rmm
csrrs x13, fflags, x0
and x14, x20, x17
fcvt.l.s x19, f20, rne
csrrs x16, fflags, x0
li x9, 2415919061
amomaxu.d.rl x16, x13, (x9)
flt.d x20, f18, f13
csrrs x14, fflags, x0
flt.d x16, f18, f17
csrrs x15, fflags, x0
mulhsu x13, x13, x20
c.ebreak
fsgnj.s f20, f18, f17
csrrs x13, fflags, x0
li x12, 2415919047
lw x15, 4(x12)
li x8, 2415919059
c.sd x14, 0(x8)
li x11, 2415919068
c.ld x13, 0(x11)
fmax.s f20, f14, f17
csrrs x20, fflags, x0
andi x16, x19, 1501
srl x17, x15, x16
li x9, 2415919037
amoxor.w.aq x18, x19, (x9)
sh1add.uw x18, x17, x17
li x10, 2415919035
fsw f13, 4(x10)
csrrs x14, fflags, x0
fmaxm.d f13, f17, f17
csrrs x20, fflags, x0
li x10, 2415919036
lw x18, 2(x10)
li x11, 2415919050
amoxor.w x16, x16, (x11)
li x2, 2415919058
c.lwsp x14, 0(sp)
froundnx.d f17, f15, dyn
csrrs x16, fflags, x0
ori x14, x20, 272
sh2add x16, x19, x19
fle.d x20, f18, f16
csrrs x15, fflags, x0
sltu x14, x19, x18
feq.s x13, f18, f16
csrrs x15, fflags, x0
divu x17, x14, x19
fround.d f19, f13, rdn
csrrs x16, fflags, x0
addi x20, x19, -791
li x12, 2415919062
sh x14, 7(x12)
li x11, 2415919048
fsd f15, 0(x11)
csrrs x20, fflags, x0
cpopw x14, x14
sh3add.uw x14, x14, x16
li x9, 2415919050
fsw f19, 12(x9)
csrrs x16, fflags, x0
fleq.d x15, f19, f14
csrrs x13, fflags, x0
fminm.d f15, f20, f20
csrrs x15, fflags, x0
sltiu x14, x20, -562
fcvt.d.wu f14, x15
csrrs x17, fflags, x0
andi x15, x18, -543
li x8, 2415919071
sb x18, 1(x8)
fsub.s f20, f17, f17, rup
csrrs x16, fflags, x0
flt.d x14, f15, f19
csrrs x20, fflags, x0
fence.i
fcvt.s.l f15, x13, rmm
csrrs x15, fflags, x0
fli.d f14, 128.0
csrrs x14, fflags, x0
fcvt.d.wu f13, x19
csrrs x15, fflags, x0
li x9, 2415919068
c.ld x15, 16(x9)
fence.i
divuw x13, x15, x15
li x11, 2415919067
amoadd.d.aq x16, x18, (x11)
li x11, 2415919053
c.ld x13, 0(x11)
fcvt.w.s x18, f13, rne
csrrs x15, fflags, x0
fmv.d.x f16, x16
csrrs x13, fflags, x0
srli x18, x13, 21
fsgnjn.s f20, f16, f13
csrrs x13, fflags, x0
fcvt.d.l f18, x16, dyn
csrrs x15, fflags, x0
sh1add x13, x14, x20
divu x15, x16, x18
fcvt.s.wu f14, x16, dyn
csrrs x17, fflags, x0
andi x20, x15, -2040
fleq.d x19, f19, f14
csrrs x19, fflags, x0
divuw x19, x14, x13
fcvtmod.w.d x17, f16, rtz
csrrs x19, fflags, x0
fcvt.w.s x14, f13, rdn
csrrs x14, fflags, x0
fmul.d f16, f19, f16, rne
csrrs x18, fflags, x0
fsgnjn.s f16, f15, f15
csrrs x18, fflags, x0
li x8, 2415919066
lbu x14, 2(x8)
li x2, 2415919050
c.lwsp x15, 4(sp)
fcvt.d.l f16, x14, rup
csrrs x20, fflags, x0
sraw x16, x16, x15
fmv.x.w x19, f20
csrrs x20, fflags, x0
fcvt.s.w f16, x16, rup
csrrs x19, fflags, x0
li x9, 2415919032
lwu x18, 3(x9)
fmax.d f17, f20, f18
csrrs x20, fflags, x0
bclri x14, x13, 45
fmsub.d f15, f16, f13, f16, dyn
csrrs x16, fflags, x0
slliw x17, x14, 22
bclr x15, x14, x16
li x12, 2415919049
amominu.w.aq x15, x20, (x12)
c.li x20, -22
srai x13, x19, 38
fmv.w.x f20, x16
csrrs x16, fflags, x0
divuw x14, x18, x13
fence.i
fsub.d f15, f15, f16, dyn
csrrs x20, fflags, x0
fsqrt.d f20, f17, rmm
csrrs x17, fflags, x0
srl x17, x18, x15
fcvt.s.lu f19, x20, dyn
csrrs x20, fflags, x0
li x8, 2415919068
c.lw x14, 8(x8)
fdiv.d f19, f18, f18, rmm
csrrs x15, fflags, x0
and x19, x15, x15
sh1add.uw x19, x15, x18
froundnx.d f16, f17, rup
csrrs x13, fflags, x0
fence.i
li x8, 2415919050
ld x13, 6(x8)
sllw x15, x13, x14
li x11, 2415919057
flw f17, 12(x11)
csrrs x19, fflags, x0
fsub.d f13, f16, f13, dyn
csrrs x16, fflags, x0
bseti x19, x18, 42
sh3add x17, x20, x15
csrrsi x13, mtval, 5
ori x18, x19, -431
c.add x17, x13
fmv.x.w x14, f13
csrrs x13, fflags, x0
sh3add x17, x18, x13
fcvt.d.wu f14, x15
csrrs x17, fflags, x0
li x12, 2415919057
amomaxu.d.rl x19, x17, (x12)
srliw x15, x14, 24
mulhu x16, x19, x20
fence.i
c.and x14, x15
li x11, 2415919051
amoxor.w.aqrl x16, x20, (x11)
fcvt.s.wu f20, x18, dyn
csrrs x15, fflags, x0
bext x13, x14, x20
addiw x18, x14, 743
fnmsub.d f14, f16, f16, f20, dyn
csrrs x19, fflags, x0
sh1add.uw x13, x16, x16
fcvt.s.d f13, f19, rtz
csrrs x13, fflags, x0
li x11, 2415919037
c.ld x15, 0(x11)
fmsub.s f20, f15, f20, f13, dyn
csrrs x13, fflags, x0
subw x13, x20, x19
fltq.s x13, f18, f13
csrrs x15, fflags, x0
li x9, 2415919069
c.ld x13, 0(x9)
fsgnjx.d f13, f16, f13
csrrs x15, fflags, x0
binv x18, x19, x15
li x10, 2415919055
amomaxu.d x14, x18, (x10)
bclri x20, x19, 11
fcvt.d.w f18, x17
csrrs x16, fflags, x0
li x10, 2415919055
amoadd.d.aqrl x14, x19, (x10)
addw x16, x19, x19
c.addi x17, 21
fcvt.d.l f19, x20, dyn
csrrs x16, fflags, x0
li x11, 2415919048
lhu x15, 5(x11)
fnmsub.s f13, f16, f17, f17, dyn
csrrs x18, fflags, x0
bclri x13, x14, 57
addw x18, x15, x15
li x9, 2415919035
amoswap.d x17, x19, (x9)
fence.i
li x11, 2415919044
sw x15, 7(x11)
fsgnjn.d f16, f19, f13
csrrs x20, fflags, x0
fcvt.s.lu f16, x18, rne
csrrs x17, fflags, x0
ctzw x20, x15
c.addiw x17, -19
mulhsu x13, x20, x18
fli.s f19, 4.0
csrrs x14, fflags, x0
li x12, 2415919066
amoadd.w.aq x14, x18, (x12)
cpopw x17, x13
sext.b x15, x14
c.lui x18, 0xd
ctzw x20, x18
flt.d x17, f16, f20
csrrs x20, fflags, x0
addiw x19, x19, -1763
sltiu x20, x18, -1840
mul x16, x13, x16
mulw x13, x16, x20
c.nop
c.ebreak
bext x17, x16, x18
fcvt.d.lu f18, x18, rdn
csrrs x16, fflags, x0
fnmsub.d f20, f17, f18, f19, rtz
csrrs x20, fflags, x0
add x20, x20, x15
binv x14, x16, x16
li x12, 2415919035
c.sd x13, 16(x12)
fle.d x17, f16, f16
csrrs x17, fflags, x0
sh2add x16, x15, x19
fmv.x.w x14, f20
csrrs x16, fflags, x0
slliw x18, x17, 17
srai x15, x17, 17
c.nop
bset x14, x16, x16
fmin.d f19, f17, f14
csrrs x17, fflags, x0
li x11, 2415919054
amominu.d.aqrl x13, x20, (x11)
fcvt.l.s x20, f20, rdn
csrrs x14, fflags, x0
fminm.s f20, f20, f18
csrrs x18, fflags, x0
fminm.s f14, f15, f15
csrrs x17, fflags, x0
fminm.s f18, f19, f14
csrrs x19, fflags, x0
and x18, x14, x20
fmaxm.d f15, f19, f14
csrrs x15, fflags, x0
li x9, 2415919035
lhu x19, 13(x9)
li x9, 2415919058
lb x16, 4(x9)
fcvt.l.s x14, f18, dyn
csrrs x13, fflags, x0
c.srli x14, 29
maxu x17, x19, x16
fcvt.w.s x15, f20, dyn
csrrs x18, fflags, x0
c.addi x13, -30
fround.s f18, f18, rdn
csrrs x18, fflags, x0
c.addiw x20, -25
max x15, x17, x16
orc.b x14, x16
fmv.x.d x15, f14
csrrs x16, fflags, x0
li x12, 2415919052
sd x15, 14(x12)
c.slli x20, 33
c.slli x20, 61
c.sub x15, x15
divu x17, x19, x20
li x10, 2415919063
lh x15, 4(x10)
fadd.s f19, f19, f17, dyn
csrrs x15, fflags, x0
c.add x15, x17
li x10, 2415919051
amomaxu.w.rl x13, x19, (x10)
slliw x15, x16, 11
ctzw x14, x15
mulw x16, x20, x16
fltq.d x13, f19, f16
csrrs x18, fflags, x0
li x2, 2415919042
c.lwsp x18, 0(sp)
fmv.w.x f15, x19
csrrs x18, fflags, x0
ori x16, x15, -480
fsgnjn.s f19, f17, f13
csrrs x17, fflags, x0
srl x14, x16, x18
li x12, 2415919054
amominu.w.rl x14, x13, (x12)
li x11, 2415919053
c.sd x15, 8(x11)
fdiv.d f19, f16, f20, rup
csrrs x18, fflags, x0
sh3add x14, x17, x13
orc.b x14, x15
bclr x16, x17, x13
fnmsub.d f13, f19, f19, f13, rup
csrrs x20, fflags, x0
c.sub x14, x14
sub x16, x20, x13
fsgnjn.s f20, f17, f18
csrrs x13, fflags, x0
li x8, 2415919061
amomaxu.d x14, x14, (x8)
fmsub.s f15, f15, f14, f16, dyn
csrrs x16, fflags, x0
li x12, 2415919036
amoand.d x13, x15, (x12)
feq.s x16, f18, f14
csrrs x13, fflags, x0
binv x18, x16, x19
cpop x19, x15
fsgnjx.d f18, f13, f19
csrrs x20, fflags, x0
li x8, 2415919046
amoor.d x18, x13, (x8)
c.or x15, x13
li x2, 2415919052
c.swsp x17, 4(sp)
sh3add x18, x13, x17
sra x17, x17, x19
bseti x20, x14, 25
c.addi16sp sp, 16
fmax.d f20, f18, f15
csrrs x17, fflags, x0
fmsub.s f14, f19, f19, f15, rdn
csrrs x14, fflags, x0
ctzw x20, x18
fcvt.l.s x15, f13, rne
csrrs x16, fflags, x0
fsgnjn.s f19, f20, f14
csrrs x20, fflags, x0
sra x13, x20, x17
fcvt.l.d x19, f16, dyn
csrrs x20, fflags, x0
max x14, x18, x18
c.lui x19, 0xa
remuw x20, x19, x19
c.sub x13, x14
binv x20, x13, x18
fround.d f14, f15, rup
csrrs x14, fflags, x0
srliw x19, x19, 29
fsub.d f17, f14, f16, rdn
csrrs x18, fflags, x0
sext.h x17, x14
fcvt.l.d x18, f14, rtz
csrrs x20, fflags, x0
fmsub.d f15, f20, f17, f19, rmm
csrrs x13, fflags, x0
li x12, 2415919037
sd x13, 9(x12)
fminm.d f20, f16, f16
csrrs x18, fflags, x0
csrrsi x20, mscratch, 10
c.li x13, -26
cpopw x15, x19
fmadd.s f15, f15, f15, f19, rdn
csrrs x16, fflags, x0
li x11, 2415919062
amomax.d.aqrl x15, x18, (x11)
fleq.d x19, f15, f19
csrrs x13, fflags, x0
mulw x13, x19, x15
fsgnjx.s f20, f19, f13
csrrs x18, fflags, x0
fdiv.d f16, f16, f18, rmm
csrrs x15, fflags, x0
fcvt.s.l f15, x13, rtz
csrrs x17, fflags, x0
flt.s x18, f17, f14
csrrs x13, fflags, x0
li x2, 2415919035
c.swsp x19, 12(sp)
sllw x20, x13, x15
li x8, 2415919063
c.lw x13, 4(x8)
li x2, 2415919042
c.swsp x15, 0(sp)
li x11, 2415919036
amomaxu.w.aqrl x20, x19, (x11)
fmul.s f14, f13, f17, dyn
csrrs x19, fflags, x0
fcvt.s.wu f20, x13, rdn
csrrs x20, fflags, x0
slliw x18, x17, 30
c.ebreak
li x8, 2415919045
amomax.d x19, x15, (x8)
fmadd.s f19, f14, f13, f17, rtz
csrrs x18, fflags, x0
fround.d f15, f16, rup
csrrs x14, fflags, x0
slt x14, x16, x20
li x17, 10623993809684683
csrrc x13, dscratch1, x17
remw x17, x17, x18
fmv.d.x f13, x18
csrrs x18, fflags, x0
li x11, 2415919044
amoadd.w.aq x19, x19, (x11)
addi x17, x20, -308
li x11, 2415919068
c.sw x13, 4(x11)
fsub.s f14, f19, f13, rdn
csrrs x15, fflags, x0
li x11, 2415919046
fsd f19, 9(x11)
csrrs x19, fflags, x0
li x2, 2415919067
c.lwsp x15, 4(sp)
minu x20, x18, x13
sh3add x16, x13, x13
or x18, x15, x14
c.slli x13, 48
fmadd.s f13, f16, f20, f14, dyn
csrrs x17, fflags, x0
li x10, 2415919049
amoxor.d.aq x20, x18, (x10)
flt.d x15, f14, f19
csrrs x13, fflags, x0
fence.i
fence.i
lui x18, 344064
xor x18, x15, x15
fle.s x15, f15, f20
csrrs x14, fflags, x0
remu x14, x17, x16
c.andi x14, 28
fadd.d f18, f18, f13, rmm
csrrs x15, fflags, x0
divuw x19, x20, x19
froundnx.s f13, f16, dyn
csrrs x13, fflags, x0
li x8, 2415919038
amoxor.w.aq x14, x16, (x8)
li x9, 2415919038
lwu x18, 11(x9)
li x9, 2415919071
lw x19, 5(x9)
c.li x15, -26
li x8, 2415919055
amoor.w.aq x18, x20, (x8)
fence.i
fcvt.s.d f19, f13, dyn
csrrs x20, fflags, x0
li x9, 2415919054
amomax.w.aqrl x14, x16, (x9)
li x8, 2415919052
amoadd.d.aqrl x18, x16, (x8)
fcvt.w.d x17, f19, dyn
csrrs x20, fflags, x0
divu x15, x16, x19
li x10, 2415919036
lhu x14, 12(x10)
fmax.s f18, f19, f17
csrrs x13, fflags, x0
c.sub x15, x14
bclri x20, x18, 9
sll x15, x18, x18
sh1add x15, x18, x18
c.addiw x14, -4
fcvt.lu.s x20, f17, rne
csrrs x13, fflags, x0
c.xor x13, x13
c.li x13, 29
addw x16, x15, x16
slt x16, x13, x13
mulhsu x14, x16, x13
c.addi16sp sp, 16
flt.d x13, f18, f17
csrrs x13, fflags, x0
li x12, 2415919039
lwu x20, 15(x12)
bclr x16, x16, x16
xori x19, x19, -332
sh1add x20, x20, x20
bset x18, x19, x16
feq.d x14, f15, f13
csrrs x16, fflags, x0
sraw x18, x20, x13
fmin.d f16, f20, f14
csrrs x16, fflags, x0
li x8, 2415919069
amomin.d.rl x20, x19, (x8)
fsub.d f13, f16, f15, rmm
csrrs x16, fflags, x0
fcvt.l.d x17, f16, rtz
csrrs x16, fflags, x0
fltq.d x17, f17, f20
csrrs x20, fflags, x0
fnmsub.s f16, f16, f15, f19, rne
csrrs x13, fflags, x0
li x9, 2415919041
lwu x19, 15(x9)
fsqrt.s f20, f19, rtz
csrrs x16, fflags, x0
fcvt.d.l f14, x14, rdn
csrrs x18, fflags, x0
fmv.x.w x20, f18
csrrs x16, fflags, x0
li x2, 2415919033
c.lwsp x14, 4(sp)
li x12, 2415919045
fld f13, 16(x12)
csrrs x13, fflags, x0
li x10, 2415919051
fsd f17, 14(x10)
csrrs x19, fflags, x0
li x9, 2415919041
fsw f15, 8(x9)
csrrs x14, fflags, x0
slli.uw x14, x17, 60
fdiv.s f15, f13, f17, dyn
csrrs x15, fflags, x0
mulw x16, x19, x13
fsub.s f17, f14, f14, rmm
csrrs x16, fflags, x0
sh3add x15, x13, x18
addiw x17, x20, -221
min x17, x16, x19
c.subw x15, x15
fcvt.wu.s x15, f19, rdn
csrrs x19, fflags, x0
fence iorw, iw
mulh x20, x17, x18
li x10, 2415919063
c.sd x14, 8(x10)
fsgnjx.d f15, f19, f13
csrrs x13, fflags, x0
froundnx.d f18, f18, dyn
csrrs x18, fflags, x0
fence.i
li x10, 2415919067
amomaxu.d x15, x13, (x10)
fcvt.l.d x15, f17, dyn
csrrs x14, fflags, x0
cpop x17, x15
c.or x15, x14
fle.d x14, f20, f16
csrrs x20, fflags, x0
li x10, 2415919051
flw f14, 0(x10)
csrrs x16, fflags, x0
li x10, 2415919052
amomaxu.d.aqrl x16, x17, (x10)
sh2add x13, x18, x17
c.ebreak
c.lui x17, 0x1e
lui x16, 823296
clz x15, x13
fdiv.d f16, f14, f14, dyn
csrrs x20, fflags, x0
fence.tso
bseti x19, x16, 30
mulw x15, x16, x13
li x8, 2415919040
sb x18, 5(x8)
fmv.x.w x15, f15
csrrs x16, fflags, x0
fence.i
fsqrt.s f14, f16, rne
csrrs x18, fflags, x0
li x11, 2415919063
amomaxu.w.rl x15, x18, (x11)
fmax.s f17, f13, f17
csrrs x18, fflags, x0
bclr x17, x20, x19
fsgnj.s f13, f16, f15
csrrs x13, fflags, x0
fence.i
li x9, 2415919066
amoadd.d.aq x16, x20, (x9)
fence io, io
fmadd.d f16, f17, f15, f15, dyn
csrrs x15, fflags, x0
li x11, 2415919033
amomax.w.aq x18, x16, (x11)
bclr x16, x13, x19
li x11, 2415919037
ld x14, 14(x11)
andi x16, x16, 1080
fminm.s f15, f20, f14
csrrs x17, fflags, x0
li x12, 2415919065
amomin.d.aqrl x20, x16, (x12)
li x11, 2415919060
amomaxu.d x16, x17, (x11)
max x18, x20, x16
c.srli x15, 48
li x2, 2415919060
c.lwsp x20, 8(sp)
andi x13, x15, 879
li x11, 2415919059
amoor.w.aq x18, x19, (x11)
fle.d x13, f17, f15
csrrs x13, fflags, x0
remu x18, x16, x20
fli.s f16, 0x1.0p-8
csrrs x20, fflags, x0
sext.b x13, x14
li x10, 2415919047
fsw f19, 10(x10)
csrrs x13, fflags, x0
li x9, 2415919053
lh x13, 3(x9)
li x12, 2415919065
c.lw x14, 4(x12)
li x8, 2415919063
c.sd x15, 16(x8)
fcvtmod.w.d x19, f20, rtz
csrrs x18, fflags, x0
fleq.s x20, f16, f18
csrrs x18, fflags, x0
mulh x20, x18, x14
sext.h x18, x20
fadd.d f19, f17, f19, rmm
csrrs x13, fflags, x0
sh1add.uw x16, x20, x16
fence.i
ctzw x20, x16
li x10, 2415919040
flw f17, 12(x10)
csrrs x19, fflags, x0
sext.h x14, x15
fdiv.s f15, f20, f14, rup
csrrs x14, fflags, x0
fsgnj.s f14, f15, f14
csrrs x17, fflags, x0
fnmsub.d f18, f20, f20, f17, dyn
csrrs x18, fflags, x0
fcvt.d.wu f18, x20
csrrs x19, fflags, x0
fmul.s f20, f16, f18, dyn
csrrs x16, fflags, x0
fnmsub.d f16, f18, f13, f15, rmm
csrrs x14, fflags, x0
max x14, x18, x17
fsgnjx.d f20, f14, f16
csrrs x17, fflags, x0
srli x13, x18, 48
li x8, 2415919053
amominu.w.aqrl x14, x14, (x8)
li x11, 2415919048
sw x20, 14(x11)
fmv.w.x f17, x17
csrrs x18, fflags, x0
bseti x13, x19, 6
li x11, 2415919044
lbu x17, 3(x11)
li x2, 2415919053
c.swsp x14, 16(sp)
fence.i
slliw x18, x17, 21
fleq.s x13, f16, f15
csrrs x15, fflags, x0
li x10, 2415919056
sw x20, 5(x10)
flt.s x19, f18, f16
csrrs x16, fflags, x0
fcvt.s.d f13, f13, rne
csrrs x17, fflags, x0
fence.i
li x8, 2415919043
lh x15, 9(x8)
csrrsi x18, dpc, 23
fmul.s f18, f14, f17, dyn
csrrs x20, fflags, x0
fcvt.l.d x20, f19, dyn
csrrs x16, fflags, x0
fcvt.d.lu f19, x18, rup
csrrs x14, fflags, x0
li x11, 2415919032
amoor.d.rl x13, x17, (x11)
lui x15, 532480
addi x15, x18, 1859
sh3add x20, x17, x19
addiw x18, x20, 1589
xori x13, x14, 154
ori x17, x16, -1756
li x12, 2415919071
amominu.d x13, x19, (x12)
sext.b x16, x18
mulhsu x15, x15, x15
mulw x14, x17, x20
fcvt.w.s x16, f19, rtz
csrrs x17, fflags, x0
srli x14, x17, 12
sh2add x19, x20, x19
fcvtmod.w.d x18, f20, rtz
csrrs x17, fflags, x0
fcvt.s.l f18, x13, dyn
csrrs x13, fflags, x0
fnmsub.s f15, f18, f14, f20, dyn
csrrs x18, fflags, x0
li x8, 2415919057
sd x17, 6(x8)
fcvt.l.s x16, f18, dyn
csrrs x16, fflags, x0
fmv.x.w x18, f15
csrrs x17, fflags, x0
fcvt.d.lu f19, x17, dyn
csrrs x19, fflags, x0
fleq.s x13, f20, f13
csrrs x13, fflags, x0
slti x18, x13, 1890
remuw x18, x13, x13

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