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
li x13, 0xcf75633c5baf81a3
li x14, 0x322e575ca3c5acf7
li x15, 0x57e881516a3cecab
li x16, 0x527772297c7b4d10
li x17, 0x43149999c4269ba8
li x18, 0x9a9eb5139e89c4b0
li x19, 0xa57110b89b4f6ff3
li x20, 0x791193747109129f
li x8, 0xc532b3487d51f68
fmv.d.x f13, x8
li x8, 0xcd04a9bd0d03e153
fmv.d.x f14, x8
li x8, 0x3ee959967cf2aed
fmv.d.x f15, x8
li x8, 0x577bec78efce3391
fmv.d.x f16, x8
li x8, 0x5253e7b332770b36
fmv.d.x f17, x8
li x8, 0xa8d261172902e7e7
fmv.d.x f18, x8
li x8, 0x322b2ba551df6cf8
fmv.d.x f19, x8
li x8, 0x727de391c619d461
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xce822cd627230340
sd x10, 0(x9)
li x10, 0x9dcdab9c7a18a5c3
sd x10, 8(x9)
li x10, 0x879627827df2562
sd x10, 16(x9)
li x10, 0xa3550c42d161def5
sd x10, 24(x9)
li x10, 0xe3d4e66d2f0281bf
sd x10, 32(x9)
li x10, 0xd0c1156d26f7ae68
sd x10, 40(x9)
li x10, 0x2627bac6f3e7070e
sd x10, 48(x9)
li x10, 0xeefc2ecde1f6cf44
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.d.l f16, x14, rne
csrrs x14, fflags, x0
fltq.s x17, f18, f19
csrrs x14, fflags, x0
srliw x19, x19, 15
fcvt.d.l f15, x15, rne
csrrs x18, fflags, x0
fdiv.s f16, f16, f19, rne
csrrs x16, fflags, x0
fsgnjn.s f19, f19, f18
csrrs x14, fflags, x0
add x17, x20, x18
srai x14, x18, 62
mulhsu x17, x14, x18
fli.s f20, 0x1.0p-16
csrrs x20, fflags, x0
fcvt.wu.s x16, f20, rmm
csrrs x20, fflags, x0
bseti x14, x19, 53
fmax.s f20, f19, f20
csrrs x15, fflags, x0
bclri x16, x19, 62
fadd.d f18, f19, f20, rup
csrrs x14, fflags, x0
li x11, 2415919061
lbu x20, 6(x11)
bclri x18, x19, 43
li x8, 2415919048
fsd f14, 5(x8)
csrrs x13, fflags, x0
li x9, 2415919032
sw x19, 16(x9)
fmv.w.x f18, x17
csrrs x15, fflags, x0
li x12, 2415919048
sd x18, 5(x12)
sh1add.uw x16, x20, x13
li x10, 2415919062
amomax.d.rl x16, x15, (x10)
fmsub.d f16, f13, f15, f18, rdn
csrrs x15, fflags, x0
fcvt.w.d x19, f16, rmm
csrrs x20, fflags, x0
fle.s x20, f16, f18
csrrs x20, fflags, x0
fcvt.s.w f17, x15, dyn
csrrs x13, fflags, x0
li x17, -2912552603850474650
csrrw x18, cycle, x17
li x2, 2415919064
c.lwsp x13, 12(sp)
slli.uw x19, x18, 18
li x12, 2415919064
amoand.w x17, x16, (x12)
fcvt.d.lu f16, x14, rdn
csrrs x14, fflags, x0
fnmsub.s f14, f20, f19, f15, rdn
csrrs x18, fflags, x0
slti x18, x17, -546
bset x15, x20, x16
fmaxm.s f18, f20, f17
csrrs x16, fflags, x0
li x12, 2415919065
amoswap.d x17, x13, (x12)
c.add x13, x19
c.srli x13, 1
li x10, 2415919059
amoor.d.aq x17, x13, (x10)
li x10, 2415919072
c.sd x14, 0(x10)
fmaxm.d f19, f14, f19
csrrs x13, fflags, x0
fsgnjn.s f16, f15, f16
csrrs x15, fflags, x0
mulhsu x18, x15, x18
srli x19, x14, 16
fcvt.s.wu f16, x15, rup
csrrs x14, fflags, x0
bseti x13, x17, 15
fmaxm.d f18, f15, f19
csrrs x13, fflags, x0
fcvt.w.d x18, f18, rdn
csrrs x13, fflags, x0
bclr x18, x18, x14
and x15, x17, x16
clzw x16, x16
c.subw x15, x13
clzw x13, x19
fence.i
rem x13, x16, x19
li x11, 2415919069
amoand.d x19, x18, (x11)
sh1add x18, x14, x14
li x11, 2415919042
c.sd x14, 0(x11)
li x11, 2415919048
lb x16, 6(x11)
flt.d x15, f17, f15
csrrs x15, fflags, x0
min x13, x18, x18
subw x19, x14, x17
c.add x19, x20
or x14, x16, x15
fnmadd.d f18, f19, f20, f19, dyn
csrrs x17, fflags, x0
and x17, x16, x14
fmin.s f19, f13, f20
csrrs x16, fflags, x0
fadd.d f19, f18, f15, rne
csrrs x14, fflags, x0
fcvt.wu.s x20, f19, rdn
csrrs x13, fflags, x0
li x8, 2415919063
amomax.w.rl x13, x16, (x8)
c.xor x13, x13
srl x15, x17, x13
fmv.d.x f18, x13
csrrs x17, fflags, x0
li x12, 2415919059
amomax.d x18, x16, (x12)
maxu x13, x20, x17
li x11, 2415919039
amoswap.d.rl x16, x15, (x11)
fmsub.d f14, f20, f16, f15, rne
csrrs x18, fflags, x0
c.srai x15, 45
c.lui x17, 0xfffea
remu x17, x17, x16
fsub.s f18, f13, f15, rne
csrrs x18, fflags, x0
fmaxm.d f19, f17, f13
csrrs x14, fflags, x0
remuw x19, x19, x15
add.uw x19, x15, x16
fmaxm.s f17, f17, f18
csrrs x16, fflags, x0
li x12, 2415919062
amoadd.d.aq x19, x17, (x12)
fence.i
li x2, 2415919041
c.lwsp x16, 0(sp)
fmv.d.x f13, x19
csrrs x20, fflags, x0
sh3add x13, x14, x14
fmsub.s f17, f13, f16, f18, dyn
csrrs x15, fflags, x0
ori x17, x15, -1216
orc.b x20, x13
fcvtmod.w.d x17, f17, rtz
csrrs x16, fflags, x0
mulh x19, x17, x14
fsqrt.d f19, f20, dyn
csrrs x13, fflags, x0
c.li x17, -14
slti x14, x15, 243
sltiu x18, x14, -248
fmv.d.x f18, x16
csrrs x15, fflags, x0
c.addw x13, x13
and x14, x15, x14
fmadd.d f17, f20, f13, f15, rne
csrrs x14, fflags, x0
fminm.d f17, f19, f18
csrrs x14, fflags, x0
fsqrt.d f13, f16, rne
csrrs x18, fflags, x0
fcvt.s.wu f19, x16, rdn
csrrs x18, fflags, x0
li x10, 2415919058
sb x16, 4(x10)
c.add x19, x13
csrrci x17, dpc, 10
mulw x19, x17, x18
fcvt.s.d f19, f20, dyn
csrrs x16, fflags, x0
li x11, 2415919065
amoswap.d.aq x17, x17, (x11)
fmadd.s f18, f14, f18, f15, dyn
csrrs x18, fflags, x0
froundnx.d f13, f15, dyn
csrrs x18, fflags, x0
li x8, 2415919041
amoswap.d.aq x17, x15, (x8)
sh2add x16, x19, x15
c.or x13, x13
fmin.s f17, f17, f18
csrrs x19, fflags, x0
c.addiw x20, -15
mulhu x14, x13, x13
divu x20, x13, x18
fmsub.d f20, f13, f13, f19, dyn
csrrs x20, fflags, x0
fmv.x.d x20, f14
csrrs x19, fflags, x0
fmax.s f18, f15, f15
csrrs x19, fflags, x0
fsgnjn.s f16, f16, f15
csrrs x19, fflags, x0
bext x14, x13, x18
li x9, 2415919035
ld x13, 13(x9)
lui x14, 315392
bclri x15, x20, 24
sraiw x16, x15, 11
fcvt.s.l f19, x13, rup
csrrs x16, fflags, x0
fmv.x.w x14, f15
csrrs x16, fflags, x0
maxu x14, x14, x13
li x10, 2415919047
lh x16, 2(x10)
slti x14, x18, 937
fence irw, iow
li x2, 2415919047
c.sdsp x18, 8(sp)
li x8, 2415919042
amomax.w.aqrl x13, x20, (x8)
li x10, 2415919044
amoand.w.aqrl x20, x14, (x10)
fmsub.d f15, f17, f18, f15, dyn
csrrs x19, fflags, x0
fsub.s f13, f13, f20, dyn
csrrs x13, fflags, x0
mul x20, x18, x18
li x10, 2415919069
amoand.w.rl x15, x14, (x10)
fsub.s f19, f16, f13, rdn
csrrs x15, fflags, x0
fcvt.s.w f20, x13, dyn
csrrs x20, fflags, x0
li x12, 2415919059
amomax.w x16, x18, (x12)
fcvt.lu.s x20, f14, dyn
csrrs x13, fflags, x0
sh2add x18, x16, x19
fltq.d x17, f16, f16
csrrs x18, fflags, x0
li x10, 2415919064
lhu x13, 0(x10)
remw x18, x16, x13
sext.b x15, x16
fminm.s f15, f13, f17
csrrs x14, fflags, x0
fsgnjx.s f20, f16, f15
csrrs x15, fflags, x0
c.addi16sp sp, 16
fsgnj.d f17, f13, f19
csrrs x15, fflags, x0
mulw x17, x17, x14
li x11, 2415919065
amomax.d.aqrl x18, x15, (x11)
csrrci x19, time, 13
li x10, 2415919058
amoand.d.aqrl x17, x17, (x10)
fmin.s f18, f13, f15
csrrs x14, fflags, x0
li x8, 2415919070
lwu x19, 8(x8)
feq.d x19, f20, f16
csrrs x19, fflags, x0
fsub.d f20, f14, f14, rtz
csrrs x19, fflags, x0
li x9, 2415919034
ld x20, 9(x9)
fsub.s f14, f18, f20, dyn
csrrs x15, fflags, x0
froundnx.d f20, f14, rup
csrrs x18, fflags, x0
fmax.d f17, f15, f18
csrrs x16, fflags, x0
fence.i
fence.i
fmsub.d f19, f14, f16, f14, rmm
csrrs x16, fflags, x0
fcvt.wu.d x14, f15, rdn
csrrs x19, fflags, x0
sext.b x17, x13
fence.i
c.addi x17, -27
fmin.s f17, f15, f15
csrrs x20, fflags, x0
c.lui x20, 0xffffb
sraiw x15, x17, 17
sub x14, x19, x16
c.subw x14, x14
c.or x14, x14
li x11, 2415919066
lh x18, 14(x11)
fcvt.lu.s x19, f18, rne
csrrs x13, fflags, x0
fmul.d f19, f13, f20, dyn
csrrs x14, fflags, x0
li x11, 2415919047
lh x17, 15(x11)
binvi x15, x17, 36
sh3add x18, x15, x20
remu x17, x19, x20
fle.d x20, f19, f20
csrrs x19, fflags, x0
remu x13, x19, x15
ctzw x19, x15
li x12, 2415919056
lw x19, 8(x12)
fence.tso
slt x16, x19, x20
binv x13, x20, x15
c.addi16sp sp, 16
fclass.d x18, f19
csrrs x13, fflags, x0
fsub.d f15, f14, f14, rup
csrrs x18, fflags, x0
ctz x15, x16
fsqrt.d f20, f14, dyn
csrrs x18, fflags, x0
li x11, 2415919068
amominu.d.rl x19, x15, (x11)
fleq.d x20, f19, f13
csrrs x14, fflags, x0
fmsub.s f14, f18, f15, f17, rne
csrrs x19, fflags, x0
li x12, 2415919061
sw x20, 16(x12)
mulhu x18, x17, x18
li x13, 7293129405602704237
csrrc x16, mscratch, x13
fnmadd.d f13, f19, f14, f16, rtz
csrrs x14, fflags, x0
c.srli x13, 36
sra x19, x15, x19
fcvt.d.s f14, f15
csrrs x16, fflags, x0
c.add x16, x15
li x11, 2415919064
c.sw x14, 8(x11)
li x2, 2415919036
c.ldsp x16, 8(sp)
fence.i
fcvt.s.w f20, x15, dyn
csrrs x20, fflags, x0
li x9, 2415919066
amominu.d x17, x19, (x9)
fcvt.d.w f13, x15
csrrs x14, fflags, x0
c.addw x14, x13
sh3add.uw x17, x19, x13
li x12, 2415919042
amominu.w.aq x18, x13, (x12)
fence.i
fmv.d.x f18, x15
csrrs x13, fflags, x0
fnmsub.s f16, f16, f15, f16, rmm
csrrs x17, fflags, x0
fcvt.l.s x16, f20, rne
csrrs x20, fflags, x0
minu x15, x18, x17
fcvt.l.d x16, f17, dyn
csrrs x13, fflags, x0
binv x13, x18, x15
cpop x18, x20
fsgnj.d f13, f13, f16
csrrs x18, fflags, x0
li x9, 2415919065
ld x15, 4(x9)
fcvt.w.s x19, f18, rup
csrrs x13, fflags, x0
fmin.s f14, f13, f15
csrrs x13, fflags, x0
slti x18, x16, -1290
li x11, 2415919072
ld x20, 14(x11)
sh3add.uw x14, x20, x19
fsgnjx.s f15, f19, f16
csrrs x16, fflags, x0
feq.s x14, f17, f14
csrrs x14, fflags, x0
remuw x16, x14, x20
fcvt.s.wu f16, x13, rtz
csrrs x14, fflags, x0
fence.i
bclr x15, x18, x19
fcvt.s.w f16, x20, rdn
csrrs x16, fflags, x0
or x16, x16, x20
fclass.d x13, f16
csrrs x19, fflags, x0
fcvt.l.s x14, f18, rne
csrrs x20, fflags, x0
cpopw x20, x18
fence.i
fcvt.w.s x16, f19, dyn
csrrs x14, fflags, x0
mulw x20, x16, x14
fcvt.d.l f17, x19, rmm
csrrs x15, fflags, x0
add x15, x15, x18
fcvt.d.wu f19, x17
csrrs x13, fflags, x0
fsub.s f13, f16, f16, rdn
csrrs x17, fflags, x0
froundnx.d f15, f20, dyn
csrrs x15, fflags, x0
fminm.s f20, f16, f13
csrrs x14, fflags, x0
fence.i
li x2, 2415919038
c.lwsp x20, 8(sp)
li x12, 2415919038
sd x15, 13(x12)
li x12, 2415919066
lw x18, 14(x12)
zext.h x13, x20
clz x16, x13
orc.b x14, x14
srlw x19, x15, x20
xor x13, x13, x18
fli.s f17, 2.5
csrrs x19, fflags, x0
li x11, 2415919037
lh x20, 13(x11)
c.lui x17, 0xd
fadd.s f13, f18, f15, rdn
csrrs x19, fflags, x0
c.addi x18, -30
li x13, 3
csrrc x18, frm, x13
srliw x18, x18, 31
max x20, x20, x20
li x9, 2415919071
sb x14, 0(x9)
rem x14, x17, x18
c.mv x20, x16
andi x18, x17, -1261
fmv.x.d x14, f15
csrrs x19, fflags, x0
clzw x19, x13
li x2, 2415919039
c.lwsp x14, 8(sp)
cpop x15, x13
fmin.d f13, f13, f13
csrrs x14, fflags, x0
c.mv x17, x13
fcvt.d.l f16, x19, rmm
csrrs x17, fflags, x0
fminm.d f15, f16, f17
csrrs x20, fflags, x0
fnmsub.s f13, f15, f19, f19, dyn
csrrs x16, fflags, x0
divuw x14, x16, x13
fcvt.w.s x14, f18, rup
csrrs x14, fflags, x0
and x19, x18, x16
li x11, 2415919048
lbu x14, 14(x11)
li x2, 2415919046
c.lwsp x13, 0(sp)
li x9, 2415919052
amoxor.d.aqrl x14, x13, (x9)
fmin.s f17, f18, f14
csrrs x20, fflags, x0
li x11, 2415919060
amoand.d x13, x15, (x11)
fmax.d f15, f18, f15
csrrs x13, fflags, x0
fcvt.l.s x15, f16, rdn
csrrs x17, fflags, x0
bset x20, x19, x17
li x2, 2415919063
c.swsp x17, 4(sp)
add x17, x14, x15
fcvt.s.lu f16, x13, rdn
csrrs x15, fflags, x0
fcvt.l.s x16, f14, rmm
csrrs x14, fflags, x0
li x8, 2415919067
fsd f13, 0(x8)
csrrs x20, fflags, x0
fltq.d x13, f20, f15
csrrs x19, fflags, x0
bclri x16, x19, 60
sh3add x15, x14, x18
mulhsu x18, x15, x16
fsqrt.s f20, f15, rdn
csrrs x19, fflags, x0
li x9, 2415919066
lh x15, 9(x9)
fnmadd.s f16, f13, f17, f20, rmm
csrrs x20, fflags, x0
fle.d x18, f15, f16
csrrs x19, fflags, x0
fence.i
li x2, 2415919052
c.lwsp x15, 16(sp)
fround.s f18, f16, rup
csrrs x16, fflags, x0
mulh x17, x19, x20
c.andi x14, -13
remuw x20, x17, x19
c.subw x13, x13
sllw x20, x16, x18
div x13, x15, x19
li x9, 2415919068
amomin.w.aqrl x17, x20, (x9)
li x11, 2415919061
amoxor.w.aq x19, x18, (x11)
fmv.x.d x17, f19
csrrs x16, fflags, x0
li x12, 2415919072
amominu.w.rl x17, x13, (x12)
fdiv.d f19, f14, f19, dyn
csrrs x18, fflags, x0
fltq.d x20, f17, f18
csrrs x20, fflags, x0
fcvt.d.wu f20, x15
csrrs x20, fflags, x0
li x8, 2415919051
c.lw x14, 0(x8)
xor x18, x19, x16
c.and x14, x14
subw x17, x15, x17
c.addi x19, -15
li x2, 2415919035
c.swsp x16, 0(sp)
fround.d f14, f13, dyn
csrrs x16, fflags, x0
fcvt.d.l f13, x14, rdn
csrrs x14, fflags, x0
fli.s f15, 1.75
csrrs x20, fflags, x0
li x12, 2415919057
amomin.d.aq x20, x17, (x12)
fmaxm.d f14, f14, f18
csrrs x19, fflags, x0
fclass.s x14, f16
csrrs x19, fflags, x0
bclri x14, x19, 20
li x10, 2415919064
c.ld x14, 8(x10)
zext.h x20, x16
fround.s f17, f14, rmm
csrrs x17, fflags, x0
rem x14, x14, x17
xor x15, x15, x18
fmadd.d f15, f19, f16, f18, dyn
csrrs x19, fflags, x0
ctzw x14, x15
fnmadd.d f16, f15, f20, f17, rtz
csrrs x14, fflags, x0
fmadd.s f18, f18, f17, f18, rne
csrrs x13, fflags, x0
li x8, 2415919051
amomin.w.aqrl x20, x14, (x8)
c.addi16sp sp, 16
xor x20, x15, x16
fli.d f17, 0.75
csrrs x18, fflags, x0
fmadd.s f17, f20, f16, f15, rmm
csrrs x19, fflags, x0
fsgnj.s f18, f18, f18
csrrs x14, fflags, x0
cpop x17, x13
flt.d x19, f19, f20
csrrs x16, fflags, x0
li x11, 2415919063
c.ld x13, 16(x11)
sext.b x17, x18
fcvt.wu.d x18, f17, dyn
csrrs x14, fflags, x0
c.addiw x18, -2
fcvt.s.w f18, x20, rtz
csrrs x15, fflags, x0
c.sub x14, x13
li x11, 2415919055
c.ld x13, 0(x11)
li x11, 2415919051
fsd f20, 8(x11)
csrrs x16, fflags, x0
slti x17, x16, 1989
binv x14, x20, x19
cpopw x19, x14
fmsub.s f18, f20, f14, f20, rne
csrrs x13, fflags, x0
sra x20, x15, x16
c.ebreak
li x9, 2415919039
amoor.w.aq x13, x16, (x9)
li x10, 2415919049
amoswap.d.aqrl x15, x20, (x10)
li x8, 2415919062
lbu x16, 4(x8)
c.and x13, x14
li x11, 2415919039
amoxor.d.aqrl x20, x17, (x11)
li x10, 2415919063
lh x13, 1(x10)
remw x19, x20, x19
fsub.s f20, f14, f19, rmm
csrrs x14, fflags, x0
cpop x14, x19
flt.d x19, f15, f14
csrrs x14, fflags, x0
li x8, 2415919062
amoand.d.rl x16, x15, (x8)
fcvt.s.d f16, f14, rdn
csrrs x16, fflags, x0
c.addi x16, 10
c.srai x14, 8
max x16, x16, x13
fsgnjn.d f20, f14, f16
csrrs x20, fflags, x0
li x2, 2415919035
c.swsp x20, 4(sp)
fsgnjn.d f14, f19, f19
csrrs x17, fflags, x0
fnmsub.s f19, f17, f16, f13, rmm
csrrs x17, fflags, x0
bset x16, x13, x14
fcvt.wu.d x14, f17, rdn
csrrs x17, fflags, x0
li x10, 2415919044
sb x14, 9(x10)
slliw x13, x14, 10
li x12, 2415919064
lb x13, 15(x12)
fcvt.lu.d x16, f16, dyn
csrrs x18, fflags, x0
fsgnjx.s f20, f13, f17
csrrs x17, fflags, x0
li x12, 2415919033
amomax.d x13, x20, (x12)
addi x13, x14, 1274
clzw x20, x15
fsgnj.d f13, f20, f17
csrrs x19, fflags, x0
li x12, 2415919049
amomin.w.aq x16, x14, (x12)
sh1add.uw x16, x14, x17
li x11, 2415919033
lbu x16, 7(x11)
fcvt.l.d x18, f17, dyn
csrrs x16, fflags, x0
fsgnjn.s f20, f16, f15
csrrs x17, fflags, x0
sll x13, x19, x16
sh1add x17, x13, x19
fsgnjx.s f13, f19, f15
csrrs x20, fflags, x0
fmadd.s f20, f16, f18, f17, dyn
csrrs x19, fflags, x0
fmul.s f19, f20, f16, dyn
csrrs x17, fflags, x0
fmin.s f19, f15, f14
csrrs x20, fflags, x0
fli.d f14, 1.75
csrrs x17, fflags, x0
slt x15, x18, x18
fmadd.s f19, f15, f17, f13, rtz
csrrs x13, fflags, x0
bexti x13, x20, 54
fmax.d f17, f16, f14
csrrs x13, fflags, x0
maxu x17, x13, x13
li x10, 2415919039
amomin.w x15, x18, (x10)
ctz x13, x16
fence.i
bclr x14, x17, x13
divu x14, x20, x19
fsgnjn.s f15, f16, f16
csrrs x16, fflags, x0
li x8, 2415919071
ld x13, 0(x8)
maxu x20, x16, x18
li x9, 2415919060
ld x18, 11(x9)
c.srai x13, 51
fminm.d f19, f13, f19
csrrs x16, fflags, x0
zext.h x14, x19
c.lui x16, 0xfffee
mul x20, x19, x13
fadd.s f15, f20, f14, rne
csrrs x14, fflags, x0
fence.i
li x12, 2415919058
lbu x17, 11(x12)
flt.d x15, f19, f16
csrrs x17, fflags, x0
feq.d x13, f13, f19
csrrs x20, fflags, x0
fmaxm.d f17, f18, f17
csrrs x15, fflags, x0
csrrwi x18, cycle, 7
add.uw x17, x19, x16
fltq.s x17, f16, f17
csrrs x16, fflags, x0
li x12, 2415919037
amoxor.d.rl x16, x14, (x12)
li x9, 2415919040
amoand.d.rl x16, x19, (x9)
flt.s x17, f16, f20
csrrs x17, fflags, x0
fleq.d x16, f18, f16
csrrs x19, fflags, x0
li x12, 2415919047
amomin.d.aq x20, x16, (x12)
fence.i
li x11, 2415919032
lbu x15, 10(x11)
add x16, x15, x16
li x2, 2415919060
c.sdsp x14, 0(sp)
li x8, 2415919070
amomaxu.d.aqrl x13, x18, (x8)
binv x19, x14, x13
li x12, 2415919055
amoadd.d.aqrl x17, x16, (x12)
slti x18, x15, -313
add.uw x20, x15, x18
li x11, 2415919060
lbu x20, 9(x11)
froundnx.s f18, f13, rdn
csrrs x17, fflags, x0
li x8, 2415919043
sd x20, 10(x8)
fltq.s x16, f20, f20
csrrs x17, fflags, x0
li x10, 2415919032
amoor.w.aq x17, x15, (x10)
fnmsub.d f15, f13, f17, f20, dyn
csrrs x15, fflags, x0
li x10, 2415919070
c.sw x15, 0(x10)
fmv.w.x f20, x15
csrrs x13, fflags, x0
or x16, x13, x15
srlw x13, x20, x19
fcvt.lu.s x17, f17, rdn
csrrs x17, fflags, x0
c.xor x13, x15
li x10, 2415919051
sh x19, 15(x10)
bseti x16, x15, 13
fcvt.d.lu f14, x19, dyn
csrrs x18, fflags, x0
srli x20, x19, 28
fence.tso
li x11, 2415919068
lbu x13, 11(x11)
clzw x17, x18
fmv.d.x f14, x17
csrrs x15, fflags, x0
li x10, 2415919070
amoxor.d x13, x15, (x10)
mulw x20, x17, x20
fnmadd.d f13, f16, f20, f16, dyn
csrrs x15, fflags, x0
fcvtmod.w.d x19, f18, rtz
csrrs x15, fflags, x0
and x16, x19, x13
sraw x15, x14, x17
fence.tso
c.mv x15, x20
sh1add.uw x18, x17, x18
fsgnj.d f17, f20, f17
csrrs x19, fflags, x0
fcvt.l.s x13, f17, dyn
csrrs x13, fflags, x0
remuw x14, x16, x15
sh1add x20, x13, x16
li x8, 2415919059
sb x17, 15(x8)
fcvt.d.l f13, x13, rne
csrrs x14, fflags, x0
fleq.d x20, f17, f15
csrrs x16, fflags, x0
remuw x17, x17, x14
c.or x14, x15
fence.i
li x2, 2415919036
c.lwsp x15, 12(sp)
fminm.d f17, f17, f13
csrrs x13, fflags, x0
li x8, 2415919055
c.sd x14, 8(x8)
c.nop
addw x15, x15, x13
sh3add x14, x18, x16
fle.d x20, f18, f13
csrrs x18, fflags, x0
fence.i
c.andi x14, 15
fsgnj.s f14, f15, f20
csrrs x18, fflags, x0
fclass.d x18, f14
csrrs x17, fflags, x0
srli x16, x14, 16
li x2, 2415919060
c.ldsp x14, 8(sp)
li x11, 2415919032
amominu.d.aq x18, x15, (x11)
li x15, -7747806934064799860
csrrc x18, dscratch0, x15
sub x16, x20, x15
li x9, 2415919040
amoor.d.aq x19, x13, (x9)
fcvt.l.s x14, f13, rdn
csrrs x15, fflags, x0
fcvt.s.wu f16, x17, dyn
csrrs x20, fflags, x0
c.addw x13, x14
fence.i
sh3add.uw x19, x15, x14
fence.i
fence.i
fsgnjn.s f15, f20, f16
csrrs x18, fflags, x0
fmv.x.d x15, f17
csrrs x14, fflags, x0
sh3add x13, x20, x19
c.addi x18, -6
fcvt.s.w f20, x14, dyn
csrrs x13, fflags, x0
li x11, 2415919057
amoxor.d.rl x19, x19, (x11)
li x8, 2415919048
lbu x15, 8(x8)
fmadd.s f16, f20, f17, f17, rdn
csrrs x18, fflags, x0
divw x17, x18, x19
remu x19, x20, x16
fence.i
fcvt.l.s x17, f20, rdn
csrrs x13, fflags, x0
minu x13, x18, x14
fcvt.l.s x16, f19, rup
csrrs x14, fflags, x0
li x19, 1289136286836162480
csrrw x13, dpc, x19
feq.d x15, f20, f16
csrrs x20, fflags, x0
fsub.d f15, f13, f17, dyn
csrrs x18, fflags, x0
bclr x17, x17, x16
fcvt.wu.d x13, f13, rup
csrrs x13, fflags, x0
c.xor x14, x14
sll x19, x16, x17
maxu x17, x19, x20
sh1add.uw x18, x18, x15
divw x16, x20, x18
li x9, 2415919052
amoswap.w.aq x15, x17, (x9)
sh3add.uw x19, x16, x15
fnmsub.s f15, f15, f16, f14, dyn
csrrs x20, fflags, x0
min x20, x16, x20
fdiv.s f14, f17, f14, dyn
csrrs x14, fflags, x0
ctz x17, x19
c.li x17, 10
xor x16, x14, x13
fcvt.w.s x19, f19, rmm
csrrs x19, fflags, x0
li x8, 2415919062
amoor.d.rl x16, x20, (x8)
fmv.w.x f20, x15
csrrs x18, fflags, x0
c.li x15, -32
fmv.x.d x18, f13
csrrs x17, fflags, x0
ctzw x13, x13
srlw x19, x13, x18
li x12, 2415919048
lh x20, 7(x12)
li x11, 2415919055
lwu x14, 11(x11)
c.srli x13, 22
li x2, 2415919041
c.ldsp x17, 16(sp)
fcvt.d.l f20, x17, dyn
csrrs x13, fflags, x0
or x16, x15, x14
subw x18, x15, x16
fcvt.d.s f18, f16
csrrs x19, fflags, x0
divuw x18, x15, x19
remu x14, x16, x20
li x11, 2415919060
lb x13, 4(x11)
fcvt.lu.d x13, f15, dyn
csrrs x15, fflags, x0
fsgnj.s f14, f16, f20
csrrs x17, fflags, x0
minu x20, x17, x17
feq.d x20, f18, f19
csrrs x13, fflags, x0
c.and x14, x13
fsgnjx.d f20, f16, f19
csrrs x17, fflags, x0
fnmadd.d f18, f13, f17, f18, rmm
csrrs x17, fflags, x0
fcvt.wu.s x20, f18, dyn
csrrs x14, fflags, x0
fsgnj.d f17, f16, f14
csrrs x20, fflags, x0
ori x17, x16, -1018
li x8, 2415919039
amoswap.w.aq x17, x14, (x8)
sh1add.uw x16, x15, x15
fcvt.l.d x19, f17, rmm
csrrs x14, fflags, x0
fcvt.d.l f20, x13, rmm
csrrs x16, fflags, x0
ori x18, x13, -1610
fmaxm.s f18, f18, f14
csrrs x19, fflags, x0
li x10, 2415919072
lbu x20, 12(x10)
li x10, 2415919061
sw x20, 0(x10)
fcvt.wu.d x16, f19, dyn
csrrs x19, fflags, x0
c.srai x15, 38
fli.s f19, 0.875
csrrs x16, fflags, x0
fmv.w.x f19, x18
csrrs x18, fflags, x0
srlw x19, x17, x15
li x9, 2415919062
amoand.d.rl x13, x17, (x9)
sh1add.uw x15, x18, x13
li x11, 2415919067
c.sw x15, 16(x11)
fmadd.d f14, f14, f15, f14, dyn
csrrs x17, fflags, x0
fltq.s x20, f15, f13
csrrs x16, fflags, x0
cpopw x13, x16
slliw x19, x14, 14
mulh x13, x18, x18
srai x15, x18, 19
c.and x15, x14
li x12, 2415919053
amoadd.w.rl x15, x16, (x12)
li x8, 2415919054
amoor.w.rl x15, x14, (x8)
li x12, 2415919066
amoxor.d.aqrl x14, x19, (x12)
li x11, 2415919071
amoadd.d x17, x16, (x11)
srai x20, x18, 28
max x19, x20, x19
li x12, 2415919062
c.sw x14, 4(x12)
slli x15, x14, 37
sraiw x14, x15, 0
csrrsi x20, fflags, 21
fclass.d x14, f15
csrrs x20, fflags, x0
fsqrt.s f13, f13, rdn
csrrs x13, fflags, x0
fcvt.d.s f20, f16
csrrs x19, fflags, x0
fsgnjx.s f13, f16, f18
csrrs x15, fflags, x0
clz x18, x13
c.addiw x17, 2
li x2, 2415919065
c.swsp x17, 16(sp)
fsub.d f14, f18, f18, rne
csrrs x15, fflags, x0
fleq.s x17, f13, f15
csrrs x20, fflags, x0
li x9, 2415919034
ld x19, 1(x9)
fcvt.s.lu f16, x18, rmm
csrrs x15, fflags, x0
c.addi x13, 16
srli x20, x18, 44
mulh x20, x14, x19
orc.b x14, x14
sub x18, x15, x13
binvi x19, x18, 63
fle.d x14, f14, f18
csrrs x16, fflags, x0
li x12, 2415919036
ld x17, 7(x12)
li x8, 2415919067
c.sd x14, 16(x8)
li x8, 2415919037
amominu.w.rl x15, x19, (x8)
c.ebreak
ori x20, x14, 522
mul x17, x14, x13
li x10, 2415919069
amoxor.w.aq x19, x19, (x10)
fmv.w.x f15, x17
csrrs x17, fflags, x0
froundnx.s f19, f17, dyn
csrrs x17, fflags, x0
bext x18, x14, x19
fmax.s f14, f15, f16
csrrs x18, fflags, x0
mulhsu x20, x20, x19
fsqrt.d f15, f15, rtz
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