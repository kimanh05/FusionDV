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
li x13, 0xcfa6b2afe5c92a93
li x14, 0xb495885624fce630
li x15, 0x3c948a41b8aeff5e
li x16, 0xcbb46169378fa2f1
li x17, 0x2cd4c4825afad59d
li x18, 0x56b62078920c5fdc
li x19, 0xbb0a1806d93c5966
li x20, 0x82703679ab69e195
li x8, 0xe5a55bf0b6e6ee3a
fmv.d.x f13, x8
li x8, 0x606a609729e6352e
fmv.d.x f14, x8
li x8, 0xe41e319d7de4386
fmv.d.x f15, x8
li x8, 0x15cb668636acec92
fmv.d.x f16, x8
li x8, 0x97e40f9be22d8217
fmv.d.x f17, x8
li x8, 0xbd8cdbd3e77d2076
fmv.d.x f18, x8
li x8, 0xdd04ca53777cf67e
fmv.d.x f19, x8
li x8, 0x3ac2f486e8c5c68f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbede709e7d98118e
sd x10, 0(x9)
li x10, 0x992efcc4378297a6
sd x10, 8(x9)
li x10, 0x70a628d040957c7b
sd x10, 16(x9)
li x10, 0xf57f3630b029dbcc
sd x10, 24(x9)
li x10, 0xd65e95430898a34c
sd x10, 32(x9)
li x10, 0x4d5b3504f0679878
sd x10, 40(x9)
li x10, 0xf9d1b503f6ebc161
sd x10, 48(x9)
li x10, 0x76bd2304b16f619
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmadd.s f17, f14, f17, f20, rdn
csrrs x20, fflags, x0
fence.i
fence.i
fence.i
cpopw x17, x18
sext.b x17, x19
fle.s x14, f17, f20
csrrs x17, fflags, x0
fsgnj.d f18, f13, f14
csrrs x13, fflags, x0
fltq.d x14, f15, f19
csrrs x13, fflags, x0
add.uw x18, x15, x15
fnmadd.d f14, f20, f16, f20, rne
csrrs x15, fflags, x0
divuw x20, x16, x20
mul x14, x20, x16
fence.tso
srli x13, x14, 3
sraw x17, x16, x18
fmaxm.d f13, f18, f13
csrrs x16, fflags, x0
xor x19, x19, x19
li x2, 2415919037
c.sdsp x17, 8(sp)
li x11, 2415919067
amomin.d.aq x20, x15, (x11)
li x11, 2415919058
c.ld x15, 16(x11)
rem x16, x20, x19
li x9, 2415919060
sb x15, 0(x9)
c.addi16sp sp, 16
fence.i
sra x18, x16, x17
sllw x16, x14, x20
ori x15, x15, -482
fmin.s f17, f16, f16
csrrs x16, fflags, x0
mulhu x16, x17, x18
minu x20, x13, x13
fminm.s f15, f19, f20
csrrs x16, fflags, x0
flt.d x17, f14, f14
csrrs x16, fflags, x0
and x19, x16, x16
fle.s x13, f18, f13
csrrs x15, fflags, x0
addiw x16, x19, 1637
li x8, 2415919061
sh x16, 16(x8)
c.xor x14, x13
fcvt.d.s f13, f13
csrrs x20, fflags, x0
clzw x16, x15
mulw x14, x19, x20
bset x19, x13, x14
add.uw x15, x17, x18
slliw x14, x16, 24
fsub.s f13, f14, f18, dyn
csrrs x13, fflags, x0
fmul.d f19, f13, f13, rmm
csrrs x20, fflags, x0
fcvt.l.s x17, f17, rtz
csrrs x14, fflags, x0
slli.uw x19, x17, 45
sltu x13, x17, x15
li x11, 2415919071
amoswap.d x13, x15, (x11)
li x9, 2415919033
amoswap.d.aqrl x16, x18, (x9)
fsub.s f19, f13, f16, rmm
csrrs x14, fflags, x0
sh2add.uw x18, x16, x19
max x19, x17, x15
sh2add x16, x17, x19
fcvt.wu.s x16, f19, rup
csrrs x14, fflags, x0
li x9, 2415919037
amoor.w x17, x15, (x9)
mulhu x20, x18, x17
fsgnj.s f20, f15, f18
csrrs x13, fflags, x0
fence.i
sll x18, x19, x19
c.srai x13, 51
remuw x19, x16, x15
clz x15, x15
li x2, 2415919037
c.lwsp x20, 0(sp)
binv x17, x15, x13
li x8, 2415919040
fsw f14, 0(x8)
csrrs x16, fflags, x0
rem x13, x20, x13
fsgnj.s f14, f17, f14
csrrs x20, fflags, x0
fround.s f20, f20, rdn
csrrs x15, fflags, x0
xor x19, x19, x20
fcvt.d.l f14, x17, rup
csrrs x17, fflags, x0
bset x19, x20, x19
li x10, 2415919034
ld x20, 15(x10)
li x9, 2415919043
sw x19, 13(x9)
bclri x19, x18, 23
srai x15, x18, 31
addi x14, x17, 307
bclri x18, x20, 21
fmsub.d f17, f17, f15, f14, rdn
csrrs x14, fflags, x0
xor x16, x14, x15
li x12, 2415919038
amomax.d.aq x18, x17, (x12)
fcvt.s.w f14, x18, rne
csrrs x19, fflags, x0
froundnx.d f19, f14, dyn
csrrs x16, fflags, x0
fround.s f15, f18, dyn
csrrs x19, fflags, x0
fadd.d f14, f14, f20, dyn
csrrs x14, fflags, x0
fmul.d f17, f19, f17, dyn
csrrs x14, fflags, x0
fmv.x.d x19, f18
csrrs x20, fflags, x0
fmv.d.x f18, x16
csrrs x20, fflags, x0
fmadd.s f20, f13, f20, f15, dyn
csrrs x16, fflags, x0
fmadd.s f19, f14, f19, f16, rtz
csrrs x13, fflags, x0
fsub.d f19, f15, f18, dyn
csrrs x15, fflags, x0
fsgnj.d f19, f17, f20
csrrs x18, fflags, x0
fence.i
fsgnjx.d f18, f18, f15
csrrs x16, fflags, x0
div x15, x17, x19
fcvt.d.s f13, f16
csrrs x16, fflags, x0
fltq.s x20, f15, f16
csrrs x20, fflags, x0
zext.h x18, x15
li x15, 7706382927464228401
csrrc x17, mscratch, x15
rem x15, x16, x13
c.subw x13, x13
li x9, 2415919043
c.lw x14, 8(x9)
sub x14, x14, x13
fmaxm.d f13, f15, f20
csrrs x16, fflags, x0
addw x13, x15, x18
fmadd.s f17, f15, f13, f15, rtz
csrrs x19, fflags, x0
addw x15, x14, x19
fcvt.l.d x16, f19, dyn
csrrs x15, fflags, x0
fadd.s f18, f19, f13, rtz
csrrs x14, fflags, x0
c.mv x16, x19
li x12, 2415919036
amomaxu.w.rl x13, x18, (x12)
fnmsub.d f13, f13, f18, f17, dyn
csrrs x15, fflags, x0
li x12, 2415919041
fsd f18, 13(x12)
csrrs x14, fflags, x0
sll x14, x18, x19
c.mv x19, x13
fmaxm.d f16, f18, f14
csrrs x16, fflags, x0
li x12, 2415919044
amomaxu.w x19, x18, (x12)
li x10, 2415919072
amomaxu.d.aqrl x20, x18, (x10)
fmv.d.x f17, x16
csrrs x20, fflags, x0
fmadd.d f20, f20, f13, f20, rne
csrrs x13, fflags, x0
fmadd.d f20, f18, f17, f14, rdn
csrrs x17, fflags, x0
bclri x20, x16, 47
sh3add x13, x19, x19
li x12, 2415919057
fsw f13, 12(x12)
csrrs x13, fflags, x0
fround.s f16, f20, rtz
csrrs x17, fflags, x0
c.sub x15, x13
slliw x18, x15, 5
li x2, 2415919062
c.lwsp x19, 0(sp)
c.ebreak
li x8, 2415919059
amominu.w.aqrl x16, x16, (x8)
fsgnj.s f15, f19, f15
csrrs x16, fflags, x0
add.uw x20, x17, x13
fcvt.lu.s x19, f15, rdn
csrrs x19, fflags, x0
li x12, 2415919066
amoand.w.aq x20, x15, (x12)
fcvt.w.d x18, f16, dyn
csrrs x13, fflags, x0
rem x15, x13, x20
min x16, x19, x15
remw x15, x13, x14
fminm.d f14, f13, f20
csrrs x19, fflags, x0
fmsub.d f15, f14, f20, f14, rmm
csrrs x13, fflags, x0
li x11, 2415919071
lb x13, 2(x11)
srl x15, x18, x14
c.srli x13, 33
lui x20, 794624
min x14, x17, x18
c.addiw x17, -5
fli.d f14, 0.875
csrrs x20, fflags, x0
fmv.d.x f18, x16
csrrs x17, fflags, x0
li x11, 2415919065
lb x13, 3(x11)
li x10, 2415919043
amomaxu.d x17, x16, (x10)
srai x19, x15, 23
remw x20, x14, x15
sltiu x17, x20, -1106
c.mv x16, x20
xor x20, x15, x17
fence.i
sltu x14, x18, x20
li x12, 2415919049
amoor.w.aqrl x19, x15, (x12)
fcvt.lu.d x15, f18, rne
csrrs x18, fflags, x0
fmaxm.s f19, f17, f17
csrrs x14, fflags, x0
fdiv.s f19, f20, f14, rdn
csrrs x15, fflags, x0
fence.tso
c.andi x14, -10
c.add x20, x17
orc.b x14, x19
fmadd.s f17, f18, f14, f17, dyn
csrrs x18, fflags, x0
remu x16, x17, x19
min x14, x14, x19
fcvt.wu.d x14, f16, rup
csrrs x18, fflags, x0
li x11, 2415919042
amoor.w.aqrl x18, x19, (x11)
fcvt.lu.d x15, f18, dyn
csrrs x17, fflags, x0
fence.i
sh1add x13, x14, x16
slliw x16, x20, 15
fcvt.l.d x20, f16, dyn
csrrs x19, fflags, x0
froundnx.s f14, f14, rne
csrrs x20, fflags, x0
add.uw x15, x16, x16
li x9, 2415919063
lb x19, 7(x9)
fence.i
c.srai x15, 49
divw x14, x18, x14
fcvt.lu.s x14, f19, rup
csrrs x20, fflags, x0
c.addi16sp sp, 16
fsub.s f17, f16, f18, rmm
csrrs x17, fflags, x0
c.li x18, 27
li x11, 2415919036
amomaxu.w x19, x17, (x11)
li x2, 2415919042
c.ldsp x19, 0(sp)
sh2add.uw x16, x14, x18
fsgnj.s f14, f14, f18
csrrs x20, fflags, x0
sh2add x13, x15, x15
fsgnjx.d f13, f19, f15
csrrs x15, fflags, x0
fdiv.s f18, f13, f13, rne
csrrs x19, fflags, x0
fsgnjx.d f16, f20, f20
csrrs x18, fflags, x0
srliw x17, x14, 7
fmv.d.x f13, x18
csrrs x20, fflags, x0
li x10, 2415919043
c.sw x14, 8(x10)
fsgnjx.d f17, f18, f13
csrrs x13, fflags, x0
c.li x19, 5
c.addi x17, 25
slli x14, x14, 21
c.addw x13, x15
bclri x13, x19, 38
fcvt.lu.s x18, f17, rtz
csrrs x18, fflags, x0
li x9, 2415919051
amoor.d.aqrl x17, x13, (x9)
fsgnjn.s f15, f20, f15
csrrs x14, fflags, x0
fcvt.wu.s x14, f17, dyn
csrrs x20, fflags, x0
fcvt.d.w f16, x18
csrrs x13, fflags, x0
li x8, 2415919047
lh x15, 11(x8)
sh1add x14, x14, x15
addi x17, x18, 754
srli x15, x16, 44
mulhsu x16, x19, x18
and x17, x14, x20
clz x15, x14
fcvt.wu.d x17, f14, dyn
csrrs x13, fflags, x0
divuw x14, x16, x19
fleq.s x14, f13, f13
csrrs x20, fflags, x0
c.subw x14, x15
fmsub.d f19, f17, f15, f19, rdn
csrrs x20, fflags, x0
fmv.w.x f16, x13
csrrs x17, fflags, x0
li x10, 2415919069
fsw f18, 14(x10)
csrrs x14, fflags, x0
add.uw x16, x18, x19
xori x19, x13, 1935
srl x17, x14, x16
fsgnjn.s f13, f13, f17
csrrs x16, fflags, x0
fnmsub.s f19, f17, f13, f16, rne
csrrs x17, fflags, x0
ori x17, x13, -451
fcvt.l.d x14, f18, rtz
csrrs x13, fflags, x0
sltiu x17, x18, 1602
slli.uw x16, x18, 55
fence.i
li x8, 2415919070
amoswap.w.aq x20, x17, (x8)
clz x15, x14
fsgnjn.s f18, f14, f20
csrrs x15, fflags, x0
cpopw x19, x19
c.srli x14, 28
li x8, 2415919050
sd x14, 15(x8)
li x2, 2415919046
c.lwsp x13, 12(sp)
li x9, 2415919059
sw x14, 4(x9)
li x9, 2415919037
amoand.d.rl x20, x20, (x9)
fmaxm.s f17, f16, f13
csrrs x14, fflags, x0
divw x16, x19, x20
li x12, 2415919057
fld f13, 7(x12)
csrrs x14, fflags, x0
fmul.s f14, f18, f14, rmm
csrrs x15, fflags, x0
c.or x15, x15
li x10, 2415919034
sw x19, 9(x10)
c.ebreak
li x9, 2415919050
lwu x20, 4(x9)
li x10, 2415919039
flw f19, 6(x10)
csrrs x20, fflags, x0
li x8, 2415919038
c.sd x14, 8(x8)
fsgnj.d f18, f18, f14
csrrs x13, fflags, x0
li x8, 2415919046
amominu.w.aq x16, x18, (x8)
xor x14, x15, x13
li x10, 2415919065
sw x14, 11(x10)
c.subw x13, x14
divu x20, x18, x16
sraw x19, x18, x18
fmin.d f14, f18, f19
csrrs x17, fflags, x0
li x12, 2415919063
amominu.d.rl x15, x17, (x12)
fround.d f20, f17, rdn
csrrs x18, fflags, x0
sraiw x16, x20, 29
c.andi x14, -16
fmv.w.x f15, x13
csrrs x13, fflags, x0
c.srai x13, 26
fleq.d x18, f19, f15
csrrs x20, fflags, x0
fnmadd.d f16, f18, f16, f19, rup
csrrs x20, fflags, x0
fcvt.s.wu f19, x19, dyn
csrrs x13, fflags, x0
li x10, 2415919040
flw f16, 13(x10)
csrrs x20, fflags, x0
sh2add x13, x13, x16
clzw x17, x16
li x10, 2415919041
lwu x18, 9(x10)
slli x14, x17, 28
li x2, 2415919039
c.sdsp x18, 8(sp)
and x13, x15, x13
or x16, x19, x19
fsqrt.d f15, f15, rup
csrrs x17, fflags, x0
sext.h x14, x16
fcvt.wu.d x14, f16, rmm
csrrs x18, fflags, x0
srai x18, x19, 1
c.ebreak
flt.d x20, f18, f20
csrrs x15, fflags, x0
addi x19, x13, 1241
bset x17, x18, x20
add x17, x18, x16
c.lui x17, 0xa
bset x13, x15, x19
c.xor x15, x15
fsqrt.d f14, f18, rtz
csrrs x20, fflags, x0
li x10, 2415919053
amoxor.d.aq x14, x18, (x10)
binvi x15, x16, 0
fmaxm.s f16, f15, f14
csrrs x15, fflags, x0
xor x17, x17, x20
li x12, 2415919033
sb x20, 11(x12)
li x9, 2415919032
amoadd.w.aq x13, x19, (x9)
fsgnjx.s f20, f18, f18
csrrs x13, fflags, x0
mulh x18, x20, x13
fsgnjx.d f13, f15, f15
csrrs x16, fflags, x0
sll x14, x13, x20
li x10, 2415919072
amominu.d.aqrl x13, x14, (x10)
li x8, 2415919057
lb x13, 16(x8)
fmax.s f20, f13, f18
csrrs x17, fflags, x0
sltu x20, x16, x18
li x9, 2415919043
amomin.d.aqrl x14, x20, (x9)
c.addi16sp sp, 16
divuw x13, x18, x19
clz x14, x15
c.lui x15, 0xffffe
li x2, 2415919072
c.sdsp x13, 8(sp)
mulhsu x18, x20, x15
fsqrt.d f15, f15, rup
csrrs x20, fflags, x0
c.addw x14, x13
remw x18, x19, x14
fcvt.s.w f14, x16, rmm
csrrs x15, fflags, x0
li x10, 2415919051
sb x20, 16(x10)
fleq.s x18, f19, f20
csrrs x17, fflags, x0
fminm.d f20, f15, f20
csrrs x14, fflags, x0
c.andi x14, -25
sh1add x18, x18, x20
sh1add.uw x20, x17, x15
fnmadd.s f20, f17, f20, f14, rtz
csrrs x19, fflags, x0
sraw x20, x16, x19
srl x20, x13, x15
c.sub x14, x15
sraiw x15, x19, 28
fsgnjx.s f15, f17, f16
csrrs x18, fflags, x0
c.srai x13, 13
srlw x16, x15, x18
divu x19, x17, x17
divw x15, x16, x17
li x10, 2415919047
amomin.w.aq x14, x19, (x10)
c.and x15, x14
fmul.d f13, f16, f13, rmm
csrrs x13, fflags, x0
li x9, 2415919055
amominu.d x14, x15, (x9)
fcvt.d.wu f20, x19
csrrs x15, fflags, x0
srlw x17, x19, x17
fmin.d f15, f19, f19
csrrs x14, fflags, x0
fcvt.s.lu f14, x14, rmm
csrrs x15, fflags, x0
li x8, 2415919058
fsw f17, 14(x8)
csrrs x18, fflags, x0
li x9, 2415919066
lh x13, 16(x9)
li x10, 2415919068
amomin.w x14, x16, (x10)
c.xor x13, x14
fmsub.s f14, f13, f17, f17, dyn
csrrs x17, fflags, x0
minu x18, x14, x20
froundnx.s f15, f15, dyn
csrrs x18, fflags, x0
fcvt.s.w f14, x20, rmm
csrrs x19, fflags, x0
bexti x14, x20, 13
fsgnjx.s f20, f13, f14
csrrs x19, fflags, x0
fmadd.s f18, f18, f14, f16, dyn
csrrs x15, fflags, x0
remw x19, x20, x17
c.lui x14, 0xd
fsgnjx.d f14, f19, f17
csrrs x13, fflags, x0
fcvt.d.lu f17, x14, dyn
csrrs x13, fflags, x0
feq.d x15, f13, f16
csrrs x17, fflags, x0
fmv.x.d x18, f16
csrrs x14, fflags, x0
and x14, x17, x20
minu x19, x13, x19
fdiv.d f15, f18, f16, rmm
csrrs x18, fflags, x0
fcvt.d.s f17, f19
csrrs x16, fflags, x0
binv x16, x14, x16
zext.h x18, x19
c.subw x14, x14
ctz x14, x15
bclr x18, x20, x17
li x10, 2415919042
amominu.w.aq x17, x16, (x10)
fcvt.w.s x20, f13, rmm
csrrs x14, fflags, x0
c.srli x13, 44
addi x14, x20, 1773
divw x17, x13, x15
clzw x15, x18
fsgnj.s f15, f17, f14
csrrs x13, fflags, x0
addw x13, x13, x20
divw x20, x20, x13
li x10, 2415919043
ld x20, 0(x10)
li x12, 2415919032
amoxor.d.aq x15, x18, (x12)
fli.s f20, 0.25
csrrs x17, fflags, x0
fsgnjn.s f17, f14, f16
csrrs x15, fflags, x0
fcvt.s.lu f17, x17, rmm
csrrs x17, fflags, x0
li x9, 2415919062
amoadd.w.rl x17, x14, (x9)
c.slli x14, 2
fli.d f17, 0.4375
csrrs x13, fflags, x0
ctzw x15, x20
srai x20, x16, 20
fence.i
li x12, 2415919051
amomax.w.aqrl x15, x15, (x12)
sraiw x20, x14, 23
li x8, 2415919059
lbu x13, 13(x8)
c.ebreak
fsgnjn.d f14, f17, f15
csrrs x20, fflags, x0
andi x18, x20, 1159
cpop x19, x16
fcvt.s.wu f15, x14, dyn
csrrs x15, fflags, x0
bext x17, x13, x19
fence irw, or
ori x14, x13, 609
sext.b x16, x17
c.or x15, x14
clzw x13, x17
fsgnjn.d f20, f13, f16
csrrs x19, fflags, x0
ctzw x16, x19
bset x15, x16, x14
and x14, x20, x14
froundnx.d f16, f17, rne
csrrs x14, fflags, x0
fmax.s f17, f19, f13
csrrs x13, fflags, x0
fence.i
fence.i
li x8, 2415919052
lw x17, 12(x8)
srliw x16, x20, 15
li x11, 2415919066
c.lw x13, 8(x11)
li x2, 2415919043
c.lwsp x13, 12(sp)
li x11, 2415919050
amominu.d.aq x19, x13, (x11)
c.or x13, x13
li x11, 2415919054
amoxor.w x20, x18, (x11)
fmv.x.d x18, f19
csrrs x14, fflags, x0
li x2, 2415919057
c.ldsp x13, 16(sp)
li x8, 2415919061
lbu x15, 7(x8)
li x12, 2415919072
c.sd x15, 8(x12)
fcvt.l.s x17, f13, dyn
csrrs x16, fflags, x0
clzw x15, x19
fsgnj.s f18, f20, f14
csrrs x17, fflags, x0
li x10, 2415919040
amomin.d x17, x13, (x10)
li x12, 2415919045
lh x15, 1(x12)
li x11, 2415919070
amoadd.w x13, x15, (x11)
li x11, 2415919042
lbu x20, 14(x11)
cpopw x13, x16
fcvt.d.s f14, f16
csrrs x16, fflags, x0
fnmsub.d f19, f14, f19, f13, dyn
csrrs x20, fflags, x0
li x8, 2415919037
amomaxu.d.aqrl x19, x20, (x8)
fminm.d f19, f18, f17
csrrs x13, fflags, x0
ctzw x20, x14
fence.i
cpop x14, x19
fnmadd.s f20, f13, f17, f17, dyn
csrrs x14, fflags, x0
and x14, x18, x19
fnmadd.d f20, f14, f14, f16, rne
csrrs x14, fflags, x0
fsgnj.s f19, f15, f13
csrrs x16, fflags, x0
fcvt.s.wu f14, x20, dyn
csrrs x18, fflags, x0
li x8, 2415919048
c.sd x15, 16(x8)
slli.uw x18, x14, 22
fsub.d f15, f19, f19, rup
csrrs x13, fflags, x0
fcvt.l.s x15, f19, dyn
csrrs x14, fflags, x0
bclri x19, x13, 23
fcvt.d.s f15, f14
csrrs x20, fflags, x0
c.li x19, 16
divw x17, x19, x14
fmadd.d f18, f15, f17, f18, rmm
csrrs x16, fflags, x0
li x8, 2415919033
amomax.d.aq x20, x13, (x8)
sra x20, x14, x17
fence.i
li x10, 2415919062
lbu x19, 6(x10)
c.xor x14, x14
fmax.d f13, f17, f14
csrrs x20, fflags, x0
c.lui x18, 0xffffc
sh3add x14, x19, x20
addw x15, x16, x20
fence.i
zext.h x20, x13
sh2add x16, x14, x20
fmadd.s f16, f20, f20, f17, rdn
csrrs x17, fflags, x0
ori x19, x18, 1389
c.addi x18, 31
c.lui x19, 0xffff7
ctz x15, x15
fence.i
c.or x15, x14
c.ebreak
addiw x18, x15, -1353
srlw x18, x19, x19
fcvt.w.s x15, f18, dyn
csrrs x20, fflags, x0
li x2, 2415919038
c.lwsp x15, 0(sp)
fsqrt.s f14, f16, rdn
csrrs x13, fflags, x0
c.srli x14, 50
fcvt.l.d x19, f19, rne
csrrs x20, fflags, x0
fcvt.w.s x13, f16, rmm
csrrs x14, fflags, x0
binv x20, x14, x15
fclass.s x13, f15
csrrs x17, fflags, x0
addw x20, x15, x19
xori x14, x15, -539
fcvt.s.w f17, x13, rmm
csrrs x18, fflags, x0
c.ebreak
sraiw x19, x18, 14
fround.d f17, f15, dyn
csrrs x14, fflags, x0
fsub.s f15, f17, f14, rup
csrrs x14, fflags, x0
fmsub.s f16, f19, f17, f19, dyn
csrrs x15, fflags, x0
rem x16, x14, x18
fli.d f16, 128.0
csrrs x14, fflags, x0
li x10, 2415919068
amoand.w.aq x14, x20, (x10)
divu x20, x15, x17
remuw x16, x15, x18
bset x13, x19, x15
li x8, 2415919064
lh x18, 2(x8)
fmadd.d f17, f19, f14, f19, dyn
csrrs x20, fflags, x0
flt.d x20, f17, f18
csrrs x14, fflags, x0
orc.b x19, x13
bexti x16, x20, 4
fltq.s x20, f14, f13
csrrs x13, fflags, x0
c.andi x14, -10
fcvt.s.l f14, x17, rmm
csrrs x20, fflags, x0
sh2add x18, x13, x16
mul x14, x19, x15
li x12, 2415919038
lh x17, 15(x12)
c.ebreak
fleq.d x19, f20, f16
csrrs x20, fflags, x0
li x10, 2415919070
c.sd x13, 16(x10)
div x18, x19, x18
divu x19, x15, x15
c.and x14, x15
fmv.d.x f17, x18
csrrs x14, fflags, x0
fmv.w.x f15, x20
csrrs x18, fflags, x0
fcvtmod.w.d x15, f14, rtz
csrrs x17, fflags, x0
li x10, 2415919042
amomax.d.rl x16, x16, (x10)
fcvt.s.lu f16, x17, dyn
csrrs x17, fflags, x0
flt.d x16, f15, f16
csrrs x20, fflags, x0
cpop x20, x20
li x11, 2415919059
amomin.w.aq x18, x14, (x11)
addw x16, x20, x18
fcvt.d.s f16, f19
csrrs x13, fflags, x0
fsgnj.s f13, f20, f16
csrrs x20, fflags, x0
ctzw x17, x17
li x9, 2415919046
amominu.d x19, x14, (x9)
fcvt.lu.d x20, f13, rtz
csrrs x20, fflags, x0
fsub.s f17, f16, f17, dyn
csrrs x18, fflags, x0
remw x14, x15, x14
li x8, 2415919064
amomaxu.d.aqrl x17, x20, (x8)
fcvt.wu.d x15, f14, rtz
csrrs x15, fflags, x0
c.slli x20, 50
slli x19, x20, 37
fle.s x18, f20, f18
csrrs x17, fflags, x0
bext x16, x20, x16
li x11, 2415919047
amominu.d.rl x14, x13, (x11)
bseti x13, x18, 61
li x8, 2415919070
amoswap.w.aqrl x19, x16, (x8)
fcvt.d.wu f20, x20
csrrs x15, fflags, x0
li x11, 2415919042
sh x18, 9(x11)
fcvt.lu.d x20, f19, dyn
csrrs x15, fflags, x0
fmaxm.d f14, f20, f19
csrrs x16, fflags, x0
li x9, 2415919053
amoand.w.aqrl x18, x14, (x9)
add x13, x18, x13
froundnx.d f15, f20, rmm
csrrs x14, fflags, x0
fsub.d f19, f18, f19, rup
csrrs x18, fflags, x0
sraiw x14, x14, 23
c.andi x13, -10
divw x19, x16, x13
fcvt.s.d f15, f20, rne
csrrs x13, fflags, x0
div x19, x16, x17
feq.s x13, f20, f16
csrrs x16, fflags, x0
c.addiw x13, -2
li x2, 2415919038
c.swsp x15, 4(sp)
fleq.d x14, f18, f20
csrrs x19, fflags, x0
fmin.s f18, f17, f16
csrrs x17, fflags, x0
fence ir, io
srli x14, x16, 3
fsgnj.d f17, f16, f14
csrrs x14, fflags, x0
fmaxm.s f17, f20, f15
csrrs x13, fflags, x0
fmv.x.d x20, f18
csrrs x13, fflags, x0
fcvt.lu.d x13, f14, rmm
csrrs x18, fflags, x0
clzw x16, x16
flt.d x19, f18, f20
csrrs x13, fflags, x0
ori x18, x18, -602
fmin.d f20, f19, f17
csrrs x16, fflags, x0
srliw x18, x19, 15
fsgnjn.s f14, f17, f14
csrrs x14, fflags, x0
fsub.d f13, f18, f19, rdn
csrrs x18, fflags, x0
fsqrt.d f13, f14, rup
csrrs x13, fflags, x0
orc.b x14, x16
fmsub.d f14, f16, f19, f16, rmm
csrrs x15, fflags, x0
fsgnjx.d f14, f20, f15
csrrs x19, fflags, x0
bseti x14, x17, 28
fcvt.s.wu f16, x17, rtz
csrrs x15, fflags, x0
slliw x13, x16, 29
fsub.d f19, f15, f17, rup
csrrs x20, fflags, x0
li x10, 2415919033
lh x17, 7(x10)
c.or x15, x15
li x11, 2415919063
c.sd x15, 0(x11)
li x10, 2415919036
fsw f15, 12(x10)
csrrs x16, fflags, x0
sh2add x16, x14, x18
li x10, 2415919036
c.ld x15, 0(x10)
add.uw x17, x18, x16
bset x17, x14, x14
fltq.d x19, f13, f18
csrrs x13, fflags, x0
li x19, 3740913022757902984
csrrw x19, time, x19
fleq.s x18, f17, f19
csrrs x15, fflags, x0
fcvt.d.w f17, x17
csrrs x15, fflags, x0
fround.s f19, f15, rdn
csrrs x16, fflags, x0
sub x13, x13, x15
fsqrt.d f13, f19, rtz
csrrs x17, fflags, x0
li x12, 2415919043
lw x13, 13(x12)
fdiv.s f14, f19, f20, rup
csrrs x18, fflags, x0
fdiv.s f19, f17, f13, rup
csrrs x15, fflags, x0
li x9, 2415919056
amoadd.w x19, x19, (x9)
fence.i
sh3add.uw x16, x16, x17
fcvt.s.lu f17, x15, rtz
csrrs x19, fflags, x0
li x8, 2415919041
amoxor.d x15, x20, (x8)
li x9, 2415919038
lw x18, 0(x9)
fsgnj.d f16, f20, f20
csrrs x15, fflags, x0
fltq.d x17, f20, f19
csrrs x20, fflags, x0
flt.s x17, f17, f13
csrrs x14, fflags, x0
maxu x19, x17, x13
c.or x15, x14
fnmadd.s f13, f20, f14, f15, rne
csrrs x16, fflags, x0
li x9, 2415919032
amoor.d.aqrl x14, x13, (x9)
fnmadd.d f16, f14, f20, f19, rup
csrrs x20, fflags, x0
c.add x19, x18
fnmadd.d f15, f18, f18, f20, dyn
csrrs x18, fflags, x0
fence.i
fcvt.d.s f17, f18
csrrs x13, fflags, x0
li x12, 2415919068
flw f17, 8(x12)
csrrs x20, fflags, x0
li x10, 2415919069
c.lw x15, 0(x10)
fmv.d.x f14, x13
csrrs x18, fflags, x0
li x2, 2415919062
c.ldsp x18, 8(sp)
srlw x15, x17, x18
li x8, 2415919071
amoxor.d.rl x15, x19, (x8)
fadd.s f18, f15, f16, rtz
csrrs x18, fflags, x0
li x11, 2415919051
amomin.d.rl x17, x17, (x11)
li x9, 2415919034
amoswap.w x16, x14, (x9)
slti x16, x17, -1576
zext.h x13, x15
fclass.s x20, f20
csrrs x20, fflags, x0
fence.tso
li x8, 2415919044
amominu.d.rl x16, x16, (x8)
li x9, 2415919055
amomax.d.rl x13, x16, (x9)
c.or x15, x14
fcvt.l.s x19, f15, dyn
csrrs x18, fflags, x0
fclass.s x16, f16
csrrs x19, fflags, x0
csrrci x19, frm, 16
fcvt.lu.d x13, f16, rup
csrrs x13, fflags, x0
li x10, 2415919043
amoswap.w.aq x15, x17, (x10)
fminm.s f19, f20, f20
csrrs x20, fflags, x0
li x9, 2415919034
ld x20, 16(x9)
ctzw x17, x16
li x12, 2415919044
fld f18, 0(x12)
csrrs x15, fflags, x0
li x12, 2415919063
lhu x13, 6(x12)
fence.i
mulhu x19, x18, x14
bclri x17, x18, 20
cpop x17, x18
li x8, 2415919058
lw x19, 4(x8)
sraw x15, x13, x19
li x11, 2415919045
sh x18, 13(x11)
li x12, 2415919055
amoswap.w.rl x15, x20, (x12)
fcvt.l.d x19, f20, rup
csrrs x16, fflags, x0
fcvt.d.wu f19, x17
csrrs x19, fflags, x0
fcvt.s.l f13, x16, dyn
csrrs x16, fflags, x0
fround.s f14, f13, rne
csrrs x19, fflags, x0
fmin.s f14, f14, f20
csrrs x17, fflags, x0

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