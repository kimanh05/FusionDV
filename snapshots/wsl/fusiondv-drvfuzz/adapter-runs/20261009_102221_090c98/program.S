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
li x13, 0xbdc6858924d1e56d
li x14, 0x1336e1b3918dda0c
li x15, 0xb7e59642dd833b3f
li x16, 0xf101ffa82206359b
li x17, 0xf2b3a097ca1d4df
li x18, 0x822bf5f088991771
li x19, 0xf9039af1099ce99c
li x20, 0xb98f1424793beb02
li x8, 0xff03d5633da68069
fmv.d.x f13, x8
li x8, 0xb910e023a6915a4
fmv.d.x f14, x8
li x8, 0x9d25c56f62f4eb71
fmv.d.x f15, x8
li x8, 0xf0acb4a7d4b74037
fmv.d.x f16, x8
li x8, 0x6b12d9962b0da29a
fmv.d.x f17, x8
li x8, 0x12af9f6d364146b1
fmv.d.x f18, x8
li x8, 0xd2d4ec060be94c59
fmv.d.x f19, x8
li x8, 0xaf8ac64337c698de
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6dcef7d7c5ab1f94
sd x10, 0(x9)
li x10, 0x2f3ae4b99f36bb5c
sd x10, 8(x9)
li x10, 0xf9e085fbc250b12e
sd x10, 16(x9)
li x10, 0xa6f1c1ec62c5b928
sd x10, 24(x9)
li x10, 0x7f45dbf4b63c5eee
sd x10, 32(x9)
li x10, 0xb7f900aab362137d
sd x10, 40(x9)
li x10, 0x46cf60d2507ede57
sd x10, 48(x9)
li x10, 0xe9114927bdab4b60
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.or x13, x14
li x10, 2415919034
amoor.w x14, x20, (x10)
fltq.s x13, f15, f19
csrrs x20, fflags, x0
srl x15, x14, x20
remuw x14, x19, x13
li x12, 2415919045
amoswap.w.aqrl x13, x16, (x12)
remu x20, x16, x16
c.subw x15, x15
c.lui x13, 0x12
sltiu x18, x18, -1426
fli.s f14, inf
csrrs x15, fflags, x0
and x19, x13, x18
c.sub x14, x15
li x12, 2415919062
ld x18, 2(x12)
max x18, x16, x18
fmv.x.d x16, f15
csrrs x19, fflags, x0
li x2, 2415919069
c.ldsp x20, 8(sp)
binvi x19, x13, 32
fcvt.d.l f17, x14, rdn
csrrs x18, fflags, x0
andi x18, x18, -1530
c.lui x19, 0x13
li x9, 2415919060
sb x15, 1(x9)
fli.d f18, 4.0
csrrs x16, fflags, x0
li x2, 2415919072
c.swsp x15, 12(sp)
bclr x17, x14, x15
li x8, 2415919053
amomax.w.aq x14, x18, (x8)
sraiw x14, x19, 2
sra x13, x14, x16
divuw x18, x19, x13
srlw x20, x20, x19
li x8, 2415919066
lwu x15, 2(x8)
fdiv.d f13, f18, f15, rdn
csrrs x20, fflags, x0
c.andi x14, -11
sll x14, x18, x14
sh2add x15, x15, x17
li x9, 2415919041
ld x14, 9(x9)
li x10, 2415919047
amomin.d.aq x13, x19, (x10)
li x11, 2415919033
fsw f13, 16(x11)
csrrs x20, fflags, x0
sh1add.uw x17, x13, x20
feq.s x16, f18, f14
csrrs x18, fflags, x0
li x9, 2415919042
amoxor.d.rl x15, x13, (x9)
slli.uw x16, x14, 0
xori x15, x14, 188
li x9, 2415919060
amoxor.w.rl x14, x17, (x9)
slt x17, x16, x17
c.srai x15, 8
flt.s x19, f16, f18
csrrs x19, fflags, x0
srai x14, x13, 19
c.andi x14, -4
fclass.s x19, f15
csrrs x19, fflags, x0
bexti x13, x17, 41
fltq.d x16, f13, f16
csrrs x17, fflags, x0
bset x16, x19, x14
fcvt.d.l f18, x20, dyn
csrrs x19, fflags, x0
csrrci x19, fflags, 6
csrrsi x15, mscratch, 30
c.addi16sp sp, 16
fence.i
li x9, 2415919052
amoadd.d.aq x20, x20, (x9)
srliw x14, x20, 25
fsgnjx.s f14, f20, f19
csrrs x18, fflags, x0
flt.s x14, f16, f13
csrrs x15, fflags, x0
fcvt.wu.s x16, f20, dyn
csrrs x14, fflags, x0
fcvtmod.w.d x15, f16, rtz
csrrs x18, fflags, x0
fsgnj.s f16, f18, f14
csrrs x17, fflags, x0
li x8, 2415919054
sw x20, 0(x8)
fsgnj.s f15, f17, f17
csrrs x14, fflags, x0
fence.i
fmaxm.d f14, f13, f14
csrrs x13, fflags, x0
fadd.s f20, f17, f20, rup
csrrs x15, fflags, x0
c.andi x14, 6
li x9, 2415919042
sw x15, 7(x9)
li x2, 2415919037
c.swsp x18, 16(sp)
xor x20, x16, x18
c.lui x16, 0xfffea
li x10, 2415919046
amomax.d.rl x20, x16, (x10)
fmin.s f19, f15, f15
csrrs x13, fflags, x0
fcvt.s.l f19, x16, dyn
csrrs x19, fflags, x0
li x12, 2415919038
sb x17, 16(x12)
li x8, 2415919058
amomin.w.aq x18, x18, (x8)
li x2, 2415919064
c.ldsp x19, 8(sp)
li x2, 2415919059
c.lwsp x18, 16(sp)
li x11, 2415919040
amoswap.w x19, x19, (x11)
fcvt.wu.d x14, f19, rtz
csrrs x13, fflags, x0
sraw x20, x16, x13
divw x18, x17, x13
max x13, x19, x15
fmin.d f16, f17, f18
csrrs x19, fflags, x0
li x10, 2415919064
amomaxu.d x14, x14, (x10)
sext.b x18, x13
zext.h x14, x19
and x13, x13, x17
li x12, 2415919032
fsw f16, 7(x12)
csrrs x17, fflags, x0
li x9, 2415919048
amomaxu.d.aqrl x13, x16, (x9)
fcvt.d.l f19, x19, rtz
csrrs x15, fflags, x0
li x10, 2415919044
sd x14, 13(x10)
fnmsub.s f15, f19, f20, f16, rdn
csrrs x17, fflags, x0
li x11, 2415919067
lwu x17, 16(x11)
fminm.s f14, f16, f17
csrrs x14, fflags, x0
li x11, 2415919034
amominu.w.rl x16, x13, (x11)
remuw x15, x18, x20
srli x17, x16, 27
fdiv.s f15, f20, f17, rmm
csrrs x16, fflags, x0
li x10, 2415919048
lwu x18, 8(x10)
srliw x15, x18, 25
divuw x15, x20, x15
fence.i
li x2, 2415919044
c.lwsp x14, 12(sp)
fdiv.s f14, f16, f14, rmm
csrrs x18, fflags, x0
min x19, x16, x14
fmax.d f13, f15, f14
csrrs x20, fflags, x0
fsgnj.d f13, f19, f13
csrrs x16, fflags, x0
feq.s x17, f17, f20
csrrs x20, fflags, x0
slli x17, x17, 18
slliw x17, x14, 0
sext.b x20, x13
fcvt.d.l f19, x13, rup
csrrs x18, fflags, x0
c.andi x14, -21
li x11, 2415919050
sh x18, 14(x11)
flt.s x13, f13, f14
csrrs x18, fflags, x0
remw x15, x20, x17
c.srai x14, 14
fround.d f20, f18, dyn
csrrs x15, fflags, x0
c.subw x14, x14
mul x20, x13, x18
li x2, 2415919069
c.sdsp x16, 0(sp)
add x19, x19, x13
fence iw, irw
li x8, 2415919057
amoadd.w x13, x16, (x8)
li x8, 2415919051
amoor.w.aqrl x19, x17, (x8)
c.ebreak
li x10, 2415919068
c.ld x14, 0(x10)
fmul.s f17, f14, f14, rmm
csrrs x15, fflags, x0
subw x18, x17, x17
fle.s x17, f14, f18
csrrs x18, fflags, x0
fleq.d x20, f13, f18
csrrs x17, fflags, x0
fsgnjx.d f20, f20, f19
csrrs x15, fflags, x0
li x8, 2415919042
c.lw x15, 0(x8)
li x8, 2415919036
amoswap.d x15, x18, (x8)
fsqrt.s f13, f18, dyn
csrrs x13, fflags, x0
fcvt.s.lu f16, x16, rne
csrrs x19, fflags, x0
li x15, 2992375999996491384
csrrw x17, dpc, x15
li x8, 2415919049
sh x17, 14(x8)
slli x15, x15, 39
c.andi x15, -10
bclr x14, x19, x20
sh1add x13, x14, x13
fence.i
c.and x13, x14
fsgnjx.s f16, f20, f13
csrrs x15, fflags, x0
sraiw x17, x19, 5
srlw x15, x18, x15
li x12, 2415919048
amomin.d x17, x20, (x12)
sh2add.uw x16, x13, x17
fcvt.w.d x16, f14, dyn
csrrs x13, fflags, x0
fence.i
divu x13, x16, x19
fclass.d x15, f20
csrrs x18, fflags, x0
fsub.s f16, f16, f14, dyn
csrrs x16, fflags, x0
sh2add.uw x19, x18, x18
clz x17, x17
fnmsub.d f14, f19, f15, f18, dyn
csrrs x13, fflags, x0
fmv.d.x f14, x16
csrrs x13, fflags, x0
slli x19, x19, 36
fcvt.d.wu f19, x13
csrrs x18, fflags, x0
c.xor x15, x15
orc.b x17, x17
fcvt.lu.s x18, f16, rup
csrrs x20, fflags, x0
srlw x18, x17, x13
mulhu x14, x16, x17
fmax.d f18, f19, f14
csrrs x18, fflags, x0
fnmadd.s f19, f15, f14, f17, rne
csrrs x18, fflags, x0
fadd.s f16, f18, f13, rne
csrrs x17, fflags, x0
divuw x20, x17, x17
fmv.x.d x19, f20
csrrs x16, fflags, x0
li x11, 2415919065
amoor.d.rl x14, x20, (x11)
li x12, 2415919068
lbu x20, 7(x12)
fcvt.s.wu f19, x16, rmm
csrrs x19, fflags, x0
bclri x19, x20, 20
li x9, 2415919057
fld f14, 11(x9)
csrrs x19, fflags, x0
fadd.s f17, f16, f15, rne
csrrs x18, fflags, x0
srli x15, x19, 11
fcvt.l.d x20, f17, dyn
csrrs x16, fflags, x0
add.uw x16, x20, x18
fadd.s f19, f18, f20, rup
csrrs x14, fflags, x0
orc.b x17, x20
fsub.d f20, f16, f18, rmm
csrrs x14, fflags, x0
fmax.d f13, f18, f18
csrrs x18, fflags, x0
addw x18, x15, x15
fsgnj.d f17, f20, f15
csrrs x18, fflags, x0
mulhsu x16, x16, x20
srai x14, x14, 37
li x11, 2415919032
amoxor.w.aqrl x14, x17, (x11)
divuw x15, x15, x15
addiw x15, x15, -1983
feq.s x19, f16, f14
csrrs x13, fflags, x0
li x8, 2415919055
sh x18, 1(x8)
fmax.d f14, f13, f17
csrrs x19, fflags, x0
andi x17, x19, 1841
c.or x14, x14
fround.d f13, f16, rup
csrrs x17, fflags, x0
fle.d x16, f15, f15
csrrs x14, fflags, x0
li x9, 2415919039
lwu x20, 10(x9)
divuw x18, x15, x15
li x2, 2415919053
c.ldsp x14, 8(sp)
li x20, -6684245834660809468
csrrc x14, time, x20
fli.s f15, 65536.0
csrrs x13, fflags, x0
fcvt.d.w f15, x19
csrrs x15, fflags, x0
remw x13, x16, x13
add x17, x14, x16
remu x13, x19, x20
li x8, 2415919033
amoswap.d x14, x13, (x8)
addiw x13, x19, -1153
li x9, 2415919050
fsw f13, 1(x9)
csrrs x13, fflags, x0
fence.i
fmax.d f18, f17, f19
csrrs x17, fflags, x0
fli.s f14, 4.0
csrrs x13, fflags, x0
orc.b x13, x18
li x10, 2415919050
lb x20, 3(x10)
clz x16, x16
sltiu x17, x14, -1002
li x2, 2415919047
c.sdsp x19, 0(sp)
cpopw x15, x20
flt.d x15, f19, f17
csrrs x14, fflags, x0
li x11, 2415919061
sw x14, 2(x11)
fsqrt.s f18, f15, rtz
csrrs x18, fflags, x0
fcvt.s.w f13, x18, dyn
csrrs x19, fflags, x0
fdiv.s f16, f16, f19, dyn
csrrs x15, fflags, x0
li x11, 2415919047
c.lw x15, 8(x11)
li x10, 2415919049
amoor.w x15, x14, (x10)
mulh x17, x13, x20
addiw x20, x19, 1102
fdiv.d f15, f20, f14, dyn
csrrs x16, fflags, x0
fcvt.d.s f20, f19
csrrs x14, fflags, x0
addw x13, x17, x20
fmul.d f16, f20, f16, rmm
csrrs x16, fflags, x0
fltq.d x20, f14, f17
csrrs x14, fflags, x0
c.addw x15, x15
binv x18, x18, x18
fmin.d f18, f14, f19
csrrs x13, fflags, x0
bclri x13, x15, 36
li x10, 2415919046
amomax.w.aqrl x14, x16, (x10)
li x10, 2415919054
sb x17, 16(x10)
fminm.s f14, f18, f14
csrrs x13, fflags, x0
slli.uw x13, x14, 61
c.lui x19, 0xfffef
remw x20, x16, x17
sh3add x16, x13, x13
fence.tso
flt.s x18, f17, f17
csrrs x19, fflags, x0
fcvt.d.w f19, x16
csrrs x15, fflags, x0
fence.i
li x12, 2415919033
amoand.d.aq x14, x15, (x12)
li x9, 2415919053
amomax.w x19, x20, (x9)
li x9, 2415919053
amoxor.w x20, x19, (x9)
fli.d f16, 128.0
csrrs x18, fflags, x0
fdiv.d f17, f19, f17, rne
csrrs x13, fflags, x0
sra x18, x16, x17
cpop x13, x19
sub x19, x20, x17
fcvt.d.w f16, x20
csrrs x15, fflags, x0
fsgnjx.d f20, f15, f20
csrrs x16, fflags, x0
fminm.s f15, f15, f13
csrrs x20, fflags, x0
fsgnj.s f20, f17, f16
csrrs x18, fflags, x0
fltq.s x15, f19, f15
csrrs x20, fflags, x0
li x11, 2415919068
lw x19, 14(x11)
andi x13, x17, 1736
addi x20, x20, -411
bext x18, x18, x17
fcvt.d.lu f17, x13, rmm
csrrs x20, fflags, x0
fround.s f14, f20, rne
csrrs x20, fflags, x0
maxu x15, x18, x17
fnmadd.s f18, f14, f18, f20, dyn
csrrs x20, fflags, x0
c.li x17, -14
li x12, 2415919062
amoand.d.aq x18, x18, (x12)
c.li x15, -20
sh3add.uw x19, x18, x17
fcvt.l.d x14, f17, dyn
csrrs x16, fflags, x0
sext.b x14, x20
remuw x14, x16, x14
fclass.d x19, f16
csrrs x16, fflags, x0
fround.d f15, f19, dyn
csrrs x16, fflags, x0
fcvt.d.w f16, x14
csrrs x17, fflags, x0
fcvt.w.s x20, f19, dyn
csrrs x20, fflags, x0
fsgnj.d f19, f17, f19
csrrs x13, fflags, x0
li x8, 2415919069
amomaxu.d.aqrl x14, x20, (x8)
fcvt.w.s x20, f20, rmm
csrrs x20, fflags, x0
li x12, 2415919061
amoor.d.aqrl x15, x13, (x12)
and x15, x16, x14
slli.uw x20, x13, 57
xori x16, x17, -1993
li x9, 2415919064
fld f14, 5(x9)
csrrs x20, fflags, x0
addiw x20, x17, -159
fcvt.lu.d x19, f15, dyn
csrrs x14, fflags, x0
fclass.d x16, f16
csrrs x14, fflags, x0
rem x19, x18, x13
fclass.s x13, f19
csrrs x16, fflags, x0
fcvt.d.wu f16, x19
csrrs x19, fflags, x0
li x8, 2415919039
amoor.w x13, x20, (x8)
lui x14, 692224
bset x17, x18, x13
li x16, 147
csrrw x16, fcsr, x16
divw x14, x16, x17
c.nop
li x9, 2415919033
amomaxu.w.aqrl x16, x16, (x9)
fcvtmod.w.d x13, f19, rtz
csrrs x18, fflags, x0
fmv.x.w x14, f18
csrrs x17, fflags, x0
fadd.s f17, f14, f19, rne
csrrs x17, fflags, x0
fadd.s f20, f20, f19, dyn
csrrs x14, fflags, x0
bseti x19, x14, 32
li x11, 2415919053
fld f15, 7(x11)
csrrs x17, fflags, x0
fclass.s x14, f17
csrrs x15, fflags, x0
max x15, x13, x16
orc.b x19, x14
fcvt.lu.s x13, f17, dyn
csrrs x19, fflags, x0
fsqrt.s f14, f13, dyn
csrrs x14, fflags, x0
fround.d f14, f16, rtz
csrrs x16, fflags, x0
fence.i
fcvt.d.lu f16, x16, rne
csrrs x17, fflags, x0
fcvt.s.wu f16, x19, dyn
csrrs x16, fflags, x0
orc.b x19, x20
zext.h x14, x20
fcvt.s.d f14, f13, dyn
csrrs x20, fflags, x0
fcvt.s.wu f15, x17, rup
csrrs x16, fflags, x0
li x10, 2415919064
amomin.d.aq x19, x18, (x10)
mul x17, x15, x19
fcvt.l.d x17, f15, rup
csrrs x17, fflags, x0
max x14, x17, x20
fleq.d x20, f17, f18
csrrs x17, fflags, x0
c.addiw x18, -20
li x10, 2415919034
amoxor.d.rl x18, x14, (x10)
li x11, 2415919050
amomin.w x14, x19, (x11)
sext.h x16, x17
fence.i
li x12, 2415919038
fld f13, 5(x12)
csrrs x19, fflags, x0
slti x18, x13, 1157
c.and x14, x15
srai x18, x16, 55
div x20, x16, x16
li x9, 2415919039
amomax.d.aqrl x14, x13, (x9)
c.add x18, x17
c.addi16sp sp, 16
fcvt.s.l f19, x17, rmm
csrrs x19, fflags, x0
fdiv.s f17, f18, f20, rtz
csrrs x15, fflags, x0
fmv.d.x f15, x19
csrrs x17, fflags, x0
li x11, 2415919034
amoand.w.aqrl x15, x13, (x11)
c.xor x13, x14
li x8, 2415919043
lbu x13, 11(x8)
fleq.d x13, f17, f19
csrrs x18, fflags, x0
froundnx.d f15, f19, dyn
csrrs x16, fflags, x0
li x11, 2415919037
flw f13, 2(x11)
csrrs x19, fflags, x0
fmadd.d f18, f14, f20, f19, dyn
csrrs x18, fflags, x0
flt.d x14, f14, f13
csrrs x16, fflags, x0
fsgnj.s f13, f17, f19
csrrs x15, fflags, x0
fcvtmod.w.d x14, f15, rtz
csrrs x19, fflags, x0
slt x18, x13, x17
sra x13, x15, x17
fmv.d.x f20, x13
csrrs x19, fflags, x0
binvi x15, x15, 61
li x2, 2415919056
c.ldsp x15, 8(sp)
li x11, 2415919072
lhu x20, 6(x11)
fsub.d f16, f17, f20, rmm
csrrs x13, fflags, x0
csrrsi x13, dscratch0, 27
mulhu x15, x16, x17
li x8, 2415919051
fsd f20, 16(x8)
csrrs x18, fflags, x0
sh2add x15, x18, x19
c.subw x15, x13
fsqrt.s f17, f13, dyn
csrrs x16, fflags, x0
fli.s f13, 4.0
csrrs x20, fflags, x0
binvi x13, x14, 11
fcvt.s.w f17, x15, rup
csrrs x16, fflags, x0
flt.d x15, f16, f13
csrrs x15, fflags, x0
add x13, x15, x13
c.slli x19, 19
fence.i
fleq.s x19, f15, f19
csrrs x20, fflags, x0
li x9, 2415919054
amoor.d.rl x19, x17, (x9)
remu x13, x15, x17
fence.tso
li x9, 2415919038
lh x20, 5(x9)
fcvt.s.lu f18, x18, dyn
csrrs x19, fflags, x0
max x20, x20, x19
li x9, 2415919069
amoand.d x17, x14, (x9)
feq.d x18, f13, f17
csrrs x15, fflags, x0
fcvt.s.d f16, f19, rup
csrrs x20, fflags, x0
fcvt.s.d f20, f15, rtz
csrrs x14, fflags, x0
sub x15, x16, x17
sext.b x17, x17
fdiv.d f17, f20, f19, rtz
csrrs x19, fflags, x0
fmv.w.x f18, x14
csrrs x13, fflags, x0
sh2add.uw x13, x17, x17
li x8, 2415919057
lh x18, 15(x8)
li x11, 2415919047
c.sd x14, 16(x11)
fence.tso
fcvt.lu.d x15, f20, rne
csrrs x14, fflags, x0
fltq.s x16, f14, f13
csrrs x16, fflags, x0
addw x14, x14, x17
fcvt.d.l f15, x19, rtz
csrrs x18, fflags, x0
fsgnjn.d f14, f15, f20
csrrs x20, fflags, x0
li x10, 2415919059
amomax.w.rl x20, x18, (x10)
fmadd.s f15, f14, f19, f17, dyn
csrrs x13, fflags, x0
sext.h x13, x18
li x8, 2415919070
amoswap.d.aq x15, x14, (x8)
sll x14, x13, x14
bclr x16, x16, x16
c.sub x14, x13
fence.i
maxu x15, x16, x17
c.mv x14, x13
fsgnjn.s f17, f16, f17
csrrs x15, fflags, x0
fcvt.wu.d x14, f17, rdn
csrrs x16, fflags, x0
fnmadd.d f19, f20, f15, f15, rdn
csrrs x19, fflags, x0
lui x17, 413696
li x10, 2415919032
flw f20, 7(x10)
csrrs x16, fflags, x0
froundnx.s f14, f13, rup
csrrs x14, fflags, x0
sltiu x15, x15, 294
min x15, x20, x14
bclri x17, x13, 39
sraw x17, x17, x14
zext.h x18, x14
slti x19, x20, 158
fdiv.d f18, f13, f17, rdn
csrrs x17, fflags, x0
li x8, 2415919066
sw x19, 14(x8)
li x9, 2415919034
sw x14, 13(x9)
fltq.s x13, f16, f16
csrrs x18, fflags, x0
c.subw x13, x15
li x10, 2415919068
amoor.d x15, x13, (x10)
li x8, 2415919060
sw x15, 15(x8)
slti x18, x14, -193
li x8, 2415919051
c.sd x13, 0(x8)
c.xor x15, x14
li x12, 2415919038
lw x15, 2(x12)
mulw x15, x15, x15
addiw x13, x19, -1835
bclr x14, x13, x13
li x8, 2415919043
amomax.d x20, x18, (x8)
li x8, 2415919047
amoxor.w.aqrl x19, x15, (x8)
divu x15, x20, x20
sext.h x17, x19
li x8, 2415919045
lhu x18, 8(x8)
sh3add x17, x20, x20
srli x19, x18, 39
fsgnj.d f13, f14, f18
csrrs x13, fflags, x0
divu x18, x13, x15
fmsub.d f19, f13, f13, f14, rne
csrrs x20, fflags, x0
li x8, 2415919034
fsw f15, 11(x8)
csrrs x13, fflags, x0
fsgnj.s f13, f19, f13
csrrs x15, fflags, x0
binv x19, x15, x19
li x11, 2415919048
lb x18, 5(x11)
sraiw x19, x18, 7
flt.s x20, f13, f15
csrrs x20, fflags, x0
c.and x15, x15
fmadd.s f13, f15, f18, f13, rup
csrrs x13, fflags, x0
fence.i
c.addi x15, -23
sh3add x19, x17, x13
and x15, x19, x13
c.subw x14, x13
fmaxm.d f18, f15, f14
csrrs x20, fflags, x0
sh1add.uw x16, x17, x18
sh1add.uw x15, x16, x17
li x8, 2415919072
fsw f18, 10(x8)
csrrs x20, fflags, x0
remu x19, x16, x20
fcvt.wu.s x16, f13, rup
csrrs x15, fflags, x0
flt.s x20, f13, f15
csrrs x18, fflags, x0
feq.s x14, f15, f20
csrrs x18, fflags, x0
fadd.d f14, f15, f19, rup
csrrs x18, fflags, x0
li x9, 2415919058
amoswap.d x19, x13, (x9)
c.addiw x19, 30
fmul.s f17, f20, f13, rmm
csrrs x14, fflags, x0
ori x15, x14, 391
sext.h x13, x15
slliw x19, x17, 7
fcvt.s.wu f16, x14, dyn
csrrs x13, fflags, x0
fnmadd.d f13, f20, f17, f19, rup
csrrs x15, fflags, x0
fmv.w.x f16, x19
csrrs x13, fflags, x0
froundnx.s f18, f18, rtz
csrrs x18, fflags, x0
li x9, 2415919035
fsw f16, 2(x9)
csrrs x16, fflags, x0
fmaxm.d f18, f17, f14
csrrs x20, fflags, x0
ctzw x14, x17
lui x19, 376832
fcvt.s.lu f20, x13, dyn
csrrs x15, fflags, x0
fleq.s x17, f13, f14
csrrs x14, fflags, x0
fcvt.d.s f18, f19
csrrs x20, fflags, x0
addi x20, x15, 1708
srliw x17, x15, 7
fmv.x.d x17, f16
csrrs x20, fflags, x0
fsgnjx.s f20, f15, f19
csrrs x13, fflags, x0
sra x16, x14, x14
li x8, 2415919048
fsd f17, 9(x8)
csrrs x18, fflags, x0
sraiw x20, x14, 3
xor x18, x17, x16
sraw x20, x20, x19
fminm.d f15, f18, f20
csrrs x16, fflags, x0
li x9, 2415919070
amoxor.d.aq x14, x20, (x9)
fcvtmod.w.d x15, f16, rtz
csrrs x13, fflags, x0
li x12, 2415919055
amoxor.d.rl x16, x20, (x12)
li x11, 2415919037
fsd f19, 9(x11)
csrrs x14, fflags, x0
fence.i
fcvt.d.lu f18, x15, rne
csrrs x16, fflags, x0
li x9, 2415919064
sh x17, 11(x9)
bext x20, x13, x13
li x10, 2415919053
sh x20, 4(x10)
clz x13, x15
bset x16, x17, x15
srai x17, x16, 61
c.ebreak
subw x17, x16, x17
fence.i
c.and x14, x13
fadd.d f16, f17, f16, rmm
csrrs x18, fflags, x0
fadd.s f17, f20, f15, rtz
csrrs x17, fflags, x0
li x10, 2415919049
ld x20, 12(x10)
c.addw x14, x13
fence.i
fmv.x.w x17, f16
csrrs x15, fflags, x0
c.slli x19, 45
li x12, 2415919036
amoxor.w.aqrl x14, x15, (x12)
li x8, 2415919032
amoand.w.rl x19, x16, (x8)
fclass.s x14, f13
csrrs x16, fflags, x0
binvi x16, x14, 2
fcvt.lu.d x13, f15, rmm
csrrs x16, fflags, x0
fnmadd.d f18, f17, f19, f14, dyn
csrrs x18, fflags, x0
divu x18, x20, x14
fence.i
c.xor x15, x15
li x11, 2415919059
fld f19, 12(x11)
csrrs x13, fflags, x0
li x8, 2415919064
amomax.w x16, x15, (x8)
fdiv.s f18, f15, f15, rtz
csrrs x13, fflags, x0
div x14, x17, x14
fence.i
fleq.d x16, f15, f18
csrrs x20, fflags, x0
divw x13, x17, x14
srli x18, x19, 61
min x19, x16, x14
xori x20, x13, -930
fcvt.wu.d x18, f13, dyn
csrrs x20, fflags, x0
li x11, 2415919053
lhu x17, 7(x11)
li x10, 2415919068
amomin.d.aq x18, x20, (x10)
sext.b x19, x18
c.addi x18, -11
c.ebreak
min x16, x19, x15
sext.b x17, x18
bext x15, x18, x19
c.and x13, x14
fence.i
srl x15, x20, x14
divuw x20, x18, x13
li x12, 2415919036
amomax.d.rl x17, x15, (x12)
addw x17, x19, x16
sext.b x13, x15
li x9, 2415919037
lh x20, 13(x9)
froundnx.d f17, f13, rup
csrrs x18, fflags, x0
add.uw x15, x13, x19
fle.d x15, f20, f18
csrrs x13, fflags, x0
ctzw x18, x19
fclass.s x18, f19
csrrs x19, fflags, x0
fcvt.l.d x13, f18, dyn
csrrs x14, fflags, x0
or x20, x14, x19
fdiv.s f19, f14, f20, dyn
csrrs x14, fflags, x0
fdiv.s f13, f14, f13, rup
csrrs x16, fflags, x0
li x11, 2415919043
lhu x15, 12(x11)
div x17, x15, x20
ori x18, x20, -1328
fence.i
ori x13, x14, 748
c.or x14, x14
c.xor x14, x15
fdiv.d f16, f20, f14, dyn
csrrs x14, fflags, x0
zext.h x19, x14
c.srai x15, 33
fltq.s x15, f13, f17
csrrs x20, fflags, x0
slliw x13, x13, 11
fcvt.w.s x19, f15, rup
csrrs x18, fflags, x0
addw x19, x15, x16
li x17, 26
csrrw x15, fflags, x17
fnmsub.s f20, f16, f20, f19, dyn
csrrs x14, fflags, x0
maxu x19, x13, x18
li x9, 2415919042
lw x17, 11(x9)
mulh x20, x14, x14
li x2, 2415919052
c.ldsp x16, 16(sp)
sh3add.uw x16, x19, x13
maxu x18, x16, x13
li x10, 2415919039
amominu.w x15, x13, (x10)
li x15, 2622901744993153108
csrrs x20, cycle, x15
div x20, x15, x14
rem x15, x19, x19
fmax.s f14, f13, f18
csrrs x16, fflags, x0
c.ebreak
sllw x16, x18, x14
c.li x16, -1
li x12, 2415919046
amominu.d.aq x14, x20, (x12)
fence.i
bseti x15, x18, 56
bset x19, x20, x19
sraw x19, x18, x18
sltiu x13, x20, -1566
fsgnjn.s f14, f16, f20
csrrs x16, fflags, x0
fcvt.d.w f14, x14
csrrs x19, fflags, x0
maxu x16, x17, x13
csrrwi x20, dcsr, 29
fcvt.d.s f17, f19
csrrs x13, fflags, x0
fcvt.wu.d x13, f19, dyn
csrrs x17, fflags, x0
max x20, x18, x17
fmv.d.x f18, x16
csrrs x14, fflags, x0
fclass.d x14, f13
csrrs x14, fflags, x0
fadd.s f15, f14, f15, rtz
csrrs x13, fflags, x0
fnmadd.s f20, f15, f17, f14, rup
csrrs x19, fflags, x0
fcvt.s.w f18, x18, dyn
csrrs x16, fflags, x0
sh1add x17, x17, x18
fmul.d f16, f17, f18, rne
csrrs x15, fflags, x0
fadd.s f18, f15, f13, dyn
csrrs x18, fflags, x0
fcvt.l.s x19, f13, rmm
csrrs x13, fflags, x0
sh3add.uw x14, x17, x13
fmadd.s f16, f17, f15, f16, dyn
csrrs x18, fflags, x0
fcvt.d.wu f15, x15
csrrs x17, fflags, x0
li x11, 2415919061
c.sd x15, 16(x11)
bclri x20, x13, 9
fsqrt.d f20, f19, dyn
csrrs x15, fflags, x0
c.srli x14, 25
fcvt.d.lu f15, x20, rtz
csrrs x19, fflags, x0
fnmadd.d f18, f13, f20, f19, dyn
csrrs x16, fflags, x0
fsgnjn.s f16, f20, f20
csrrs x19, fflags, x0
fminm.s f18, f16, f14
csrrs x15, fflags, x0
fmv.d.x f18, x15
csrrs x20, fflags, x0
fli.d f17, 0.375
csrrs x15, fflags, x0
c.or x14, x15
xor x14, x15, x17
li x8, 2415919058
amomin.d.rl x15, x14, (x8)
fnmadd.d f20, f15, f14, f15, dyn
csrrs x16, fflags, x0
li x2, 2415919050
c.sdsp x18, 8(sp)
fcvt.d.s f15, f17
csrrs x19, fflags, x0
li x12, 2415919056
sb x17, 12(x12)
li x11, 2415919045
c.sd x13, 8(x11)
c.srli x13, 21
c.srai x13, 46
divu x15, x17, x20
li x12, 2415919039
amominu.w x16, x13, (x12)
sh3add.uw x13, x19, x13
sh1add x13, x20, x20
sllw x15, x16, x13
sh3add.uw x15, x14, x15
div x13, x14, x14
c.addiw x20, 6
fmadd.s f16, f13, f17, f19, rdn
csrrs x15, fflags, x0
srli x17, x17, 12
li x2, 2415919047
c.lwsp x13, 0(sp)
c.ebreak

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