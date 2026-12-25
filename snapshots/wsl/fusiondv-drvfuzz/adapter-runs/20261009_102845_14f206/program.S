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
li x13, 0x9e1c487dcd58373a
li x14, 0x43f02f419f5a4e65
li x15, 0xfc9cc5c26c01df1b
li x16, 0x502037967ab6515f
li x17, 0x59e92dc23f5ea556
li x18, 0xa5daff3707d55421
li x19, 0xb2fcb5bd7cd4e11d
li x20, 0xe01ff6c47760b530
li x8, 0x597a71adbe01fe11
fmv.d.x f13, x8
li x8, 0x89b3deb5fb4f71f7
fmv.d.x f14, x8
li x8, 0xc9e8b126177f64a4
fmv.d.x f15, x8
li x8, 0xbb0680c00dbecde8
fmv.d.x f16, x8
li x8, 0x2652289c86488532
fmv.d.x f17, x8
li x8, 0x2166aeb449143d44
fmv.d.x f18, x8
li x8, 0xecbd574b6c3ba293
fmv.d.x f19, x8
li x8, 0x8e5421acd686196
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa5f96b6a2ee9d68a
sd x10, 0(x9)
li x10, 0xfb9fd20df91a33d8
sd x10, 8(x9)
li x10, 0xf0bc6be3084340a
sd x10, 16(x9)
li x10, 0x41baf8202dc6db91
sd x10, 24(x9)
li x10, 0xb4b7521636362b50
sd x10, 32(x9)
li x10, 0xe3cd9fb55c367a6c
sd x10, 40(x9)
li x10, 0x9e7e27d57554652d
sd x10, 48(x9)
li x10, 0xe5ef9d45f08932f9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.lu.d x20, f20, rdn
csrrs x19, fflags, x0
remw x19, x20, x14
fcvt.w.s x13, f18, dyn
csrrs x19, fflags, x0
sltu x19, x20, x15
fadd.s f15, f19, f16, rup
csrrs x14, fflags, x0
addiw x16, x20, 1652
fence.i
fsgnjn.s f13, f14, f16
csrrs x15, fflags, x0
fsgnj.d f16, f18, f20
csrrs x15, fflags, x0
orc.b x17, x19
fsgnjn.d f15, f20, f19
csrrs x17, fflags, x0
li x10, 2415919065
amomin.w x17, x14, (x10)
fli.d f14, -1.0
csrrs x15, fflags, x0
fle.d x14, f17, f19
csrrs x17, fflags, x0
fence.i
remu x15, x17, x19
fence i, ir
slli.uw x20, x14, 27
add x14, x18, x18
andi x20, x17, 2024
c.or x13, x14
li x12, 2415919048
fsd f13, 11(x12)
csrrs x17, fflags, x0
fnmadd.s f19, f13, f20, f17, dyn
csrrs x16, fflags, x0
li x12, 2415919070
amoadd.w.rl x20, x15, (x12)
xori x15, x14, -1785
fcvt.s.lu f20, x14, rup
csrrs x17, fflags, x0
clz x20, x16
c.slli x19, 6
clzw x14, x15
xori x16, x16, -775
li x9, 2415919045
lwu x14, 11(x9)
fsub.d f15, f18, f16, rne
csrrs x17, fflags, x0
li x8, 2415919040
lwu x15, 15(x8)
cpopw x18, x13
fmv.x.w x13, f16
csrrs x13, fflags, x0
c.or x15, x13
li x8, 2415919046
c.sw x15, 8(x8)
fsqrt.d f19, f20, dyn
csrrs x13, fflags, x0
fnmadd.d f19, f16, f15, f18, rup
csrrs x19, fflags, x0
fleq.d x14, f17, f18
csrrs x16, fflags, x0
bexti x20, x14, 49
fsgnj.d f16, f20, f19
csrrs x18, fflags, x0
sra x14, x16, x15
fcvt.lu.s x18, f16, rup
csrrs x20, fflags, x0
fmax.s f13, f18, f14
csrrs x13, fflags, x0
froundnx.d f13, f13, rup
csrrs x20, fflags, x0
sh1add.uw x17, x18, x18
fcvt.s.d f13, f17, rup
csrrs x16, fflags, x0
li x11, 2415919061
amoswap.d.rl x20, x14, (x11)
fence.i
li x10, 2415919070
amoor.w x20, x14, (x10)
divuw x17, x16, x16
li x8, 2415919047
fsd f17, 14(x8)
csrrs x15, fflags, x0
fcvt.s.d f15, f16, rup
csrrs x20, fflags, x0
froundnx.d f15, f19, rne
csrrs x19, fflags, x0
fsgnj.s f17, f15, f20
csrrs x14, fflags, x0
fnmadd.s f16, f20, f18, f17, dyn
csrrs x18, fflags, x0
fcvtmod.w.d x18, f16, rtz
csrrs x17, fflags, x0
li x12, 2415919041
amomin.w.rl x13, x18, (x12)
fsgnj.d f14, f17, f15
csrrs x15, fflags, x0
fsub.d f16, f14, f14, rdn
csrrs x16, fflags, x0
li x2, 2415919038
c.lwsp x15, 4(sp)
sext.h x15, x14
slti x17, x20, 350
mul x17, x17, x19
ctzw x17, x13
li x8, 2415919070
amoxor.w.aqrl x18, x14, (x8)
addiw x19, x13, -51
c.xor x14, x15
bset x19, x13, x20
fmsub.s f18, f15, f18, f14, rup
csrrs x17, fflags, x0
mulhsu x19, x17, x17
li x11, 2415919055
amoxor.d x20, x14, (x11)
fmv.x.w x20, f13
csrrs x18, fflags, x0
max x20, x20, x20
add x18, x20, x19
bext x14, x14, x15
subw x20, x13, x13
li x10, 2415919050
ld x13, 12(x10)
fcvt.l.s x16, f14, rdn
csrrs x15, fflags, x0
sltiu x15, x20, 722
fminm.d f14, f19, f17
csrrs x17, fflags, x0
srliw x19, x19, 29
remw x17, x20, x14
maxu x20, x14, x19
li x11, 2415919044
sw x17, 2(x11)
divuw x20, x17, x15
fsqrt.s f15, f14, rne
csrrs x20, fflags, x0
fence.i
bseti x18, x17, 46
max x17, x18, x17
fcvt.lu.d x19, f17, rmm
csrrs x15, fflags, x0
c.xor x15, x14
max x13, x14, x17
fminm.s f18, f14, f20
csrrs x17, fflags, x0
fdiv.s f20, f18, f16, rup
csrrs x13, fflags, x0
froundnx.d f13, f19, dyn
csrrs x19, fflags, x0
fsgnjx.d f15, f14, f15
csrrs x20, fflags, x0
li x9, 2415919069
amomin.d.aq x17, x17, (x9)
li x8, 2415919059
amomax.d.aqrl x16, x19, (x8)
divw x17, x15, x20
fsgnj.s f14, f14, f17
csrrs x14, fflags, x0
li x8, 2415919064
amomaxu.w.aqrl x18, x15, (x8)
fmin.d f18, f13, f13
csrrs x14, fflags, x0
li x2, 2415919046
c.sdsp x18, 8(sp)
ori x19, x20, 37
fcvtmod.w.d x20, f17, rtz
csrrs x20, fflags, x0
fcvt.d.lu f15, x19, rne
csrrs x15, fflags, x0
fdiv.s f20, f16, f18, dyn
csrrs x17, fflags, x0
fence.tso
fcvt.l.s x13, f17, rmm
csrrs x18, fflags, x0
sraw x17, x16, x13
fli.d f17, 1.5
csrrs x18, fflags, x0
fmadd.d f14, f19, f13, f13, rne
csrrs x19, fflags, x0
li x8, 2415919033
c.sd x14, 8(x8)
sext.h x14, x13
addiw x20, x19, -350
fmaxm.d f14, f15, f20
csrrs x14, fflags, x0
fmv.x.w x14, f13
csrrs x19, fflags, x0
li x10, 2415919055
amomin.d.rl x17, x18, (x10)
remu x20, x18, x16
c.mv x15, x19
li x11, 2415919053
amomax.w x19, x14, (x11)
feq.d x17, f15, f20
csrrs x20, fflags, x0
orc.b x19, x17
li x12, 2415919054
amoswap.d.aq x19, x20, (x12)
fmaxm.d f20, f17, f14
csrrs x13, fflags, x0
fsqrt.s f19, f19, dyn
csrrs x18, fflags, x0
ctz x18, x18
li x2, 2415919038
c.sdsp x14, 16(sp)
fmax.d f17, f20, f16
csrrs x16, fflags, x0
add x20, x14, x18
li x12, 2415919038
sd x18, 10(x12)
flt.d x15, f15, f13
csrrs x16, fflags, x0
fmin.d f20, f19, f18
csrrs x20, fflags, x0
fmadd.d f19, f19, f13, f15, rtz
csrrs x16, fflags, x0
fround.s f15, f20, dyn
csrrs x20, fflags, x0
divu x20, x18, x20
fence ir, ior
sext.b x15, x18
feq.s x14, f17, f19
csrrs x18, fflags, x0
sltu x18, x15, x16
li x9, 2415919049
amomax.w.rl x16, x13, (x9)
slli.uw x15, x17, 16
froundnx.s f13, f14, rdn
csrrs x20, fflags, x0
fcvt.s.l f13, x20, dyn
csrrs x18, fflags, x0
c.mv x17, x16
bexti x13, x19, 46
zext.h x19, x17
mulhu x20, x17, x13
bexti x16, x13, 57
feq.s x20, f15, f13
csrrs x13, fflags, x0
remu x20, x13, x18
fence.i
li x10, 2415919064
ld x18, 11(x10)
c.nop
fmadd.d f19, f15, f18, f18, rtz
csrrs x16, fflags, x0
fsgnjn.d f19, f13, f14
csrrs x13, fflags, x0
fdiv.s f14, f19, f20, rtz
csrrs x16, fflags, x0
li x9, 2415919036
amomaxu.d x13, x14, (x9)
c.srai x14, 50
fence.i
fcvt.l.s x16, f14, rmm
csrrs x13, fflags, x0
sh2add.uw x15, x19, x18
li x11, 2415919070
amoand.d.aqrl x17, x17, (x11)
sext.h x14, x16
or x17, x17, x13
divuw x18, x14, x15
c.srai x14, 35
fmv.w.x f20, x17
csrrs x17, fflags, x0
li x11, 2415919053
amoand.d.rl x14, x20, (x11)
csrrwi x14, mscratch, 3
li x10, 2415919063
lw x15, 15(x10)
c.addiw x15, -18
subw x16, x16, x17
li x8, 2415919051
c.ld x13, 8(x8)
fence.i
c.addiw x14, -20
li x12, 2415919057
sw x19, 13(x12)
slli.uw x19, x17, 14
divu x14, x19, x13
bclr x17, x14, x20
divuw x18, x19, x14
froundnx.s f16, f16, rup
csrrs x16, fflags, x0
fcvt.l.d x19, f19, rup
csrrs x15, fflags, x0
c.srai x13, 26
fmul.d f13, f14, f16, rtz
csrrs x14, fflags, x0
fmv.x.d x14, f18
csrrs x15, fflags, x0
fdiv.d f18, f17, f14, rup
csrrs x17, fflags, x0
max x14, x13, x14
fcvt.wu.s x16, f14, rtz
csrrs x13, fflags, x0
bext x19, x16, x18
feq.d x20, f15, f19
csrrs x15, fflags, x0
fli.d f20, 256.0
csrrs x19, fflags, x0
fmv.w.x f19, x16
csrrs x14, fflags, x0
li x11, 2415919038
sd x17, 15(x11)
li x12, 2415919039
ld x14, 7(x12)
fdiv.s f19, f17, f14, rne
csrrs x16, fflags, x0
fcvt.d.wu f18, x16
csrrs x17, fflags, x0
li x11, 2415919067
lwu x19, 8(x11)
bset x18, x18, x20
sh3add.uw x14, x15, x17
sh3add x14, x17, x19
li x9, 2415919060
amomaxu.w.aqrl x20, x19, (x9)
fsgnjn.d f20, f20, f19
csrrs x15, fflags, x0
fmul.d f15, f15, f19, rup
csrrs x14, fflags, x0
froundnx.d f13, f16, rne
csrrs x14, fflags, x0
li x8, 2415919034
amomin.w.rl x19, x20, (x8)
fence.i
c.li x17, -2
fmsub.d f16, f13, f14, f14, dyn
csrrs x17, fflags, x0
fcvt.s.l f20, x19, rne
csrrs x15, fflags, x0
fcvt.d.l f18, x13, rmm
csrrs x16, fflags, x0
feq.d x16, f14, f20
csrrs x20, fflags, x0
li x12, 2415919056
amoor.d x15, x16, (x12)
fmul.s f15, f18, f16, dyn
csrrs x17, fflags, x0
fround.d f19, f13, rmm
csrrs x19, fflags, x0
sh3add x18, x20, x20
li x10, 2415919038
sh x18, 1(x10)
fdiv.d f19, f18, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919036
c.swsp x13, 16(sp)
li x12, 2415919041
lw x18, 10(x12)
li x11, 2415919032
fld f15, 4(x11)
csrrs x13, fflags, x0
c.li x18, -10
fcvt.d.l f14, x14, rup
csrrs x14, fflags, x0
fmv.x.w x15, f17
csrrs x17, fflags, x0
slt x17, x14, x13
li x12, 2415919071
sh x20, 12(x12)
flt.d x15, f19, f19
csrrs x20, fflags, x0
slliw x20, x17, 27
li x11, 2415919046
lb x15, 0(x11)
li x11, 2415919040
flw f20, 16(x11)
csrrs x17, fflags, x0
li x11, 2415919050
amomin.d.rl x15, x16, (x11)
mulhu x16, x14, x16
c.srai x14, 22
slt x14, x14, x19
fmul.s f17, f14, f18, rdn
csrrs x16, fflags, x0
fence iow, io
fleq.s x20, f16, f18
csrrs x18, fflags, x0
bclri x18, x20, 37
fmv.x.d x18, f14
csrrs x18, fflags, x0
divu x18, x14, x18
feq.d x20, f16, f14
csrrs x18, fflags, x0
fminm.d f19, f18, f13
csrrs x20, fflags, x0
flt.s x14, f20, f13
csrrs x19, fflags, x0
c.addi x13, -32
sext.h x17, x15
fence o, irw
fmaxm.s f17, f19, f13
csrrs x16, fflags, x0
fcvt.l.s x18, f19, rup
csrrs x17, fflags, x0
divu x13, x19, x14
c.addiw x17, -15
xori x13, x14, 1275
li x9, 2415919060
amoadd.d.aq x18, x18, (x9)
addiw x17, x13, -1565
clz x14, x19
c.subw x13, x13
li x11, 2415919050
lb x15, 13(x11)
fmin.s f13, f17, f15
csrrs x20, fflags, x0
fli.d f14, 0.375
csrrs x15, fflags, x0
fround.s f14, f19, rdn
csrrs x15, fflags, x0
fltq.s x13, f19, f17
csrrs x15, fflags, x0
fmv.d.x f17, x13
csrrs x20, fflags, x0
c.srai x13, 59
li x8, 2415919065
amoxor.d.aq x19, x17, (x8)
li x9, 2415919061
amoadd.w.rl x13, x14, (x9)
feq.s x16, f20, f13
csrrs x15, fflags, x0
li x9, 2415919054
amoxor.w x17, x16, (x9)
fence.tso
sraiw x18, x19, 18
fence.i
and x19, x16, x20
sra x17, x20, x14
fence.tso
li x11, 2415919061
c.ld x13, 8(x11)
fli.s f17, 1.5
csrrs x18, fflags, x0
fcvt.d.l f18, x13, dyn
csrrs x16, fflags, x0
and x14, x18, x18
max x18, x14, x15
sh3add.uw x15, x18, x17
fmadd.s f20, f13, f15, f20, rdn
csrrs x18, fflags, x0
fle.s x19, f16, f16
csrrs x13, fflags, x0
flt.s x19, f17, f14
csrrs x13, fflags, x0
fmsub.d f20, f13, f17, f14, rmm
csrrs x14, fflags, x0
addw x20, x16, x16
li x11, 2415919042
amoswap.w x17, x16, (x11)
fle.d x15, f17, f16
csrrs x20, fflags, x0
li x12, 2415919034
amoor.w.aqrl x17, x15, (x12)
srai x16, x14, 27
fsub.s f19, f17, f14, rmm
csrrs x15, fflags, x0
c.sub x13, x13
li x9, 2415919048
amoand.d.rl x19, x19, (x9)
fsub.d f19, f17, f13, dyn
csrrs x18, fflags, x0
li x9, 2415919057
fsw f15, 8(x9)
csrrs x13, fflags, x0
fltq.d x18, f19, f17
csrrs x19, fflags, x0
fminm.d f18, f20, f19
csrrs x14, fflags, x0
fmaxm.d f14, f19, f14
csrrs x18, fflags, x0
c.slli x20, 22
fleq.d x16, f16, f15
csrrs x15, fflags, x0
binvi x14, x18, 55
li x10, 2415919063
amoxor.d.aqrl x17, x14, (x10)
divw x20, x17, x19
c.nop
c.ebreak
clzw x13, x13
li x9, 2415919069
fsw f15, 8(x9)
csrrs x16, fflags, x0
li x10, 2415919072
c.sd x15, 16(x10)
lui x14, 413696
slli.uw x15, x20, 5
cpop x18, x15
fltq.s x19, f14, f13
csrrs x20, fflags, x0
rem x16, x18, x16
c.slli x14, 23
sraw x15, x18, x14
c.addi x14, 22
slli.uw x15, x20, 13
li x2, 2415919054
c.sdsp x15, 16(sp)
li x10, 2415919071
amoor.d.aqrl x19, x14, (x10)
clzw x15, x16
li x20, 125
csrrc x18, fcsr, x20
fnmsub.d f14, f16, f17, f14, dyn
csrrs x17, fflags, x0
fmv.x.d x14, f17
csrrs x19, fflags, x0
fmax.s f18, f19, f14
csrrs x15, fflags, x0
addw x18, x15, x14
mulhsu x14, x19, x18
froundnx.d f20, f13, dyn
csrrs x16, fflags, x0
sub x14, x16, x20
li x10, 2415919072
sd x16, 4(x10)
c.srai x15, 53
sh1add x13, x15, x17
sh1add.uw x15, x13, x18
fsgnj.s f18, f19, f16
csrrs x15, fflags, x0
fcvt.d.s f16, f18
csrrs x16, fflags, x0
clz x17, x17
c.or x14, x14
fmv.x.w x16, f19
csrrs x16, fflags, x0
maxu x17, x13, x15
sext.b x17, x15
sh1add x16, x18, x19
remuw x13, x18, x19
fmv.w.x f15, x18
csrrs x19, fflags, x0
fadd.s f17, f17, f20, rne
csrrs x14, fflags, x0
fsub.s f20, f15, f16, rmm
csrrs x17, fflags, x0
fadd.s f15, f17, f13, dyn
csrrs x18, fflags, x0
fclass.s x20, f16
csrrs x13, fflags, x0
fmax.d f15, f16, f19
csrrs x20, fflags, x0
addw x14, x15, x18
li x8, 2415919039
ld x20, 3(x8)
li x11, 2415919059
sh x14, 3(x11)
li x12, 2415919046
amoswap.d.rl x20, x16, (x12)
ctz x18, x19
subw x15, x14, x14
li x20, 7
csrrw x20, fflags, x20
c.srai x15, 30
c.addw x13, x13
li x2, 2415919067
c.lwsp x14, 4(sp)
fsgnjn.d f18, f18, f16
csrrs x20, fflags, x0
li x10, 2415919059
lbu x14, 10(x10)
li x11, 2415919068
c.ld x14, 16(x11)
fmul.d f17, f18, f15, rup
csrrs x18, fflags, x0
c.addiw x17, 1
sltu x13, x18, x18
fmv.d.x f16, x18
csrrs x18, fflags, x0
flt.s x17, f16, f19
csrrs x19, fflags, x0
fnmadd.s f14, f17, f20, f15, dyn
csrrs x20, fflags, x0
li x12, 2415919071
amomaxu.w x18, x13, (x12)
div x15, x17, x13
sraiw x15, x19, 16
c.addiw x16, -22
li x10, 2415919040
c.sw x14, 4(x10)
c.lui x20, 0x19
feq.s x14, f17, f16
csrrs x14, fflags, x0
srai x19, x18, 44
xori x16, x17, -212
li x12, 2415919040
sd x18, 3(x12)
li x8, 2415919033
amominu.w.aqrl x13, x17, (x8)
sltiu x19, x19, 1957
fltq.s x13, f14, f13
csrrs x18, fflags, x0
csrrci x14, time, 16
fence.i
c.lui x19, 0xffff5
flt.s x20, f19, f14
csrrs x16, fflags, x0
fence.tso
li x9, 2415919056
c.ld x14, 16(x9)
csrrwi x14, dcsr, 30
fsgnjx.s f14, f20, f13
csrrs x18, fflags, x0
subw x16, x20, x17
csrrci x17, instret, 2
fnmsub.d f16, f16, f13, f15, dyn
csrrs x13, fflags, x0
fmin.s f15, f17, f13
csrrs x13, fflags, x0
fcvt.d.s f20, f20
csrrs x14, fflags, x0
sh2add x17, x17, x19
fmadd.d f18, f15, f19, f17, dyn
csrrs x14, fflags, x0
rem x17, x16, x18
c.mv x15, x19
fmax.d f19, f17, f20
csrrs x15, fflags, x0
fsgnjx.d f16, f19, f16
csrrs x15, fflags, x0
and x19, x15, x13
c.subw x13, x14
fmsub.d f18, f14, f15, f20, rtz
csrrs x19, fflags, x0
li x9, 2415919033
amomaxu.d.aq x14, x20, (x9)
cpop x20, x13
fence.i
li x8, 2415919066
sh x17, 12(x8)
fadd.s f13, f17, f13, rup
csrrs x14, fflags, x0
fsgnjx.s f14, f15, f17
csrrs x14, fflags, x0
fmin.s f14, f19, f19
csrrs x13, fflags, x0
fli.d f14, 1.75
csrrs x13, fflags, x0
feq.s x17, f18, f14
csrrs x19, fflags, x0
li x11, 2415919033
amoxor.w.aqrl x18, x18, (x11)
li x11, 2415919050
amominu.d.aqrl x16, x13, (x11)
li x8, 2415919064
amoand.w x16, x14, (x8)
li x2, 2415919033
c.swsp x19, 4(sp)
slli x16, x18, 10
c.addiw x18, 3
subw x19, x16, x18
add.uw x14, x16, x18
fleq.d x18, f19, f15
csrrs x19, fflags, x0
binv x18, x20, x19
fence.i
sh1add.uw x13, x14, x13
fmaxm.d f18, f13, f13
csrrs x17, fflags, x0
fsgnj.d f14, f20, f19
csrrs x17, fflags, x0
c.slli x18, 4
divu x18, x16, x20
li x12, 2415919070
amomax.w.aqrl x14, x15, (x12)
bset x20, x13, x19
li x10, 2415919051
fsw f15, 2(x10)
csrrs x18, fflags, x0
fcvt.d.l f16, x13, dyn
csrrs x15, fflags, x0
fsgnjn.s f20, f16, f16
csrrs x14, fflags, x0
c.srli x14, 10
fminm.s f16, f14, f13
csrrs x14, fflags, x0
addiw x17, x19, 1571
froundnx.d f14, f19, dyn
csrrs x14, fflags, x0
fsqrt.s f17, f17, rtz
csrrs x20, fflags, x0
fli.d f19, 0.4375
csrrs x19, fflags, x0
or x16, x14, x20
c.addiw x18, 14
li x11, 2415919060
amomin.w.rl x20, x20, (x11)
li x11, 2415919051
amomax.w.aq x15, x20, (x11)
li x9, 2415919056
sw x18, 16(x9)
fcvt.d.w f13, x18
csrrs x14, fflags, x0
sltu x20, x20, x18
subw x18, x15, x19
li x9, 2415919058
amoor.w.aqrl x15, x15, (x9)
rem x20, x14, x17
fnmsub.s f20, f16, f13, f19, rmm
csrrs x16, fflags, x0
li x11, 2415919070
fsw f13, 14(x11)
csrrs x18, fflags, x0
li x10, 2415919049
amoor.d.rl x15, x20, (x10)
c.sub x15, x13
fnmsub.d f13, f19, f16, f19, dyn
csrrs x15, fflags, x0
fmax.s f16, f13, f19
csrrs x17, fflags, x0
binv x18, x15, x20
li x9, 2415919052
ld x18, 3(x9)
slti x16, x17, -112
li x8, 2415919036
amoswap.d.aq x17, x14, (x8)
divuw x17, x15, x14
srliw x14, x18, 13
sext.h x14, x18
sh1add x14, x14, x19
bext x15, x15, x17
li x12, 2415919049
flw f17, 7(x12)
csrrs x19, fflags, x0
srl x19, x20, x19
cpopw x14, x18
xori x13, x16, -1991
li x9, 2415919041
lwu x17, 3(x9)
addw x14, x19, x18
fmadd.d f15, f13, f16, f18, dyn
csrrs x15, fflags, x0
srai x13, x14, 55
fcvt.s.w f14, x13, rup
csrrs x16, fflags, x0
sll x14, x13, x14
c.subw x13, x14
fence.i
slliw x19, x14, 8
c.srai x15, 21
fmadd.s f16, f14, f17, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919058
c.swsp x20, 12(sp)
froundnx.d f16, f18, rne
csrrs x16, fflags, x0
fdiv.d f20, f19, f14, dyn
csrrs x15, fflags, x0
fcvt.d.wu f15, x13
csrrs x16, fflags, x0
binvi x20, x14, 9
fleq.s x19, f13, f15
csrrs x15, fflags, x0
bexti x15, x19, 55
orc.b x13, x13
binvi x20, x20, 33
c.addw x13, x15
fcvt.s.w f15, x14, dyn
csrrs x19, fflags, x0
c.slli x20, 48
li x12, 2415919062
amoxor.d.rl x20, x20, (x12)
fcvt.l.s x18, f15, dyn
csrrs x18, fflags, x0
cpop x13, x18
c.ebreak
fadd.s f13, f13, f18, dyn
csrrs x14, fflags, x0
fminm.s f14, f13, f18
csrrs x16, fflags, x0
fmv.w.x f14, x15
csrrs x14, fflags, x0
fmsub.d f20, f18, f16, f20, rup
csrrs x15, fflags, x0
c.andi x15, 10
csrrci x14, dcsr, 19
mul x13, x16, x19
mulhu x20, x20, x14
fence.i
fcvt.d.lu f18, x13, rdn
csrrs x13, fflags, x0
li x8, 2415919048
flw f17, 10(x8)
csrrs x17, fflags, x0
fmax.s f19, f20, f14
csrrs x16, fflags, x0
fsgnjx.s f18, f13, f18
csrrs x19, fflags, x0
fsgnjx.s f13, f13, f16
csrrs x20, fflags, x0
divu x15, x15, x14
fminm.d f19, f17, f14
csrrs x20, fflags, x0
remu x18, x18, x15
addi x19, x20, 1144
fence.i
zext.h x14, x18
divu x18, x15, x18
sext.h x15, x15
mul x17, x17, x17
addiw x18, x15, -1397
li x14, 127
csrrs x15, fcsr, x14
fmin.s f19, f19, f18
csrrs x18, fflags, x0
sraiw x15, x15, 4
fsgnjn.d f18, f15, f19
csrrs x18, fflags, x0
sub x13, x15, x14
c.and x15, x14
c.or x13, x15
cpop x16, x13
fcvt.w.s x13, f17, rup
csrrs x19, fflags, x0
binvi x16, x19, 34
c.ebreak
c.ebreak
li x10, 2415919068
amoand.w.aq x14, x15, (x10)
li x9, 2415919047
amoadd.d.rl x17, x18, (x9)
bseti x19, x15, 29
fcvt.l.d x18, f17, rdn
csrrs x14, fflags, x0
c.ebreak
fminm.s f16, f13, f17
csrrs x15, fflags, x0
li x9, 2415919045
fsd f15, 0(x9)
csrrs x19, fflags, x0
fround.d f16, f13, rup
csrrs x16, fflags, x0
fcvt.s.wu f19, x18, dyn
csrrs x16, fflags, x0
srlw x15, x17, x20
zext.h x16, x20
fmadd.d f14, f13, f20, f20, rtz
csrrs x19, fflags, x0
bext x16, x14, x18
add.uw x16, x16, x13
li x11, 2415919057
lh x19, 12(x11)
li x8, 2415919050
amoand.d.aq x19, x20, (x8)
fcvt.d.wu f15, x19
csrrs x16, fflags, x0
fdiv.d f19, f17, f14, dyn
csrrs x18, fflags, x0
sh3add.uw x19, x20, x18
c.addi x16, -15
binvi x19, x19, 57
addw x19, x14, x19
li x8, 2415919046
c.sw x13, 16(x8)
fclass.d x19, f14
csrrs x13, fflags, x0
c.addiw x13, 20
srai x15, x15, 46
sh1add.uw x18, x17, x13
flt.s x14, f13, f18
csrrs x13, fflags, x0
fcvt.lu.s x20, f15, dyn
csrrs x20, fflags, x0
li x10, 2415919041
sw x20, 11(x10)
li x8, 2415919067
fsw f13, 15(x8)
csrrs x13, fflags, x0
zext.h x19, x17
li x9, 2415919052
amomin.d.aq x18, x13, (x9)
fence.i
xor x15, x15, x13
sext.b x16, x20
fence.i
flt.d x14, f14, f16
csrrs x16, fflags, x0
bclri x14, x18, 0
sltu x14, x19, x15
fence.i
fcvt.d.w f15, x20
csrrs x13, fflags, x0
c.or x13, x15
li x8, 2415919071
amoand.d x20, x14, (x8)
divu x17, x13, x20
li x8, 2415919061
lwu x15, 16(x8)
li x9, 2415919059
ld x15, 5(x9)
srli x20, x19, 7
addw x20, x16, x17
orc.b x16, x16
li x8, 2415919072
amoxor.d.rl x18, x13, (x8)
fclass.s x18, f13
csrrs x18, fflags, x0
fence.i
sra x18, x15, x15
li x12, 2415919059
amoadd.d.aqrl x20, x15, (x12)
li x9, 2415919039
sh x17, 4(x9)
li x9, 2415919044
lw x13, 16(x9)
orc.b x20, x19
fcvtmod.w.d x19, f19, rtz
csrrs x16, fflags, x0
li x9, 2415919032
fsd f13, 14(x9)
csrrs x14, fflags, x0
li x10, 2415919066
amoxor.w.aq x20, x17, (x10)
li x8, 2415919048
amomax.d.aq x16, x15, (x8)
ctzw x14, x20
srliw x13, x20, 20
fsgnjn.s f15, f13, f16
csrrs x15, fflags, x0
fmv.w.x f18, x19
csrrs x16, fflags, x0
fsgnjn.s f17, f17, f17
csrrs x13, fflags, x0
fcvt.wu.d x20, f20, dyn
csrrs x15, fflags, x0
slt x17, x16, x16
li x9, 2415919072
sw x15, 11(x9)
add x15, x17, x13
c.addiw x17, -9
srliw x16, x16, 2
fcvt.wu.d x19, f13, rup
csrrs x19, fflags, x0
fltq.d x14, f15, f19
csrrs x16, fflags, x0
or x13, x14, x14
fcvt.l.d x16, f17, rdn
csrrs x14, fflags, x0
add.uw x17, x13, x15
fcvt.l.s x19, f19, dyn
csrrs x20, fflags, x0
fnmadd.d f20, f20, f13, f18, dyn
csrrs x13, fflags, x0
fcvt.d.w f19, x17
csrrs x16, fflags, x0
fcvt.wu.s x20, f15, dyn
csrrs x20, fflags, x0
c.mv x14, x18
li x10, 2415919050
flw f16, 4(x10)
csrrs x19, fflags, x0
fence.i
fcvt.s.d f15, f20, rdn
csrrs x17, fflags, x0
li x12, 2415919051
amomin.d x19, x20, (x12)
bexti x13, x20, 59
remuw x18, x19, x14
sh2add x16, x14, x17
xor x20, x14, x17
c.lui x18, 0x1a
li x2, 2415919066
c.swsp x18, 0(sp)
sh3add x18, x13, x15
fcvt.s.d f13, f18, dyn
csrrs x15, fflags, x0
clzw x14, x16
fcvt.w.s x16, f13, rup
csrrs x16, fflags, x0
sraw x17, x17, x13
fmin.s f14, f20, f16
csrrs x17, fflags, x0
li x2, 2415919038
c.sdsp x18, 8(sp)
fcvtmod.w.d x17, f18, rtz
csrrs x17, fflags, x0
remw x20, x13, x14
fmsub.s f16, f14, f17, f15, rtz
csrrs x14, fflags, x0
fmaxm.d f14, f15, f19
csrrs x13, fflags, x0
fmax.s f17, f19, f15
csrrs x18, fflags, x0
li x2, 2415919055
c.ldsp x20, 0(sp)
srlw x15, x16, x16
remu x15, x15, x17
srai x18, x19, 28
mulh x15, x13, x16
c.addw x14, x13
c.sub x13, x15
srli x16, x15, 55
remuw x14, x16, x16
c.addiw x20, -11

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