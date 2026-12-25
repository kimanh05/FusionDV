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
li x13, 0x5caf9d869f1eb930
li x14, 0x5b3ee2e0e7bf3de2
li x15, 0xe321847329e70b44
li x16, 0xbe547da369021ee9
li x17, 0x10a3f51d85a56e69
li x18, 0x4e4ac579ed8258f2
li x19, 0x36dd0a91c9f6a309
li x20, 0x89bf3ca667a451ca
li x8, 0x71f5e7879cffc39b
fmv.d.x f13, x8
li x8, 0x78b5e1053d772d2f
fmv.d.x f14, x8
li x8, 0xe0aa4b2cde3464fb
fmv.d.x f15, x8
li x8, 0x63d60cf919b6089b
fmv.d.x f16, x8
li x8, 0xe8005f37375995a3
fmv.d.x f17, x8
li x8, 0x6fe7c129f83c85d0
fmv.d.x f18, x8
li x8, 0x30e07ce6c62afc6
fmv.d.x f19, x8
li x8, 0x39dc8bd8f91ef736
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc3ff263f441131a4
sd x10, 0(x9)
li x10, 0x6cfa2da26dd83679
sd x10, 8(x9)
li x10, 0xb9ed36e130b0358
sd x10, 16(x9)
li x10, 0xf685cc71baada04d
sd x10, 24(x9)
li x10, 0xb1216edd8a4b8e6d
sd x10, 32(x9)
li x10, 0x33d4539959b6073f
sd x10, 40(x9)
li x10, 0xeb5c452f5709b9b6
sd x10, 48(x9)
li x10, 0x6383045f02a0f80b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.d.l f19, x13, dyn
csrrs x17, fflags, x0
andi x15, x18, -1510
subw x19, x20, x16
sh1add x18, x15, x20
li x8, 2415919038
amominu.d.aqrl x13, x19, (x8)
and x17, x16, x19
li x9, 2415919037
c.sd x15, 0(x9)
mul x16, x15, x13
xor x17, x14, x13
fence.i
fsgnj.s f17, f17, f17
csrrs x18, fflags, x0
fadd.s f14, f16, f15, dyn
csrrs x15, fflags, x0
srl x20, x16, x19
flt.d x17, f13, f13
csrrs x17, fflags, x0
addi x13, x14, 1757
cpop x18, x19
fmv.x.w x20, f19
csrrs x15, fflags, x0
fence.i
mulhu x19, x16, x15
fsqrt.s f19, f20, dyn
csrrs x15, fflags, x0
sh3add x14, x15, x19
fadd.d f14, f20, f20, rmm
csrrs x20, fflags, x0
bseti x13, x20, 25
mul x15, x17, x20
zext.h x13, x18
li x9, 2415919036
sh x20, 0(x9)
fence.i
csrrsi x19, frm, 3
fence.i
fadd.d f16, f18, f14, dyn
csrrs x15, fflags, x0
fcvt.wu.s x20, f20, dyn
csrrs x19, fflags, x0
c.lui x17, 0x1
clzw x13, x17
li x2, 2415919047
c.lwsp x16, 8(sp)
li x11, 2415919038
amomin.d.aqrl x20, x13, (x11)
c.addi16sp sp, 16
rem x18, x15, x13
fcvt.s.w f15, x16, rup
csrrs x14, fflags, x0
fcvt.s.w f18, x15, dyn
csrrs x20, fflags, x0
li x13, 1124179416
csrrw x16, dcsr, x13
fcvt.s.lu f14, x17, dyn
csrrs x19, fflags, x0
fmax.d f17, f14, f18
csrrs x17, fflags, x0
minu x17, x16, x20
li x2, 2415919068
c.lwsp x15, 8(sp)
li x8, 2415919056
fsd f20, 10(x8)
csrrs x16, fflags, x0
sll x14, x13, x15
xor x16, x14, x14
addw x16, x15, x17
fmv.w.x f14, x18
csrrs x17, fflags, x0
sh2add.uw x14, x20, x13
clzw x15, x18
c.addi16sp sp, 16
fclass.s x15, f17
csrrs x17, fflags, x0
fadd.d f17, f18, f16, rmm
csrrs x18, fflags, x0
divuw x14, x16, x13
fminm.d f20, f15, f14
csrrs x14, fflags, x0
fclass.d x14, f16
csrrs x20, fflags, x0
c.sub x15, x13
li x12, 2415919063
lbu x18, 3(x12)
flt.s x17, f15, f15
csrrs x14, fflags, x0
fsub.s f18, f17, f20, rup
csrrs x20, fflags, x0
ctz x14, x20
slli.uw x13, x15, 19
li x10, 2415919069
c.sw x13, 8(x10)
fsgnjx.d f19, f14, f20
csrrs x20, fflags, x0
divuw x19, x19, x13
remw x16, x18, x16
froundnx.d f16, f15, dyn
csrrs x14, fflags, x0
li x11, 2415919055
amomin.d.rl x20, x14, (x11)
flt.s x20, f18, f19
csrrs x18, fflags, x0
fcvt.l.d x15, f18, dyn
csrrs x19, fflags, x0
fminm.s f14, f16, f17
csrrs x15, fflags, x0
divuw x16, x19, x17
c.add x20, x13
li x11, 2415919072
lbu x14, 3(x11)
bclr x18, x16, x16
mulhsu x14, x20, x15
srl x16, x17, x15
li x2, 2415919054
c.lwsp x18, 0(sp)
fsqrt.d f13, f19, dyn
csrrs x19, fflags, x0
fli.d f18, 0x1.0p-4
csrrs x16, fflags, x0
fcvt.wu.s x13, f14, dyn
csrrs x13, fflags, x0
addiw x16, x15, 910
li x2, 2415919056
c.sdsp x13, 8(sp)
srl x18, x13, x20
fcvt.w.d x18, f17, rmm
csrrs x14, fflags, x0
li x2, 2415919063
c.ldsp x14, 8(sp)
fence.i
fence.i
fcvt.w.s x19, f17, rne
csrrs x16, fflags, x0
li x8, 2415919065
amomaxu.w x20, x14, (x8)
fcvt.lu.d x18, f19, rtz
csrrs x15, fflags, x0
li x11, 2415919033
amomin.d.rl x15, x18, (x11)
c.srli x14, 10
c.or x15, x15
c.lui x15, 0xffff7
c.xor x13, x14
fmv.d.x f17, x17
csrrs x15, fflags, x0
fle.s x15, f15, f14
csrrs x15, fflags, x0
mul x15, x19, x18
li x11, 2415919054
lh x15, 4(x11)
li x12, 2415919035
amoswap.w.rl x15, x16, (x12)
fmin.s f14, f14, f16
csrrs x20, fflags, x0
c.addw x15, x14
sh3add.uw x17, x20, x14
fcvt.l.s x13, f17, dyn
csrrs x16, fflags, x0
fmin.s f19, f14, f16
csrrs x15, fflags, x0
fsgnj.d f15, f15, f16
csrrs x17, fflags, x0
c.addiw x20, 19
fltq.d x15, f16, f16
csrrs x14, fflags, x0
zext.h x15, x17
fcvt.w.s x15, f15, dyn
csrrs x19, fflags, x0
fnmadd.s f16, f18, f16, f15, rdn
csrrs x16, fflags, x0
li x2, 2415919037
c.swsp x20, 8(sp)
fcvt.d.s f16, f16
csrrs x15, fflags, x0
fcvt.l.d x19, f17, dyn
csrrs x17, fflags, x0
clzw x16, x19
lui x20, 561152
fence iow, irw
sra x20, x20, x19
li x2, 2415919051
c.sdsp x13, 0(sp)
sltiu x14, x13, -479
sh3add.uw x13, x20, x14
fcvtmod.w.d x16, f16, rtz
csrrs x13, fflags, x0
srlw x14, x13, x18
li x12, 2415919067
amominu.d.aq x16, x18, (x12)
subw x20, x14, x19
bseti x20, x20, 0
li x12, 2415919034
c.sw x13, 16(x12)
li x12, 2415919059
ld x19, 9(x12)
fsgnj.s f15, f15, f14
csrrs x14, fflags, x0
li x2, 2415919041
c.ldsp x14, 16(sp)
sh2add.uw x19, x17, x16
fcvtmod.w.d x20, f20, rtz
csrrs x17, fflags, x0
fmul.s f16, f18, f15, rmm
csrrs x19, fflags, x0
li x8, 2415919063
sd x15, 1(x8)
li x12, 2415919035
amoand.w.aq x20, x17, (x12)
li x8, 2415919062
amominu.d.rl x19, x16, (x8)
srl x14, x14, x18
fcvtmod.w.d x20, f15, rtz
csrrs x20, fflags, x0
c.subw x14, x13
cpop x19, x19
fsqrt.s f19, f18, rup
csrrs x14, fflags, x0
li x10, 2415919045
lbu x13, 10(x10)
fcvtmod.w.d x20, f19, rtz
csrrs x17, fflags, x0
fsqrt.d f13, f13, rne
csrrs x19, fflags, x0
binvi x14, x19, 4
li x12, 2415919063
c.ld x15, 16(x12)
fclass.d x14, f13
csrrs x14, fflags, x0
fmadd.s f18, f14, f19, f20, rne
csrrs x19, fflags, x0
sra x19, x18, x19
c.lui x15, 0x17
fence.i
flt.d x14, f16, f13
csrrs x15, fflags, x0
fcvt.l.d x17, f18, rdn
csrrs x16, fflags, x0
slt x17, x19, x16
sh3add x19, x17, x16
div x20, x20, x20
li x8, 2415919049
amoswap.w x14, x14, (x8)
srli x20, x16, 62
fcvt.d.l f18, x14, dyn
csrrs x19, fflags, x0
ctz x14, x18
fround.s f17, f20, rmm
csrrs x13, fflags, x0
li x10, 2415919038
amomaxu.d.aq x17, x13, (x10)
xor x16, x14, x17
divu x14, x13, x14
sext.h x18, x16
fmaxm.s f16, f17, f13
csrrs x19, fflags, x0
sltiu x20, x18, 1586
and x18, x17, x19
fmv.w.x f20, x18
csrrs x14, fflags, x0
fsgnj.d f19, f13, f18
csrrs x18, fflags, x0
fnmsub.d f13, f17, f20, f18, dyn
csrrs x20, fflags, x0
li x12, 2415919042
amominu.w x18, x18, (x12)
sra x18, x20, x15
fsgnjn.d f14, f13, f13
csrrs x19, fflags, x0
fdiv.d f14, f15, f18, rdn
csrrs x15, fflags, x0
li x2, 2415919042
c.ldsp x19, 16(sp)
li x9, 2415919049
lbu x19, 12(x9)
li x11, 2415919035
amoadd.w.aqrl x20, x16, (x11)
li x10, 2415919053
amoxor.d x17, x17, (x10)
xori x17, x17, -1050
fcvt.w.d x13, f16, rmm
csrrs x17, fflags, x0
fence.i
fmin.s f20, f20, f13
csrrs x14, fflags, x0
fence.i
or x16, x15, x16
li x9, 2415919071
sw x16, 7(x9)
froundnx.s f14, f20, dyn
csrrs x20, fflags, x0
fdiv.s f15, f16, f14, rtz
csrrs x14, fflags, x0
li x11, 2415919032
fsd f19, 14(x11)
csrrs x15, fflags, x0
c.sub x15, x13
fle.s x18, f13, f17
csrrs x14, fflags, x0
clzw x18, x18
fle.s x13, f13, f16
csrrs x13, fflags, x0
slli.uw x16, x17, 48
c.add x20, x17
c.li x16, -4
xori x20, x14, -1594
fclass.s x20, f16
csrrs x14, fflags, x0
sltiu x14, x13, -257
fltq.d x13, f15, f18
csrrs x13, fflags, x0
fround.d f14, f14, dyn
csrrs x14, fflags, x0
subw x20, x18, x18
fmaxm.d f13, f19, f20
csrrs x15, fflags, x0
c.addw x13, x15
sub x18, x20, x16
and x14, x13, x15
li x11, 2415919055
amoadd.d.aqrl x17, x13, (x11)
li x9, 2415919033
amoadd.w x20, x15, (x9)
li x10, 2415919071
amoxor.w.aq x20, x16, (x10)
fence.i
divu x20, x20, x20
binv x17, x18, x15
fle.d x13, f17, f13
csrrs x16, fflags, x0
fsgnj.s f15, f15, f20
csrrs x13, fflags, x0
li x2, 2415919059
c.sdsp x16, 16(sp)
fli.d f18, 3.0
csrrs x14, fflags, x0
li x10, 2415919068
fsw f20, 3(x10)
csrrs x14, fflags, x0
sh1add.uw x16, x18, x16
csrrsi x19, dscratch1, 10
li x8, 2415919072
amominu.w.rl x16, x17, (x8)
subw x14, x14, x14
fcvt.s.lu f19, x18, rne
csrrs x19, fflags, x0
fsgnj.d f15, f14, f13
csrrs x20, fflags, x0
fcvt.d.wu f19, x19
csrrs x20, fflags, x0
zext.h x20, x15
and x14, x14, x20
fmaxm.d f19, f14, f16
csrrs x13, fflags, x0
li x10, 2415919065
sw x20, 10(x10)
li x11, 2415919067
amoxor.d x16, x19, (x11)
li x11, 2415919068
lh x13, 15(x11)
c.lui x16, 0x12
li x2, 2415919047
c.sdsp x14, 0(sp)
fsub.s f16, f16, f19, dyn
csrrs x18, fflags, x0
c.addiw x17, 12
remuw x18, x14, x15
c.xor x13, x13
addiw x15, x17, 951
srli x19, x13, 25
li x10, 2415919043
lbu x16, 2(x10)
fcvt.d.l f14, x15, rtz
csrrs x17, fflags, x0
divuw x17, x18, x20
bclr x18, x14, x16
li x11, 2415919068
flw f14, 2(x11)
csrrs x18, fflags, x0
li x12, 2415919036
amoor.d x17, x14, (x12)
clzw x19, x17
sh3add x19, x13, x17
binvi x15, x14, 7
fcvt.lu.s x19, f14, dyn
csrrs x20, fflags, x0
mulw x20, x20, x20
fcvt.s.wu f17, x19, rtz
csrrs x14, fflags, x0
sh2add.uw x19, x14, x15
fcvt.d.s f18, f17
csrrs x20, fflags, x0
ctzw x13, x16
fmul.d f17, f19, f19, rdn
csrrs x13, fflags, x0
srliw x16, x13, 30
fclass.s x19, f14
csrrs x17, fflags, x0
fcvt.lu.s x15, f15, dyn
csrrs x15, fflags, x0
addi x13, x15, 1581
srliw x20, x16, 15
fle.s x16, f13, f13
csrrs x18, fflags, x0
li x11, 2415919059
amomaxu.w x18, x20, (x11)
sh1add x18, x17, x14
feq.d x17, f20, f15
csrrs x19, fflags, x0
slli.uw x15, x13, 23
fcvt.d.s f16, f14
csrrs x15, fflags, x0
fmax.d f16, f14, f18
csrrs x17, fflags, x0
fsqrt.s f14, f13, dyn
csrrs x14, fflags, x0
divu x16, x20, x14
li x8, 2415919033
lb x16, 3(x8)
li x11, 2415919067
fld f20, 5(x11)
csrrs x13, fflags, x0
fcvt.wu.s x18, f13, rup
csrrs x20, fflags, x0
froundnx.s f17, f19, dyn
csrrs x20, fflags, x0
slti x19, x14, 15
flt.s x18, f15, f16
csrrs x19, fflags, x0
fence.i
divw x17, x18, x17
li x9, 2415919063
c.sd x13, 0(x9)
fli.s f14, 0x1.0p-4
csrrs x17, fflags, x0
sh2add.uw x17, x16, x17
fmul.s f13, f14, f19, rtz
csrrs x20, fflags, x0
c.li x18, 13
feq.s x17, f15, f16
csrrs x16, fflags, x0
fence ir, ior
mulhsu x17, x19, x13
rem x18, x20, x17
fleq.d x14, f15, f13
csrrs x14, fflags, x0
froundnx.d f18, f20, rdn
csrrs x13, fflags, x0
li x2, 2415919060
c.ldsp x13, 0(sp)
sub x20, x13, x19
fcvt.s.lu f13, x16, rdn
csrrs x17, fflags, x0
fsgnjn.d f19, f16, f16
csrrs x20, fflags, x0
add x14, x17, x13
subw x19, x20, x13
li x9, 2415919049
sd x13, 11(x9)
fclass.d x15, f15
csrrs x19, fflags, x0
li x8, 2415919069
amoswap.d.aq x16, x19, (x8)
fence.i
ctz x17, x13
xori x18, x15, 1321
li x11, 2415919060
amominu.d.aq x20, x13, (x11)
bset x19, x16, x14
fltq.d x16, f20, f16
csrrs x13, fflags, x0
fcvt.s.d f20, f14, rtz
csrrs x18, fflags, x0
li x8, 2415919061
fld f18, 13(x8)
csrrs x15, fflags, x0
c.slli x13, 38
add x13, x16, x17
srli x16, x20, 28
fcvt.s.wu f15, x17, rmm
csrrs x18, fflags, x0
fdiv.d f15, f17, f18, rdn
csrrs x20, fflags, x0
fmv.d.x f15, x15
csrrs x18, fflags, x0
li x12, 2415919068
amoswap.d.aqrl x13, x16, (x12)
li x10, 2415919050
sh x15, 6(x10)
li x2, 2415919037
c.swsp x14, 4(sp)
feq.s x15, f19, f15
csrrs x17, fflags, x0
fmv.x.d x14, f17
csrrs x19, fflags, x0
fmv.d.x f19, x20
csrrs x13, fflags, x0
li x12, 2415919042
amoand.w.rl x19, x19, (x12)
fcvt.lu.d x15, f19, rtz
csrrs x18, fflags, x0
fcvt.d.w f20, x13
csrrs x17, fflags, x0
fli.d f16, 1.5
csrrs x13, fflags, x0
li x10, 2415919048
lbu x19, 9(x10)
fmul.d f19, f19, f19, rne
csrrs x20, fflags, x0
addw x13, x18, x15
fleq.d x20, f16, f16
csrrs x20, fflags, x0
fcvt.w.s x16, f13, rdn
csrrs x19, fflags, x0
sllw x18, x16, x14
sub x16, x16, x20
clz x16, x16
li x8, 2415919044
fsw f14, 1(x8)
csrrs x19, fflags, x0
li x12, 2415919055
flw f14, 10(x12)
csrrs x18, fflags, x0
divu x13, x17, x17
li x2, 2415919066
c.ldsp x15, 0(sp)
li x10, 2415919039
amoadd.d x15, x20, (x10)
binv x16, x14, x14
fmsub.s f16, f15, f17, f13, rup
csrrs x18, fflags, x0
froundnx.d f19, f20, dyn
csrrs x15, fflags, x0
bclri x18, x19, 42
mulhsu x14, x19, x14
fle.d x13, f18, f16
csrrs x17, fflags, x0
binv x16, x18, x13
clzw x16, x14
srli x19, x14, 15
binv x20, x18, x13
fle.s x14, f19, f18
csrrs x19, fflags, x0
fnmadd.d f16, f13, f20, f17, dyn
csrrs x20, fflags, x0
li x2, 2415919033
c.lwsp x20, 12(sp)
li x11, 2415919049
amoswap.d.rl x14, x17, (x11)
fence.tso
max x14, x19, x17
froundnx.s f13, f14, rdn
csrrs x17, fflags, x0
c.mv x20, x16
bseti x20, x19, 46
fcvt.l.d x17, f18, rtz
csrrs x19, fflags, x0
c.addw x15, x15
fltq.d x13, f18, f14
csrrs x17, fflags, x0
fdiv.d f16, f14, f19, dyn
csrrs x13, fflags, x0
fmin.d f20, f14, f17
csrrs x18, fflags, x0
zext.h x20, x13
li x12, 2415919061
amoswap.d.aqrl x19, x17, (x12)
ori x20, x19, -773
li x11, 2415919058
amomin.d x20, x17, (x11)
c.andi x14, -17
fcvt.s.lu f15, x20, rdn
csrrs x15, fflags, x0
fsgnjx.d f13, f17, f20
csrrs x16, fflags, x0
c.srai x13, 33
li x8, 2415919032
amoadd.d.rl x18, x20, (x8)
fcvt.s.d f13, f15, dyn
csrrs x15, fflags, x0
li x9, 2415919045
amoor.d.rl x13, x13, (x9)
sraw x19, x14, x14
li x8, 2415919066
sd x18, 6(x8)
fsgnjx.d f15, f14, f13
csrrs x15, fflags, x0
sltu x20, x15, x16
remw x18, x16, x20
fmv.x.w x15, f14
csrrs x17, fflags, x0
feq.s x16, f19, f13
csrrs x18, fflags, x0
remuw x15, x17, x20
li x2, 2415919049
c.ldsp x18, 16(sp)
fmv.x.d x18, f19
csrrs x19, fflags, x0
lui x14, 466944
fmadd.s f15, f17, f16, f13, rup
csrrs x13, fflags, x0
remuw x17, x16, x20
froundnx.s f15, f19, rtz
csrrs x19, fflags, x0
fcvt.s.lu f14, x18, dyn
csrrs x13, fflags, x0
fcvt.wu.d x19, f18, rup
csrrs x17, fflags, x0
li x9, 2415919037
amoor.d.aq x15, x17, (x9)
fmadd.s f19, f19, f13, f16, dyn
csrrs x18, fflags, x0
fmv.x.d x19, f15
csrrs x20, fflags, x0
fcvtmod.w.d x13, f19, rtz
csrrs x15, fflags, x0
sra x18, x17, x13
mulw x13, x19, x19
bexti x15, x18, 21
fmax.d f16, f15, f15
csrrs x17, fflags, x0
clzw x14, x16
li x11, 2415919047
amominu.d.rl x15, x20, (x11)
fltq.s x15, f13, f16
csrrs x15, fflags, x0
bseti x16, x19, 46
fence.i
c.slli x13, 32
cpopw x17, x13
fnmsub.s f13, f14, f13, f15, rne
csrrs x16, fflags, x0
li x10, 2415919038
lb x13, 16(x10)
fcvt.w.s x13, f14, rup
csrrs x13, fflags, x0
bext x14, x17, x13
minu x17, x20, x13
fltq.s x18, f15, f17
csrrs x13, fflags, x0
fcvt.d.lu f20, x19, rup
csrrs x20, fflags, x0
bset x13, x19, x15
li x8, 2415919064
fsw f13, 12(x8)
csrrs x19, fflags, x0
fadd.s f14, f19, f15, rup
csrrs x16, fflags, x0
li x12, 2415919033
amoxor.w.aq x14, x20, (x12)
li x10, 2415919064
c.ld x14, 0(x10)
c.addiw x15, 27
li x10, 2415919044
amomax.w.aqrl x13, x14, (x10)
li x10, 2415919050
lhu x13, 7(x10)
orc.b x17, x20
fclass.d x17, f15
csrrs x15, fflags, x0
c.xor x13, x13
fsub.s f13, f16, f19, rtz
csrrs x18, fflags, x0
c.andi x13, 24
remw x18, x14, x14
flt.s x17, f15, f17
csrrs x17, fflags, x0
li x11, 2415919041
lbu x19, 6(x11)
li x11, 2415919059
lb x19, 0(x11)
divu x17, x16, x15
fmul.d f15, f13, f18, rdn
csrrs x20, fflags, x0
c.li x20, -1
orc.b x14, x20
c.srai x14, 34
xor x14, x18, x20
ori x19, x19, -470
fcvt.lu.s x20, f14, dyn
csrrs x16, fflags, x0
fsqrt.d f18, f17, dyn
csrrs x15, fflags, x0
zext.h x16, x13
fadd.d f18, f16, f13, dyn
csrrs x20, fflags, x0
maxu x17, x15, x13
li x14, 5
csrrw x13, mcause, x14
addi x13, x16, 826
srliw x19, x16, 16
li x2, 2415919034
c.swsp x15, 16(sp)
fnmadd.d f13, f17, f15, f15, rup
csrrs x15, fflags, x0
xori x16, x15, -277
fmv.x.d x13, f16
csrrs x14, fflags, x0
li x14, -4117441037473425474
csrrs x17, cycle, x14
zext.h x14, x13
flt.s x17, f16, f15
csrrs x20, fflags, x0
fround.d f17, f15, rup
csrrs x18, fflags, x0
c.lui x20, 0xfffe6
binv x16, x13, x19
li x11, 2415919061
sh x13, 9(x11)
bclr x16, x19, x19
fcvt.s.wu f17, x15, rmm
csrrs x13, fflags, x0
fmaxm.d f19, f16, f19
csrrs x15, fflags, x0
fence i, irw
addw x13, x17, x15
feq.s x13, f20, f13
csrrs x19, fflags, x0
c.nop
flt.s x17, f19, f16
csrrs x14, fflags, x0
fround.s f19, f13, rtz
csrrs x15, fflags, x0
fadd.d f18, f14, f15, rtz
csrrs x16, fflags, x0
li x9, 2415919037
amoor.w x13, x15, (x9)
fli.d f20, 0x1.0p-7
csrrs x13, fflags, x0
li x12, 2415919059
c.lw x13, 0(x12)
li x8, 2415919068
amoor.d x17, x16, (x8)
slt x15, x19, x13
fence.i
c.addw x13, x14
addi x20, x14, -1719
minu x14, x20, x17
max x20, x16, x17
fcvt.l.s x14, f17, rup
csrrs x20, fflags, x0
li x11, 2415919072
fsw f17, 4(x11)
csrrs x16, fflags, x0
addi x15, x13, 853
c.ebreak
fcvt.d.wu f13, x19
csrrs x13, fflags, x0
fsqrt.s f13, f13, rtz
csrrs x13, fflags, x0
min x18, x19, x13
srai x13, x14, 54
c.addi16sp sp, 16
li x11, 2415919037
amominu.w x20, x14, (x11)
xori x20, x13, 1535
fmaxm.d f15, f20, f13
csrrs x19, fflags, x0
or x18, x18, x17
mulw x18, x15, x14
sraiw x13, x18, 15
addi x13, x20, 508
fmul.d f13, f18, f18, dyn
csrrs x18, fflags, x0
clzw x15, x15
sh2add.uw x16, x18, x16
li x8, 2415919066
ld x20, 1(x8)
li x9, 2415919037
sb x18, 8(x9)
xor x18, x20, x19
fcvt.s.l f15, x20, rup
csrrs x15, fflags, x0
or x13, x18, x13
fnmadd.d f15, f19, f17, f17, dyn
csrrs x16, fflags, x0
c.srli x13, 33
ctz x16, x14
fence.i
slli.uw x16, x16, 35
c.lui x20, 0xffff6
li x8, 2415919039
amomin.w.aqrl x17, x19, (x8)
slli x14, x15, 57
li x10, 2415919040
amoxor.d x13, x19, (x10)
sh2add x17, x14, x14
bseti x20, x15, 61
li x9, 2415919066
amoor.w.aqrl x20, x20, (x9)
fcvt.s.wu f18, x15, rne
csrrs x14, fflags, x0
fcvt.s.l f20, x17, rtz
csrrs x17, fflags, x0
divw x14, x13, x19
fadd.d f19, f16, f18, dyn
csrrs x17, fflags, x0
fmin.d f20, f13, f14
csrrs x19, fflags, x0
fence.i
fmv.w.x f19, x18
csrrs x14, fflags, x0
li x8, 2415919056
amomin.d.rl x18, x20, (x8)
srai x13, x13, 43
li x11, 2415919039
c.sw x13, 12(x11)
mulhsu x14, x20, x13
fsgnjn.s f20, f14, f19
csrrs x18, fflags, x0
fle.s x13, f14, f17
csrrs x18, fflags, x0
li x12, 2415919065
amoswap.w.aqrl x18, x20, (x12)
fmaxm.d f16, f14, f13
csrrs x19, fflags, x0
mulw x16, x14, x13
ori x15, x15, 1104
srliw x17, x16, 3
li x9, 2415919050
amoand.d.aq x17, x14, (x9)
fence.i
slt x15, x14, x13
li x11, 2415919045
amomax.d.rl x14, x20, (x11)
c.addi16sp sp, 16
li x2, 2415919051
c.sdsp x16, 16(sp)
fsub.s f13, f18, f14, rtz
csrrs x16, fflags, x0
li x11, 2415919040
lwu x18, 14(x11)
ctz x16, x15
sh2add x17, x13, x20
fmaxm.d f16, f15, f17
csrrs x20, fflags, x0
sh2add.uw x17, x14, x19
fmadd.s f16, f15, f20, f16, dyn
csrrs x15, fflags, x0
fround.s f14, f18, rdn
csrrs x15, fflags, x0
fsgnjn.s f15, f16, f15
csrrs x15, fflags, x0
mulhsu x18, x16, x16
li x9, 2415919042
amoand.w.rl x15, x15, (x9)
fcvt.s.wu f15, x18, dyn
csrrs x20, fflags, x0
fsqrt.d f18, f16, rne
csrrs x18, fflags, x0
cpop x13, x20
li x9, 2415919070
fsw f20, 11(x9)
csrrs x20, fflags, x0
li x8, 2415919053
amoswap.d.aq x16, x17, (x8)
c.lui x15, 0x12
c.andi x15, 22
li x12, 2415919058
sd x17, 2(x12)
binv x19, x18, x19
addw x13, x15, x20
fence orw, irw
c.and x14, x14
xor x19, x16, x20
c.mv x16, x14
c.addiw x20, 31
flt.d x18, f15, f15
csrrs x18, fflags, x0
li x8, 2415919064
amominu.d.aq x20, x15, (x8)
mulw x14, x15, x16
divuw x13, x15, x20
srliw x20, x16, 25
fmax.d f18, f19, f16
csrrs x20, fflags, x0
ctzw x14, x16
addw x20, x19, x16
li x8, 2415919061
lhu x13, 9(x8)
li x9, 2415919068
fsd f17, 6(x9)
csrrs x13, fflags, x0
fnmsub.s f17, f17, f19, f15, dyn
csrrs x20, fflags, x0
li x2, 2415919044
c.lwsp x13, 4(sp)
srliw x17, x18, 0
fsgnjn.d f14, f19, f17
csrrs x19, fflags, x0
slli x17, x16, 21
divu x13, x18, x13
li x9, 2415919044
amomaxu.w.aqrl x15, x15, (x9)
li x12, 2415919037
amomaxu.d.aqrl x15, x17, (x12)
fence.i
mulhu x17, x19, x15
c.andi x14, 27
c.addw x13, x13
fminm.s f18, f13, f15
csrrs x14, fflags, x0
c.xor x15, x13
fsgnjn.d f18, f18, f13
csrrs x13, fflags, x0
c.lui x18, 0xffffb
fadd.d f15, f18, f19, rdn
csrrs x14, fflags, x0
fsgnj.s f14, f16, f13
csrrs x19, fflags, x0
li x8, 2415919044
ld x16, 8(x8)
slt x14, x14, x16
subw x18, x20, x17
fcvt.wu.s x14, f14, dyn
csrrs x13, fflags, x0
ori x14, x20, -562
c.mv x13, x20
fence.i
c.and x14, x13
li x12, 2415919039
fsd f13, 8(x12)
csrrs x15, fflags, x0
li x2, 2415919032
c.ldsp x20, 16(sp)
li x10, 2415919069
lwu x17, 15(x10)
fclass.d x20, f19
csrrs x13, fflags, x0
addw x14, x18, x18
fcvt.l.d x14, f15, rtz
csrrs x13, fflags, x0
flt.s x16, f18, f18
csrrs x17, fflags, x0
fcvtmod.w.d x13, f13, rtz
csrrs x20, fflags, x0
li x12, 2415919046
fld f17, 15(x12)
csrrs x16, fflags, x0
fsgnj.s f13, f13, f19
csrrs x16, fflags, x0
xor x16, x17, x16
fltq.s x15, f18, f17
csrrs x19, fflags, x0
li x9, 2415919045
sw x16, 7(x9)
fmv.w.x f17, x17
csrrs x19, fflags, x0
bseti x13, x20, 27
fcvt.d.wu f15, x14
csrrs x18, fflags, x0
fcvt.d.l f13, x14, rne
csrrs x16, fflags, x0
sh3add x20, x15, x14
clz x16, x13
clz x15, x16
li x14, 3
csrrs x17, frm, x14
li x8, 2415919035
amoxor.w x19, x17, (x8)
li x11, 2415919040
sw x13, 3(x11)
fclass.s x13, f19
csrrs x13, fflags, x0
c.subw x15, x13
c.add x14, x13
sh3add x17, x16, x18
fmaxm.d f18, f18, f19
csrrs x14, fflags, x0
fsgnjn.s f15, f16, f15
csrrs x19, fflags, x0
andi x17, x13, 685
cpop x19, x16
fmsub.s f13, f18, f18, f18, rup
csrrs x17, fflags, x0
fcvt.wu.d x16, f16, rtz
csrrs x16, fflags, x0
add x20, x19, x20
minu x17, x20, x18
c.and x15, x14
li x2, 2415919036
c.lwsp x17, 0(sp)
c.addi x16, -20
li x8, 2415919037
sw x13, 6(x8)
fdiv.s f17, f13, f16, rup
csrrs x20, fflags, x0
srai x13, x20, 62
li x10, 2415919035
amomaxu.w.aqrl x13, x20, (x10)
li x11, 2415919043
amoswap.d.aq x16, x16, (x11)
max x15, x20, x18
mulhu x15, x16, x13
li x10, 2415919039
flw f16, 9(x10)
csrrs x14, fflags, x0
clzw x16, x15
li x10, 2415919049
lh x13, 5(x10)
bseti x19, x13, 52
fence.i
li x11, 2415919035
ld x20, 0(x11)
sh1add.uw x13, x15, x15
srlw x13, x13, x20
fmin.s f13, f16, f13
csrrs x15, fflags, x0
and x16, x15, x16
fcvtmod.w.d x15, f16, rtz
csrrs x13, fflags, x0
sh3add.uw x15, x16, x14
li x11, 2415919055
amoor.w.rl x13, x14, (x11)
bset x15, x19, x19
fsgnjx.d f20, f18, f18
csrrs x15, fflags, x0
fcvt.l.d x17, f13, dyn
csrrs x20, fflags, x0
mulw x16, x16, x13
c.lui x20, 0xffffc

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