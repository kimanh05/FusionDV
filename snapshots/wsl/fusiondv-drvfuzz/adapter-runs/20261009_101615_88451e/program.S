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
li x13, 0x6af660e4a9fc1ca3
li x14, 0xb49a2ba930e416a5
li x15, 0x20eb557e5b90deed
li x16, 0xf308b2813acdf463
li x17, 0xa7c00a0c0fca3363
li x18, 0x96e7b481b86cf249
li x19, 0x16cbd253f3cfaae4
li x20, 0x44e89eac41296bed
li x8, 0xe71c536a0dfcf718
fmv.d.x f13, x8
li x8, 0xba1858570f26dc62
fmv.d.x f14, x8
li x8, 0x80d608b746246eeb
fmv.d.x f15, x8
li x8, 0xa1b6cf66f1f658fd
fmv.d.x f16, x8
li x8, 0xf93b68cd94277d4e
fmv.d.x f17, x8
li x8, 0xfe4cea5648f97098
fmv.d.x f18, x8
li x8, 0x70012718a249d62d
fmv.d.x f19, x8
li x8, 0x39b4eb8f7206ca76
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x45589ec68ebb6305
sd x10, 0(x9)
li x10, 0xe8089b48b1195d25
sd x10, 8(x9)
li x10, 0x8a11c93d209b2bb8
sd x10, 16(x9)
li x10, 0xc9ece80b16dd4340
sd x10, 24(x9)
li x10, 0x141e72493a4c692d
sd x10, 32(x9)
li x10, 0x4625386f79038779
sd x10, 40(x9)
li x10, 0xb8806c63cb6b521a
sd x10, 48(x9)
li x10, 0x9b105c1ea0bea132
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
fcvt.lu.d x13, f18, dyn
csrrs x14, fflags, x0
slli.uw x16, x18, 62
fleq.d x18, f18, f13
csrrs x20, fflags, x0
srli x18, x18, 32
sh3add x16, x18, x13
c.nop
clz x19, x14
fltq.s x17, f20, f19
csrrs x17, fflags, x0
addw x13, x13, x20
div x17, x14, x15
c.addi x15, -26
fround.s f13, f15, rne
csrrs x18, fflags, x0
fmul.s f18, f19, f18, rtz
csrrs x16, fflags, x0
sh1add.uw x20, x17, x15
li x12, 2415919055
sh x18, 9(x12)
feq.s x18, f17, f16
csrrs x17, fflags, x0
li x10, 2415919056
c.sd x15, 16(x10)
cpopw x19, x13
min x19, x15, x18
fmaxm.s f14, f19, f20
csrrs x15, fflags, x0
li x8, 2415919058
amomax.d.aqrl x13, x17, (x8)
fmv.w.x f20, x18
csrrs x14, fflags, x0
divuw x18, x19, x17
li x10, 2415919040
c.ld x15, 8(x10)
c.addi x13, 18
sh3add.uw x14, x18, x19
mulh x13, x20, x17
cpop x15, x15
c.addw x15, x14
sext.h x15, x17
li x12, 2415919035
amoor.w.aq x16, x18, (x12)
fmaxm.s f20, f19, f20
csrrs x17, fflags, x0
fminm.d f15, f14, f20
csrrs x20, fflags, x0
addw x17, x14, x13
fence.i
remw x14, x17, x17
c.addi x20, 17
c.addw x15, x14
fmax.d f13, f20, f15
csrrs x19, fflags, x0
c.sub x13, x13
addw x15, x19, x18
bseti x19, x19, 27
mulw x18, x15, x20
fcvt.s.d f19, f14, rmm
csrrs x13, fflags, x0
fence.i
li x12, 2415919063
lw x18, 5(x12)
fsub.s f15, f14, f18, dyn
csrrs x13, fflags, x0
divw x19, x15, x16
li x9, 2415919049
flw f13, 13(x9)
csrrs x13, fflags, x0
fmadd.d f19, f17, f18, f20, dyn
csrrs x15, fflags, x0
li x10, 2415919049
amominu.w x18, x16, (x10)
froundnx.d f14, f17, rne
csrrs x16, fflags, x0
fcvt.d.lu f15, x16, dyn
csrrs x14, fflags, x0
fcvt.lu.d x19, f18, dyn
csrrs x16, fflags, x0
fcvt.s.l f19, x19, rdn
csrrs x17, fflags, x0
mul x20, x14, x18
fcvt.d.wu f15, x16
csrrs x18, fflags, x0
c.andi x13, -16
ctzw x15, x13
li x10, 2415919058
amoor.w.rl x17, x15, (x10)
fcvt.wu.s x13, f18, dyn
csrrs x17, fflags, x0
fcvt.lu.d x19, f16, rdn
csrrs x20, fflags, x0
sh2add.uw x17, x19, x13
zext.h x19, x19
fcvt.l.d x15, f16, rne
csrrs x17, fflags, x0
li x8, 2415919058
lbu x18, 8(x8)
li x11, 2415919040
fld f19, 12(x11)
csrrs x20, fflags, x0
sltiu x19, x19, 1371
sraiw x13, x13, 30
fnmadd.s f20, f14, f19, f16, dyn
csrrs x15, fflags, x0
li x11, 2415919061
amominu.w.aq x13, x18, (x11)
c.srai x14, 58
sub x13, x14, x20
li x12, 2415919063
c.lw x15, 0(x12)
fsqrt.d f16, f18, rne
csrrs x13, fflags, x0
c.addi16sp sp, 16
c.srli x15, 19
li x11, 2415919042
amoand.w.rl x20, x15, (x11)
sh3add x17, x19, x14
li x12, 2415919052
amoxor.d x13, x20, (x12)
fcvt.d.wu f14, x15
csrrs x15, fflags, x0
sh2add x16, x20, x14
fmv.d.x f16, x20
csrrs x13, fflags, x0
sh2add.uw x16, x19, x13
and x18, x15, x16
sh3add.uw x18, x13, x18
li x2, 2415919035
c.sdsp x20, 16(sp)
fclass.d x17, f14
csrrs x20, fflags, x0
fnmsub.s f13, f19, f19, f17, dyn
csrrs x20, fflags, x0
fcvt.d.l f18, x15, rup
csrrs x19, fflags, x0
flt.s x15, f16, f13
csrrs x13, fflags, x0
bexti x19, x20, 13
c.ebreak
fnmadd.s f18, f16, f17, f13, dyn
csrrs x15, fflags, x0
fmsub.s f18, f14, f19, f14, rmm
csrrs x13, fflags, x0
li x11, 2415919045
fsd f18, 2(x11)
csrrs x17, fflags, x0
fmsub.s f20, f13, f16, f15, dyn
csrrs x17, fflags, x0
fmsub.d f14, f19, f13, f18, rup
csrrs x19, fflags, x0
fnmadd.s f17, f13, f15, f19, dyn
csrrs x18, fflags, x0
fence.i
fle.d x14, f15, f15
csrrs x19, fflags, x0
fdiv.s f16, f18, f15, dyn
csrrs x17, fflags, x0
li x11, 2415919055
lh x20, 8(x11)
c.slli x14, 41
c.li x17, -4
fence.i
div x20, x17, x14
bclr x19, x16, x13
li x11, 2415919061
amoadd.d x14, x14, (x11)
add.uw x18, x18, x18
li x8, 2415919052
lbu x20, 16(x8)
orc.b x20, x20
fminm.d f14, f20, f14
csrrs x18, fflags, x0
fcvt.s.d f19, f18, rmm
csrrs x20, fflags, x0
mul x16, x13, x20
fnmadd.s f18, f19, f18, f16, dyn
csrrs x19, fflags, x0
fcvt.w.d x20, f16, rtz
csrrs x19, fflags, x0
fminm.s f18, f17, f14
csrrs x14, fflags, x0
binv x14, x14, x19
fmaxm.d f19, f18, f14
csrrs x20, fflags, x0
li x9, 2415919032
lw x19, 0(x9)
li x11, 2415919061
fsd f17, 1(x11)
csrrs x20, fflags, x0
fmax.d f15, f17, f16
csrrs x17, fflags, x0
fcvt.w.s x14, f16, dyn
csrrs x20, fflags, x0
sltu x14, x19, x15
fsgnjn.s f14, f19, f15
csrrs x19, fflags, x0
li x9, 2415919041
amoand.d.aqrl x13, x17, (x9)
sltu x20, x19, x13
li x8, 2415919047
amoxor.d x17, x20, (x8)
li x8, 2415919068
fld f20, 8(x8)
csrrs x19, fflags, x0
flt.s x14, f20, f15
csrrs x14, fflags, x0
fence.tso
fdiv.s f15, f18, f19, rup
csrrs x19, fflags, x0
srai x14, x13, 19
fcvt.s.wu f14, x20, dyn
csrrs x20, fflags, x0
maxu x18, x15, x14
li x13, -6241419231837924694
csrrw x18, time, x13
srliw x14, x13, 22
and x15, x18, x13
mul x20, x15, x18
minu x16, x19, x20
fnmsub.s f18, f13, f19, f19, dyn
csrrs x16, fflags, x0
li x10, 2415919038
amoswap.w.aq x18, x14, (x10)
fmax.d f20, f15, f18
csrrs x16, fflags, x0
li x8, 2415919061
sb x20, 13(x8)
ori x13, x19, -818
li x9, 2415919039
c.sw x13, 0(x9)
fli.d f18, 1.75
csrrs x17, fflags, x0
binvi x15, x19, 8
cpopw x15, x18
li x11, 2415919056
lbu x13, 10(x11)
c.srli x15, 36
remw x15, x17, x18
addiw x17, x14, 1861
li x12, 2415919032
amoxor.d.rl x18, x17, (x12)
fcvt.d.wu f19, x20
csrrs x14, fflags, x0
fsgnjx.s f15, f16, f19
csrrs x15, fflags, x0
xori x15, x13, 311
li x2, 2415919039
c.ldsp x17, 8(sp)
fmaxm.d f17, f19, f13
csrrs x20, fflags, x0
divw x14, x17, x17
max x18, x17, x17
fsqrt.d f20, f13, dyn
csrrs x15, fflags, x0
divw x13, x19, x14
c.mv x20, x20
sub x18, x14, x18
li x2, 2415919051
c.ldsp x13, 16(sp)
xor x15, x19, x20
li x11, 2415919042
lwu x14, 1(x11)
li x8, 2415919052
ld x20, 2(x8)
subw x18, x18, x20
c.subw x14, x15
c.or x14, x15
sraiw x20, x19, 8
froundnx.s f20, f20, rmm
csrrs x20, fflags, x0
feq.d x16, f15, f18
csrrs x18, fflags, x0
fence i, w
li x9, 2415919065
lwu x14, 11(x9)
sub x18, x16, x15
mulhsu x15, x19, x15
fence.i
sub x17, x16, x15
remuw x14, x17, x20
sext.h x18, x18
fleq.s x15, f19, f15
csrrs x14, fflags, x0
li x10, 2415919053
amoswap.d.aq x19, x16, (x10)
sub x20, x17, x17
fnmadd.s f15, f18, f15, f20, dyn
csrrs x18, fflags, x0
andi x16, x16, -749
fminm.s f18, f19, f16
csrrs x14, fflags, x0
bexti x14, x19, 3
c.andi x13, -24
c.nop
fence.tso
fence.i
clz x20, x18
li x9, 2415919038
amoxor.d.rl x15, x20, (x9)
fnmsub.s f20, f19, f15, f19, dyn
csrrs x19, fflags, x0
c.addw x14, x15
slt x16, x13, x14
li x10, 2415919049
amoor.w.aqrl x18, x13, (x10)
li x9, 2415919060
lwu x17, 7(x9)
fcvt.l.d x18, f20, rdn
csrrs x14, fflags, x0
fsgnjn.d f15, f13, f14
csrrs x20, fflags, x0
add.uw x14, x17, x20
feq.s x13, f18, f15
csrrs x20, fflags, x0
li x9, 2415919068
lbu x19, 7(x9)
fmaxm.d f19, f18, f20
csrrs x18, fflags, x0
fmaxm.s f16, f17, f19
csrrs x13, fflags, x0
ctzw x18, x18
andi x15, x14, -177
fcvt.w.s x13, f16, rmm
csrrs x19, fflags, x0
c.xor x14, x15
c.lui x15, 0xfffed
li x12, 2415919039
amoand.w.aq x15, x15, (x12)
max x19, x15, x15
fmadd.s f14, f18, f14, f19, dyn
csrrs x16, fflags, x0
li x11, 2415919045
sb x14, 4(x11)
c.srai x13, 57
ctz x13, x17
fsgnj.s f18, f18, f13
csrrs x16, fflags, x0
li x9, 2415919057
amoand.d.aqrl x18, x13, (x9)
mul x14, x16, x13
ctzw x19, x13
fmul.s f13, f16, f19, dyn
csrrs x15, fflags, x0
add x17, x13, x17
li x8, 2415919058
amomin.d x15, x14, (x8)
max x17, x15, x13
li x12, 2415919060
fsd f13, 9(x12)
csrrs x16, fflags, x0
srli x14, x16, 7
li x12, 2415919032
c.sw x13, 16(x12)
fence.i
fround.d f14, f13, dyn
csrrs x15, fflags, x0
fcvt.d.s f18, f16
csrrs x15, fflags, x0
li x12, 2415919039
ld x17, 12(x12)
slli.uw x16, x18, 56
fsqrt.d f13, f14, rup
csrrs x18, fflags, x0
li x12, 2415919047
amoadd.w.rl x17, x15, (x12)
bexti x13, x18, 59
cpop x16, x17
mul x19, x18, x13
srliw x18, x17, 23
fltq.s x17, f20, f14
csrrs x18, fflags, x0
flt.s x13, f20, f16
csrrs x13, fflags, x0
c.or x15, x13
flt.d x16, f20, f20
csrrs x20, fflags, x0
add x16, x14, x18
fround.d f20, f14, rmm
csrrs x18, fflags, x0
add x14, x16, x16
fmul.s f15, f18, f18, dyn
csrrs x14, fflags, x0
fclass.s x14, f17
csrrs x18, fflags, x0
fli.s f14, 0.3125
csrrs x19, fflags, x0
mulw x15, x19, x15
sh1add.uw x13, x18, x15
li x10, 2415919071
amoor.d x19, x16, (x10)
fsgnjn.d f16, f15, f15
csrrs x14, fflags, x0
c.andi x14, -11
bclri x20, x13, 38
li x9, 2415919034
amoor.w x15, x13, (x9)
ctzw x14, x17
fcvt.wu.d x20, f17, dyn
csrrs x14, fflags, x0
mulh x16, x16, x14
fdiv.d f19, f17, f16, rtz
csrrs x15, fflags, x0
li x10, 2415919045
amomin.w.rl x13, x18, (x10)
li x2, 2415919058
c.sdsp x18, 16(sp)
fli.s f15, 2.0
csrrs x14, fflags, x0
li x8, 2415919058
amoswap.w.aqrl x16, x14, (x8)
srli x16, x15, 59
fsgnjn.d f18, f13, f20
csrrs x19, fflags, x0
fnmadd.s f16, f20, f13, f15, dyn
csrrs x16, fflags, x0
addiw x13, x13, 1050
fmsub.d f14, f13, f14, f20, rup
csrrs x19, fflags, x0
binvi x17, x18, 20
c.and x15, x15
fle.d x20, f19, f15
csrrs x13, fflags, x0
fdiv.d f18, f16, f14, rmm
csrrs x15, fflags, x0
bseti x15, x20, 17
fclass.s x15, f19
csrrs x19, fflags, x0
fsgnjx.d f16, f17, f15
csrrs x19, fflags, x0
fcvt.l.s x14, f13, rup
csrrs x13, fflags, x0
srlw x16, x16, x16
fround.d f19, f19, rne
csrrs x13, fflags, x0
slliw x13, x14, 20
fmax.d f20, f20, f19
csrrs x14, fflags, x0
fmaxm.d f14, f17, f15
csrrs x15, fflags, x0
fcvt.l.d x19, f16, rtz
csrrs x18, fflags, x0
fence.tso
fltq.d x17, f18, f18
csrrs x17, fflags, x0
slli.uw x17, x16, 47
fcvt.wu.d x18, f14, dyn
csrrs x19, fflags, x0
c.lui x18, 0xffffd
c.or x13, x13
li x12, 2415919072
amomax.d.aq x13, x15, (x12)
li x2, 2415919064
c.swsp x20, 12(sp)
li x11, 2415919041
amoadd.w x14, x15, (x11)
binv x13, x13, x17
fminm.d f17, f19, f19
csrrs x15, fflags, x0
srai x15, x17, 13
li x12, 2415919044
flw f20, 6(x12)
csrrs x13, fflags, x0
fsgnj.s f17, f14, f20
csrrs x17, fflags, x0
c.mv x17, x16
fcvt.wu.d x20, f13, rtz
csrrs x13, fflags, x0
fsgnjx.d f20, f20, f15
csrrs x18, fflags, x0
ctz x14, x18
srl x15, x17, x18
fcvt.s.w f13, x20, rup
csrrs x16, fflags, x0
sraw x16, x13, x17
c.add x19, x19
addi x15, x16, 1229
feq.s x18, f13, f18
csrrs x17, fflags, x0
or x13, x15, x20
fcvt.wu.d x16, f20, rtz
csrrs x14, fflags, x0
li x9, 2415919058
amomin.w.aq x14, x16, (x9)
fcvt.l.s x18, f17, rne
csrrs x19, fflags, x0
fli.s f18, 0x1.0p-7
csrrs x20, fflags, x0
xori x13, x20, 822
flt.d x18, f20, f17
csrrs x18, fflags, x0
fmv.d.x f19, x17
csrrs x16, fflags, x0
li x11, 2415919037
amoxor.w.aq x16, x14, (x11)
fsgnjx.d f19, f17, f18
csrrs x13, fflags, x0
fcvt.w.s x18, f13, rne
csrrs x19, fflags, x0
sh1add x17, x15, x18
li x12, 2415919069
ld x20, 14(x12)
fclass.s x13, f19
csrrs x14, fflags, x0
li x11, 2415919060
c.lw x14, 16(x11)
divuw x20, x17, x19
fclass.d x18, f20
csrrs x16, fflags, x0
li x9, 2415919033
amomax.w.rl x19, x17, (x9)
binvi x16, x18, 61
froundnx.s f20, f17, rup
csrrs x19, fflags, x0
subw x13, x14, x14
c.add x15, x13
andi x18, x18, 843
fmsub.s f15, f13, f16, f14, rne
csrrs x17, fflags, x0
fnmsub.d f19, f18, f18, f20, rdn
csrrs x15, fflags, x0
flt.s x14, f15, f14
csrrs x16, fflags, x0
li x8, 2415919038
amoand.w.aqrl x14, x14, (x8)
fence.i
csrrci x13, dscratch1, 28
bext x20, x18, x15
remw x15, x17, x18
and x20, x18, x17
fsgnjx.s f17, f16, f19
csrrs x15, fflags, x0
fclass.s x13, f19
csrrs x18, fflags, x0
addi x19, x18, 417
bset x14, x14, x16
fclass.d x16, f19
csrrs x17, fflags, x0
mulhu x18, x14, x18
fnmadd.s f20, f17, f13, f15, rne
csrrs x18, fflags, x0
li x11, 2415919066
amoxor.w.aqrl x20, x15, (x11)
c.addi x17, -5
fence.i
sllw x19, x20, x14
fence.tso
fmul.s f13, f14, f16, rne
csrrs x14, fflags, x0
bclri x13, x19, 33
fsgnj.s f13, f17, f17
csrrs x13, fflags, x0
fsgnj.s f14, f16, f15
csrrs x18, fflags, x0
fcvt.w.d x15, f18, rdn
csrrs x15, fflags, x0
clz x20, x20
ori x16, x17, 2030
min x17, x20, x16
li x10, 2415919037
amominu.d.aqrl x13, x14, (x10)
fleq.s x18, f19, f13
csrrs x16, fflags, x0
lui x15, 589824
fli.s f19, 0.875
csrrs x20, fflags, x0
li x11, 2415919062
amomax.d.aqrl x17, x17, (x11)
fmaxm.s f19, f17, f18
csrrs x17, fflags, x0
li x12, 2415919067
amominu.d.rl x18, x18, (x12)
li x9, 2415919038
c.lw x13, 0(x9)
fmul.s f19, f13, f16, rup
csrrs x18, fflags, x0
li x8, 2415919049
c.sw x14, 8(x8)
li x11, 2415919058
ld x19, 9(x11)
fclass.d x19, f14
csrrs x14, fflags, x0
bclri x17, x16, 63
li x11, 2415919044
lw x13, 6(x11)
mul x17, x14, x16
min x16, x20, x19
fround.s f20, f17, dyn
csrrs x18, fflags, x0
c.mv x19, x13
li x8, 2415919066
amoand.d.rl x19, x13, (x8)
fmv.d.x f18, x16
csrrs x14, fflags, x0
fle.s x14, f13, f14
csrrs x17, fflags, x0
xori x18, x13, 1420
fsgnjn.s f17, f14, f20
csrrs x19, fflags, x0
csrrci x19, instret, 18
sh1add.uw x17, x18, x20
li x11, 2415919041
lw x15, 4(x11)
remw x18, x18, x20
orc.b x17, x18
clz x13, x20
divw x18, x20, x17
andi x19, x14, -1060
slli x20, x14, 24
c.add x13, x19
binv x15, x20, x19
clz x18, x20
c.and x15, x14
mulhu x19, x15, x15
fcvtmod.w.d x19, f17, rtz
csrrs x15, fflags, x0
sraw x14, x16, x19
li x2, 2415919061
c.swsp x16, 12(sp)
subw x13, x17, x16
li x8, 2415919040
amominu.d.aq x15, x18, (x8)
div x18, x16, x13
c.addi x14, 30
fsgnjn.s f16, f18, f19
csrrs x19, fflags, x0
li x9, 2415919056
amomaxu.w x19, x16, (x9)
li x8, 2415919060
amoor.w x15, x17, (x8)
fmax.s f17, f18, f20
csrrs x18, fflags, x0
bext x13, x16, x19
csrrsi x20, instret, 3
fmv.d.x f19, x20
csrrs x20, fflags, x0
c.addi x14, 16
fli.s f17, nan
csrrs x15, fflags, x0
fsqrt.d f14, f13, rmm
csrrs x16, fflags, x0
li x10, 2415919067
lb x17, 16(x10)
mulhsu x16, x14, x14
fmin.s f16, f18, f19
csrrs x18, fflags, x0
sraw x13, x15, x18
fmul.d f15, f17, f15, rmm
csrrs x18, fflags, x0
slli.uw x13, x20, 42
fmin.d f14, f18, f16
csrrs x15, fflags, x0
li x10, 2415919060
sw x16, 15(x10)
sext.h x16, x19
fmv.w.x f19, x14
csrrs x18, fflags, x0
add.uw x17, x16, x17
li x9, 2415919036
fld f17, 12(x9)
csrrs x14, fflags, x0
bclri x17, x13, 16
cpopw x15, x17
li x8, 2415919065
amoadd.w.aq x16, x14, (x8)
bexti x17, x17, 17
fsgnjn.d f13, f17, f13
csrrs x20, fflags, x0
sraw x13, x13, x14
ctz x13, x14
bclr x13, x18, x15
fround.d f18, f15, dyn
csrrs x19, fflags, x0
fcvt.l.d x16, f14, dyn
csrrs x17, fflags, x0
maxu x17, x19, x15
fminm.s f16, f19, f16
csrrs x18, fflags, x0
fence i, ior
slli.uw x13, x16, 34
li x9, 2415919052
amominu.d.aq x17, x18, (x9)
fence.i
div x20, x16, x19
addi x19, x15, -1300
sltu x14, x17, x16
li x11, 2415919065
c.sd x15, 0(x11)
flt.d x20, f17, f16
csrrs x13, fflags, x0
srliw x15, x19, 21
fminm.d f16, f15, f19
csrrs x13, fflags, x0
fround.d f16, f18, dyn
csrrs x15, fflags, x0
fmin.d f14, f20, f13
csrrs x13, fflags, x0
fmax.s f19, f19, f17
csrrs x16, fflags, x0
divuw x15, x17, x13
fmadd.s f13, f17, f18, f19, rtz
csrrs x18, fflags, x0
fence.i
cpopw x14, x14
fence.i
fence.i
li x8, 2415919046
sb x17, 10(x8)
froundnx.s f14, f18, rtz
csrrs x17, fflags, x0
li x12, 2415919064
lbu x13, 10(x12)
fnmadd.s f19, f20, f20, f19, rup
csrrs x15, fflags, x0
li x9, 2415919057
c.sd x14, 8(x9)
clz x16, x14
srlw x20, x17, x15
slli x14, x16, 49
c.and x13, x14
li x9, 2415919050
amoor.w.rl x20, x16, (x9)
c.srli x14, 59
li x2, 2415919033
c.lwsp x14, 8(sp)
divw x18, x13, x18
li x9, 2415919059
lh x19, 7(x9)
cpop x20, x17
li x10, 2415919051
flw f20, 5(x10)
csrrs x18, fflags, x0
sext.b x15, x18
c.and x15, x13
li x10, 2415919053
sh x15, 15(x10)
fle.s x13, f15, f15
csrrs x18, fflags, x0
fli.d f19, 128.0
csrrs x13, fflags, x0
c.sub x13, x15
fleq.d x15, f19, f15
csrrs x18, fflags, x0
li x9, 2415919057
fsd f19, 12(x9)
csrrs x13, fflags, x0
csrrci x20, dscratch1, 2
flt.d x20, f17, f14
csrrs x18, fflags, x0
fadd.s f14, f13, f14, rmm
csrrs x19, fflags, x0
fsub.d f14, f14, f14, rne
csrrs x13, fflags, x0
divw x17, x14, x13
li x11, 2415919035
fsd f18, 9(x11)
csrrs x15, fflags, x0
c.li x15, -17
fcvt.d.lu f14, x13, dyn
csrrs x14, fflags, x0
fcvt.s.l f17, x17, dyn
csrrs x14, fflags, x0
fcvt.s.d f15, f13, dyn
csrrs x13, fflags, x0
fence.i
sh1add x20, x13, x13
lui x14, 602112
fcvt.w.d x15, f18, rup
csrrs x14, fflags, x0
fence.i
divuw x20, x18, x20
froundnx.d f18, f17, rup
csrrs x15, fflags, x0
sext.b x18, x14
fcvt.wu.s x14, f17, dyn
csrrs x16, fflags, x0
fle.s x15, f18, f13
csrrs x16, fflags, x0
c.addw x15, x13
rem x17, x17, x15
and x13, x14, x16
fnmsub.s f15, f13, f16, f16, rne
csrrs x18, fflags, x0
sub x18, x17, x14
fdiv.d f17, f15, f13, dyn
csrrs x20, fflags, x0
fnmsub.s f17, f15, f16, f18, rdn
csrrs x14, fflags, x0
mul x19, x15, x16
li x14, 7755765098070454021
csrrw x14, dscratch0, x14
flt.d x17, f20, f19
csrrs x18, fflags, x0
c.srli x15, 41
li x9, 2415919047
amomaxu.d.aq x13, x14, (x9)
fcvt.w.s x15, f16, dyn
csrrs x16, fflags, x0
add.uw x14, x16, x16
c.srai x14, 54
fsgnjx.s f18, f14, f19
csrrs x15, fflags, x0
fcvt.d.lu f13, x17, rmm
csrrs x18, fflags, x0
fsgnjn.d f17, f20, f19
csrrs x17, fflags, x0
li x10, 2415919049
fsd f13, 3(x10)
csrrs x18, fflags, x0
sh3add x16, x14, x16
sub x14, x14, x14
li x12, 2415919070
amoor.d.aqrl x14, x17, (x12)
fround.d f13, f15, dyn
csrrs x16, fflags, x0
c.or x14, x14
clzw x15, x13
fcvt.wu.d x13, f19, rdn
csrrs x15, fflags, x0
c.li x14, 31
sra x18, x19, x19
li x8, 2415919070
amoadd.d.aqrl x15, x20, (x8)
slli x14, x18, 8
froundnx.s f17, f14, rtz
csrrs x20, fflags, x0
ori x13, x19, 695
fmul.s f16, f18, f19, dyn
csrrs x17, fflags, x0
minu x17, x19, x20
li x8, 2415919060
amominu.w x16, x18, (x8)
li x12, 2415919052
flw f17, 16(x12)
csrrs x14, fflags, x0
sext.b x13, x17
fmadd.s f20, f19, f16, f20, rne
csrrs x13, fflags, x0
fsub.d f16, f20, f13, dyn
csrrs x19, fflags, x0
c.srli x13, 44
slliw x13, x17, 26
bclr x19, x18, x16
remuw x17, x19, x17
slli x13, x18, 16
li x11, 2415919071
c.sd x13, 16(x11)
srai x16, x13, 62
li x9, 2415919042
amoswap.d.aqrl x13, x16, (x9)
sh1add.uw x16, x13, x18
sh3add x19, x15, x14
fmadd.s f18, f13, f16, f13, rup
csrrs x15, fflags, x0
xori x14, x20, -276
fleq.s x20, f13, f13
csrrs x19, fflags, x0
li x10, 2415919037
c.ld x14, 16(x10)
sltiu x17, x18, 667
andi x19, x16, 514
fleq.d x13, f15, f14
csrrs x18, fflags, x0
li x11, 2415919032
amoand.w.aqrl x14, x14, (x11)
li x8, 2415919041
amoswap.d x18, x17, (x8)
xori x14, x18, 1154
flt.s x14, f17, f19
csrrs x19, fflags, x0
fsgnjx.d f14, f17, f13
csrrs x19, fflags, x0
sll x18, x15, x16
or x18, x13, x13
li x9, 2415919043
ld x13, 2(x9)
xori x15, x14, -1547
fsgnj.s f17, f16, f14
csrrs x20, fflags, x0
li x8, 2415919060
amomax.w.aqrl x16, x14, (x8)
li x8, 2415919058
amoor.d.aqrl x16, x17, (x8)
addw x13, x19, x14
li x12, 2415919062
amoxor.d.aqrl x19, x15, (x12)
fmul.d f19, f14, f15, dyn
csrrs x20, fflags, x0
c.lui x15, 0x19
li x12, 2415919047
amoand.w x16, x17, (x12)
fmv.w.x f13, x18
csrrs x13, fflags, x0
fcvt.s.wu f15, x14, dyn
csrrs x15, fflags, x0
div x15, x18, x13
sllw x19, x14, x13
fnmadd.s f18, f14, f20, f15, rtz
csrrs x14, fflags, x0
feq.d x14, f19, f18
csrrs x13, fflags, x0
fnmsub.d f17, f13, f19, f15, rup
csrrs x17, fflags, x0
fcvt.lu.s x15, f14, rup
csrrs x20, fflags, x0
fcvt.d.s f20, f17
csrrs x17, fflags, x0
feq.d x17, f15, f13
csrrs x17, fflags, x0
flt.d x18, f16, f20
csrrs x14, fflags, x0
and x13, x16, x15
li x9, 2415919041
ld x19, 0(x9)
mulh x18, x15, x17
subw x17, x19, x15
fcvt.s.d f13, f19, dyn
csrrs x19, fflags, x0
addiw x17, x18, -1179
fleq.s x14, f19, f18
csrrs x20, fflags, x0
fcvt.d.lu f13, x20, rdn
csrrs x16, fflags, x0
li x2, 2415919070
c.lwsp x18, 4(sp)
fsub.d f20, f13, f18, dyn
csrrs x18, fflags, x0
c.slli x14, 37
li x11, 2415919067
amomaxu.w.rl x20, x20, (x11)
or x16, x17, x18
feq.d x13, f15, f18
csrrs x13, fflags, x0
li x10, 2415919036
sw x19, 9(x10)
c.andi x13, 4
fence.i
sll x18, x18, x16
fcvt.l.s x19, f19, rdn
csrrs x18, fflags, x0
li x12, 2415919039
amoand.d.aqrl x18, x14, (x12)
fleq.d x17, f14, f15
csrrs x19, fflags, x0
sraiw x16, x18, 13
mulw x14, x16, x18
fcvt.d.s f13, f16
csrrs x15, fflags, x0
c.sub x15, x15
bext x13, x19, x14
ctzw x16, x16
fmin.s f15, f15, f14
csrrs x15, fflags, x0
srli x14, x19, 0
addw x18, x13, x19
addi x14, x19, -75
fltq.s x16, f15, f15
csrrs x17, fflags, x0
slliw x15, x18, 22
fence.i
froundnx.d f20, f20, rne
csrrs x13, fflags, x0
fmin.s f16, f19, f13
csrrs x13, fflags, x0
li x10, 2415919041
c.lw x13, 4(x10)
orc.b x17, x14
fcvt.d.wu f13, x13
csrrs x17, fflags, x0
fence.i
addw x19, x20, x19
fcvt.d.s f20, f13
csrrs x19, fflags, x0
slliw x16, x19, 25
fnmadd.s f15, f18, f17, f14, rup
csrrs x18, fflags, x0
sllw x20, x16, x20
binvi x18, x20, 62
fcvt.s.wu f18, x20, rtz
csrrs x13, fflags, x0
li x11, 2415919056
amominu.d.rl x20, x16, (x11)
fence irw, io
andi x15, x18, -1917
c.addw x13, x13
fcvt.d.wu f14, x20
csrrs x18, fflags, x0
li x2, 2415919048
c.sdsp x13, 0(sp)
fence.i
fsub.d f14, f20, f20, dyn
csrrs x19, fflags, x0
fence.tso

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