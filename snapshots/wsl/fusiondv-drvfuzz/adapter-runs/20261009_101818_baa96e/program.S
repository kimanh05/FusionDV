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
li x13, 0x57c1434d6cad93fc
li x14, 0x92276e7cab7dab68
li x15, 0x248fcfce1bec7851
li x16, 0x85bfa539bee5b476
li x17, 0x2113c5802ce16276
li x18, 0x8530cb5a24039c9e
li x19, 0xc1ff198ee4a35bb
li x20, 0x4ee9caa4ab95cfa1
li x8, 0x2a9a997901ac03bf
fmv.d.x f13, x8
li x8, 0xd55187b755ccc82c
fmv.d.x f14, x8
li x8, 0xa8f74e1b3a65e34f
fmv.d.x f15, x8
li x8, 0x1a03ee028bd39b6e
fmv.d.x f16, x8
li x8, 0xf62e3ab056f993c6
fmv.d.x f17, x8
li x8, 0x79dc98ab88882d6e
fmv.d.x f18, x8
li x8, 0xbb7074593971b50e
fmv.d.x f19, x8
li x8, 0x98779fa86765e736
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x82b81fd0bedf337a
sd x10, 0(x9)
li x10, 0xebe15213cf99e3a2
sd x10, 8(x9)
li x10, 0x1cd0baaf86000710
sd x10, 16(x9)
li x10, 0x858e30ee7380257d
sd x10, 24(x9)
li x10, 0x8a99fdd790de469f
sd x10, 32(x9)
li x10, 0x7988206d8dfa12ab
sd x10, 40(x9)
li x10, 0x40a48454df5ecb42
sd x10, 48(x9)
li x10, 0xab7d42171de5540b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
sub x17, x13, x20
c.ebreak
fence.tso
li x2, 2415919064
c.swsp x14, 16(sp)
li x9, 2415919039
c.sd x15, 16(x9)
lui x18, 69632
andi x14, x15, -771
sh1add x19, x13, x18
clz x18, x16
flt.s x20, f16, f18
csrrs x13, fflags, x0
sub x20, x20, x14
fsub.s f15, f20, f13, rdn
csrrs x14, fflags, x0
li x12, 2415919067
amomax.d.aqrl x20, x15, (x12)
li x11, 2415919049
lwu x17, 3(x11)
fcvt.w.d x19, f19, rne
csrrs x17, fflags, x0
fmv.x.w x14, f17
csrrs x14, fflags, x0
slli x14, x19, 27
c.addi16sp sp, 16
fminm.d f18, f19, f20
csrrs x19, fflags, x0
fdiv.s f20, f15, f15, dyn
csrrs x15, fflags, x0
or x13, x15, x16
sllw x17, x18, x19
fmsub.d f18, f13, f15, f14, rup
csrrs x13, fflags, x0
fcvt.l.d x19, f19, dyn
csrrs x18, fflags, x0
feq.s x17, f13, f20
csrrs x19, fflags, x0
mulhu x15, x15, x14
li x20, -4612705135087701299
csrrc x19, mtval2, x20
c.xor x15, x13
addw x13, x20, x17
fmin.s f14, f18, f13
csrrs x13, fflags, x0
c.add x13, x16
fmaxm.s f17, f13, f13
csrrs x18, fflags, x0
fcvt.d.l f18, x20, rdn
csrrs x18, fflags, x0
fminm.d f19, f18, f13
csrrs x13, fflags, x0
li x11, 2415919051
c.ld x14, 16(x11)
mulhsu x20, x19, x13
fence.i
clzw x15, x13
li x10, 2415919068
sw x17, 11(x10)
li x8, 2415919067
amoxor.w.aqrl x19, x14, (x8)
li x8, 2415919061
c.sw x15, 0(x8)
fmin.s f13, f19, f15
csrrs x13, fflags, x0
fsub.d f19, f16, f15, dyn
csrrs x18, fflags, x0
fmadd.d f18, f18, f14, f18, rmm
csrrs x16, fflags, x0
li x8, 2415919047
fsd f20, 4(x8)
csrrs x15, fflags, x0
fmsub.d f16, f18, f19, f14, dyn
csrrs x18, fflags, x0
fmin.s f13, f14, f19
csrrs x19, fflags, x0
sub x14, x14, x14
fli.s f18, 0.625
csrrs x20, fflags, x0
sraiw x18, x16, 28
add x15, x13, x13
fltq.d x16, f16, f20
csrrs x17, fflags, x0
fcvt.w.s x20, f20, rdn
csrrs x13, fflags, x0
remu x19, x17, x18
froundnx.d f16, f13, dyn
csrrs x19, fflags, x0
fmaxm.d f18, f17, f19
csrrs x15, fflags, x0
fleq.s x15, f18, f15
csrrs x15, fflags, x0
c.add x15, x18
li x8, 2415919043
amominu.d.rl x20, x13, (x8)
sraw x17, x18, x17
sh1add x18, x19, x20
srlw x20, x13, x17
fence.i
remu x17, x15, x14
fcvt.l.d x19, f15, dyn
csrrs x14, fflags, x0
mulhu x16, x17, x16
remw x19, x18, x14
flt.d x18, f17, f20
csrrs x19, fflags, x0
div x16, x19, x15
bclr x20, x19, x17
li x2, 2415919032
c.lwsp x18, 8(sp)
fle.s x19, f20, f16
csrrs x14, fflags, x0
srli x17, x14, 9
sltu x16, x17, x20
fmadd.s f15, f13, f17, f19, rup
csrrs x19, fflags, x0
li x9, 2415919063
fsd f18, 2(x9)
csrrs x14, fflags, x0
li x11, 2415919036
amomaxu.w x18, x19, (x11)
c.srli x13, 60
ctzw x20, x17
fcvt.s.w f13, x15, rmm
csrrs x16, fflags, x0
fround.s f20, f18, dyn
csrrs x18, fflags, x0
feq.d x19, f19, f18
csrrs x17, fflags, x0
fsgnj.d f19, f16, f14
csrrs x18, fflags, x0
remuw x14, x17, x16
fence.i
li x10, 2415919066
amominu.d x17, x16, (x10)
fround.d f18, f14, dyn
csrrs x18, fflags, x0
bseti x13, x17, 48
fmv.x.d x14, f14
csrrs x13, fflags, x0
fmv.x.d x20, f20
csrrs x13, fflags, x0
li x10, 2415919034
amoadd.w.aqrl x15, x20, (x10)
mulh x16, x19, x16
and x19, x14, x13
clzw x19, x13
li x12, 2415919053
lb x15, 5(x12)
fnmadd.s f13, f13, f19, f18, rne
csrrs x16, fflags, x0
fli.s f19, 0x1.0p-8
csrrs x20, fflags, x0
li x10, 2415919050
fsd f14, 15(x10)
csrrs x18, fflags, x0
csrrwi x17, mscratch, 21
sh2add x20, x18, x19
or x15, x17, x16
addiw x16, x15, 837
li x9, 2415919040
lbu x19, 14(x9)
li x9, 2415919032
amominu.w.rl x20, x13, (x9)
remw x16, x13, x17
slt x15, x18, x13
divuw x20, x20, x17
fcvt.d.s f15, f18
csrrs x13, fflags, x0
li x8, 2415919038
amomaxu.w.rl x15, x20, (x8)
li x12, 2415919043
flw f15, 9(x12)
csrrs x17, fflags, x0
feq.d x19, f17, f13
csrrs x20, fflags, x0
li x11, 2415919040
c.sw x15, 0(x11)
li x8, 2415919066
amoand.d.aq x20, x16, (x8)
fadd.s f13, f18, f15, rtz
csrrs x19, fflags, x0
fsqrt.d f20, f16, rdn
csrrs x18, fflags, x0
sh2add.uw x16, x13, x20
bseti x20, x13, 7
fmv.d.x f16, x17
csrrs x17, fflags, x0
fcvt.wu.s x17, f20, rup
csrrs x17, fflags, x0
c.addi x16, 29
remw x19, x18, x16
slti x16, x13, 656
xor x15, x17, x20
fsgnjx.s f18, f18, f19
csrrs x19, fflags, x0
c.ebreak
sltiu x13, x18, 658
ori x17, x13, -125
cpopw x14, x19
fsgnj.s f17, f18, f20
csrrs x14, fflags, x0
fsub.s f16, f16, f15, rne
csrrs x19, fflags, x0
sext.h x20, x19
fsgnj.d f17, f13, f14
csrrs x19, fflags, x0
c.ebreak
minu x15, x15, x16
fcvt.d.l f13, x19, rdn
csrrs x14, fflags, x0
clzw x19, x20
li x9, 2415919069
amomaxu.w x15, x13, (x9)
fence.i
li x8, 2415919062
sd x19, 13(x8)
subw x17, x14, x14
fmsub.s f19, f16, f13, f17, dyn
csrrs x17, fflags, x0
fence.i
fclass.s x13, f18
csrrs x15, fflags, x0
fminm.s f16, f17, f17
csrrs x13, fflags, x0
c.addw x15, x13
li x11, 2415919045
amomaxu.d.aqrl x17, x17, (x11)
froundnx.d f14, f15, rdn
csrrs x20, fflags, x0
orc.b x18, x18
fcvt.lu.s x17, f13, rmm
csrrs x13, fflags, x0
bseti x13, x16, 41
fsgnj.d f13, f15, f20
csrrs x16, fflags, x0
fdiv.d f20, f16, f17, dyn
csrrs x18, fflags, x0
addw x17, x15, x19
fli.s f19, 0.375
csrrs x17, fflags, x0
fle.s x14, f15, f20
csrrs x17, fflags, x0
fmul.s f14, f16, f13, rup
csrrs x17, fflags, x0
fcvt.wu.s x13, f18, dyn
csrrs x17, fflags, x0
sh1add x17, x14, x17
binvi x18, x20, 7
bclr x13, x13, x17
srliw x17, x16, 5
fli.d f20, 0.5
csrrs x13, fflags, x0
li x9, 2415919050
amoadd.w x19, x17, (x9)
slliw x17, x16, 31
fdiv.d f19, f18, f18, dyn
csrrs x14, fflags, x0
fdiv.d f17, f14, f15, rdn
csrrs x16, fflags, x0
fence.i
fcvt.lu.s x18, f13, rdn
csrrs x16, fflags, x0
li x9, 2415919042
amoxor.d.rl x17, x14, (x9)
c.addi x19, 6
fsub.s f15, f15, f16, rup
csrrs x18, fflags, x0
fcvt.d.l f18, x16, rup
csrrs x18, fflags, x0
srl x14, x13, x13
li x10, 2415919043
lhu x14, 9(x10)
fcvt.l.d x19, f14, rtz
csrrs x18, fflags, x0
c.addi x13, 7
c.ebreak
c.add x16, x19
addi x17, x14, 637
srlw x16, x18, x14
c.xor x14, x15
fence.i
li x10, 2415919061
amoor.d.aqrl x19, x14, (x10)
fmax.d f15, f17, f18
csrrs x13, fflags, x0
fsgnj.s f20, f16, f14
csrrs x15, fflags, x0
flt.s x19, f19, f19
csrrs x20, fflags, x0
fsub.s f14, f16, f19, dyn
csrrs x20, fflags, x0
li x10, 2415919042
fsw f20, 5(x10)
csrrs x15, fflags, x0
bext x15, x17, x19
divu x19, x15, x17
li x2, 2415919033
c.sdsp x19, 16(sp)
srliw x16, x19, 3
sllw x18, x18, x15
li x9, 2415919072
sh x20, 1(x9)
fltq.s x15, f14, f16
csrrs x17, fflags, x0
c.subw x15, x13
fsub.s f14, f13, f17, rtz
csrrs x18, fflags, x0
fsgnjx.d f14, f20, f16
csrrs x19, fflags, x0
mulhu x13, x20, x18
c.addi x18, 30
li x9, 2415919054
c.ld x14, 16(x9)
fle.d x17, f17, f16
csrrs x19, fflags, x0
binvi x13, x19, 6
c.nop
sll x20, x17, x17
binv x14, x18, x18
fcvt.lu.s x17, f18, dyn
csrrs x18, fflags, x0
zext.h x16, x19
fsqrt.s f19, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919045
lwu x18, 11(x8)
fcvt.d.lu f14, x13, dyn
csrrs x15, fflags, x0
c.li x16, -15
fmadd.s f17, f19, f16, f14, dyn
csrrs x15, fflags, x0
li x12, 2415919040
sb x13, 13(x12)
c.li x13, 12
fmadd.d f17, f15, f16, f15, dyn
csrrs x19, fflags, x0
bclri x16, x19, 7
srai x18, x19, 10
orc.b x17, x19
froundnx.d f13, f14, rne
csrrs x19, fflags, x0
ctz x18, x14
c.nop
li x8, 2415919054
amoor.d.aqrl x13, x18, (x8)
c.srli x14, 58
lui x15, 311296
li x11, 2415919041
amoxor.d.rl x15, x13, (x11)
fence.i
c.li x15, 21
zext.h x19, x20
bseti x16, x18, 53
fltq.s x17, f15, f15
csrrs x16, fflags, x0
li x8, 2415919067
sb x17, 14(x8)
c.lui x19, 0xffff5
remu x15, x14, x13
li x10, 2415919035
c.ld x15, 16(x10)
sext.b x18, x15
c.ebreak
fadd.d f14, f16, f13, rdn
csrrs x13, fflags, x0
c.mv x19, x15
li x11, 2415919056
sh x16, 3(x11)
sltu x16, x17, x13
li x8, 2415919065
sh x20, 3(x8)
xor x17, x15, x19
sll x15, x18, x17
flt.d x14, f20, f18
csrrs x17, fflags, x0
li x8, 2415919035
c.sw x14, 0(x8)
maxu x13, x20, x16
fence.i
fence.i
fmax.d f19, f15, f19
csrrs x18, fflags, x0
fcvt.lu.d x19, f20, rne
csrrs x13, fflags, x0
maxu x20, x16, x19
fcvt.d.wu f20, x15
csrrs x13, fflags, x0
li x11, 2415919051
amominu.d.aq x20, x15, (x11)
fmul.s f16, f18, f17, rmm
csrrs x17, fflags, x0
sh2add x19, x18, x18
min x17, x20, x13
c.and x15, x15
fmaxm.s f16, f13, f13
csrrs x17, fflags, x0
li x11, 2415919056
sd x14, 9(x11)
li x11, 2415919060
amominu.d x19, x14, (x11)
slti x13, x14, 1801
fmadd.s f14, f19, f20, f16, rmm
csrrs x15, fflags, x0
c.addi x15, -11
fsub.d f18, f18, f14, rne
csrrs x14, fflags, x0
bclr x18, x19, x20
add.uw x16, x20, x14
sh1add.uw x16, x19, x14
c.and x14, x15
fmadd.d f17, f14, f14, f14, dyn
csrrs x16, fflags, x0
fltq.d x15, f20, f14
csrrs x17, fflags, x0
fmv.w.x f20, x20
csrrs x15, fflags, x0
li x12, 2415919044
lh x14, 14(x12)
li x8, 2415919067
ld x18, 16(x8)
c.mv x14, x17
sub x15, x15, x14
fence.i
bexti x20, x13, 15
srai x13, x18, 59
li x9, 2415919052
amoxor.w.aqrl x17, x20, (x9)
bseti x15, x14, 58
li x2, 2415919042
c.lwsp x18, 0(sp)
c.add x14, x18
c.addi x20, -6
fmax.s f14, f15, f19
csrrs x13, fflags, x0
li x12, 2415919041
lw x19, 5(x12)
c.srai x15, 16
fsub.s f17, f19, f13, rne
csrrs x20, fflags, x0
orc.b x13, x18
div x18, x19, x14
fdiv.s f16, f17, f16, rdn
csrrs x17, fflags, x0
divuw x20, x18, x20
divuw x14, x13, x18
divu x18, x14, x19
bexti x18, x17, 53
fsqrt.s f16, f20, rtz
csrrs x13, fflags, x0
li x12, 2415919047
amomax.w x15, x19, (x12)
fltq.d x19, f17, f15
csrrs x13, fflags, x0
mulhsu x15, x19, x14
bseti x14, x20, 34
li x8, 2415919062
lh x13, 0(x8)
li x9, 2415919041
ld x13, 0(x9)
max x15, x15, x18
li x10, 2415919054
amoswap.d.aq x19, x16, (x10)
fsgnjx.s f16, f14, f20
csrrs x16, fflags, x0
and x20, x17, x17
xori x16, x20, -1745
fcvt.lu.d x20, f18, rne
csrrs x13, fflags, x0
srli x19, x14, 40
fcvt.w.s x16, f13, rmm
csrrs x15, fflags, x0
fcvt.d.wu f13, x16
csrrs x15, fflags, x0
addi x19, x15, 1160
ctz x14, x19
li x8, 2415919039
c.sd x13, 16(x8)
li x2, 2415919071
c.ldsp x18, 0(sp)
binvi x20, x14, 5
remw x16, x16, x15
c.and x15, x13
add x15, x19, x13
c.addw x13, x15
srlw x19, x20, x14
ctz x17, x13
fsgnj.s f13, f18, f18
csrrs x15, fflags, x0
sh3add x15, x15, x20
fcvt.d.l f15, x20, rmm
csrrs x16, fflags, x0
li x8, 2415919057
sh x19, 12(x8)
csrrsi x14, mtval2, 9
fence.tso
fcvt.w.d x16, f14, rmm
csrrs x13, fflags, x0
addw x13, x17, x18
li x8, 2415919065
amominu.d.aq x18, x16, (x8)
sll x17, x13, x15
li x9, 2415919064
amomax.w.aqrl x15, x20, (x9)
rem x14, x19, x17
c.ebreak
fcvt.d.lu f14, x14, dyn
csrrs x17, fflags, x0
li x11, 2415919045
lh x17, 2(x11)
mulh x13, x14, x19
feq.d x16, f13, f13
csrrs x19, fflags, x0
li x11, 2415919067
lbu x17, 7(x11)
ori x13, x17, 271
fcvt.w.d x16, f13, rmm
csrrs x13, fflags, x0
fsgnjn.d f15, f13, f20
csrrs x20, fflags, x0
fmsub.d f15, f14, f18, f18, rdn
csrrs x20, fflags, x0
fsgnjx.d f15, f14, f18
csrrs x17, fflags, x0
divu x16, x19, x13
li x11, 2415919056
lh x16, 8(x11)
li x10, 2415919043
lb x18, 14(x10)
slli x15, x16, 33
c.srai x14, 12
fadd.s f19, f15, f16, dyn
csrrs x14, fflags, x0
fence r, orw
fltq.s x20, f15, f20
csrrs x20, fflags, x0
li x10, 2415919069
amoand.d x18, x13, (x10)
remw x15, x19, x15
srliw x17, x16, 5
fcvt.wu.s x13, f18, dyn
csrrs x17, fflags, x0
lui x19, 524288
fence.i
fround.s f13, f15, rdn
csrrs x16, fflags, x0
li x11, 2415919048
lwu x14, 3(x11)
li x11, 2415919041
sb x15, 3(x11)
li x8, 2415919055
amomin.w.rl x13, x20, (x8)
sext.b x15, x14
fence.i
c.ebreak
mul x16, x17, x14
c.addw x13, x13
c.nop
froundnx.s f19, f13, dyn
csrrs x18, fflags, x0
mulhsu x15, x14, x20
sh1add.uw x18, x19, x16
fli.s f15, 256.0
csrrs x19, fflags, x0
bclri x18, x14, 45
ori x16, x17, -1407
li x2, 2415919041
c.lwsp x17, 16(sp)
mulhsu x15, x16, x19
clzw x14, x18
fmin.s f17, f18, f15
csrrs x19, fflags, x0
fcvt.l.s x16, f16, rmm
csrrs x16, fflags, x0
li x2, 2415919054
c.ldsp x17, 0(sp)
fsgnjn.d f18, f16, f14
csrrs x13, fflags, x0
c.mv x18, x15
fmv.d.x f17, x17
csrrs x15, fflags, x0
fmsub.d f17, f17, f20, f19, dyn
csrrs x20, fflags, x0
fence.i
fleq.d x16, f18, f18
csrrs x17, fflags, x0
sll x14, x15, x19
fle.d x17, f20, f16
csrrs x19, fflags, x0
ctzw x16, x18
li x11, 2415919042
sb x14, 9(x11)
fminm.s f20, f19, f15
csrrs x16, fflags, x0
zext.h x20, x18
li x9, 2415919049
ld x20, 9(x9)
li x2, 2415919064
c.swsp x20, 16(sp)
fmul.s f13, f20, f19, rne
csrrs x15, fflags, x0
fsqrt.d f17, f15, rtz
csrrs x15, fflags, x0
c.mv x20, x13
li x10, 2415919060
amoand.w.rl x19, x16, (x10)
fcvt.w.s x20, f14, rup
csrrs x16, fflags, x0
li x11, 2415919033
lw x18, 10(x11)
bseti x14, x16, 52
li x12, 2415919035
c.ld x15, 0(x12)
fsgnjx.s f19, f20, f20
csrrs x13, fflags, x0
c.andi x15, 22
c.addi16sp sp, 16
csrrwi x15, frm, 19
fltq.s x17, f13, f18
csrrs x18, fflags, x0
bext x16, x18, x19
li x10, 2415919064
lh x17, 8(x10)
rem x20, x20, x16
li x9, 2415919056
amoadd.d.rl x17, x14, (x9)
fcvt.wu.d x15, f20, dyn
csrrs x17, fflags, x0
divu x19, x13, x18
li x12, 2415919071
amomaxu.d.aq x17, x17, (x12)
li x18, -9076802270740260771
csrrc x16, time, x18
fround.d f14, f19, dyn
csrrs x16, fflags, x0
li x8, 2415919045
fsd f20, 12(x8)
csrrs x20, fflags, x0
sh1add.uw x14, x17, x13
fsqrt.d f14, f13, dyn
csrrs x15, fflags, x0
xori x14, x13, -1536
fleq.d x16, f19, f19
csrrs x14, fflags, x0
li x10, 2415919056
fsw f16, 0(x10)
csrrs x16, fflags, x0
remuw x17, x18, x17
fdiv.s f19, f14, f20, rtz
csrrs x18, fflags, x0
fsgnj.s f14, f16, f20
csrrs x14, fflags, x0
sh3add x14, x18, x13
li x9, 2415919071
fsd f14, 1(x9)
csrrs x18, fflags, x0
remu x16, x18, x17
fcvt.wu.s x15, f19, dyn
csrrs x13, fflags, x0
fsgnj.s f16, f16, f17
csrrs x19, fflags, x0
sraiw x14, x15, 23
min x17, x14, x18
froundnx.d f14, f18, rtz
csrrs x14, fflags, x0
fcvt.s.d f16, f17, dyn
csrrs x17, fflags, x0
fdiv.d f15, f15, f15, rdn
csrrs x18, fflags, x0
sh1add.uw x14, x13, x17
sh2add.uw x13, x19, x20
li x8, 2415919037
amomaxu.d.aq x18, x18, (x8)
rem x19, x20, x15
fence.i
sub x17, x13, x13
li x8, 2415919051
amomax.d.aq x14, x18, (x8)
li x9, 2415919037
amoadd.d.aqrl x15, x16, (x9)
fmadd.d f16, f16, f14, f16, rmm
csrrs x13, fflags, x0
li x11, 2415919064
amoxor.d x19, x13, (x11)
li x8, 2415919034
amomaxu.w.rl x14, x16, (x8)
clzw x14, x17
sh1add.uw x15, x15, x13
fleq.d x19, f15, f18
csrrs x19, fflags, x0
li x11, 2415919032
lhu x18, 8(x11)
li x9, 2415919037
lwu x14, 10(x9)
feq.d x20, f17, f19
csrrs x13, fflags, x0
fmax.s f15, f14, f17
csrrs x20, fflags, x0
fmv.d.x f14, x20
csrrs x16, fflags, x0
li x2, 2415919036
c.sdsp x15, 0(sp)
li x11, 2415919041
amoswap.w.aqrl x16, x14, (x11)
subw x13, x19, x16
c.subw x15, x15
li x10, 2415919062
fsd f20, 3(x10)
csrrs x13, fflags, x0
feq.s x14, f17, f17
csrrs x17, fflags, x0
fsgnj.d f17, f19, f17
csrrs x16, fflags, x0
c.li x14, -25
srai x13, x13, 55
fmaxm.d f18, f15, f19
csrrs x17, fflags, x0
fmv.w.x f19, x17
csrrs x17, fflags, x0
li x12, 2415919068
amoor.w x20, x17, (x12)
li x2, 2415919065
c.swsp x18, 12(sp)
bseti x17, x16, 17
li x11, 2415919032
amomin.d.aqrl x16, x14, (x11)
fcvt.d.l f17, x18, rmm
csrrs x16, fflags, x0
sra x15, x13, x14
div x14, x15, x17
fcvt.l.d x15, f15, rne
csrrs x18, fflags, x0
fli.s f16, 0x1.0p-8
csrrs x20, fflags, x0
li x12, 2415919060
lw x19, 0(x12)
min x15, x16, x13
li x10, 2415919032
amominu.d x14, x15, (x10)
fcvt.wu.d x16, f19, rup
csrrs x19, fflags, x0
c.andi x14, 10
fadd.d f16, f18, f13, rtz
csrrs x15, fflags, x0
subw x16, x16, x20
fle.d x17, f20, f20
csrrs x14, fflags, x0
addiw x18, x16, 1675
li x8, 2415919063
amomaxu.d.aq x15, x19, (x8)
li x9, 2415919037
lbu x13, 16(x9)
orc.b x15, x14
xor x16, x13, x13
li x12, 2415919065
amomaxu.d.aq x20, x16, (x12)
li x2, 2415919046
c.swsp x13, 0(sp)
fence.i
fcvt.w.d x17, f20, dyn
csrrs x15, fflags, x0
fminm.s f13, f19, f15
csrrs x18, fflags, x0
bclri x15, x13, 57
divu x19, x20, x16
li x11, 2415919071
amomin.d.rl x16, x14, (x11)
addw x13, x17, x15
li x8, 2415919067
sw x14, 16(x8)
srliw x16, x20, 1
li x11, 2415919071
amoswap.w.aq x15, x17, (x11)
fnmadd.s f18, f13, f20, f14, dyn
csrrs x15, fflags, x0
sext.h x15, x19
fcvt.d.w f14, x18
csrrs x20, fflags, x0
fsgnjn.d f19, f19, f18
csrrs x16, fflags, x0
li x12, 2415919070
lwu x17, 10(x12)
fsgnjn.s f17, f15, f18
csrrs x14, fflags, x0
maxu x13, x18, x17
li x12, 2415919035
amoadd.d.aqrl x16, x16, (x12)
fmv.d.x f13, x19
csrrs x15, fflags, x0
fleq.s x17, f19, f20
csrrs x17, fflags, x0
li x12, 2415919050
sh x17, 8(x12)
fnmadd.d f17, f17, f18, f15, rmm
csrrs x16, fflags, x0
li x9, 2415919040
sw x16, 16(x9)
binv x20, x15, x14
clz x17, x20
slli.uw x17, x16, 20
li x11, 2415919068
amoand.w.rl x19, x20, (x11)
fsgnjx.d f20, f20, f15
csrrs x17, fflags, x0
srai x15, x19, 42
c.addi x19, -21
froundnx.s f18, f17, rdn
csrrs x17, fflags, x0
li x11, 2415919058
amominu.w.aqrl x16, x19, (x11)
c.and x15, x14
fcvt.s.w f19, x15, rdn
csrrs x19, fflags, x0
fmaxm.s f16, f16, f17
csrrs x18, fflags, x0
fmsub.s f17, f20, f13, f19, rup
csrrs x14, fflags, x0
li x9, 2415919066
amoswap.w x16, x16, (x9)
froundnx.d f16, f13, rne
csrrs x15, fflags, x0
andi x15, x15, 1081
csrrci x19, cycle, 24
flt.d x19, f15, f19
csrrs x17, fflags, x0
fminm.d f16, f17, f13
csrrs x17, fflags, x0
li x2, 2415919059
c.sdsp x16, 16(sp)
fnmsub.s f16, f13, f16, f20, rup
csrrs x17, fflags, x0
fmv.x.d x15, f17
csrrs x15, fflags, x0
fmul.s f19, f18, f15, rmm
csrrs x16, fflags, x0
li x8, 2415919052
amomin.d.aq x20, x16, (x8)
flt.s x17, f19, f15
csrrs x18, fflags, x0
cpop x19, x15
c.or x15, x15
fdiv.d f17, f14, f16, dyn
csrrs x16, fflags, x0
fmax.d f20, f18, f18
csrrs x13, fflags, x0
zext.h x13, x15
flt.s x20, f20, f13
csrrs x20, fflags, x0
sh1add x13, x19, x16
slti x17, x16, 1567
cpop x14, x17
c.mv x13, x13
fcvt.d.l f18, x13, rmm
csrrs x17, fflags, x0
li x10, 2415919068
ld x17, 9(x10)
srl x16, x14, x18
li x11, 2415919041
c.sd x13, 8(x11)
cpopw x17, x18
fmadd.s f20, f20, f20, f13, rtz
csrrs x17, fflags, x0
fmul.s f17, f16, f13, dyn
csrrs x19, fflags, x0
fleq.s x15, f14, f18
csrrs x18, fflags, x0
fnmsub.s f19, f14, f17, f19, rup
csrrs x15, fflags, x0
li x11, 2415919065
sd x18, 9(x11)
mulhsu x20, x18, x14
mulhu x13, x16, x13
sh2add x18, x13, x20
li x8, 2415919065
amomin.w.aq x14, x15, (x8)
ori x13, x19, 128
li x12, 2415919072
sd x15, 12(x12)
sh3add.uw x13, x17, x13
srl x18, x14, x14
c.subw x13, x13
slt x19, x19, x19
fmaxm.d f20, f18, f18
csrrs x16, fflags, x0
sh3add x20, x13, x15
fence.i
fmv.x.w x14, f18
csrrs x18, fflags, x0
cpopw x20, x17
li x9, 2415919032
amoand.w x16, x20, (x9)
or x20, x18, x14
li x9, 2415919071
amoswap.w.aqrl x20, x19, (x9)
fmsub.d f16, f16, f18, f14, dyn
csrrs x16, fflags, x0
slli.uw x18, x20, 39
fcvt.l.s x15, f20, dyn
csrrs x19, fflags, x0
fcvt.s.d f20, f16, rmm
csrrs x14, fflags, x0
fdiv.d f19, f14, f20, rtz
csrrs x13, fflags, x0
fmax.d f15, f13, f15
csrrs x19, fflags, x0
li x11, 2415919032
lb x19, 12(x11)
fclass.d x13, f16
csrrs x14, fflags, x0
fcvt.l.d x18, f17, rne
csrrs x14, fflags, x0
srl x15, x19, x16
zext.h x18, x15
c.slli x15, 24
mulw x14, x14, x16
fnmsub.s f13, f16, f18, f20, rmm
csrrs x20, fflags, x0
fcvt.s.wu f16, x13, rup
csrrs x15, fflags, x0
fminm.s f15, f19, f14
csrrs x16, fflags, x0
fence.i
fence.i
fsqrt.d f19, f15, rne
csrrs x19, fflags, x0
fmaxm.s f17, f14, f17
csrrs x18, fflags, x0
xori x17, x14, -557
fmaxm.d f17, f13, f17
csrrs x20, fflags, x0
fmul.s f18, f14, f17, dyn
csrrs x17, fflags, x0
li x2, 2415919055
c.lwsp x20, 12(sp)
c.or x14, x15
li x10, 2415919035
lb x19, 10(x10)
li x11, 2415919036
amomin.w.aqrl x20, x16, (x11)
fcvt.lu.s x16, f18, dyn
csrrs x15, fflags, x0
fnmsub.s f20, f19, f15, f17, dyn
csrrs x16, fflags, x0
fmaxm.s f20, f19, f20
csrrs x19, fflags, x0
li x11, 2415919071
c.sd x13, 0(x11)
fnmadd.d f15, f18, f18, f19, rmm
csrrs x19, fflags, x0
srli x17, x14, 60
fmax.s f14, f18, f16
csrrs x15, fflags, x0
srl x17, x13, x18
fmadd.d f19, f15, f19, f14, dyn
csrrs x16, fflags, x0
sext.h x14, x15
add x15, x17, x19
fcvt.s.wu f19, x14, rup
csrrs x18, fflags, x0
fence.i
li x10, 2415919045
ld x20, 2(x10)
c.andi x15, 26
max x15, x19, x15
fmaxm.d f16, f16, f14
csrrs x13, fflags, x0
add.uw x18, x19, x15
li x12, 2415919041
ld x19, 2(x12)
fminm.d f19, f14, f17
csrrs x18, fflags, x0
c.lui x13, 0xfffe4
fcvt.s.l f15, x17, rdn
csrrs x19, fflags, x0
li x11, 2415919056
c.ld x14, 16(x11)
fmadd.d f18, f16, f19, f16, rmm
csrrs x14, fflags, x0
li x10, 2415919044
c.sd x14, 16(x10)
sll x18, x18, x18
li x12, 2415919036
amomaxu.w.aqrl x13, x14, (x12)
binvi x14, x15, 2
fle.s x14, f16, f18
csrrs x15, fflags, x0
csrrwi x16, mtval, 13
fnmadd.d f13, f16, f17, f19, dyn
csrrs x16, fflags, x0
li x10, 2415919064
amoxor.w x18, x13, (x10)
li x10, 2415919037
c.ld x14, 8(x10)
fcvt.d.l f19, x13, dyn
csrrs x16, fflags, x0
fmv.d.x f14, x15
csrrs x13, fflags, x0
fcvt.s.l f18, x19, rdn
csrrs x20, fflags, x0
fnmadd.d f15, f18, f20, f14, rtz
csrrs x17, fflags, x0
slt x16, x15, x14
ctzw x17, x20
fle.s x16, f15, f18
csrrs x13, fflags, x0
fsgnjx.s f20, f18, f13
csrrs x19, fflags, x0
add.uw x14, x14, x18
li x9, 2415919064
amoand.w x16, x14, (x9)
subw x19, x20, x15
li x8, 2415919056
amomin.w.aqrl x17, x20, (x8)
fltq.s x15, f18, f14
csrrs x19, fflags, x0
ctzw x16, x20
li x11, 2415919062
fld f19, 15(x11)
csrrs x14, fflags, x0
mulw x14, x20, x18
sh3add.uw x16, x14, x16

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