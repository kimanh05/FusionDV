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
li x13, 0xe6fb0d9e98a01326
li x14, 0x62bb9d580a3b90
li x15, 0xe99f497ac7ba931b
li x16, 0x8735c23692498078
li x17, 0xf495bd621480e418
li x18, 0xf35ac944a099d9d4
li x19, 0x5b466ec1265ae492
li x20, 0xa8539005b629977c
li x8, 0xd6bcd2fe8b185fbe
fmv.d.x f13, x8
li x8, 0xe9ddf2d6a2c3a18b
fmv.d.x f14, x8
li x8, 0xd57100e2d355083b
fmv.d.x f15, x8
li x8, 0x923b13740a1066c2
fmv.d.x f16, x8
li x8, 0xb129822933238dc6
fmv.d.x f17, x8
li x8, 0x26a26a9989febf8e
fmv.d.x f18, x8
li x8, 0xaf68cf9bd9e44b73
fmv.d.x f19, x8
li x8, 0xf0d59cd609b39171
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe35cb06f3429d9aa
sd x10, 0(x9)
li x10, 0x36c41b3b060d9366
sd x10, 8(x9)
li x10, 0xd3e7a4125c2c4d5
sd x10, 16(x9)
li x10, 0x98304c731c06c996
sd x10, 24(x9)
li x10, 0x19f59ed2f9d5fee3
sd x10, 32(x9)
li x10, 0x38dd7d6476daf331
sd x10, 40(x9)
li x10, 0x211f84874df7701e
sd x10, 48(x9)
li x10, 0xb118328b6dfd83dd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
bclr x16, x13, x19
fround.s f15, f20, rmm
csrrs x15, fflags, x0
sh2add.uw x16, x19, x15
sll x14, x14, x18
fcvt.wu.d x14, f13, rmm
csrrs x18, fflags, x0
sraw x13, x13, x18
sltiu x14, x17, 341
clzw x19, x18
cpop x18, x16
xori x17, x14, -604
fsgnjx.s f19, f14, f20
csrrs x14, fflags, x0
fmin.s f17, f16, f15
csrrs x14, fflags, x0
bset x19, x17, x18
c.srai x13, 32
li x10, 2415919039
amominu.w.aqrl x19, x19, (x10)
divu x19, x17, x14
fcvt.s.d f16, f14, rup
csrrs x17, fflags, x0
fcvt.d.l f17, x16, dyn
csrrs x16, fflags, x0
min x16, x17, x14
fmsub.d f13, f14, f19, f20, rup
csrrs x19, fflags, x0
fcvt.d.l f19, x20, dyn
csrrs x13, fflags, x0
fcvt.d.lu f15, x16, rmm
csrrs x13, fflags, x0
fcvt.l.d x14, f16, dyn
csrrs x20, fflags, x0
fcvt.w.s x13, f15, rmm
csrrs x19, fflags, x0
li x10, 2415919036
sw x13, 11(x10)
slti x19, x14, 1782
fcvt.s.lu f17, x15, dyn
csrrs x14, fflags, x0
fle.d x15, f19, f17
csrrs x14, fflags, x0
slli x15, x13, 9
fence.i
slt x20, x18, x17
mulh x13, x19, x17
remuw x20, x19, x20
bext x20, x16, x15
fround.d f17, f13, rmm
csrrs x15, fflags, x0
srli x18, x19, 56
froundnx.s f14, f14, rup
csrrs x15, fflags, x0
addw x19, x20, x16
clz x14, x15
mulhsu x19, x16, x19
fle.s x16, f17, f17
csrrs x18, fflags, x0
fround.d f16, f16, dyn
csrrs x19, fflags, x0
sll x16, x17, x15
srli x14, x20, 54
addiw x14, x16, -556
clzw x18, x14
fmax.s f20, f13, f19
csrrs x17, fflags, x0
fnmsub.d f15, f19, f14, f19, dyn
csrrs x20, fflags, x0
addi x16, x14, -1291
fclass.d x19, f17
csrrs x20, fflags, x0
fmv.x.d x15, f17
csrrs x13, fflags, x0
sext.h x20, x18
c.srli x15, 32
fmul.s f13, f18, f13, dyn
csrrs x14, fflags, x0
fcvt.s.w f20, x17, dyn
csrrs x17, fflags, x0
fcvt.w.s x13, f20, rmm
csrrs x13, fflags, x0
fmin.s f15, f17, f17
csrrs x13, fflags, x0
li x2, 2415919065
c.ldsp x18, 8(sp)
li x10, 2415919069
ld x20, 15(x10)
fleq.d x16, f17, f20
csrrs x13, fflags, x0
fsgnjn.d f18, f17, f18
csrrs x20, fflags, x0
clz x19, x16
min x18, x16, x19
sraw x15, x17, x18
li x18, -8806123662564104558
csrrc x13, instret, x18
fsgnjx.s f13, f19, f16
csrrs x15, fflags, x0
feq.d x15, f15, f16
csrrs x18, fflags, x0
div x16, x18, x17
sh3add x20, x18, x16
li x8, 2415919064
flw f18, 2(x8)
csrrs x18, fflags, x0
fence.i
fence.i
sll x17, x20, x20
fence.i
fltq.d x20, f14, f15
csrrs x17, fflags, x0
srlw x19, x19, x18
lui x17, 114688
li x10, 2415919062
amoadd.w.aq x15, x16, (x10)
c.addi x20, -15
fsgnj.d f20, f13, f18
csrrs x17, fflags, x0
addi x14, x15, -981
li x8, 2415919046
amomaxu.w.rl x15, x13, (x8)
fcvt.d.lu f15, x18, dyn
csrrs x16, fflags, x0
fmv.w.x f18, x19
csrrs x19, fflags, x0
clz x20, x18
li x8, 2415919072
amoxor.d x19, x13, (x8)
sltu x17, x17, x18
c.addw x13, x14
li x11, 2415919050
lbu x13, 14(x11)
fle.d x20, f20, f15
csrrs x18, fflags, x0
fcvt.s.lu f18, x19, rtz
csrrs x16, fflags, x0
c.andi x15, 4
fcvt.w.s x20, f14, rmm
csrrs x18, fflags, x0
li x11, 2415919036
amominu.w.aqrl x20, x18, (x11)
sh1add.uw x13, x13, x19
li x11, 2415919061
sb x14, 14(x11)
srliw x19, x14, 18
fmul.s f19, f15, f16, dyn
csrrs x14, fflags, x0
fround.d f14, f13, rup
csrrs x17, fflags, x0
li x12, 2415919065
fld f19, 13(x12)
csrrs x13, fflags, x0
sh1add x16, x19, x19
fadd.s f18, f18, f17, dyn
csrrs x14, fflags, x0
mul x14, x14, x18
li x2, 2415919062
c.lwsp x14, 16(sp)
fsgnjx.d f18, f17, f14
csrrs x18, fflags, x0
fcvt.l.s x14, f14, rdn
csrrs x19, fflags, x0
minu x18, x18, x14
c.addi16sp sp, 16
bext x17, x13, x15
fmaxm.d f19, f16, f17
csrrs x17, fflags, x0
srli x18, x16, 46
sltiu x17, x20, -468
li x11, 2415919035
c.sd x13, 0(x11)
fdiv.s f20, f15, f15, dyn
csrrs x20, fflags, x0
li x12, 2415919070
ld x16, 8(x12)
fleq.d x16, f19, f16
csrrs x14, fflags, x0
fmax.s f16, f14, f19
csrrs x13, fflags, x0
fcvt.d.lu f17, x16, rtz
csrrs x16, fflags, x0
min x18, x16, x19
fsqrt.d f18, f17, rmm
csrrs x20, fflags, x0
and x18, x20, x16
fence.i
feq.d x13, f15, f18
csrrs x16, fflags, x0
fnmadd.d f18, f18, f16, f16, rup
csrrs x14, fflags, x0
li x9, 2415919063
amomax.w x13, x15, (x9)
fcvt.d.lu f13, x16, dyn
csrrs x19, fflags, x0
fnmsub.d f18, f19, f15, f15, dyn
csrrs x18, fflags, x0
bext x17, x16, x17
fmul.d f18, f18, f16, rdn
csrrs x13, fflags, x0
add.uw x20, x15, x14
divu x13, x20, x14
fcvt.l.s x14, f20, rtz
csrrs x18, fflags, x0
froundnx.d f13, f14, rdn
csrrs x13, fflags, x0
fsgnjx.d f19, f18, f15
csrrs x17, fflags, x0
li x8, 2415919061
amominu.w.aqrl x18, x20, (x8)
sll x14, x18, x17
flt.d x17, f15, f13
csrrs x14, fflags, x0
fence orw, irw
li x19, 35
csrrc x17, fcsr, x19
fmaxm.s f14, f17, f19
csrrs x19, fflags, x0
fadd.s f19, f13, f15, dyn
csrrs x15, fflags, x0
c.srli x14, 43
bexti x18, x14, 26
li x10, 2415919039
amomax.w x14, x14, (x10)
c.nop
fsub.d f18, f20, f15, rup
csrrs x16, fflags, x0
fmul.s f16, f15, f15, dyn
csrrs x13, fflags, x0
mulh x17, x15, x13
fence.i
li x13, 8954641711016916376
csrrc x16, dpc, x13
fsgnj.s f13, f17, f13
csrrs x13, fflags, x0
c.addw x15, x14
fsgnjn.s f18, f17, f16
csrrs x14, fflags, x0
andi x18, x16, -1745
remw x18, x20, x17
fmaxm.s f14, f19, f18
csrrs x20, fflags, x0
fnmsub.s f17, f13, f13, f16, rne
csrrs x16, fflags, x0
c.srai x14, 1
c.ebreak
mulhsu x14, x14, x18
li x10, 2415919033
amoxor.w.aqrl x17, x20, (x10)
xor x20, x18, x18
zext.h x18, x13
fclass.s x20, f16
csrrs x13, fflags, x0
c.sub x15, x13
and x13, x14, x17
add x19, x16, x14
slt x15, x13, x20
fence.tso
srlw x16, x19, x14
li x12, 2415919066
amominu.w.aqrl x18, x15, (x12)
fsgnj.s f15, f16, f20
csrrs x20, fflags, x0
li x11, 2415919050
lwu x16, 1(x11)
sllw x16, x19, x13
li x11, 2415919036
amomin.d.rl x18, x19, (x11)
fminm.d f16, f18, f17
csrrs x20, fflags, x0
fltq.s x19, f15, f15
csrrs x19, fflags, x0
sub x18, x13, x18
li x9, 2415919070
sh x16, 13(x9)
fmv.w.x f18, x16
csrrs x14, fflags, x0
fmaxm.s f17, f14, f13
csrrs x15, fflags, x0
li x11, 2415919032
c.sw x15, 0(x11)
binvi x18, x14, 42
clz x15, x16
c.srai x15, 1
fcvt.lu.d x18, f14, dyn
csrrs x20, fflags, x0
fsgnj.s f13, f14, f19
csrrs x14, fflags, x0
add.uw x16, x18, x16
fcvt.s.lu f20, x14, rdn
csrrs x18, fflags, x0
orc.b x20, x17
div x14, x19, x19
sltu x19, x19, x20
sh1add x16, x18, x15
min x16, x19, x18
fmin.s f15, f14, f20
csrrs x18, fflags, x0
fcvt.w.s x13, f20, rdn
csrrs x18, fflags, x0
fround.d f16, f18, rmm
csrrs x17, fflags, x0
fence.i
divu x17, x18, x14
rem x14, x18, x19
c.addi x16, 14
ctz x15, x16
li x12, 2415919060
amominu.w x16, x16, (x12)
sltiu x14, x13, -455
srliw x19, x17, 0
fmax.s f19, f18, f13
csrrs x14, fflags, x0
li x2, 2415919057
c.ldsp x19, 8(sp)
remw x14, x17, x19
subw x17, x14, x14
c.addi16sp sp, 16
mulhu x13, x13, x19
bext x19, x19, x20
bexti x14, x19, 4
sext.b x14, x16
zext.h x14, x13
li x12, 2415919069
fsw f19, 2(x12)
csrrs x14, fflags, x0
sh2add x15, x14, x13
li x9, 2415919066
fsw f19, 1(x9)
csrrs x14, fflags, x0
ctzw x15, x18
ctzw x18, x14
fsqrt.s f15, f13, dyn
csrrs x20, fflags, x0
fcvt.d.l f15, x13, rdn
csrrs x16, fflags, x0
fmv.w.x f13, x15
csrrs x18, fflags, x0
sll x17, x18, x15
fcvt.wu.s x16, f14, rne
csrrs x17, fflags, x0
csrrwi x19, fflags, 30
c.slli x18, 46
li x9, 2415919062
lhu x13, 2(x9)
minu x16, x13, x15
li x9, 2415919055
amoor.d.rl x17, x20, (x9)
subw x15, x17, x16
ctzw x14, x19
fmv.x.w x18, f13
csrrs x20, fflags, x0
sllw x15, x17, x13
mulw x20, x13, x15
fmv.x.w x20, f15
csrrs x15, fflags, x0
fsqrt.d f15, f13, dyn
csrrs x18, fflags, x0
srai x19, x15, 39
li x10, 2415919046
amomin.w.aqrl x16, x20, (x10)
remu x14, x19, x14
li x8, 2415919044
fsd f20, 8(x8)
csrrs x20, fflags, x0
sh1add.uw x14, x14, x13
sltu x19, x18, x14
sltu x18, x14, x20
fence.i
sh2add x15, x20, x15
li x9, 2415919048
amoand.w.aq x15, x15, (x9)
addi x13, x18, 938
fclass.d x19, f17
csrrs x14, fflags, x0
li x11, 2415919034
amoswap.d.aqrl x14, x18, (x11)
addiw x15, x13, 1928
li x10, 2415919046
lwu x20, 6(x10)
fmin.d f19, f19, f13
csrrs x19, fflags, x0
fcvt.l.s x16, f17, rup
csrrs x14, fflags, x0
fcvt.s.lu f14, x17, rmm
csrrs x13, fflags, x0
fcvt.d.w f18, x13
csrrs x16, fflags, x0
sra x14, x15, x16
li x9, 2415919056
amoswap.d x16, x14, (x9)
fcvt.lu.s x14, f19, rdn
csrrs x17, fflags, x0
c.slli x13, 17
fnmsub.d f18, f17, f16, f14, rtz
csrrs x14, fflags, x0
fcvt.d.s f17, f13
csrrs x15, fflags, x0
remu x18, x13, x20
cpopw x13, x18
sra x20, x19, x16
sh3add x18, x18, x16
fsqrt.s f19, f13, dyn
csrrs x17, fflags, x0
fsub.s f13, f16, f15, dyn
csrrs x16, fflags, x0
c.subw x15, x14
fnmadd.s f15, f18, f19, f19, dyn
csrrs x14, fflags, x0
li x10, 2415919064
amominu.w.aqrl x18, x18, (x10)
mulh x14, x13, x15
li x12, 2415919064
amoand.d.rl x19, x15, (x12)
ctzw x19, x20
c.srli x13, 38
fence.i
fence r, r
li x8, 2415919041
amominu.d.aq x14, x16, (x8)
li x9, 2415919048
amomax.w x13, x18, (x9)
fsgnjx.d f18, f17, f13
csrrs x15, fflags, x0
li x9, 2415919046
amomax.w.rl x20, x18, (x9)
addi x14, x16, 1148
feq.s x19, f18, f16
csrrs x18, fflags, x0
bext x16, x20, x18
fleq.d x13, f17, f17
csrrs x17, fflags, x0
feq.s x15, f17, f15
csrrs x14, fflags, x0
slli.uw x18, x19, 11
sltu x16, x16, x18
remuw x17, x18, x15
srlw x13, x17, x18
li x12, 2415919046
amoadd.w.rl x13, x19, (x12)
li x9, 2415919068
amoand.w x19, x16, (x9)
addw x19, x16, x17
fcvt.d.wu f17, x14
csrrs x17, fflags, x0
fsub.d f18, f15, f20, rne
csrrs x18, fflags, x0
c.li x16, -21
fclass.s x15, f13
csrrs x20, fflags, x0
fcvt.w.d x17, f19, rdn
csrrs x19, fflags, x0
fence.i
fence.i
c.xor x15, x13
li x10, 2415919046
lwu x14, 5(x10)
c.addi16sp sp, 16
sltu x19, x14, x13
fcvt.l.d x20, f15, dyn
csrrs x17, fflags, x0
sh1add x17, x18, x14
slli.uw x20, x18, 17
c.srli x13, 39
fle.s x16, f17, f15
csrrs x13, fflags, x0
fli.s f17, 0.875
csrrs x18, fflags, x0
fmax.d f19, f19, f15
csrrs x17, fflags, x0
fminm.s f13, f15, f20
csrrs x18, fflags, x0
li x10, 2415919049
amoor.w x18, x20, (x10)
li x12, 2415919057
c.ld x14, 0(x12)
sh3add.uw x17, x16, x13
c.xor x15, x15
li x11, 2415919038
amoor.d.rl x16, x13, (x11)
fmax.d f20, f15, f20
csrrs x13, fflags, x0
fle.s x19, f17, f14
csrrs x18, fflags, x0
fmsub.s f20, f13, f18, f14, rmm
csrrs x19, fflags, x0
fcvt.d.lu f20, x18, rdn
csrrs x19, fflags, x0
mul x19, x19, x15
li x11, 2415919033
amoxor.w.rl x14, x15, (x11)
li x10, 2415919068
c.sd x15, 0(x10)
li x18, 7
csrrc x20, fflags, x18
divuw x19, x18, x20
c.addiw x18, 24
fmv.w.x f17, x14
csrrs x17, fflags, x0
li x11, 2415919070
sh x19, 3(x11)
fle.s x16, f19, f19
csrrs x15, fflags, x0
sll x19, x18, x13
sub x19, x15, x19
fle.d x18, f20, f18
csrrs x15, fflags, x0
c.srli x15, 27
froundnx.d f15, f16, rmm
csrrs x14, fflags, x0
slliw x18, x13, 18
li x11, 2415919032
amoswap.d.aq x20, x15, (x11)
li x12, 2415919064
lbu x16, 5(x12)
fadd.d f16, f19, f19, rup
csrrs x17, fflags, x0
mulw x20, x18, x14
add.uw x17, x17, x15
fround.d f17, f18, rmm
csrrs x20, fflags, x0
clzw x14, x14
clz x20, x14
lui x20, 929792
li x12, 2415919057
amomax.d.rl x18, x15, (x12)
remw x20, x17, x17
c.add x14, x17
ctz x13, x18
sext.b x14, x20
fence.i
fcvt.d.s f15, f13
csrrs x14, fflags, x0
fle.s x14, f16, f15
csrrs x15, fflags, x0
fle.s x13, f18, f20
csrrs x19, fflags, x0
li x9, 2415919068
lh x15, 6(x9)
fmadd.s f20, f17, f15, f15, rdn
csrrs x18, fflags, x0
sext.h x20, x20
ctz x17, x15
or x16, x17, x15
zext.h x14, x18
fclass.s x13, f14
csrrs x19, fflags, x0
fcvt.d.w f16, x17
csrrs x18, fflags, x0
li x2, 2415919055
c.sdsp x16, 8(sp)
fence.i
li x2, 2415919042
c.sdsp x16, 16(sp)
li x2, 2415919050
c.lwsp x18, 12(sp)
sh2add x14, x20, x20
fcvtmod.w.d x19, f19, rtz
csrrs x19, fflags, x0
li x12, 2415919054
fsd f19, 14(x12)
csrrs x16, fflags, x0
fmv.d.x f19, x15
csrrs x17, fflags, x0
fsgnjx.s f18, f19, f20
csrrs x14, fflags, x0
fclass.d x16, f17
csrrs x13, fflags, x0
fcvt.d.wu f18, x16
csrrs x14, fflags, x0
li x10, 2415919037
c.ld x13, 0(x10)
li x10, 2415919055
amoadd.d.aq x18, x18, (x10)
li x8, 2415919064
amoxor.w.aqrl x13, x20, (x8)
rem x18, x18, x19
fleq.s x15, f14, f16
csrrs x14, fflags, x0
c.addi16sp sp, 16
sraiw x13, x19, 9
or x20, x19, x17
xori x20, x17, -828
c.addw x14, x15
c.ebreak
divu x13, x18, x13
li x11, 2415919051
amoxor.w x20, x17, (x11)
li x8, 2415919054
amomaxu.w.aqrl x15, x18, (x8)
c.xor x14, x14
maxu x16, x18, x15
fmv.w.x f15, x20
csrrs x19, fflags, x0
remw x16, x15, x18
fnmsub.s f13, f13, f16, f18, dyn
csrrs x15, fflags, x0
fltq.s x13, f14, f15
csrrs x20, fflags, x0
maxu x17, x17, x15
fminm.s f19, f20, f18
csrrs x17, fflags, x0
feq.d x17, f13, f18
csrrs x18, fflags, x0
feq.s x17, f20, f16
csrrs x17, fflags, x0
fmin.s f15, f19, f14
csrrs x14, fflags, x0
li x8, 2415919042
amomin.d x17, x16, (x8)
li x10, 2415919055
amomaxu.d x15, x18, (x10)
li x11, 2415919052
amoxor.d x17, x14, (x11)
sll x18, x14, x14
fence.i
fcvt.wu.d x15, f17, rmm
csrrs x14, fflags, x0
addw x20, x20, x19
flt.s x14, f19, f18
csrrs x15, fflags, x0
fadd.d f19, f16, f15, rtz
csrrs x17, fflags, x0
bext x18, x13, x17
addiw x16, x16, -1108
subw x20, x15, x17
fminm.s f20, f14, f16
csrrs x20, fflags, x0
fcvtmod.w.d x14, f16, rtz
csrrs x14, fflags, x0
fle.d x15, f13, f15
csrrs x20, fflags, x0
li x10, 2415919038
c.ld x15, 8(x10)
fleq.d x19, f20, f13
csrrs x16, fflags, x0
srli x19, x13, 42
fltq.d x18, f15, f13
csrrs x13, fflags, x0
fence or, iorw
fsgnjx.d f14, f17, f14
csrrs x17, fflags, x0
subw x14, x17, x19
fdiv.s f16, f13, f13, rup
csrrs x15, fflags, x0
fmadd.s f14, f15, f19, f15, dyn
csrrs x16, fflags, x0
li x11, 2415919033
amomaxu.d.rl x16, x15, (x11)
li x9, 2415919065
fsd f16, 10(x9)
csrrs x13, fflags, x0
fsqrt.d f20, f13, rne
csrrs x16, fflags, x0
li x8, 2415919069
amoor.d.rl x15, x20, (x8)
c.addi16sp sp, 16
li x12, 2415919058
c.ld x13, 0(x12)
fmadd.s f18, f14, f20, f18, rup
csrrs x18, fflags, x0
fence.tso
sltiu x18, x16, 353
rem x14, x16, x18
bclr x13, x20, x14
c.sub x15, x13
remuw x20, x13, x15
fcvt.d.lu f13, x20, rne
csrrs x19, fflags, x0
remw x19, x16, x15
fcvtmod.w.d x20, f13, rtz
csrrs x20, fflags, x0
fcvt.d.s f14, f19
csrrs x14, fflags, x0
fdiv.d f17, f14, f19, rup
csrrs x18, fflags, x0
slt x19, x20, x20
xori x20, x19, -1238
fnmsub.d f19, f16, f17, f16, rtz
csrrs x14, fflags, x0
c.ebreak
fence.i
fcvt.d.w f16, x16
csrrs x20, fflags, x0
fclass.d x15, f18
csrrs x15, fflags, x0
fmaxm.d f14, f18, f13
csrrs x17, fflags, x0
fdiv.d f14, f20, f13, dyn
csrrs x19, fflags, x0
fcvt.wu.s x14, f20, rdn
csrrs x19, fflags, x0
fleq.d x20, f17, f19
csrrs x14, fflags, x0
li x12, 2415919032
lwu x19, 14(x12)
li x2, 2415919071
c.lwsp x18, 12(sp)
li x12, 2415919049
amoadd.d.rl x15, x19, (x12)
li x11, 2415919049
amoswap.d.aq x13, x14, (x11)
slliw x14, x18, 30
c.lui x16, 0xfffe7
zext.h x20, x15
slli.uw x16, x17, 30
fsgnj.d f19, f17, f18
csrrs x19, fflags, x0
subw x17, x20, x16
fcvt.d.w f18, x14
csrrs x18, fflags, x0
fmaxm.d f19, f17, f18
csrrs x16, fflags, x0
max x17, x19, x15
cpopw x15, x16
or x14, x15, x13
c.or x13, x15
fsgnjx.s f16, f13, f17
csrrs x15, fflags, x0
mul x18, x14, x19
mulhu x14, x15, x16
fsqrt.s f14, f16, dyn
csrrs x19, fflags, x0
fence.i
li x9, 2415919067
amoand.d.aqrl x19, x15, (x9)
andi x17, x14, -1971
fltq.d x14, f13, f17
csrrs x15, fflags, x0
maxu x17, x16, x15
binv x18, x18, x18
fmaxm.s f20, f15, f18
csrrs x14, fflags, x0
sh2add x13, x16, x20
fcvtmod.w.d x15, f19, rtz
csrrs x18, fflags, x0
addw x17, x16, x13
fli.d f14, 0.375
csrrs x19, fflags, x0
fmin.s f19, f15, f18
csrrs x13, fflags, x0
xori x18, x13, 1633
li x2, 2415919046
c.sdsp x16, 8(sp)
fsgnjn.d f15, f16, f19
csrrs x16, fflags, x0
remu x17, x13, x16
fnmsub.s f16, f18, f17, f15, rne
csrrs x15, fflags, x0
c.add x17, x16
fcvt.l.d x16, f19, dyn
csrrs x19, fflags, x0
sll x13, x13, x18
c.xor x15, x13
sh1add x15, x13, x14
bclri x17, x19, 36
fli.s f13, 16.0
csrrs x14, fflags, x0
li x11, 2415919037
c.ld x14, 16(x11)
fcvt.s.w f15, x16, rne
csrrs x17, fflags, x0
c.srli x13, 30
bext x18, x13, x19
fence.tso
sub x16, x15, x20
mulh x13, x20, x20
fadd.d f18, f13, f18, dyn
csrrs x14, fflags, x0
li x8, 2415919038
c.sw x14, 16(x8)
li x15, 6903012836744244890
csrrw x18, mscratch, x15
fround.d f20, f15, dyn
csrrs x13, fflags, x0
srl x13, x15, x14
max x16, x20, x19
fence.i
minu x19, x17, x18
fmaxm.s f16, f13, f19
csrrs x14, fflags, x0
fence.i
c.nop
bset x18, x16, x20
li x9, 2415919036
amomaxu.w.aqrl x19, x20, (x9)
fsgnjn.s f14, f16, f13
csrrs x20, fflags, x0
li x9, 2415919061
fsw f20, 2(x9)
csrrs x16, fflags, x0
flt.d x20, f20, f15
csrrs x15, fflags, x0
li x12, 2415919052
amoswap.d.rl x15, x13, (x12)
xor x18, x19, x15
clzw x14, x15
fsub.d f15, f15, f13, rmm
csrrs x18, fflags, x0
srl x18, x13, x19
li x12, 2415919054
c.ld x14, 16(x12)
feq.d x20, f16, f16
csrrs x18, fflags, x0
srlw x20, x13, x16
fsub.d f20, f19, f17, dyn
csrrs x19, fflags, x0
fmadd.d f17, f20, f19, f19, rup
csrrs x13, fflags, x0
li x8, 2415919064
sb x15, 2(x8)
fsqrt.d f15, f18, rmm
csrrs x15, fflags, x0
fleq.s x18, f16, f18
csrrs x13, fflags, x0
fcvt.d.wu f15, x17
csrrs x16, fflags, x0
c.srai x15, 11
slli x13, x16, 3
li x9, 2415919036
sw x19, 11(x9)
slli x15, x15, 46
sh3add x16, x14, x20
li x2, 2415919070
c.lwsp x18, 4(sp)
slti x14, x19, 1768
li x10, 2415919032
amomaxu.d.rl x19, x19, (x10)
c.andi x13, 4
li x9, 2415919050
c.sw x14, 12(x9)
ctzw x14, x14
bclr x18, x20, x18
li x11, 2415919046
amoor.d.aqrl x20, x14, (x11)
fence.i
li x10, 2415919065
fsw f19, 9(x10)
csrrs x20, fflags, x0
fcvt.d.l f13, x14, dyn
csrrs x19, fflags, x0
ori x15, x15, 1497
fmv.w.x f16, x15
csrrs x17, fflags, x0
fnmadd.s f19, f17, f14, f14, dyn
csrrs x15, fflags, x0
fcvt.d.wu f13, x20
csrrs x17, fflags, x0
fsgnjn.d f17, f15, f17
csrrs x19, fflags, x0
binv x18, x18, x18
sraw x15, x17, x17
andi x13, x13, -253
srliw x19, x17, 3
c.li x20, -27
fsgnjn.s f16, f16, f16
csrrs x19, fflags, x0
li x12, 2415919068
amoswap.w.aqrl x13, x15, (x12)
fmadd.d f15, f15, f19, f15, dyn
csrrs x18, fflags, x0
li x9, 2415919045
amomax.d.aq x14, x17, (x9)
srai x17, x15, 11
fleq.s x17, f18, f15
csrrs x18, fflags, x0
sh1add x20, x16, x15
fle.d x18, f18, f15
csrrs x19, fflags, x0
slli.uw x17, x17, 2
c.srli x15, 60
add.uw x15, x18, x17
c.srai x14, 36
c.mv x14, x19
c.sub x13, x14
fltq.s x19, f18, f15
csrrs x15, fflags, x0
fsqrt.s f15, f15, rup
csrrs x14, fflags, x0
li x9, 2415919069
lh x17, 4(x9)
fcvt.l.d x15, f17, rmm
csrrs x19, fflags, x0
fence.tso
bext x18, x15, x16
srliw x19, x20, 14
li x12, 2415919057
fsw f14, 4(x12)
csrrs x17, fflags, x0
li x12, 2415919047
amomin.w x17, x14, (x12)
sext.b x17, x13
fsgnj.s f16, f14, f20
csrrs x15, fflags, x0
fmax.s f16, f19, f17
csrrs x14, fflags, x0
sraw x20, x13, x14
fmul.s f18, f16, f18, dyn
csrrs x19, fflags, x0
c.lui x14, 0x9
li x10, 2415919063
lh x15, 5(x10)
fence or, o
and x16, x16, x13
c.srai x14, 48
c.srai x15, 4
li x9, 2415919052
c.lw x15, 0(x9)
fsgnjn.s f16, f16, f16
csrrs x13, fflags, x0
feq.d x14, f15, f15
csrrs x13, fflags, x0
fdiv.d f17, f16, f14, rmm
csrrs x18, fflags, x0
c.srli x13, 18
c.srai x13, 1
remuw x14, x14, x14
fsgnjx.s f17, f19, f15
csrrs x14, fflags, x0
c.li x14, -13
fence.i
fsgnjx.d f16, f20, f20
csrrs x18, fflags, x0
li x9, 2415919045
amoswap.w.aqrl x16, x18, (x9)
fcvt.d.s f18, f16
csrrs x16, fflags, x0
sraw x15, x14, x14
li x8, 2415919038
amomin.w.aqrl x18, x16, (x8)
srl x14, x14, x17
li x9, 2415919044
sw x20, 11(x9)
li x2, 2415919067
c.swsp x19, 16(sp)
c.subw x13, x13
fcvt.w.s x13, f20, rmm
csrrs x17, fflags, x0
bclr x19, x14, x18
srli x13, x19, 20
slti x13, x19, 817
binv x15, x18, x13
c.andi x14, -16
remu x20, x15, x20
andi x14, x20, -1100
fle.d x20, f15, f15
csrrs x13, fflags, x0
li x9, 2415919054
amoand.d x13, x14, (x9)
mulhu x13, x19, x14
fnmsub.d f17, f17, f20, f13, rne
csrrs x17, fflags, x0
li x8, 2415919034
amoor.w.aq x14, x20, (x8)
addw x13, x20, x18
bclr x18, x17, x18
fence r, io
fmsub.s f16, f18, f18, f17, rtz
csrrs x20, fflags, x0
srliw x19, x14, 30
fnmsub.s f17, f19, f16, f16, rne
csrrs x17, fflags, x0
binvi x18, x14, 8
fcvt.d.l f14, x16, dyn
csrrs x17, fflags, x0
addiw x18, x16, -1338
fnmadd.s f14, f18, f18, f19, dyn
csrrs x14, fflags, x0
fcvt.d.lu f20, x19, dyn
csrrs x20, fflags, x0
fsgnjn.d f16, f20, f15
csrrs x15, fflags, x0
bclr x20, x16, x13
li x9, 2415919059
amomaxu.w.aqrl x20, x20, (x9)
sub x13, x20, x17
c.ebreak
c.li x20, -13
mul x16, x20, x13
li x12, 2415919048
flw f20, 13(x12)
csrrs x17, fflags, x0
li x11, 2415919046
amoand.d.rl x13, x18, (x11)
c.andi x15, -8
li x9, 2415919051
c.sw x13, 12(x9)
sltiu x15, x16, 110
fminm.d f20, f16, f18
csrrs x19, fflags, x0
li x8, 2415919045
flw f19, 12(x8)
csrrs x15, fflags, x0
remw x14, x14, x18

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