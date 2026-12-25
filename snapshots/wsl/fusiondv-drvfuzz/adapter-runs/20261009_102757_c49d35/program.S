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
li x13, 0xf389107e4f2449d9
li x14, 0x70465fe53b46e981
li x15, 0x2784c8dcf7de0f1f
li x16, 0xd93f9daaa109ec0
li x17, 0x7089ac2c83309e4b
li x18, 0x6d1e0348736e5b30
li x19, 0x27364f2466240dc3
li x20, 0x38dbef76e218b126
li x8, 0x5f6deb266c4f779a
fmv.d.x f13, x8
li x8, 0x67ab9b3126383aca
fmv.d.x f14, x8
li x8, 0xddf2fd75f51a23d
fmv.d.x f15, x8
li x8, 0xbc28cc3b6ca8f9b2
fmv.d.x f16, x8
li x8, 0xe1dfb7c06afc502
fmv.d.x f17, x8
li x8, 0x331ff6accab1373d
fmv.d.x f18, x8
li x8, 0x5a698ee6f4d0e5fb
fmv.d.x f19, x8
li x8, 0xfcc6c5a2dc5a0de8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe28dbeed10fde951
sd x10, 0(x9)
li x10, 0xcbc7a481c5e0848c
sd x10, 8(x9)
li x10, 0xe78d972567fc0dd5
sd x10, 16(x9)
li x10, 0x762653b324d94633
sd x10, 24(x9)
li x10, 0xa151a2c4a9ee8f34
sd x10, 32(x9)
li x10, 0x5ab9a1d118a28ba1
sd x10, 40(x9)
li x10, 0xbc0268b8bddf3670
sd x10, 48(x9)
li x10, 0x3121be449b034c9c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.wu.s x17, f15, rmm
csrrs x18, fflags, x0
li x8, 2415919062
c.sd x15, 0(x8)
fmin.s f17, f20, f18
csrrs x14, fflags, x0
fdiv.d f15, f19, f20, dyn
csrrs x16, fflags, x0
fcvt.s.w f17, x15, rtz
csrrs x13, fflags, x0
c.lui x20, 0x8
fdiv.s f15, f15, f20, rup
csrrs x15, fflags, x0
sltu x13, x13, x13
fminm.d f16, f20, f19
csrrs x13, fflags, x0
clzw x19, x17
li x2, 2415919040
c.lwsp x15, 16(sp)
fmv.d.x f18, x18
csrrs x17, fflags, x0
sh3add x20, x15, x13
sltu x17, x13, x16
sh1add.uw x14, x16, x13
li x8, 2415919053
amoxor.d.aqrl x13, x14, (x8)
c.addw x15, x15
fle.d x16, f20, f13
csrrs x18, fflags, x0
fround.s f20, f16, rup
csrrs x20, fflags, x0
slti x13, x18, 331
li x10, 2415919036
amoand.w.rl x19, x20, (x10)
fcvt.w.d x15, f17, rmm
csrrs x14, fflags, x0
div x13, x20, x18
li x10, 2415919053
amoswap.w.aq x16, x16, (x10)
sltu x18, x20, x13
fcvt.w.s x13, f18, rtz
csrrs x18, fflags, x0
sltu x17, x14, x17
fence.tso
minu x20, x16, x15
fclass.d x20, f18
csrrs x19, fflags, x0
fleq.s x13, f14, f18
csrrs x19, fflags, x0
fmv.x.d x13, f18
csrrs x13, fflags, x0
fcvt.d.l f20, x20, rdn
csrrs x14, fflags, x0
fence.i
sltiu x18, x13, 752
sltu x13, x16, x13
srliw x13, x13, 15
add.uw x17, x19, x17
li x9, 2415919053
sd x14, 4(x9)
froundnx.d f16, f17, dyn
csrrs x14, fflags, x0
c.addi x20, 2
li x2, 2415919047
c.sdsp x17, 8(sp)
srli x14, x13, 53
fleq.s x16, f20, f13
csrrs x13, fflags, x0
c.lui x16, 0x1e
c.ebreak
bset x18, x17, x15
li x10, 2415919044
c.sw x15, 0(x10)
sraiw x20, x20, 1
addiw x13, x14, 718
li x11, 2415919050
amomaxu.w.aq x14, x18, (x11)
fcvt.w.d x17, f16, dyn
csrrs x18, fflags, x0
cpopw x15, x19
add x16, x13, x17
sh3add x15, x16, x13
fcvt.d.wu f17, x13
csrrs x18, fflags, x0
remu x14, x19, x13
fence.i
li x12, 2415919052
c.sd x14, 16(x12)
li x10, 2415919049
lbu x13, 9(x10)
srl x14, x14, x20
fcvt.l.d x19, f20, rne
csrrs x15, fflags, x0
mulhsu x18, x17, x18
fnmadd.d f16, f17, f14, f15, dyn
csrrs x14, fflags, x0
c.srli x15, 44
fclass.s x20, f18
csrrs x15, fflags, x0
fcvt.wu.s x17, f14, rdn
csrrs x14, fflags, x0
bset x18, x17, x13
fsqrt.s f14, f15, dyn
csrrs x15, fflags, x0
xor x19, x17, x16
subw x13, x16, x14
fsgnjx.d f16, f16, f19
csrrs x14, fflags, x0
fclass.d x19, f20
csrrs x16, fflags, x0
fleq.d x13, f16, f18
csrrs x17, fflags, x0
sext.b x18, x19
fmax.d f14, f19, f15
csrrs x15, fflags, x0
li x12, 2415919064
amominu.d.aqrl x15, x15, (x12)
csrrci x17, mscratch, 16
mulh x19, x14, x20
fcvt.d.wu f14, x13
csrrs x20, fflags, x0
fence.i
li x8, 2415919063
c.ld x15, 8(x8)
fadd.d f19, f13, f19, dyn
csrrs x20, fflags, x0
sll x18, x18, x13
divw x15, x13, x13
xor x16, x18, x20
fleq.d x16, f19, f17
csrrs x13, fflags, x0
srai x20, x13, 32
cpop x17, x18
fence.i
fence io, o
fsgnjn.s f13, f14, f17
csrrs x17, fflags, x0
fsub.s f15, f16, f19, dyn
csrrs x17, fflags, x0
srliw x15, x13, 26
c.slli x15, 59
fadd.s f14, f14, f15, dyn
csrrs x16, fflags, x0
sll x18, x16, x20
bexti x19, x19, 37
c.or x14, x13
li x10, 2415919036
amomax.d.rl x17, x19, (x10)
fnmsub.d f16, f15, f14, f18, dyn
csrrs x16, fflags, x0
li x12, 2415919061
ld x20, 7(x12)
zext.h x18, x15
fcvtmod.w.d x19, f18, rtz
csrrs x13, fflags, x0
lui x16, 491520
fdiv.s f14, f17, f18, dyn
csrrs x16, fflags, x0
fence irw, iow
sltu x15, x20, x15
fcvt.d.wu f17, x13
csrrs x17, fflags, x0
fsgnj.d f18, f13, f15
csrrs x13, fflags, x0
fmin.d f18, f13, f19
csrrs x14, fflags, x0
xori x19, x18, -1817
fcvt.s.w f16, x20, rne
csrrs x18, fflags, x0
li x8, 2415919062
lwu x16, 2(x8)
sh1add x20, x17, x13
add x13, x17, x18
sh1add.uw x18, x14, x13
fsgnjx.s f18, f14, f17
csrrs x20, fflags, x0
fsgnj.s f16, f14, f17
csrrs x15, fflags, x0
fence.i
fminm.d f14, f14, f15
csrrs x15, fflags, x0
zext.h x15, x19
fmv.x.w x17, f18
csrrs x14, fflags, x0
sh1add.uw x13, x20, x17
li x11, 2415919062
amoswap.w x13, x18, (x11)
li x8, 2415919038
sd x17, 5(x8)
fsgnj.s f16, f18, f15
csrrs x20, fflags, x0
li x8, 2415919048
lh x20, 13(x8)
or x17, x15, x19
sub x16, x14, x15
fmul.d f17, f13, f17, dyn
csrrs x19, fflags, x0
li x11, 2415919071
ld x18, 0(x11)
mulhu x19, x17, x17
fli.d f18, min
csrrs x15, fflags, x0
fle.d x16, f17, f19
csrrs x19, fflags, x0
c.or x14, x15
fli.d f14, 0x1.0p-15
csrrs x19, fflags, x0
fcvt.s.lu f13, x15, rmm
csrrs x15, fflags, x0
srl x16, x18, x17
li x8, 2415919036
amoor.w.aqrl x17, x18, (x8)
orc.b x17, x19
fle.d x13, f13, f14
csrrs x16, fflags, x0
andi x14, x16, 1612
bext x19, x17, x13
bclri x13, x15, 10
c.or x13, x14
fcvt.lu.d x20, f16, rtz
csrrs x13, fflags, x0
minu x18, x15, x18
li x9, 2415919060
amominu.d.rl x17, x16, (x9)
c.mv x14, x16
bset x16, x15, x15
divw x14, x13, x14
sh1add x14, x14, x16
fcvt.lu.d x15, f18, dyn
csrrs x17, fflags, x0
cpopw x20, x15
fsgnjx.d f13, f18, f16
csrrs x14, fflags, x0
sllw x20, x20, x14
csrrsi x14, mtval2, 25
binvi x20, x14, 29
minu x19, x15, x19
fcvt.d.lu f20, x16, rmm
csrrs x14, fflags, x0
li x11, 2415919051
amomin.d x16, x17, (x11)
fcvt.s.w f16, x20, dyn
csrrs x19, fflags, x0
li x8, 2415919042
lbu x14, 9(x8)
sraw x18, x19, x15
clz x17, x20
fmax.s f14, f14, f19
csrrs x13, fflags, x0
c.and x13, x13
sh2add.uw x14, x20, x20
li x9, 2415919057
amominu.d.aqrl x20, x19, (x9)
fcvt.w.s x18, f17, rdn
csrrs x16, fflags, x0
flt.d x15, f14, f16
csrrs x20, fflags, x0
mulh x14, x18, x18
li x11, 2415919070
amomin.w x13, x13, (x11)
mulhu x15, x16, x17
li x10, 2415919072
lw x17, 10(x10)
fcvt.w.s x13, f19, dyn
csrrs x20, fflags, x0
mul x13, x19, x19
bext x16, x19, x17
fltq.s x17, f17, f20
csrrs x17, fflags, x0
li x11, 2415919044
amoadd.w.rl x16, x20, (x11)
li x10, 2415919065
amoand.w.rl x13, x15, (x10)
fcvt.d.wu f16, x18
csrrs x18, fflags, x0
c.xor x15, x15
fence.i
fcvt.d.lu f18, x14, rup
csrrs x18, fflags, x0
sext.h x20, x17
sraw x15, x14, x13
fcvt.s.l f18, x15, rdn
csrrs x15, fflags, x0
fcvtmod.w.d x16, f13, rtz
csrrs x18, fflags, x0
srliw x13, x18, 1
fence.i
c.addw x14, x13
sub x15, x14, x16
li x9, 2415919054
amoswap.d.aq x13, x19, (x9)
fadd.s f13, f19, f15, rdn
csrrs x17, fflags, x0
li x10, 2415919062
amomaxu.w x13, x19, (x10)
cpopw x15, x14
sraiw x18, x14, 25
fmul.d f18, f17, f17, dyn
csrrs x16, fflags, x0
cpop x13, x14
c.subw x14, x13
bseti x13, x20, 19
fcvt.lu.d x17, f13, rdn
csrrs x15, fflags, x0
fcvt.s.d f15, f14, rne
csrrs x13, fflags, x0
fence.i
bext x20, x20, x19
fcvt.s.lu f13, x20, rdn
csrrs x19, fflags, x0
sh3add x18, x17, x15
c.addiw x15, 19
bexti x17, x18, 58
addi x13, x17, -605
fli.s f13, nan
csrrs x18, fflags, x0
fclass.s x17, f14
csrrs x19, fflags, x0
fmin.s f14, f18, f15
csrrs x14, fflags, x0
fsqrt.s f13, f20, dyn
csrrs x19, fflags, x0
li x12, 2415919039
amomin.w.rl x17, x18, (x12)
li x9, 2415919064
amoadd.d.aq x13, x15, (x9)
fsgnj.s f15, f16, f17
csrrs x15, fflags, x0
sh3add.uw x14, x18, x16
sh2add x18, x20, x19
bset x17, x19, x15
li x8, 2415919061
sw x19, 15(x8)
sltu x15, x13, x16
li x10, 2415919068
c.sw x13, 4(x10)
srliw x20, x15, 30
fmul.d f20, f20, f16, dyn
csrrs x13, fflags, x0
feq.s x16, f17, f17
csrrs x18, fflags, x0
bset x13, x13, x16
li x12, 2415919053
lw x18, 16(x12)
div x17, x19, x20
mulh x18, x20, x16
csrrsi x14, dscratch1, 2
srai x13, x15, 43
slli.uw x14, x18, 28
fminm.d f17, f18, f20
csrrs x13, fflags, x0
mulh x15, x14, x18
li x8, 2415919037
amominu.d.aqrl x15, x16, (x8)
li x12, 2415919059
lwu x13, 6(x12)
minu x19, x19, x16
fence.i
fnmadd.d f15, f17, f15, f13, rne
csrrs x13, fflags, x0
li x9, 2415919033
lhu x20, 13(x9)
li x9, 2415919070
lw x18, 12(x9)
li x2, 2415919056
c.lwsp x18, 12(sp)
c.lui x13, 0x16
li x2, 2415919043
c.lwsp x17, 0(sp)
c.addi16sp sp, 16
fence.i
feq.s x19, f18, f13
csrrs x17, fflags, x0
max x14, x13, x15
fclass.d x17, f15
csrrs x14, fflags, x0
sext.h x20, x18
li x10, 2415919032
amoand.d.aq x13, x17, (x10)
fsgnjx.d f16, f19, f16
csrrs x17, fflags, x0
flt.d x16, f17, f13
csrrs x14, fflags, x0
fcvt.s.d f17, f18, rtz
csrrs x20, fflags, x0
c.lui x20, 0xffff3
fsqrt.d f19, f13, dyn
csrrs x20, fflags, x0
fcvt.s.lu f20, x15, dyn
csrrs x17, fflags, x0
li x10, 2415919038
amomin.w x19, x20, (x10)
li x12, 2415919062
lbu x13, 6(x12)
fleq.s x20, f18, f14
csrrs x17, fflags, x0
slli.uw x15, x19, 23
slt x18, x17, x20
fmv.w.x f14, x19
csrrs x17, fflags, x0
orc.b x15, x16
li x8, 2415919053
c.sw x15, 12(x8)
fclass.d x13, f14
csrrs x16, fflags, x0
fmsub.s f16, f20, f16, f15, rdn
csrrs x20, fflags, x0
li x10, 2415919067
amomaxu.w x19, x17, (x10)
fcvt.d.lu f17, x20, rdn
csrrs x20, fflags, x0
fcvt.d.wu f17, x18
csrrs x17, fflags, x0
fsgnj.s f18, f14, f18
csrrs x15, fflags, x0
ctz x16, x16
remw x16, x17, x13
mulh x18, x18, x19
fence.tso
minu x14, x18, x13
fleq.s x20, f17, f18
csrrs x18, fflags, x0
li x8, 2415919041
sb x16, 6(x8)
li x9, 2415919061
c.sw x15, 4(x9)
fmsub.s f20, f20, f19, f20, rup
csrrs x18, fflags, x0
ctz x20, x13
c.xor x15, x14
xori x18, x14, -1970
c.addw x15, x14
fsgnj.s f14, f13, f19
csrrs x19, fflags, x0
li x12, 2415919064
c.ld x15, 8(x12)
fsgnjn.d f19, f15, f13
csrrs x16, fflags, x0
fmv.d.x f17, x19
csrrs x17, fflags, x0
add.uw x13, x13, x18
fsgnjn.d f19, f19, f13
csrrs x18, fflags, x0
or x15, x17, x18
div x17, x18, x13
fsgnj.s f17, f13, f15
csrrs x14, fflags, x0
fcvt.lu.s x15, f17, dyn
csrrs x13, fflags, x0
fmadd.d f19, f14, f20, f13, dyn
csrrs x16, fflags, x0
li x2, 2415919042
c.ldsp x15, 0(sp)
fclass.s x20, f18
csrrs x20, fflags, x0
li x8, 2415919042
flw f16, 15(x8)
csrrs x16, fflags, x0
li x9, 2415919057
c.sd x14, 8(x9)
li x8, 2415919039
sd x19, 14(x8)
max x13, x19, x20
flt.d x17, f19, f15
csrrs x13, fflags, x0
c.addi x14, -8
cpop x20, x20
c.srai x15, 27
li x12, 2415919051
amomin.w x14, x14, (x12)
slt x13, x13, x14
li x10, 2415919068
lhu x19, 6(x10)
li x8, 2415919049
sd x15, 4(x8)
froundnx.d f14, f17, rtz
csrrs x18, fflags, x0
li x11, 2415919072
lw x17, 1(x11)
li x11, 2415919072
fsd f18, 16(x11)
csrrs x20, fflags, x0
c.nop
fcvt.s.w f15, x15, dyn
csrrs x19, fflags, x0
fmv.x.d x18, f18
csrrs x17, fflags, x0
fcvt.lu.d x17, f13, rdn
csrrs x16, fflags, x0
divuw x14, x19, x16
slli x13, x16, 13
fence.i
fmadd.s f20, f19, f20, f14, rdn
csrrs x13, fflags, x0
li x8, 2415919037
lwu x13, 1(x8)
cpop x19, x14
fcvt.w.s x13, f17, rne
csrrs x13, fflags, x0
fnmsub.s f14, f13, f17, f20, dyn
csrrs x13, fflags, x0
fli.d f13, -1.0
csrrs x18, fflags, x0
li x12, 2415919062
lb x14, 11(x12)
flt.d x14, f19, f15
csrrs x18, fflags, x0
fmin.d f15, f20, f17
csrrs x14, fflags, x0
fmaxm.d f20, f19, f18
csrrs x15, fflags, x0
li x2, 2415919066
c.swsp x20, 4(sp)
fsqrt.s f16, f17, dyn
csrrs x20, fflags, x0
li x12, 2415919041
fsw f14, 7(x12)
csrrs x19, fflags, x0
li x12, 2415919066
amoand.d.aq x15, x16, (x12)
fli.d f17, 256.0
csrrs x14, fflags, x0
c.lui x20, 0x17
div x14, x20, x19
li x9, 2415919072
amoadd.w.rl x16, x16, (x9)
c.ebreak
sra x20, x19, x17
fltq.d x14, f17, f20
csrrs x14, fflags, x0
li x12, 2415919036
lw x19, 10(x12)
li x12, 2415919055
amomax.d.rl x19, x15, (x12)
froundnx.d f16, f13, dyn
csrrs x13, fflags, x0
fnmsub.d f15, f18, f14, f20, dyn
csrrs x18, fflags, x0
orc.b x20, x18
sub x19, x13, x18
fcvt.l.d x18, f13, rne
csrrs x17, fflags, x0
fmv.d.x f13, x18
csrrs x16, fflags, x0
fmv.d.x f18, x14
csrrs x19, fflags, x0
bexti x18, x17, 13
fmax.s f16, f13, f13
csrrs x16, fflags, x0
fround.s f20, f17, rtz
csrrs x17, fflags, x0
subw x17, x16, x14
c.li x15, 19
froundnx.s f19, f17, rmm
csrrs x13, fflags, x0
fdiv.d f19, f15, f19, rmm
csrrs x16, fflags, x0
li x8, 2415919033
c.ld x15, 8(x8)
fclass.s x17, f14
csrrs x14, fflags, x0
li x10, 2415919042
amomax.w.rl x17, x17, (x10)
fdiv.d f14, f17, f19, dyn
csrrs x20, fflags, x0
c.nop
li x12, 2415919067
lwu x13, 9(x12)
ctz x14, x20
remu x19, x17, x15
fmv.x.w x16, f20
csrrs x19, fflags, x0
li x11, 2415919067
sd x13, 15(x11)
li x8, 2415919064
fsw f15, 12(x8)
csrrs x15, fflags, x0
fle.d x14, f16, f14
csrrs x14, fflags, x0
c.addi x18, 26
li x12, 2415919033
amomaxu.w.rl x14, x14, (x12)
mulhu x16, x17, x20
fround.s f17, f18, rup
csrrs x14, fflags, x0
mulw x18, x18, x16
li x11, 2415919052
amoor.w.rl x18, x17, (x11)
slli x18, x16, 39
fcvt.d.l f17, x13, dyn
csrrs x13, fflags, x0
c.srli x14, 48
li x12, 2415919064
sh x18, 7(x12)
sh3add x20, x17, x18
feq.d x16, f16, f14
csrrs x20, fflags, x0
fcvt.wu.d x20, f16, rup
csrrs x18, fflags, x0
froundnx.d f20, f17, dyn
csrrs x14, fflags, x0
fnmsub.s f16, f15, f18, f14, rne
csrrs x20, fflags, x0
fsgnjx.d f13, f14, f20
csrrs x13, fflags, x0
slli.uw x17, x18, 17
fcvt.d.s f16, f14
csrrs x15, fflags, x0
sll x16, x17, x17
fsgnjn.d f20, f16, f19
csrrs x14, fflags, x0
fmin.s f20, f17, f19
csrrs x13, fflags, x0
bseti x17, x16, 46
fence.tso
or x17, x18, x20
c.sub x14, x15
c.andi x15, -32
c.andi x13, -17
fence.i
fnmadd.s f16, f14, f19, f13, rne
csrrs x15, fflags, x0
addw x15, x15, x16
fsgnjx.d f16, f15, f19
csrrs x17, fflags, x0
flt.s x20, f17, f18
csrrs x19, fflags, x0
sh2add.uw x16, x13, x17
remuw x14, x17, x20
fcvt.w.s x15, f14, dyn
csrrs x16, fflags, x0
li x12, 2415919043
amoadd.d x13, x17, (x12)
li x8, 2415919032
lwu x14, 12(x8)
mulh x20, x14, x14
or x13, x18, x15
sh2add.uw x17, x17, x13
min x18, x18, x20
add.uw x17, x19, x13
fminm.d f16, f13, f14
csrrs x20, fflags, x0
slt x18, x15, x13
li x12, 2415919065
amoxor.d.rl x18, x19, (x12)
li x11, 2415919039
amoswap.w.aq x15, x16, (x11)
fcvt.s.wu f13, x20, dyn
csrrs x20, fflags, x0
srliw x13, x17, 7
fleq.d x15, f13, f15
csrrs x14, fflags, x0
fsgnj.s f15, f19, f17
csrrs x20, fflags, x0
li x10, 2415919069
fsw f19, 16(x10)
csrrs x20, fflags, x0
c.add x20, x15
fsqrt.s f18, f15, dyn
csrrs x14, fflags, x0
fcvt.wu.d x19, f18, rne
csrrs x18, fflags, x0
addi x14, x20, 574
fmax.s f16, f20, f14
csrrs x20, fflags, x0
feq.s x14, f17, f18
csrrs x13, fflags, x0
sll x18, x19, x17
ori x15, x18, -183
li x12, 2415919072
amominu.d.aqrl x18, x17, (x12)
fcvt.s.l f16, x16, rdn
csrrs x20, fflags, x0
li x9, 2415919071
flw f14, 9(x9)
csrrs x18, fflags, x0
csrrci x20, time, 26
fence.i
fmv.x.d x17, f15
csrrs x13, fflags, x0
addi x15, x14, 1671
mulhsu x20, x19, x13
fence.i
srli x19, x13, 30
bclri x13, x14, 36
li x11, 2415919048
lwu x14, 8(x11)
addw x17, x16, x13
divu x19, x15, x15
fadd.d f15, f13, f19, dyn
csrrs x15, fflags, x0
srli x16, x14, 4
fence r, irw
fence r, iorw
feq.d x18, f13, f15
csrrs x16, fflags, x0
c.addw x15, x13
mulw x20, x15, x20
fmadd.s f19, f17, f15, f15, rmm
csrrs x18, fflags, x0
cpopw x15, x17
divu x17, x17, x17
addw x20, x16, x16
slliw x16, x13, 20
addi x18, x19, 1458
fcvt.s.d f20, f16, rmm
csrrs x13, fflags, x0
fcvt.d.wu f18, x19
csrrs x13, fflags, x0
fcvt.w.d x20, f19, dyn
csrrs x19, fflags, x0
mulhsu x19, x15, x13
subw x14, x14, x15
bexti x13, x14, 57
div x13, x16, x19
li x10, 2415919050
amoadd.w x16, x20, (x10)
srliw x16, x14, 22
fadd.s f19, f19, f20, rmm
csrrs x20, fflags, x0
ctz x19, x14
li x12, 2415919051
amomin.w x16, x16, (x12)
and x14, x16, x19
div x18, x15, x17
fcvt.s.w f18, x16, rne
csrrs x20, fflags, x0
li x9, 2415919053
amoand.d x14, x20, (x9)
fcvt.d.s f19, f14
csrrs x18, fflags, x0
fmax.d f15, f16, f13
csrrs x17, fflags, x0
fmadd.d f14, f20, f14, f15, rdn
csrrs x16, fflags, x0
li x10, 2415919065
sb x19, 5(x10)
fnmsub.s f13, f14, f13, f20, dyn
csrrs x15, fflags, x0
fround.s f16, f15, rtz
csrrs x17, fflags, x0
fmv.d.x f15, x13
csrrs x14, fflags, x0
srai x16, x14, 33
fcvt.lu.s x19, f19, rdn
csrrs x17, fflags, x0
li x2, 2415919049
c.ldsp x16, 16(sp)
li x9, 2415919050
amoswap.d.aqrl x14, x17, (x9)
slti x13, x17, -1251
fence.i
orc.b x13, x19
clz x17, x18
fsgnjn.d f14, f20, f13
csrrs x14, fflags, x0
li x12, 2415919068
lwu x16, 12(x12)
bexti x18, x19, 35
li x11, 2415919057
lw x16, 9(x11)
binvi x14, x17, 57
slti x18, x15, 1817
cpop x15, x20
ctz x18, x19
feq.s x14, f17, f16
csrrs x19, fflags, x0
fcvt.l.d x16, f15, rmm
csrrs x20, fflags, x0
li x12, 2415919038
amominu.w x18, x19, (x12)
c.li x16, 1
fcvt.wu.s x17, f18, dyn
csrrs x13, fflags, x0
fcvt.lu.s x19, f15, rmm
csrrs x20, fflags, x0
li x8, 2415919062
amoxor.w.aq x18, x17, (x8)
li x11, 2415919047
amominu.w x16, x20, (x11)
fclass.s x18, f13
csrrs x14, fflags, x0
fdiv.d f15, f17, f14, rdn
csrrs x13, fflags, x0
li x11, 2415919059
sh x18, 13(x11)
c.lui x18, 0x11
bexti x20, x14, 39
clz x20, x14
c.subw x13, x13
fsgnj.d f13, f18, f15
csrrs x20, fflags, x0
add x13, x19, x18
fnmsub.d f13, f17, f15, f13, dyn
csrrs x16, fflags, x0
cpop x18, x18
andi x18, x19, 645
fdiv.s f13, f18, f14, rne
csrrs x16, fflags, x0
fence.i
min x16, x13, x18
li x10, 2415919058
sw x15, 6(x10)
li x8, 2415919062
c.lw x13, 8(x8)
fsgnjn.d f17, f15, f13
csrrs x17, fflags, x0
srli x16, x14, 0
addiw x18, x19, 827
fltq.d x13, f13, f16
csrrs x20, fflags, x0
li x10, 2415919036
ld x15, 6(x10)
sub x17, x14, x14
c.andi x15, 20
li x16, 1124645836
csrrs x15, dcsr, x16
xor x17, x17, x18
fcvtmod.w.d x18, f14, rtz
csrrs x13, fflags, x0
c.add x13, x14
c.srai x13, 26
c.addw x15, x15
sraw x18, x19, x18
c.and x14, x13
c.ebreak
li x10, 2415919071
amominu.w.aqrl x17, x14, (x10)
bext x17, x15, x17
lui x17, 258048
fmv.w.x f14, x19
csrrs x18, fflags, x0
mulh x17, x16, x13
sext.b x14, x14
fmin.s f14, f13, f20
csrrs x17, fflags, x0
c.addw x14, x14
divu x15, x15, x15
li x12, 2415919054
amoswap.d.rl x13, x19, (x12)
fence.i
fminm.d f20, f13, f14
csrrs x13, fflags, x0
fsgnj.s f14, f19, f20
csrrs x16, fflags, x0
fcvt.d.lu f15, x14, dyn
csrrs x13, fflags, x0
li x10, 2415919043
sh x14, 4(x10)
fence.i
c.srai x13, 37
fmin.d f19, f15, f17
csrrs x14, fflags, x0
orc.b x20, x16
li x11, 2415919039
fsd f13, 2(x11)
csrrs x17, fflags, x0
fmadd.s f18, f19, f13, f16, dyn
csrrs x17, fflags, x0
addiw x19, x18, 2010
sh2add x20, x17, x13
fnmsub.s f20, f13, f16, f20, rtz
csrrs x17, fflags, x0
sext.h x15, x15
mulw x20, x20, x17
div x18, x16, x15
c.andi x13, -28
li x11, 2415919064
amoand.w.aqrl x15, x15, (x11)
li x9, 2415919063
amomax.w.aq x16, x19, (x9)
c.add x16, x13
fsqrt.d f20, f20, dyn
csrrs x13, fflags, x0
li x8, 2415919061
amoor.w.rl x14, x18, (x8)
li x2, 2415919065
c.ldsp x15, 0(sp)
c.sub x14, x14
sh3add.uw x13, x20, x17
mulh x18, x15, x17
fmv.w.x f15, x20
csrrs x13, fflags, x0
li x12, 2415919040
amoadd.w x17, x16, (x12)
li x9, 2415919032
amominu.d.aq x18, x16, (x9)
fcvt.s.wu f16, x13, dyn
csrrs x14, fflags, x0
fmin.s f17, f15, f18
csrrs x13, fflags, x0
addi x15, x18, 1408
binv x18, x14, x18
c.xor x13, x15
mulw x14, x14, x18
sltiu x13, x15, -826
sh3add.uw x19, x16, x18
fltq.d x17, f14, f15
csrrs x18, fflags, x0
c.mv x19, x15
fsqrt.s f15, f20, dyn
csrrs x14, fflags, x0
li x12, 2415919042
fld f18, 8(x12)
csrrs x15, fflags, x0
fsqrt.s f19, f16, dyn
csrrs x19, fflags, x0
li x12, 2415919069
amomaxu.w.aq x18, x19, (x12)
subw x17, x13, x17
addi x15, x18, 842
divw x17, x17, x20
fcvt.s.w f15, x18, dyn
csrrs x13, fflags, x0
li x10, 2415919039
amomax.w.aq x17, x19, (x10)
sra x16, x20, x16
li x12, 2415919038
amoand.w.aqrl x18, x16, (x12)
fleq.s x19, f20, f19
csrrs x18, fflags, x0
fcvt.d.wu f17, x13
csrrs x18, fflags, x0
li x8, 2415919046
sh x18, 8(x8)
c.or x14, x13
c.srli x14, 7
li x9, 2415919063
flw f13, 6(x9)
csrrs x14, fflags, x0
feq.s x15, f13, f16
csrrs x15, fflags, x0
c.nop
li x8, 2415919067
amomax.w.aqrl x18, x15, (x8)
fmin.s f19, f15, f16
csrrs x14, fflags, x0
sraiw x18, x20, 26
c.or x13, x13
fence.i
li x19, 4569192596607146384
csrrw x14, dpc, x19
fcvt.s.d f18, f15, rdn
csrrs x20, fflags, x0
sext.b x13, x15
fmadd.s f14, f19, f18, f13, rne
csrrs x15, fflags, x0
li x2, 2415919071
c.sdsp x15, 0(sp)
c.or x13, x13
c.lui x14, 0x1f
fence.i
c.and x15, x13
li x10, 2415919058
amoor.d x17, x17, (x10)
feq.d x17, f20, f13
csrrs x17, fflags, x0
c.add x17, x19
fcvt.l.s x15, f16, rtz
csrrs x14, fflags, x0
li x2, 2415919064
c.sdsp x13, 0(sp)
fcvt.lu.d x19, f16, rmm
csrrs x18, fflags, x0
fsgnjx.s f18, f13, f16
csrrs x17, fflags, x0
fmax.s f17, f16, f18
csrrs x18, fflags, x0
li x8, 2415919032
amomax.w x19, x17, (x8)
fcvt.d.w f17, x17
csrrs x20, fflags, x0
addi x18, x16, -1071
fdiv.d f13, f18, f19, rup
csrrs x17, fflags, x0
li x2, 2415919052
c.sdsp x14, 16(sp)
sh1add x19, x18, x20
li x10, 2415919071
amomax.d.aqrl x13, x13, (x10)
c.and x15, x13
froundnx.s f14, f18, rup
csrrs x19, fflags, x0
remw x19, x20, x13
feq.s x15, f19, f15
csrrs x15, fflags, x0
slliw x13, x16, 10
fsqrt.d f17, f20, rdn
csrrs x14, fflags, x0
feq.s x20, f17, f13
csrrs x17, fflags, x0
li x9, 2415919040
sh x20, 5(x9)
c.srai x14, 11
sltiu x20, x17, 1084
flt.s x19, f18, f15
csrrs x13, fflags, x0
fnmsub.d f15, f15, f18, f13, dyn
csrrs x13, fflags, x0
bext x13, x19, x15
binvi x13, x15, 63
div x14, x19, x20
li x8, 2415919038
c.lw x13, 12(x8)
li x9, 2415919068
lb x13, 14(x9)
c.li x20, -14
fli.s f18, 16.0
csrrs x15, fflags, x0
orc.b x20, x20
fcvt.s.l f14, x19, rdn
csrrs x19, fflags, x0
srlw x20, x13, x20
fdiv.s f13, f19, f15, rdn
csrrs x18, fflags, x0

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