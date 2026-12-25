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
li x13, 0x25a10ded2b05f59
li x14, 0x97c559db7c567d24
li x15, 0xece45d5fc6c421cc
li x16, 0x18e3acd90f6c643
li x17, 0x9c242024073e58e5
li x18, 0x6b935388dc190da7
li x19, 0xfc0e2bec1dc00faf
li x20, 0x79cf567e855998a5
li x8, 0xd90136d78b8afff4
fmv.d.x f13, x8
li x8, 0xfd8e9b88afc10b7c
fmv.d.x f14, x8
li x8, 0x72a4f0acfdc3a635
fmv.d.x f15, x8
li x8, 0x685ba36e27c2a7b8
fmv.d.x f16, x8
li x8, 0x3594fcf2455f3a31
fmv.d.x f17, x8
li x8, 0x996eac9a7992a164
fmv.d.x f18, x8
li x8, 0x885d8d9c5e83587d
fmv.d.x f19, x8
li x8, 0xca36bf89a8c4677
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdbf946a44114d594
sd x10, 0(x9)
li x10, 0xf790ab7b85346405
sd x10, 8(x9)
li x10, 0x84517d1cf5478e0d
sd x10, 16(x9)
li x10, 0x33f2b5e20bf031ce
sd x10, 24(x9)
li x10, 0x20625e7025e1f74a
sd x10, 32(x9)
li x10, 0xf44621eb52d2600a
sd x10, 40(x9)
li x10, 0x8147f9e2a9d126ab
sd x10, 48(x9)
li x10, 0x4134c151a78684a5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmax.d f16, f14, f15
csrrs x14, fflags, x0
li x9, 2415919060
amoand.d x17, x20, (x9)
fsgnjn.d f14, f17, f18
csrrs x17, fflags, x0
fmax.d f17, f20, f19
csrrs x18, fflags, x0
li x10, 2415919043
lw x15, 7(x10)
li x12, 2415919044
amominu.d.rl x16, x17, (x12)
clzw x20, x17
cpop x18, x20
fleq.s x17, f13, f15
csrrs x18, fflags, x0
li x11, 2415919062
amoand.w.rl x18, x18, (x11)
fmv.x.w x17, f20
csrrs x18, fflags, x0
fsqrt.d f13, f15, rtz
csrrs x17, fflags, x0
mul x16, x13, x17
sh2add x18, x19, x18
li x2, 2415919051
c.lwsp x19, 8(sp)
clzw x18, x20
fmaxm.d f13, f20, f19
csrrs x19, fflags, x0
fminm.s f20, f19, f20
csrrs x19, fflags, x0
addi x14, x19, 111
li x11, 2415919049
amominu.d.aqrl x19, x17, (x11)
subw x19, x17, x19
fcvt.d.l f13, x19, dyn
csrrs x17, fflags, x0
minu x15, x18, x17
sll x15, x15, x15
fmaxm.d f20, f19, f13
csrrs x17, fflags, x0
fcvt.d.lu f16, x17, dyn
csrrs x18, fflags, x0
li x9, 2415919051
amomaxu.d.aq x16, x18, (x9)
c.addi x19, -11
li x10, 2415919072
lbu x17, 1(x10)
fle.s x19, f15, f19
csrrs x17, fflags, x0
fence.i
feq.s x17, f17, f14
csrrs x13, fflags, x0
c.srli x15, 20
clz x13, x16
c.mv x15, x18
slli x18, x19, 35
cpop x19, x19
li x8, 2415919040
c.ld x15, 0(x8)
slti x16, x17, -1624
xor x14, x18, x14
fdiv.d f18, f16, f15, rdn
csrrs x14, fflags, x0
slti x15, x19, -943
sh3add x16, x16, x13
sh2add.uw x19, x18, x19
fsqrt.s f13, f17, dyn
csrrs x17, fflags, x0
c.sub x13, x15
li x2, 2415919040
c.sdsp x14, 0(sp)
li x8, 2415919071
lwu x20, 10(x8)
orc.b x20, x19
bexti x16, x15, 28
fli.d f14, 0x1.0p-16
csrrs x13, fflags, x0
srliw x17, x17, 14
li x9, 2415919045
fsd f20, 4(x9)
csrrs x14, fflags, x0
sllw x20, x20, x17
addiw x15, x16, -1379
fsgnjn.s f17, f13, f20
csrrs x20, fflags, x0
srlw x19, x20, x13
fnmsub.d f20, f17, f18, f20, rup
csrrs x14, fflags, x0
li x12, 2415919044
lb x19, 8(x12)
fround.s f18, f14, rne
csrrs x17, fflags, x0
c.ebreak
li x8, 2415919067
c.sw x13, 4(x8)
srli x18, x13, 57
andi x13, x13, 1457
binvi x18, x18, 40
li x10, 2415919069
lhu x14, 16(x10)
fcvt.w.s x20, f14, rdn
csrrs x19, fflags, x0
cpop x14, x13
slliw x15, x14, 3
li x11, 2415919046
amominu.w.aqrl x17, x19, (x11)
sll x13, x19, x19
fmin.s f13, f18, f16
csrrs x14, fflags, x0
c.lui x14, 0xd
li x10, 2415919036
amoswap.d.rl x18, x20, (x10)
srai x14, x13, 21
fmax.s f20, f19, f16
csrrs x13, fflags, x0
flt.d x17, f20, f17
csrrs x14, fflags, x0
clz x20, x18
c.srai x13, 18
rem x17, x13, x20
li x8, 2415919036
amomax.d x18, x17, (x8)
and x15, x16, x15
sh3add.uw x13, x17, x19
fsgnjn.d f19, f14, f17
csrrs x16, fflags, x0
froundnx.s f20, f20, dyn
csrrs x13, fflags, x0
li x8, 2415919054
lw x15, 15(x8)
fleq.s x14, f13, f15
csrrs x19, fflags, x0
fsgnjx.d f20, f13, f17
csrrs x14, fflags, x0
mulhu x15, x14, x17
c.add x14, x16
fmadd.s f17, f17, f14, f18, rne
csrrs x14, fflags, x0
fcvt.lu.s x16, f15, dyn
csrrs x16, fflags, x0
li x9, 2415919056
amoand.d.aq x17, x16, (x9)
fmv.x.d x18, f17
csrrs x14, fflags, x0
fround.d f20, f13, rne
csrrs x14, fflags, x0
fcvt.d.l f15, x14, rtz
csrrs x14, fflags, x0
srliw x20, x18, 29
li x8, 2415919060
amominu.w x18, x19, (x8)
fence.i
fcvt.d.l f19, x13, dyn
csrrs x18, fflags, x0
srlw x16, x16, x19
srlw x16, x15, x14
sub x19, x17, x14
andi x13, x15, -643
bclr x15, x13, x19
c.sub x14, x13
li x12, 2415919042
c.sd x13, 0(x12)
fcvt.lu.d x19, f20, rne
csrrs x16, fflags, x0
c.nop
sll x19, x13, x20
fcvt.lu.d x20, f19, dyn
csrrs x19, fflags, x0
mulhu x16, x19, x14
c.slli x14, 46
fclass.s x15, f16
csrrs x15, fflags, x0
and x15, x17, x16
fltq.d x15, f19, f15
csrrs x16, fflags, x0
fcvt.lu.s x20, f18, rmm
csrrs x14, fflags, x0
c.sub x14, x13
cpopw x15, x16
subw x14, x14, x14
fcvt.d.w f15, x13
csrrs x20, fflags, x0
fcvt.w.s x16, f15, rne
csrrs x18, fflags, x0
fcvt.wu.d x14, f15, dyn
csrrs x18, fflags, x0
srl x17, x15, x15
fmsub.s f19, f18, f20, f17, rtz
csrrs x16, fflags, x0
fli.s f18, 8.0
csrrs x13, fflags, x0
c.subw x14, x15
add x18, x20, x14
fdiv.d f19, f13, f20, rup
csrrs x20, fflags, x0
li x13, 49545168846576858
csrrw x17, time, x13
c.andi x14, -10
fcvt.s.d f16, f15, rmm
csrrs x14, fflags, x0
c.addw x14, x15
li x12, 2415919050
lhu x13, 4(x12)
sltu x13, x15, x13
froundnx.s f18, f15, rmm
csrrs x19, fflags, x0
li x8, 2415919044
amomaxu.w.aq x13, x15, (x8)
clz x13, x18
c.lui x17, 0x6
max x17, x20, x17
fcvt.w.d x17, f14, rmm
csrrs x15, fflags, x0
fclass.s x19, f20
csrrs x15, fflags, x0
fsgnjx.d f20, f17, f15
csrrs x14, fflags, x0
li x2, 2415919068
c.swsp x15, 8(sp)
fdiv.s f20, f17, f17, dyn
csrrs x13, fflags, x0
sllw x16, x20, x16
flt.d x16, f19, f15
csrrs x17, fflags, x0
srliw x13, x13, 29
li x12, 2415919063
amomin.w.aqrl x18, x15, (x12)
fdiv.d f13, f17, f17, rup
csrrs x16, fflags, x0
binv x16, x13, x19
add.uw x13, x19, x20
fround.d f15, f19, rup
csrrs x19, fflags, x0
sll x20, x13, x17
fmaxm.d f17, f16, f18
csrrs x17, fflags, x0
c.subw x14, x14
c.addw x13, x14
fnmadd.s f14, f19, f20, f19, rtz
csrrs x17, fflags, x0
sh1add x17, x20, x19
max x17, x14, x14
fence.i
fcvt.w.s x20, f20, rmm
csrrs x19, fflags, x0
fminm.s f19, f19, f16
csrrs x15, fflags, x0
li x12, 2415919049
amomin.d.aq x13, x17, (x12)
li x11, 2415919069
c.sw x14, 0(x11)
fmax.d f15, f14, f16
csrrs x17, fflags, x0
sh2add x14, x20, x17
lui x19, 462848
li x11, 2415919041
amomax.w x20, x19, (x11)
fcvt.l.d x15, f14, dyn
csrrs x14, fflags, x0
divuw x16, x20, x14
csrrsi x17, frm, 16
slliw x14, x16, 22
fmax.s f17, f17, f14
csrrs x18, fflags, x0
max x16, x14, x15
li x10, 2415919056
amomax.d.aq x17, x20, (x10)
li x11, 2415919059
amoadd.w x20, x17, (x11)
fround.s f13, f15, dyn
csrrs x15, fflags, x0
fmul.s f19, f17, f13, dyn
csrrs x20, fflags, x0
srai x17, x13, 27
mul x14, x16, x16
srai x17, x17, 57
fence.i
divw x18, x14, x20
fcvtmod.w.d x20, f15, rtz
csrrs x17, fflags, x0
fnmsub.s f20, f20, f20, f18, rmm
csrrs x18, fflags, x0
fsgnjn.s f20, f20, f17
csrrs x20, fflags, x0
li x12, 2415919046
sw x16, 8(x12)
fcvt.wu.s x13, f15, rup
csrrs x17, fflags, x0
flt.d x20, f15, f15
csrrs x15, fflags, x0
fence.tso
li x9, 2415919049
amoadd.w.aqrl x20, x17, (x9)
fsub.d f19, f17, f15, dyn
csrrs x18, fflags, x0
fence.i
fmv.x.d x18, f19
csrrs x20, fflags, x0
li x11, 2415919034
amoor.w.rl x19, x14, (x11)
bset x14, x19, x20
li x11, 2415919033
lhu x20, 0(x11)
divw x13, x18, x20
fli.d f20, 0.875
csrrs x13, fflags, x0
froundnx.d f14, f20, rne
csrrs x18, fflags, x0
c.mv x15, x18
sraiw x18, x19, 29
sraiw x13, x17, 10
fcvt.w.s x19, f16, rdn
csrrs x18, fflags, x0
ctzw x17, x16
srlw x19, x19, x17
fence r, w
sub x18, x16, x16
sra x20, x20, x13
fmsub.s f19, f15, f17, f13, dyn
csrrs x17, fflags, x0
li x11, 2415919036
amomin.d x19, x14, (x11)
cpopw x13, x17
binv x18, x20, x15
li x10, 2415919071
amomax.d.aqrl x13, x19, (x10)
fcvt.s.d f15, f13, rne
csrrs x20, fflags, x0
c.addi x16, 7
fminm.s f16, f13, f17
csrrs x13, fflags, x0
fcvt.l.s x14, f14, rmm
csrrs x19, fflags, x0
li x12, 2415919064
sd x18, 9(x12)
srlw x17, x14, x17
li x10, 2415919058
lwu x14, 1(x10)
sllw x15, x17, x20
fence.i
fmin.s f17, f19, f15
csrrs x15, fflags, x0
c.xor x13, x14
fence.i
c.addi x15, 17
sub x16, x15, x15
li x12, 2415919056
lhu x15, 7(x12)
fmul.s f18, f13, f14, dyn
csrrs x16, fflags, x0
rem x17, x16, x14
slt x17, x19, x13
c.subw x14, x14
mulhsu x13, x19, x19
bclri x16, x19, 37
fltq.d x18, f16, f14
csrrs x20, fflags, x0
fmsub.d f20, f16, f17, f15, rne
csrrs x13, fflags, x0
mulw x14, x17, x14
sub x16, x17, x14
fsqrt.s f14, f14, rup
csrrs x16, fflags, x0
li x10, 2415919072
amoor.d.aq x16, x16, (x10)
fence.i
fcvt.wu.d x17, f19, dyn
csrrs x18, fflags, x0
rem x18, x18, x20
fcvt.wu.s x16, f18, dyn
csrrs x17, fflags, x0
fence w, ior
add x16, x17, x14
fsgnjx.s f19, f19, f13
csrrs x15, fflags, x0
addi x16, x14, 473
fmadd.d f15, f20, f19, f20, rtz
csrrs x14, fflags, x0
fence o, orw
fcvt.d.wu f19, x14
csrrs x18, fflags, x0
li x10, 2415919055
amomin.d.aqrl x13, x20, (x10)
li x8, 2415919047
sd x19, 1(x8)
clzw x16, x18
fli.s f15, 0x1.0p-7
csrrs x18, fflags, x0
c.or x14, x13
cpop x14, x19
clz x14, x15
addi x19, x17, -1026
fence.i
fcvtmod.w.d x18, f15, rtz
csrrs x14, fflags, x0
andi x14, x16, 1424
slti x20, x16, 734
fmadd.s f20, f16, f18, f19, dyn
csrrs x15, fflags, x0
sh2add x15, x14, x18
fclass.s x17, f20
csrrs x18, fflags, x0
remw x19, x16, x13
li x9, 2415919044
amominu.d.rl x17, x20, (x9)
li x11, 2415919048
sw x20, 7(x11)
fence.i
fmul.d f16, f20, f17, rne
csrrs x16, fflags, x0
sub x15, x18, x15
li x2, 2415919049
c.lwsp x14, 12(sp)
bclri x15, x14, 30
min x15, x13, x17
mulw x19, x16, x14
li x2, 2415919064
c.lwsp x19, 16(sp)
orc.b x19, x15
li x12, 2415919050
c.lw x13, 4(x12)
li x9, 2415919055
amoxor.w.rl x19, x18, (x9)
addi x14, x16, 106
li x8, 2415919032
fsw f19, 9(x8)
csrrs x13, fflags, x0
fence.tso
c.srli x15, 11
or x15, x13, x13
feq.d x13, f15, f18
csrrs x14, fflags, x0
fsqrt.d f13, f14, rup
csrrs x18, fflags, x0
li x10, 2415919070
amomax.d.aq x17, x13, (x10)
fround.s f15, f15, rup
csrrs x14, fflags, x0
c.add x18, x13
mulhu x13, x13, x19
fmaxm.d f14, f20, f14
csrrs x20, fflags, x0
binvi x16, x16, 19
fcvt.lu.d x13, f19, dyn
csrrs x19, fflags, x0
fmaxm.d f15, f18, f15
csrrs x17, fflags, x0
c.andi x13, -19
li x11, 2415919054
amoand.w.aq x18, x20, (x11)
fmax.s f13, f20, f16
csrrs x14, fflags, x0
addi x13, x16, 941
mulw x15, x19, x18
fcvt.d.l f20, x19, rmm
csrrs x20, fflags, x0
fnmadd.s f20, f16, f19, f13, rmm
csrrs x17, fflags, x0
sext.b x20, x18
li x10, 2415919061
amominu.d.aqrl x16, x16, (x10)
fnmadd.d f20, f16, f18, f16, dyn
csrrs x17, fflags, x0
bexti x19, x19, 34
fround.d f20, f18, rne
csrrs x14, fflags, x0
fence o, io
andi x19, x20, 1506
fcvt.lu.s x13, f18, rtz
csrrs x16, fflags, x0
fmin.s f18, f16, f15
csrrs x17, fflags, x0
csrrci x18, frm, 3
fsgnj.d f13, f17, f20
csrrs x15, fflags, x0
sllw x15, x20, x17
addw x20, x20, x16
binvi x14, x15, 61
froundnx.s f16, f15, rdn
csrrs x18, fflags, x0
fsqrt.d f14, f16, rmm
csrrs x14, fflags, x0
addiw x14, x15, -1021
fle.s x13, f14, f19
csrrs x17, fflags, x0
fleq.d x16, f15, f20
csrrs x15, fflags, x0
and x16, x15, x16
fnmadd.s f20, f17, f16, f15, dyn
csrrs x14, fflags, x0
mulw x17, x20, x15
fclass.d x16, f17
csrrs x17, fflags, x0
fmin.d f20, f14, f20
csrrs x17, fflags, x0
feq.d x19, f19, f13
csrrs x20, fflags, x0
fence.i
mul x13, x18, x16
c.and x13, x14
xori x15, x15, -1820
fsgnjn.s f16, f17, f19
csrrs x18, fflags, x0
fround.s f19, f17, dyn
csrrs x17, fflags, x0
li x11, 2415919067
sw x20, 0(x11)
li x12, 2415919047
flw f13, 11(x12)
csrrs x20, fflags, x0
clzw x14, x14
andi x16, x16, 495
li x11, 2415919042
lhu x20, 15(x11)
fcvt.l.d x19, f14, rmm
csrrs x15, fflags, x0
orc.b x20, x14
sh3add.uw x16, x13, x19
fcvt.wu.s x13, f17, dyn
csrrs x16, fflags, x0
srai x19, x18, 25
slliw x17, x19, 9
fround.d f13, f15, rdn
csrrs x16, fflags, x0
fsgnjn.d f15, f15, f20
csrrs x18, fflags, x0
c.addw x15, x14
remuw x14, x14, x17
li x12, 2415919070
amoor.w.aqrl x18, x19, (x12)
fmul.s f16, f13, f19, dyn
csrrs x20, fflags, x0
li x2, 2415919040
c.lwsp x18, 12(sp)
c.slli x20, 38
divuw x15, x15, x15
li x16, 28
csrrc x14, fflags, x16
fcvt.d.l f18, x17, dyn
csrrs x14, fflags, x0
fcvt.l.s x15, f20, rne
csrrs x17, fflags, x0
sltiu x17, x18, 1877
fsub.s f19, f18, f19, rmm
csrrs x20, fflags, x0
li x12, 2415919039
c.ld x13, 8(x12)
bext x14, x15, x13
fcvt.l.s x18, f15, rdn
csrrs x19, fflags, x0
fence.i
sh3add x19, x20, x16
fmsub.s f18, f20, f14, f20, dyn
csrrs x14, fflags, x0
fcvt.l.s x14, f16, dyn
csrrs x18, fflags, x0
li x10, 2415919051
lwu x17, 13(x10)
c.slli x16, 63
xor x17, x16, x16
fsgnjx.d f15, f13, f18
csrrs x20, fflags, x0
fadd.s f19, f15, f13, rtz
csrrs x20, fflags, x0
div x16, x14, x13
fli.s f18, 0.5
csrrs x17, fflags, x0
c.sub x14, x14
li x12, 2415919051
lw x14, 15(x12)
fli.d f20, 0.625
csrrs x20, fflags, x0
minu x14, x15, x19
zext.h x19, x17
c.addiw x17, 4
c.addi16sp sp, 16
clzw x13, x15
rem x14, x16, x14
c.srli x14, 31
fli.s f17, 0x1.0p-15
csrrs x14, fflags, x0
divw x14, x14, x15
li x8, 2415919060
amoor.w.aq x19, x18, (x8)
sh1add x17, x16, x15
fence.i
li x8, 2415919033
amoadd.d x20, x18, (x8)
fence.i
addi x15, x13, 508
fence.i
slt x18, x14, x19
sh2add.uw x15, x14, x16
fadd.s f17, f14, f16, rtz
csrrs x15, fflags, x0
fcvt.lu.d x19, f19, dyn
csrrs x19, fflags, x0
sh3add x17, x20, x18
li x9, 2415919051
amomin.d.aq x17, x14, (x9)
slli.uw x18, x19, 4
bexti x13, x15, 29
csrrsi x16, dcsr, 7
fence.i
li x12, 2415919048
amomin.d.rl x18, x14, (x12)
c.srai x13, 26
fmax.d f13, f13, f17
csrrs x18, fflags, x0
c.srli x14, 4
fsub.s f17, f13, f18, dyn
csrrs x19, fflags, x0
fsgnjn.d f18, f14, f19
csrrs x18, fflags, x0
li x11, 2415919037
c.sw x14, 12(x11)
fsqrt.d f18, f20, rtz
csrrs x15, fflags, x0
sltu x18, x20, x18
div x13, x16, x16
fle.d x17, f14, f17
csrrs x16, fflags, x0
fmaxm.d f18, f17, f16
csrrs x17, fflags, x0
fminm.s f13, f16, f19
csrrs x16, fflags, x0
addiw x13, x18, -494
fmul.d f13, f15, f17, rup
csrrs x16, fflags, x0
bseti x13, x19, 25
li x12, 2415919064
c.sd x15, 16(x12)
binv x14, x18, x16
c.li x18, -7
bext x20, x13, x18
flt.s x13, f13, f18
csrrs x17, fflags, x0
bclr x17, x19, x20
remu x20, x16, x19
li x12, 2415919043
amoor.d.rl x16, x16, (x12)
feq.s x13, f14, f13
csrrs x15, fflags, x0
froundnx.d f17, f17, dyn
csrrs x16, fflags, x0
li x9, 2415919041
amomaxu.d.aq x18, x15, (x9)
xor x15, x18, x18
fcvt.d.wu f18, x17
csrrs x16, fflags, x0
fcvt.l.d x18, f15, dyn
csrrs x13, fflags, x0
fmsub.s f15, f19, f18, f15, dyn
csrrs x20, fflags, x0
clz x20, x15
clzw x14, x17
srai x13, x13, 56
addi x17, x14, 1640
fmax.s f16, f14, f15
csrrs x15, fflags, x0
fmv.w.x f15, x13
csrrs x19, fflags, x0
fltq.s x16, f18, f18
csrrs x13, fflags, x0
sh2add.uw x16, x19, x17
fcvt.wu.d x18, f16, rne
csrrs x17, fflags, x0
feq.s x17, f20, f15
csrrs x20, fflags, x0
mulw x13, x15, x14
li x10, 2415919061
sd x19, 14(x10)
c.subw x15, x13
ctz x13, x14
bclri x18, x13, 51
fsgnjn.d f18, f20, f19
csrrs x17, fflags, x0
li x12, 2415919052
amomax.d x16, x14, (x12)
srai x17, x18, 51
fli.s f13, 32768.0
csrrs x14, fflags, x0
slli.uw x20, x19, 31
ctzw x13, x20
fsgnjn.d f13, f13, f13
csrrs x14, fflags, x0
sltiu x13, x16, -694
c.lui x18, 0xffff5
c.or x15, x14
fcvt.s.lu f18, x16, rup
csrrs x20, fflags, x0
fsqrt.d f16, f16, dyn
csrrs x17, fflags, x0
rem x16, x16, x19
li x12, 2415919070
lbu x16, 10(x12)
slli x19, x13, 36
sext.h x18, x13
and x16, x13, x16
cpopw x16, x19
li x8, 2415919071
amominu.w.aq x13, x13, (x8)
fleq.s x15, f16, f13
csrrs x19, fflags, x0
li x9, 2415919053
lbu x16, 15(x9)
fleq.s x17, f19, f15
csrrs x17, fflags, x0
sllw x18, x16, x18
froundnx.d f18, f20, rne
csrrs x20, fflags, x0
binv x18, x18, x13
add.uw x19, x15, x13
mulh x19, x20, x17
fround.d f16, f14, rne
csrrs x16, fflags, x0
fsgnj.d f14, f20, f16
csrrs x15, fflags, x0
c.slli x13, 29
sext.b x14, x19
li x9, 2415919032
amoswap.w.aq x17, x17, (x9)
csrrwi x16, fcsr, 3
li x11, 2415919046
lhu x19, 6(x11)
bext x20, x18, x20
li x8, 2415919053
amoswap.w.rl x13, x17, (x8)
li x11, 2415919047
lh x14, 9(x11)
li x8, 2415919064
amoand.w.aq x14, x20, (x8)
sra x13, x16, x14
li x9, 2415919063
amomax.d.aqrl x18, x18, (x9)
sll x19, x18, x13
fnmsub.s f15, f13, f17, f13, dyn
csrrs x14, fflags, x0
fround.s f19, f14, dyn
csrrs x13, fflags, x0
fmadd.d f13, f20, f19, f14, rdn
csrrs x19, fflags, x0
binvi x16, x16, 31
slt x19, x14, x16
fround.d f14, f13, dyn
csrrs x16, fflags, x0
fcvt.wu.s x13, f14, rne
csrrs x19, fflags, x0
c.xor x15, x15
fcvtmod.w.d x16, f15, rtz
csrrs x13, fflags, x0
li x8, 2415919049
amomaxu.d.rl x15, x18, (x8)
fmaxm.s f15, f17, f20
csrrs x19, fflags, x0
fsgnjn.s f13, f13, f14
csrrs x13, fflags, x0
srliw x18, x15, 20
fnmsub.d f14, f16, f20, f17, rtz
csrrs x13, fflags, x0
sh2add x13, x13, x19
li x2, 2415919032
c.ldsp x19, 0(sp)
fence.i
c.mv x13, x16
c.addi16sp sp, 16
li x8, 2415919067
c.sd x14, 16(x8)
rem x18, x14, x20
fle.s x17, f19, f16
csrrs x13, fflags, x0
flt.s x17, f14, f14
csrrs x16, fflags, x0
li x9, 2415919042
amoadd.w.aqrl x16, x20, (x9)
fdiv.d f17, f14, f13, rdn
csrrs x13, fflags, x0
li x12, 2415919064
fld f18, 1(x12)
csrrs x20, fflags, x0
divu x18, x20, x15
fcvt.l.s x16, f20, rdn
csrrs x16, fflags, x0
fsub.d f20, f20, f14, dyn
csrrs x15, fflags, x0
sllw x18, x14, x18
fnmsub.s f20, f16, f20, f14, rdn
csrrs x20, fflags, x0
fmsub.s f14, f18, f14, f20, rne
csrrs x16, fflags, x0
fmin.d f19, f19, f16
csrrs x16, fflags, x0
li x10, 2415919056
amoadd.d.aq x17, x20, (x10)
li x12, 2415919051
c.sw x15, 0(x12)
andi x20, x16, -233
sra x14, x20, x20
flt.d x14, f19, f15
csrrs x20, fflags, x0
sh3add.uw x18, x16, x16
li x10, 2415919064
c.sw x13, 12(x10)
sllw x15, x17, x14
sll x13, x17, x13
fcvt.d.l f14, x16, dyn
csrrs x20, fflags, x0
froundnx.d f20, f14, rne
csrrs x16, fflags, x0
fence.i
bseti x13, x18, 45
li x12, 2415919043
amoadd.w x18, x19, (x12)
fmv.x.d x17, f13
csrrs x15, fflags, x0
fnmadd.d f19, f15, f20, f14, rdn
csrrs x14, fflags, x0
li x10, 2415919060
amoand.d x16, x16, (x10)
ctzw x19, x14
fcvt.s.d f14, f16, rdn
csrrs x18, fflags, x0
li x8, 2415919068
amomax.d.rl x15, x18, (x8)
remw x15, x17, x20
add.uw x16, x19, x13
fle.s x14, f15, f15
csrrs x18, fflags, x0
fsgnjx.s f15, f19, f13
csrrs x20, fflags, x0
remuw x19, x16, x20
cpopw x14, x18
froundnx.s f19, f16, rne
csrrs x14, fflags, x0
fmin.d f17, f13, f15
csrrs x17, fflags, x0
or x14, x14, x19
sh2add.uw x17, x14, x18
fle.d x16, f17, f16
csrrs x16, fflags, x0
fsgnjn.s f15, f16, f13
csrrs x20, fflags, x0
fround.d f13, f15, rup
csrrs x17, fflags, x0
li x9, 2415919058
amoswap.d.rl x15, x18, (x9)
binv x16, x18, x17
mulhsu x16, x19, x18
fsgnjx.s f17, f17, f17
csrrs x15, fflags, x0
remw x20, x16, x18
flt.d x14, f16, f20
csrrs x17, fflags, x0
li x15, 2956711651806344480
csrrw x13, dscratch0, x15
fle.s x17, f20, f15
csrrs x18, fflags, x0
li x2, 2415919066
c.sdsp x14, 16(sp)
fcvt.s.l f14, x18, rne
csrrs x19, fflags, x0
fmsub.d f20, f17, f17, f16, dyn
csrrs x19, fflags, x0
srliw x17, x19, 17
fmv.x.w x18, f13
csrrs x19, fflags, x0
sh1add.uw x15, x15, x16
remuw x19, x19, x18
sh3add.uw x20, x20, x14
bclr x19, x18, x18
clz x19, x19
li x2, 2415919047
c.sdsp x13, 8(sp)
fli.s f15, 0.75
csrrs x15, fflags, x0
fmax.d f14, f19, f17
csrrs x17, fflags, x0
fmadd.s f17, f18, f17, f20, rtz
csrrs x14, fflags, x0
or x20, x19, x16
fmax.s f16, f20, f14
csrrs x13, fflags, x0
slt x16, x13, x20
fence.i
fcvt.l.d x13, f20, dyn
csrrs x20, fflags, x0
zext.h x16, x13
mulhu x20, x19, x18
sext.b x16, x14
c.and x15, x14
fsqrt.d f18, f16, rup
csrrs x18, fflags, x0
li x9, 2415919046
amoand.d.aq x19, x14, (x9)
c.sub x15, x15
fsgnjn.s f14, f13, f13
csrrs x17, fflags, x0
fmv.d.x f18, x17
csrrs x19, fflags, x0
fence.i
fence.tso
addiw x15, x19, -1896
fnmadd.d f17, f18, f19, f19, rne
csrrs x15, fflags, x0
li x8, 2415919047
amomax.w.rl x14, x17, (x8)
and x15, x18, x20
fsub.s f20, f13, f15, rup
csrrs x19, fflags, x0
fsgnj.d f20, f13, f18
csrrs x17, fflags, x0
fltq.d x16, f19, f19
csrrs x16, fflags, x0
li x2, 2415919061
c.ldsp x15, 8(sp)
xori x14, x15, 1006
fence ow, rw
li x10, 2415919032
amoxor.d.aq x17, x15, (x10)
li x8, 2415919064
lw x16, 2(x8)
clz x18, x13
cpop x19, x18
li x10, 2415919070
lb x15, 4(x10)
addi x15, x15, -67
csrrwi x19, instret, 3
fltq.s x13, f18, f19
csrrs x13, fflags, x0
fmul.d f17, f20, f20, dyn
csrrs x16, fflags, x0
fsgnjx.s f19, f18, f14
csrrs x20, fflags, x0
fcvt.d.lu f18, x13, rmm
csrrs x16, fflags, x0
li x9, 2415919064
amomaxu.d x14, x16, (x9)
li x12, 2415919063
sw x20, 9(x12)
divuw x17, x16, x16
c.andi x13, 14
li x10, 2415919059
amoor.w.rl x18, x13, (x10)
slt x17, x18, x15
c.add x20, x18
fcvt.lu.s x19, f19, dyn
csrrs x16, fflags, x0
fadd.s f16, f14, f17, dyn
csrrs x14, fflags, x0
fleq.d x18, f15, f15
csrrs x17, fflags, x0
subw x19, x17, x14
li x12, 2415919065
amomax.w.rl x14, x14, (x12)
fmadd.d f19, f17, f18, f16, rmm
csrrs x20, fflags, x0
fnmsub.d f13, f20, f19, f16, dyn
csrrs x20, fflags, x0
c.sub x14, x15
li x9, 2415919040
fld f15, 8(x9)
csrrs x20, fflags, x0
sra x13, x15, x17
sh1add.uw x17, x14, x16
divu x14, x20, x19
c.addw x15, x15
li x9, 2415919042
amominu.w.aqrl x15, x19, (x9)
li x2, 2415919034
c.ldsp x17, 8(sp)
fcvt.s.l f14, x15, dyn
csrrs x16, fflags, x0
froundnx.d f15, f14, rne
csrrs x15, fflags, x0
fmul.s f15, f19, f18, rdn
csrrs x13, fflags, x0
fmul.d f19, f14, f20, dyn
csrrs x13, fflags, x0
ctzw x19, x14
fmv.x.d x17, f14
csrrs x16, fflags, x0
mulh x17, x16, x14
fmv.w.x f18, x16
csrrs x14, fflags, x0
fleq.s x14, f20, f18
csrrs x13, fflags, x0
c.srli x14, 49
li x2, 2415919054
c.sdsp x20, 16(sp)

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