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
li x13, 0xf48ab5c099729f82
li x14, 0xb4b1b41e32748377
li x15, 0xcfa3d71473e54ea3
li x16, 0xc7cbfecbc9037bcf
li x17, 0x4462bc46b7a59d28
li x18, 0xc80067cdd1470a70
li x19, 0x33ec3995d046600d
li x20, 0xd8ed5b845ee87716
li x8, 0x4b19794c03addaad
fmv.d.x f13, x8
li x8, 0xf810a33ee3e9ea9b
fmv.d.x f14, x8
li x8, 0xaabdaefdcdb08738
fmv.d.x f15, x8
li x8, 0xd4de2435a4e25088
fmv.d.x f16, x8
li x8, 0x10a96c644a7ebd84
fmv.d.x f17, x8
li x8, 0x2d9ec9b734f83ea6
fmv.d.x f18, x8
li x8, 0x6aeeff516a6dd9c8
fmv.d.x f19, x8
li x8, 0xbe9a9bd41bad095e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9ca6490096c14e87
sd x10, 0(x9)
li x10, 0x10444f30fd346cb8
sd x10, 8(x9)
li x10, 0x6eeff138d78b4547
sd x10, 16(x9)
li x10, 0x1dfd0407d50c19bd
sd x10, 24(x9)
li x10, 0x4df13d5ae043a43b
sd x10, 32(x9)
li x10, 0x9e5181caeb5bb894
sd x10, 40(x9)
li x10, 0x776b3b8f6243e07e
sd x10, 48(x9)
li x10, 0xba501fd9c08a12d6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmaxm.s f20, f19, f20
csrrs x20, fflags, x0
slti x14, x13, 1972
slli.uw x20, x16, 59
remw x16, x20, x18
fleq.d x16, f20, f15
csrrs x15, fflags, x0
remu x13, x20, x16
fmv.d.x f17, x18
csrrs x13, fflags, x0
li x9, 2415919037
amoand.w.aq x16, x17, (x9)
divw x18, x14, x20
div x20, x14, x18
li x10, 2415919061
lb x17, 6(x10)
li x12, 2415919070
amoxor.d.aq x13, x20, (x12)
slli.uw x18, x17, 44
li x11, 2415919040
amomaxu.w.rl x17, x14, (x11)
clz x16, x15
bclri x16, x17, 46
fcvt.d.l f17, x16, rmm
csrrs x18, fflags, x0
li x11, 2415919058
amomaxu.w.rl x17, x16, (x11)
li x9, 2415919049
lb x16, 11(x9)
min x17, x18, x19
li x10, 2415919054
sd x15, 0(x10)
divuw x18, x17, x17
fmadd.d f19, f13, f16, f17, dyn
csrrs x14, fflags, x0
slliw x19, x15, 16
binv x14, x14, x18
fence.i
fence.tso
li x2, 2415919045
c.sdsp x20, 8(sp)
c.andi x15, 30
fsgnjx.s f15, f13, f20
csrrs x14, fflags, x0
fmin.d f20, f14, f18
csrrs x18, fflags, x0
csrrwi x20, instret, 28
fsqrt.d f20, f18, dyn
csrrs x15, fflags, x0
sltu x20, x14, x17
fence.tso
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
mulhu x19, x19, x19
li x12, 2415919034
amoxor.d.aq x13, x20, (x12)
addw x20, x13, x13
binv x15, x14, x15
li x11, 2415919054
fld f15, 1(x11)
csrrs x17, fflags, x0
sltiu x15, x17, -894
li x9, 2415919056
lwu x14, 12(x9)
li x9, 2415919053
amomin.w.rl x20, x14, (x9)
li x12, 2415919032
sh x15, 10(x12)
remuw x15, x15, x18
li x10, 2415919062
ld x19, 9(x10)
fround.s f19, f15, rtz
csrrs x13, fflags, x0
c.lui x18, 0x16
fminm.s f19, f14, f18
csrrs x14, fflags, x0
fcvt.s.w f13, x17, dyn
csrrs x14, fflags, x0
li x16, 4322529380087687742
csrrw x18, mscratch, x16
fsgnjn.s f13, f18, f18
csrrs x15, fflags, x0
li x8, 2415919066
amomaxu.d x14, x16, (x8)
mulhu x18, x16, x20
li x2, 2415919032
c.sdsp x19, 0(sp)
li x12, 2415919049
amomin.w.aq x20, x13, (x12)
fcvt.s.wu f17, x19, rup
csrrs x19, fflags, x0
fnmadd.d f16, f16, f17, f20, rne
csrrs x17, fflags, x0
fcvt.w.s x17, f13, rtz
csrrs x13, fflags, x0
slli.uw x16, x15, 18
fnmsub.s f15, f15, f15, f17, rne
csrrs x14, fflags, x0
fmul.d f19, f19, f13, dyn
csrrs x14, fflags, x0
sh2add.uw x19, x20, x16
sraiw x16, x18, 6
fcvt.s.w f20, x15, dyn
csrrs x19, fflags, x0
ctz x20, x20
binv x13, x17, x14
fnmadd.s f16, f19, f18, f13, rtz
csrrs x16, fflags, x0
li x8, 2415919070
amomaxu.w.rl x19, x13, (x8)
add.uw x20, x13, x14
fnmadd.s f15, f18, f17, f14, dyn
csrrs x13, fflags, x0
fcvt.d.lu f20, x13, dyn
csrrs x17, fflags, x0
ori x17, x20, 480
sllw x20, x13, x19
c.andi x14, -18
li x11, 2415919046
c.ld x13, 16(x11)
li x10, 2415919071
amoadd.d.aqrl x18, x14, (x10)
srliw x14, x20, 2
sllw x14, x13, x13
ctzw x20, x16
fmaxm.d f19, f19, f14
csrrs x20, fflags, x0
c.li x14, -27
fnmadd.s f15, f14, f16, f15, dyn
csrrs x17, fflags, x0
fminm.d f15, f13, f20
csrrs x17, fflags, x0
fnmsub.s f16, f20, f15, f16, dyn
csrrs x14, fflags, x0
fround.d f19, f19, rne
csrrs x19, fflags, x0
bext x14, x14, x20
fmaxm.s f16, f18, f18
csrrs x18, fflags, x0
fmv.d.x f18, x14
csrrs x17, fflags, x0
c.mv x18, x17
max x20, x18, x20
fmaxm.s f13, f19, f19
csrrs x15, fflags, x0
sltiu x15, x17, 145
sltu x13, x13, x20
fcvtmod.w.d x13, f13, rtz
csrrs x19, fflags, x0
sh1add.uw x17, x13, x17
fnmadd.s f15, f14, f15, f16, rdn
csrrs x18, fflags, x0
mulh x18, x18, x17
li x10, 2415919047
amoadd.d.aq x19, x19, (x10)
li x10, 2415919041
lb x14, 16(x10)
srai x18, x19, 1
sltu x13, x17, x14
fmv.d.x f19, x17
csrrs x14, fflags, x0
c.add x17, x19
fclass.s x20, f14
csrrs x19, fflags, x0
cpop x19, x15
or x13, x15, x15
fcvt.d.wu f20, x20
csrrs x13, fflags, x0
fcvt.l.s x17, f15, rdn
csrrs x19, fflags, x0
min x15, x15, x20
fnmadd.d f19, f20, f14, f15, rne
csrrs x17, fflags, x0
fmaxm.s f14, f16, f16
csrrs x15, fflags, x0
addi x19, x14, -1369
fsgnjx.d f13, f20, f16
csrrs x16, fflags, x0
fadd.d f14, f16, f19, dyn
csrrs x16, fflags, x0
addw x20, x14, x18
fleq.s x15, f19, f16
csrrs x14, fflags, x0
sll x16, x17, x17
fnmadd.s f17, f17, f14, f18, dyn
csrrs x13, fflags, x0
c.andi x15, -14
sh2add x17, x15, x14
sltiu x18, x16, -636
slt x13, x13, x14
li x11, 2415919042
amomax.d x16, x19, (x11)
slli.uw x15, x16, 19
fnmsub.d f16, f16, f15, f18, rdn
csrrs x17, fflags, x0
feq.s x18, f16, f16
csrrs x15, fflags, x0
c.li x14, 23
add.uw x16, x19, x20
c.subw x14, x13
fsub.s f13, f15, f18, rmm
csrrs x15, fflags, x0
c.ebreak
li x8, 2415919065
amoswap.w.aq x14, x20, (x8)
li x9, 2415919065
c.sd x15, 16(x9)
divu x18, x18, x19
li x11, 2415919039
amoor.w x17, x13, (x11)
fsgnj.d f20, f19, f20
csrrs x16, fflags, x0
remw x20, x16, x15
fmadd.d f13, f15, f18, f18, rmm
csrrs x15, fflags, x0
fence io, o
c.and x13, x13
fence.i
fsgnjx.s f17, f20, f13
csrrs x17, fflags, x0
li x11, 2415919050
amoadd.w.aqrl x14, x18, (x11)
orc.b x17, x13
fsqrt.s f14, f17, dyn
csrrs x20, fflags, x0
bset x13, x14, x13
fcvtmod.w.d x15, f20, rtz
csrrs x17, fflags, x0
remw x13, x20, x14
li x12, 2415919071
amoand.d x16, x15, (x12)
sll x17, x14, x13
fnmadd.d f17, f16, f17, f20, rup
csrrs x13, fflags, x0
li x8, 2415919037
amomaxu.w x16, x14, (x8)
sraw x13, x17, x14
sh3add x16, x15, x19
fltq.s x20, f15, f13
csrrs x17, fflags, x0
clzw x13, x14
xori x13, x13, -725
li x9, 2415919051
lw x18, 6(x9)
sh3add x14, x18, x16
slt x20, x15, x13
fdiv.s f20, f20, f15, rtz
csrrs x18, fflags, x0
bclr x18, x16, x16
li x9, 2415919058
amoswap.w x19, x15, (x9)
li x8, 2415919049
fsw f15, 1(x8)
csrrs x18, fflags, x0
remw x14, x16, x17
li x9, 2415919066
c.ld x14, 8(x9)
c.addiw x17, 23
li x8, 2415919052
fld f15, 1(x8)
csrrs x20, fflags, x0
c.addiw x20, -31
c.addi16sp sp, 16
fsgnjx.s f13, f14, f15
csrrs x16, fflags, x0
fmul.d f14, f17, f16, rup
csrrs x19, fflags, x0
c.addi x17, 27
fcvt.d.wu f14, x13
csrrs x15, fflags, x0
add x15, x15, x20
froundnx.d f17, f16, dyn
csrrs x20, fflags, x0
li x8, 2415919050
sw x15, 15(x8)
li x10, 2415919068
amoand.d.aqrl x17, x13, (x10)
fence.i
li x8, 2415919071
lh x16, 2(x8)
addiw x14, x17, 861
srli x20, x14, 1
li x2, 2415919065
c.swsp x17, 8(sp)
ori x20, x16, -641
fmin.s f18, f16, f20
csrrs x13, fflags, x0
fsgnj.d f18, f14, f20
csrrs x16, fflags, x0
fmv.x.w x17, f19
csrrs x17, fflags, x0
fcvt.s.lu f14, x18, rtz
csrrs x18, fflags, x0
add.uw x13, x16, x15
li x12, 2415919053
amoor.d x13, x16, (x12)
c.srli x15, 10
fli.s f15, inf
csrrs x18, fflags, x0
fence.i
c.addi x15, 28
bseti x13, x20, 0
c.or x14, x13
fence.i
rem x17, x19, x17
fcvt.l.s x19, f16, rup
csrrs x18, fflags, x0
fcvt.lu.d x15, f19, rtz
csrrs x15, fflags, x0
bexti x15, x16, 63
max x19, x19, x19
li x2, 2415919040
c.swsp x19, 4(sp)
sh3add x20, x19, x15
xori x16, x18, 235
li x12, 2415919048
fld f14, 1(x12)
csrrs x15, fflags, x0
srli x15, x15, 16
li x9, 2415919064
amominu.w.aqrl x18, x19, (x9)
fmv.x.d x17, f16
csrrs x19, fflags, x0
sraiw x15, x14, 28
maxu x14, x18, x17
c.xor x15, x15
bclr x18, x19, x13
li x12, 2415919033
amoxor.w x13, x17, (x12)
c.andi x13, 24
fcvtmod.w.d x20, f14, rtz
csrrs x19, fflags, x0
cpop x19, x13
li x16, 8899224916914599084
csrrc x13, dpc, x16
lui x14, 20480
c.xor x13, x15
fdiv.s f20, f16, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919035
c.sd x13, 16(x8)
max x13, x17, x17
fsgnj.s f14, f14, f16
csrrs x14, fflags, x0
bclri x17, x15, 47
fnmsub.s f15, f16, f17, f18, dyn
csrrs x20, fflags, x0
bclri x17, x18, 21
fence ow, iow
fli.s f13, 32768.0
csrrs x17, fflags, x0
sltu x15, x13, x15
li x10, 2415919033
fsd f16, 8(x10)
csrrs x16, fflags, x0
froundnx.s f16, f17, dyn
csrrs x17, fflags, x0
fsgnjx.d f16, f17, f15
csrrs x19, fflags, x0
li x12, 2415919070
amominu.w x18, x16, (x12)
slliw x18, x15, 1
bclri x17, x19, 2
fmax.d f15, f18, f20
csrrs x15, fflags, x0
slliw x16, x17, 11
li x9, 2415919063
fsw f14, 11(x9)
csrrs x19, fflags, x0
flt.s x15, f16, f16
csrrs x19, fflags, x0
li x9, 2415919061
amoxor.d.aqrl x17, x13, (x9)
li x9, 2415919036
c.sd x15, 16(x9)
fnmsub.s f14, f20, f14, f15, dyn
csrrs x19, fflags, x0
fcvt.wu.s x17, f15, rtz
csrrs x19, fflags, x0
fmul.s f13, f14, f17, rmm
csrrs x15, fflags, x0
fence.i
fcvt.l.d x15, f19, rtz
csrrs x19, fflags, x0
lui x20, 323584
fnmsub.d f18, f17, f17, f18, rne
csrrs x18, fflags, x0
sh3add.uw x19, x20, x14
remuw x20, x16, x14
slti x16, x19, -1312
fence.i
li x12, 2415919065
lw x17, 13(x12)
subw x19, x16, x16
li x18, 1090523604
csrrw x20, dcsr, x18
srlw x13, x16, x13
fli.d f17, 0.25
csrrs x19, fflags, x0
fnmsub.d f16, f14, f17, f13, dyn
csrrs x17, fflags, x0
fence.i
fsqrt.s f15, f18, rne
csrrs x13, fflags, x0
li x2, 2415919053
c.lwsp x18, 0(sp)
fnmadd.s f13, f14, f20, f15, rtz
csrrs x17, fflags, x0
sh2add.uw x18, x13, x18
fsub.s f14, f20, f13, dyn
csrrs x16, fflags, x0
xor x14, x18, x15
divuw x19, x19, x16
fleq.d x15, f19, f17
csrrs x17, fflags, x0
mulw x14, x18, x13
fnmadd.d f17, f19, f13, f16, rne
csrrs x18, fflags, x0
cpop x13, x16
li x2, 2415919043
c.ldsp x13, 8(sp)
maxu x18, x15, x15
binv x16, x18, x14
fsgnjn.s f19, f18, f13
csrrs x15, fflags, x0
sll x15, x19, x16
fminm.s f18, f19, f18
csrrs x14, fflags, x0
sext.h x17, x13
fli.s f18, 0.5
csrrs x16, fflags, x0
srlw x14, x13, x15
li x12, 2415919068
sw x14, 6(x12)
divw x20, x13, x18
fli.s f20, inf
csrrs x13, fflags, x0
fminm.s f13, f20, f20
csrrs x16, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x14, fflags, x0
li x9, 2415919041
c.sw x15, 12(x9)
fcvt.s.lu f14, x15, rmm
csrrs x15, fflags, x0
fle.s x15, f20, f19
csrrs x17, fflags, x0
li x8, 2415919041
sw x15, 9(x8)
mulw x19, x17, x14
fmv.x.d x17, f15
csrrs x14, fflags, x0
li x9, 2415919045
c.ld x14, 8(x9)
fcvt.d.wu f16, x19
csrrs x18, fflags, x0
li x8, 2415919057
amoor.w.aq x19, x16, (x8)
fmin.s f18, f17, f20
csrrs x20, fflags, x0
ctzw x13, x16
flt.d x15, f17, f19
csrrs x17, fflags, x0
sh2add.uw x17, x20, x15
flt.s x13, f15, f13
csrrs x13, fflags, x0
fsqrt.s f15, f20, rup
csrrs x13, fflags, x0
clzw x16, x17
li x12, 2415919033
amoand.w.aq x19, x15, (x12)
li x2, 2415919043
c.swsp x19, 16(sp)
fsgnjn.d f18, f13, f14
csrrs x13, fflags, x0
li x11, 2415919041
amoxor.w.aq x13, x18, (x11)
fcvt.d.w f17, x20
csrrs x20, fflags, x0
cpop x15, x14
fence.i
fnmadd.d f19, f16, f19, f20, rdn
csrrs x15, fflags, x0
addw x13, x14, x18
li x2, 2415919059
c.lwsp x15, 12(sp)
li x8, 2415919061
amoand.d.rl x18, x20, (x8)
div x18, x14, x16
addw x20, x17, x14
li x9, 2415919054
amominu.d.aqrl x20, x13, (x9)
fsub.d f20, f17, f16, rne
csrrs x16, fflags, x0
divuw x20, x17, x15
li x10, 2415919050
c.ld x15, 16(x10)
lui x16, 331776
fnmsub.d f18, f20, f18, f20, rdn
csrrs x17, fflags, x0
csrrci x17, dscratch1, 1
fsgnjx.d f15, f14, f20
csrrs x18, fflags, x0
fsub.s f13, f16, f20, rup
csrrs x20, fflags, x0
remuw x19, x17, x16
mulw x13, x18, x16
fsgnjn.s f18, f13, f18
csrrs x20, fflags, x0
add x17, x20, x16
fmadd.d f15, f18, f17, f20, dyn
csrrs x14, fflags, x0
bset x17, x17, x14
fdiv.d f15, f20, f19, rne
csrrs x17, fflags, x0
c.lui x13, 0x1
fcvt.d.wu f13, x18
csrrs x14, fflags, x0
srli x20, x17, 19
mul x15, x13, x13
li x8, 2415919052
amominu.w.aq x20, x18, (x8)
li x12, 2415919040
sb x17, 5(x12)
maxu x14, x20, x17
fclass.d x14, f14
csrrs x18, fflags, x0
fltq.d x17, f14, f20
csrrs x17, fflags, x0
sub x17, x17, x14
fence.i
divuw x16, x16, x14
mulw x18, x20, x13
fence.i
fcvt.d.s f17, f15
csrrs x20, fflags, x0
fleq.s x19, f14, f19
csrrs x14, fflags, x0
bset x13, x19, x20
fsub.d f20, f17, f16, rup
csrrs x20, fflags, x0
fence.i
fsqrt.s f19, f13, dyn
csrrs x19, fflags, x0
li x10, 2415919058
amoor.w x17, x18, (x10)
divuw x20, x14, x15
sll x15, x15, x19
li x8, 2415919052
ld x17, 11(x8)
li x8, 2415919032
amoor.d x15, x15, (x8)
feq.d x16, f17, f19
csrrs x14, fflags, x0
fmaxm.s f19, f18, f20
csrrs x13, fflags, x0
fli.s f14, 1.25
csrrs x18, fflags, x0
fmv.d.x f16, x15
csrrs x17, fflags, x0
li x11, 2415919045
amomin.d.rl x18, x13, (x11)
fle.d x20, f16, f17
csrrs x17, fflags, x0
mulh x19, x18, x14
fsgnjn.d f16, f19, f19
csrrs x20, fflags, x0
li x8, 2415919071
amoxor.d.rl x19, x19, (x8)
remu x20, x18, x19
bext x13, x19, x15
fltq.s x14, f20, f13
csrrs x18, fflags, x0
li x11, 2415919060
lhu x19, 9(x11)
srlw x17, x19, x14
mulhsu x13, x15, x15
li x10, 2415919034
lw x14, 5(x10)
fsqrt.d f16, f14, rdn
csrrs x17, fflags, x0
fround.s f14, f13, rtz
csrrs x13, fflags, x0
subw x14, x13, x20
fence.i
c.xor x13, x13
clz x20, x19
fcvt.wu.s x13, f19, dyn
csrrs x16, fflags, x0
li x8, 2415919047
amomaxu.w x13, x18, (x8)
li x8, 2415919053
c.sw x13, 4(x8)
li x8, 2415919032
amomaxu.d.rl x15, x17, (x8)
sh3add x18, x19, x20
fcvt.s.w f18, x20, rdn
csrrs x18, fflags, x0
fmax.d f18, f13, f19
csrrs x19, fflags, x0
bclri x18, x18, 28
orc.b x15, x18
divu x20, x14, x13
li x10, 2415919040
amomin.w.rl x14, x15, (x10)
fminm.s f13, f19, f19
csrrs x20, fflags, x0
sext.b x16, x18
li x2, 2415919060
c.ldsp x18, 16(sp)
fmv.d.x f14, x13
csrrs x20, fflags, x0
li x11, 2415919043
lbu x18, 10(x11)
li x12, 2415919038
fsd f16, 2(x12)
csrrs x19, fflags, x0
fcvt.s.wu f14, x15, rdn
csrrs x18, fflags, x0
li x12, 2415919051
c.lw x14, 0(x12)
lui x18, 659456
fclass.s x17, f13
csrrs x20, fflags, x0
fmax.d f13, f13, f16
csrrs x17, fflags, x0
fcvt.s.w f15, x18, rtz
csrrs x19, fflags, x0
fence.i
fmaxm.d f13, f19, f13
csrrs x18, fflags, x0
fdiv.s f16, f20, f16, dyn
csrrs x14, fflags, x0
fcvt.lu.d x16, f17, dyn
csrrs x17, fflags, x0
li x12, 2415919068
sh x16, 5(x12)
c.addi16sp sp, 16
sltiu x16, x16, 1478
fmin.s f14, f18, f18
csrrs x18, fflags, x0
mulh x20, x19, x19
li x10, 2415919061
c.sw x13, 12(x10)
c.andi x13, 13
fcvt.s.lu f19, x19, rdn
csrrs x18, fflags, x0
csrrsi x15, frm, 26
li x11, 2415919056
amoadd.w x16, x19, (x11)
sh2add.uw x19, x20, x14
fcvt.d.w f18, x16
csrrs x17, fflags, x0
fsub.s f13, f20, f18, rmm
csrrs x17, fflags, x0
fence.i
sltu x17, x15, x15
c.addi16sp sp, 16
fence.i
c.mv x14, x13
remu x19, x17, x14
fmul.s f18, f16, f15, rdn
csrrs x15, fflags, x0
slti x18, x19, -494
c.ebreak
srliw x20, x14, 22
fnmadd.s f17, f13, f19, f20, rdn
csrrs x13, fflags, x0
min x18, x16, x13
li x10, 2415919067
amoxor.d.rl x19, x14, (x10)
sltu x17, x16, x20
sh3add.uw x17, x17, x16
li x12, 2415919065
amoand.d.aq x13, x18, (x12)
addi x14, x14, 652
c.srli x13, 8
flt.s x19, f18, f17
csrrs x13, fflags, x0
li x11, 2415919039
amoand.w x13, x16, (x11)
remu x14, x13, x16
li x8, 2415919064
amoor.w.rl x15, x19, (x8)
bclri x15, x15, 55
fltq.d x14, f19, f20
csrrs x13, fflags, x0
li x11, 2415919072
c.lw x14, 8(x11)
fcvt.d.l f14, x13, rdn
csrrs x15, fflags, x0
csrrsi x19, mcause, 29
fmax.s f18, f18, f14
csrrs x13, fflags, x0
fadd.d f14, f15, f17, dyn
csrrs x20, fflags, x0
fclass.s x18, f20
csrrs x19, fflags, x0
c.lui x18, 0xffff3
feq.d x20, f14, f14
csrrs x20, fflags, x0
max x15, x16, x19
fleq.d x18, f20, f16
csrrs x19, fflags, x0
fcvt.d.wu f16, x14
csrrs x18, fflags, x0
slt x14, x17, x13
c.ebreak
fmaxm.s f17, f17, f16
csrrs x17, fflags, x0
fcvt.d.w f19, x20
csrrs x15, fflags, x0
fcvt.s.l f16, x15, rmm
csrrs x16, fflags, x0
srl x13, x14, x15
andi x15, x16, -986
sub x20, x13, x19
sh1add x16, x18, x13
slli x17, x19, 54
li x9, 2415919065
sb x17, 15(x9)
fcvt.l.d x17, f17, rdn
csrrs x17, fflags, x0
fence.i
subw x17, x14, x14
c.addi x17, -2
li x11, 2415919042
fsw f18, 4(x11)
csrrs x20, fflags, x0
li x2, 2415919044
c.ldsp x13, 8(sp)
c.addw x14, x15
c.xor x13, x15
fminm.s f16, f15, f15
csrrs x19, fflags, x0
srlw x16, x13, x20
fcvt.d.w f15, x18
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x11, 2415919035
lbu x13, 7(x11)
sh2add.uw x20, x20, x17
fle.s x13, f16, f14
csrrs x15, fflags, x0
fsgnjn.s f18, f13, f20
csrrs x16, fflags, x0
fmul.d f13, f13, f19, rup
csrrs x14, fflags, x0
fcvt.d.s f16, f13
csrrs x20, fflags, x0
fmv.x.d x17, f13
csrrs x20, fflags, x0
sext.b x16, x15
or x15, x15, x16
fminm.d f19, f20, f19
csrrs x20, fflags, x0
c.andi x13, 13
feq.s x13, f19, f17
csrrs x20, fflags, x0
add x16, x19, x20
li x9, 2415919047
lb x17, 2(x9)
addiw x16, x14, 328
fli.d f14, 0.875
csrrs x19, fflags, x0
li x8, 2415919061
amoor.d x17, x17, (x8)
c.addiw x19, -8
orc.b x13, x18
li x12, 2415919053
sb x13, 12(x12)
li x9, 2415919068
sd x18, 12(x9)
fsgnj.d f13, f18, f17
csrrs x20, fflags, x0
li x10, 2415919069
lh x16, 3(x10)
li x10, 2415919045
amominu.d.aqrl x17, x13, (x10)
c.addiw x15, -6
lui x13, 659456
max x20, x19, x13
sltu x18, x18, x14
li x12, 2415919033
amoor.d x15, x14, (x12)
sh3add x14, x14, x18
c.subw x15, x14
min x17, x16, x14
fround.d f13, f16, rdn
csrrs x19, fflags, x0
fmv.w.x f19, x15
csrrs x15, fflags, x0
li x11, 2415919067
amomax.w x13, x14, (x11)
li x12, 2415919035
sh x19, 9(x12)
ctz x15, x15
cpopw x16, x20
minu x18, x15, x14
li x10, 2415919048
c.lw x14, 12(x10)
srai x18, x17, 48
fcvt.s.d f16, f14, dyn
csrrs x14, fflags, x0
c.xor x15, x15
and x18, x19, x18
srlw x18, x14, x20
li x10, 2415919056
amoadd.d.rl x16, x16, (x10)
fmadd.d f14, f18, f17, f19, rdn
csrrs x15, fflags, x0
add x13, x19, x19
mulw x13, x15, x16
ori x17, x15, 328
add x19, x14, x16
li x12, 2415919069
lbu x14, 7(x12)
divuw x17, x14, x20
fsub.d f17, f16, f14, dyn
csrrs x19, fflags, x0
xori x15, x20, -743
fcvtmod.w.d x13, f18, rtz
csrrs x15, fflags, x0
fsub.s f18, f16, f18, rup
csrrs x20, fflags, x0
add.uw x14, x19, x14
fmaxm.d f18, f19, f19
csrrs x16, fflags, x0
fadd.d f15, f20, f19, rdn
csrrs x16, fflags, x0
li x9, 2415919061
c.lw x13, 8(x9)
clzw x16, x20
fadd.s f20, f13, f14, rup
csrrs x20, fflags, x0
zext.h x18, x18
li x8, 2415919070
fsd f19, 0(x8)
csrrs x17, fflags, x0
fmadd.d f14, f20, f20, f18, dyn
csrrs x17, fflags, x0
sh2add x20, x13, x17
c.nop
orc.b x18, x16
fdiv.d f14, f15, f13, rne
csrrs x15, fflags, x0
fsgnj.s f13, f19, f14
csrrs x20, fflags, x0
fltq.s x20, f14, f14
csrrs x13, fflags, x0
xor x16, x15, x14
clzw x17, x17
li x10, 2415919070
sw x20, 16(x10)
li x12, 2415919034
amoadd.d x20, x20, (x12)
li x8, 2415919048
amomaxu.w.rl x19, x19, (x8)
fsgnj.d f19, f16, f14
csrrs x17, fflags, x0
fround.d f18, f17, rne
csrrs x19, fflags, x0
c.addi x13, -2
bexti x14, x14, 8
fnmsub.s f15, f20, f17, f14, dyn
csrrs x14, fflags, x0
li x13, 1
csrrs x18, frm, x13
bext x13, x15, x19
c.addi16sp sp, 16
fence.i
c.addw x13, x14
fcvt.d.lu f20, x18, rdn
csrrs x13, fflags, x0
li x2, 2415919061
c.lwsp x14, 16(sp)
sub x18, x16, x19
fcvt.d.lu f19, x15, rmm
csrrs x15, fflags, x0
srl x15, x16, x19
li x12, 2415919054
amoand.w.rl x18, x17, (x12)
srliw x15, x19, 25
csrrci x15, fcsr, 24
c.ebreak
fmul.d f15, f17, f16, rtz
csrrs x13, fflags, x0
fmsub.s f16, f18, f16, f14, rmm
csrrs x18, fflags, x0
fence.tso
fsub.s f16, f13, f15, rne
csrrs x17, fflags, x0
fmin.s f15, f18, f16
csrrs x19, fflags, x0
fmadd.d f13, f17, f14, f16, dyn
csrrs x19, fflags, x0
fmax.d f16, f15, f16
csrrs x15, fflags, x0
fclass.s x15, f15
csrrs x19, fflags, x0
max x14, x17, x17
froundnx.s f17, f18, dyn
csrrs x13, fflags, x0
li x2, 2415919038
c.swsp x14, 0(sp)
mulh x18, x17, x13
li x10, 2415919034
c.sd x14, 0(x10)
fcvt.d.w f15, x20
csrrs x20, fflags, x0
div x20, x18, x15
fmul.d f15, f20, f13, rne
csrrs x20, fflags, x0
fsub.d f20, f18, f19, dyn
csrrs x20, fflags, x0
binv x17, x17, x17
fadd.s f17, f18, f18, dyn
csrrs x19, fflags, x0
fle.s x18, f14, f18
csrrs x14, fflags, x0
c.and x14, x14
fsqrt.d f17, f17, rmm
csrrs x13, fflags, x0
c.subw x15, x15
c.addw x13, x13
fence.i
c.add x15, x15
andi x13, x15, -1609
fcvt.s.w f14, x15, rtz
csrrs x16, fflags, x0
fcvt.d.l f14, x14, rne
csrrs x19, fflags, x0
fmv.w.x f18, x13
csrrs x13, fflags, x0
sraw x19, x19, x20
fdiv.d f20, f13, f17, dyn
csrrs x15, fflags, x0
li x11, 2415919057
fld f13, 5(x11)
csrrs x13, fflags, x0
li x9, 2415919052
fld f17, 13(x9)
csrrs x20, fflags, x0
fnmsub.s f18, f14, f20, f15, dyn
csrrs x16, fflags, x0
srli x17, x15, 8
fmaxm.s f15, f19, f15
csrrs x13, fflags, x0
zext.h x19, x13
li x10, 2415919033
amominu.d.aqrl x16, x14, (x10)
clz x18, x13
minu x19, x18, x15
li x10, 2415919071
c.ld x14, 16(x10)
fnmadd.s f17, f16, f15, f19, rup
csrrs x18, fflags, x0
bseti x14, x20, 3
li x12, 2415919032
sd x15, 7(x12)
bext x20, x19, x16
fminm.d f17, f19, f13
csrrs x14, fflags, x0
fsqrt.d f13, f17, dyn
csrrs x19, fflags, x0
addiw x15, x16, -298
li x12, 2415919054
sh x16, 8(x12)
li x9, 2415919039
lb x20, 6(x9)
fcvt.l.d x13, f17, rdn
csrrs x13, fflags, x0
li x2, 2415919049
c.swsp x19, 0(sp)
li x10, 2415919048
amomin.d x14, x18, (x10)
fcvt.l.d x16, f14, rne
csrrs x19, fflags, x0
fli.d f16, 3.0
csrrs x20, fflags, x0
fsqrt.s f15, f15, dyn
csrrs x17, fflags, x0
li x10, 2415919041
c.lw x14, 12(x10)
fsgnjx.s f17, f15, f17
csrrs x16, fflags, x0
fmv.w.x f20, x20
csrrs x13, fflags, x0
remu x14, x15, x20
li x2, 2415919053
c.lwsp x18, 16(sp)
srliw x13, x20, 7
fleq.d x14, f18, f20
csrrs x16, fflags, x0
fence.i
sext.b x17, x20
li x18, 1812755193959276526
csrrw x19, cycle, x18
sltiu x15, x17, 1601
li x10, 2415919068
fsw f17, 6(x10)
csrrs x19, fflags, x0
li x11, 2415919033
amoxor.w.rl x15, x14, (x11)
maxu x17, x18, x17
fle.s x15, f18, f15
csrrs x19, fflags, x0
fcvt.s.d f14, f17, rne
csrrs x18, fflags, x0
li x12, 2415919039
amoswap.d x16, x19, (x12)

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