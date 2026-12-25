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
li x13, 0xf5a65af7d10bf0fc
li x14, 0xb747031d66d5c859
li x15, 0x2d56dc344fda7d8e
li x16, 0x5550da37fd118967
li x17, 0x6fa45ed224a8f3e1
li x18, 0x2d6cc61a15a802b3
li x19, 0x43aeee2efe7979ec
li x20, 0xc856d4930730848
li x8, 0x9b31cd5706c76552
fmv.d.x f13, x8
li x8, 0x9539ecb035fadae0
fmv.d.x f14, x8
li x8, 0x85de11e995519537
fmv.d.x f15, x8
li x8, 0xfcb9664e155f53d2
fmv.d.x f16, x8
li x8, 0x3a40d739a6856d8b
fmv.d.x f17, x8
li x8, 0xf4121e5858c80cf6
fmv.d.x f18, x8
li x8, 0x20a5640a91cb448f
fmv.d.x f19, x8
li x8, 0xd2ff2f90a156caa7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb6a6c843bd0ead01
sd x10, 0(x9)
li x10, 0xa2934f7994245ece
sd x10, 8(x9)
li x10, 0xac5cc40d3a8dc75f
sd x10, 16(x9)
li x10, 0x52afe7bffa7c8e6
sd x10, 24(x9)
li x10, 0x1b6f822faa24947c
sd x10, 32(x9)
li x10, 0x8c526c44e27e95a8
sd x10, 40(x9)
li x10, 0x54171127ef0ff5b1
sd x10, 48(x9)
li x10, 0xcade50ad93d6af10
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919045
amoswap.d.aq x13, x18, (x12)
bclri x14, x20, 5
addi x14, x18, 999
fmadd.s f20, f14, f16, f15, rdn
csrrs x20, fflags, x0
fence.i
and x19, x15, x15
fcvt.wu.d x13, f20, dyn
csrrs x16, fflags, x0
li x12, 2415919054
amomaxu.d.aq x16, x17, (x12)
li x10, 2415919039
amoand.w.aq x20, x14, (x10)
li x11, 2415919032
fsw f19, 1(x11)
csrrs x15, fflags, x0
addiw x13, x20, 1122
li x2, 2415919069
c.lwsp x19, 12(sp)
li x11, 2415919063
c.lw x15, 0(x11)
fmv.x.w x20, f14
csrrs x15, fflags, x0
fsub.s f20, f18, f16, rne
csrrs x14, fflags, x0
ctz x14, x19
binvi x19, x20, 5
fround.s f16, f13, dyn
csrrs x15, fflags, x0
slt x18, x13, x19
fcvt.lu.s x16, f18, dyn
csrrs x17, fflags, x0
divw x17, x16, x20
fsqrt.s f17, f16, rne
csrrs x19, fflags, x0
sext.h x18, x15
binvi x19, x18, 20
fcvt.d.w f18, x13
csrrs x17, fflags, x0
fdiv.s f13, f19, f14, dyn
csrrs x15, fflags, x0
c.subw x14, x13
li x10, 2415919070
amoadd.w.aqrl x19, x16, (x10)
fmadd.d f13, f14, f14, f19, dyn
csrrs x17, fflags, x0
sltu x18, x15, x20
fmv.w.x f13, x15
csrrs x20, fflags, x0
fcvt.l.s x16, f16, dyn
csrrs x20, fflags, x0
fcvt.d.w f20, x14
csrrs x16, fflags, x0
fcvtmod.w.d x20, f18, rtz
csrrs x15, fflags, x0
srlw x18, x18, x19
fleq.d x20, f18, f16
csrrs x17, fflags, x0
fcvt.d.w f17, x16
csrrs x17, fflags, x0
fcvt.lu.s x17, f14, rne
csrrs x17, fflags, x0
li x12, 2415919050
lb x13, 1(x12)
fsgnjn.d f15, f15, f14
csrrs x14, fflags, x0
fnmsub.d f17, f15, f13, f17, dyn
csrrs x16, fflags, x0
fltq.s x20, f15, f17
csrrs x18, fflags, x0
li x10, 2415919045
amominu.d.rl x18, x15, (x10)
fence.i
orc.b x18, x13
andi x16, x13, -765
sh3add x17, x19, x17
fmv.w.x f13, x15
csrrs x20, fflags, x0
fcvt.d.wu f13, x15
csrrs x19, fflags, x0
c.nop
li x2, 2415919072
c.lwsp x14, 0(sp)
li x12, 2415919071
amoadd.w x16, x15, (x12)
fround.d f16, f18, dyn
csrrs x14, fflags, x0
fmin.d f19, f17, f14
csrrs x13, fflags, x0
fcvt.lu.d x20, f15, rdn
csrrs x15, fflags, x0
sraiw x19, x17, 23
fnmsub.d f13, f18, f14, f19, rtz
csrrs x15, fflags, x0
li x11, 2415919052
sb x15, 9(x11)
add x20, x18, x14
c.add x19, x16
divuw x13, x14, x16
c.and x13, x13
zext.h x14, x14
c.lui x14, 0x1a
li x12, 2415919058
amoxor.d.rl x13, x18, (x12)
fminm.s f18, f13, f17
csrrs x15, fflags, x0
c.xor x13, x15
li x11, 2415919064
flw f15, 15(x11)
csrrs x19, fflags, x0
li x10, 2415919048
sw x16, 3(x10)
fmv.x.w x19, f13
csrrs x20, fflags, x0
fsgnjn.d f16, f20, f17
csrrs x17, fflags, x0
clz x15, x16
li x10, 2415919065
lh x14, 4(x10)
li x12, 2415919037
amoswap.w.aq x15, x13, (x12)
fmadd.s f16, f14, f15, f14, rne
csrrs x15, fflags, x0
divw x19, x18, x17
addiw x20, x19, 1436
sltu x15, x16, x14
sext.h x14, x13
srlw x16, x20, x14
sh1add x15, x19, x14
srlw x18, x18, x16
minu x13, x20, x14
sra x18, x18, x17
srliw x16, x14, 17
li x12, 2415919066
amoswap.w.aqrl x15, x19, (x12)
fcvt.s.w f17, x20, dyn
csrrs x14, fflags, x0
li x13, -4488360190493375031
csrrc x15, dscratch0, x13
li x11, 2415919039
lb x18, 14(x11)
or x20, x16, x19
li x8, 2415919066
amoxor.d.aqrl x16, x19, (x8)
binv x17, x15, x20
fcvt.d.wu f14, x19
csrrs x18, fflags, x0
li x10, 2415919059
amoor.d.aqrl x16, x14, (x10)
srli x18, x15, 49
mul x15, x13, x14
fmin.d f14, f20, f17
csrrs x16, fflags, x0
c.li x15, 2
srl x15, x14, x16
li x11, 2415919044
amomaxu.d.rl x17, x13, (x11)
srl x15, x15, x19
max x14, x13, x18
sltu x15, x19, x18
fcvt.s.l f15, x16, rmm
csrrs x19, fflags, x0
fltq.d x16, f15, f17
csrrs x15, fflags, x0
sltu x19, x17, x19
li x8, 2415919070
amoand.d.aq x17, x15, (x8)
srlw x14, x17, x17
fence.i
li x2, 2415919064
c.sdsp x15, 8(sp)
fmaxm.d f18, f13, f18
csrrs x14, fflags, x0
li x12, 2415919064
sh x20, 3(x12)
fleq.s x15, f14, f19
csrrs x13, fflags, x0
c.addi x13, -31
fmul.d f18, f15, f17, rup
csrrs x13, fflags, x0
li x12, 2415919071
lw x13, 1(x12)
divw x18, x16, x16
sh2add.uw x18, x18, x15
fadd.d f19, f13, f20, dyn
csrrs x17, fflags, x0
c.and x13, x14
li x10, 2415919040
amoand.w.rl x14, x16, (x10)
fence.i
clz x14, x19
feq.s x20, f20, f16
csrrs x18, fflags, x0
li x12, 2415919058
amoadd.d.aq x14, x17, (x12)
feq.d x16, f18, f19
csrrs x14, fflags, x0
fence.i
fdiv.d f16, f18, f15, dyn
csrrs x15, fflags, x0
fence.tso
srl x17, x13, x13
slti x18, x13, -992
li x2, 2415919046
c.sdsp x17, 0(sp)
zext.h x20, x20
mulhu x16, x13, x16
fmaxm.s f19, f19, f15
csrrs x13, fflags, x0
sraw x18, x18, x13
c.mv x15, x16
mulw x18, x16, x14
sh3add.uw x19, x17, x15
remuw x15, x13, x17
sraiw x20, x14, 24
c.addiw x19, 20
bclri x18, x14, 63
xor x13, x16, x16
flt.s x15, f18, f17
csrrs x18, fflags, x0
fence.i
li x10, 2415919046
flw f17, 4(x10)
csrrs x14, fflags, x0
fmv.x.d x20, f16
csrrs x18, fflags, x0
froundnx.s f20, f17, rtz
csrrs x19, fflags, x0
clzw x16, x20
cpopw x15, x15
flt.d x13, f19, f20
csrrs x20, fflags, x0
sext.b x19, x15
min x17, x20, x14
bexti x16, x15, 6
li x10, 2415919047
amomin.w.aq x15, x14, (x10)
fence.i
srli x20, x14, 49
slt x15, x13, x16
li x8, 2415919048
lhu x18, 5(x8)
li x12, 2415919036
amoswap.d x15, x14, (x12)
binvi x14, x18, 26
c.ebreak
froundnx.d f15, f18, rdn
csrrs x17, fflags, x0
zext.h x14, x18
fmv.w.x f14, x18
csrrs x14, fflags, x0
srliw x18, x19, 26
li x18, 27
csrrs x19, fcsr, x18
li x2, 2415919057
c.ldsp x18, 8(sp)
csrrsi x15, dscratch0, 31
sltiu x17, x16, -3
fltq.d x16, f14, f13
csrrs x18, fflags, x0
binv x13, x15, x14
mulhu x17, x16, x16
fnmsub.d f15, f16, f14, f14, dyn
csrrs x18, fflags, x0
xori x14, x18, -656
div x19, x14, x18
remu x16, x16, x18
fsgnjx.d f20, f19, f16
csrrs x20, fflags, x0
fmax.s f19, f19, f14
csrrs x20, fflags, x0
fcvt.w.d x15, f19, rmm
csrrs x20, fflags, x0
li x9, 2415919048
sh x16, 4(x9)
fminm.d f16, f20, f19
csrrs x17, fflags, x0
sh3add x19, x19, x19
fsgnjx.s f20, f17, f19
csrrs x18, fflags, x0
sh3add.uw x13, x15, x16
srai x19, x15, 18
fcvt.s.lu f16, x19, rmm
csrrs x16, fflags, x0
addiw x16, x14, 53
slt x20, x18, x17
addiw x20, x15, 1907
c.subw x14, x15
fcvt.s.l f13, x19, rup
csrrs x16, fflags, x0
andi x18, x16, 436
c.or x13, x13
sh2add.uw x17, x20, x13
ctz x19, x14
fsgnjx.d f18, f19, f13
csrrs x16, fflags, x0
bclri x13, x20, 21
li x12, 2415919045
amominu.w x17, x19, (x12)
sh3add x15, x13, x14
fmv.w.x f16, x17
csrrs x18, fflags, x0
mulh x17, x18, x14
fsgnjn.d f14, f14, f17
csrrs x16, fflags, x0
fcvt.d.w f18, x15
csrrs x13, fflags, x0
sll x16, x16, x15
sh3add x16, x20, x16
fsqrt.d f16, f13, rmm
csrrs x19, fflags, x0
remuw x18, x13, x17
bset x17, x13, x14
fleq.d x16, f14, f14
csrrs x15, fflags, x0
fcvt.l.s x18, f16, rmm
csrrs x14, fflags, x0
fence.i
li x8, 2415919056
fld f19, 10(x8)
csrrs x19, fflags, x0
fnmadd.s f19, f14, f15, f17, dyn
csrrs x13, fflags, x0
fleq.d x15, f15, f17
csrrs x15, fflags, x0
li x11, 2415919035
amomin.w.aq x18, x18, (x11)
fmsub.d f18, f14, f13, f18, rmm
csrrs x18, fflags, x0
fcvt.s.l f19, x13, dyn
csrrs x18, fflags, x0
fcvt.s.l f14, x17, dyn
csrrs x20, fflags, x0
slliw x20, x18, 17
fmaxm.d f19, f20, f19
csrrs x18, fflags, x0
srai x16, x17, 45
rem x17, x13, x20
sub x13, x16, x17
fmaxm.s f19, f18, f17
csrrs x19, fflags, x0
remu x16, x16, x20
divw x17, x20, x15
fence.i
subw x17, x20, x19
li x11, 2415919032
amoswap.w.aq x14, x13, (x11)
feq.d x15, f15, f15
csrrs x18, fflags, x0
fleq.s x16, f19, f13
csrrs x15, fflags, x0
fcvt.d.w f17, x14
csrrs x19, fflags, x0
fmv.x.w x13, f17
csrrs x20, fflags, x0
fcvt.s.w f14, x17, dyn
csrrs x17, fflags, x0
fence.i
li x8, 2415919034
c.sw x13, 16(x8)
fmax.d f14, f14, f20
csrrs x13, fflags, x0
li x11, 2415919045
amominu.d x15, x13, (x11)
fsgnjx.d f18, f13, f17
csrrs x13, fflags, x0
c.slli x19, 57
fmsub.d f14, f16, f20, f17, rmm
csrrs x18, fflags, x0
fdiv.d f18, f14, f18, rup
csrrs x14, fflags, x0
c.slli x20, 59
fnmsub.d f19, f17, f18, f13, rne
csrrs x14, fflags, x0
li x2, 2415919064
c.swsp x16, 16(sp)
add.uw x13, x15, x18
li x11, 2415919048
c.sd x14, 0(x11)
fsgnj.d f16, f18, f17
csrrs x17, fflags, x0
fcvt.wu.s x18, f17, dyn
csrrs x18, fflags, x0
li x8, 2415919052
amomax.d x17, x14, (x8)
li x9, 2415919044
sh x18, 11(x9)
fleq.d x16, f19, f16
csrrs x17, fflags, x0
fsgnj.s f15, f14, f20
csrrs x19, fflags, x0
bset x16, x19, x17
fdiv.s f16, f15, f15, dyn
csrrs x17, fflags, x0
xori x14, x17, -1208
li x12, 2415919053
amomin.w.aqrl x15, x18, (x12)
sh3add x16, x14, x20
bseti x13, x17, 21
fadd.d f19, f20, f15, dyn
csrrs x16, fflags, x0
csrrwi x19, dpc, 30
li x2, 2415919041
c.sdsp x13, 8(sp)
c.andi x13, 5
bext x17, x18, x19
li x8, 2415919054
amoswap.d.aq x15, x13, (x8)
li x12, 2415919035
amoadd.w.rl x13, x15, (x12)
c.addi x14, 25
fmsub.d f20, f14, f19, f13, dyn
csrrs x16, fflags, x0
c.subw x15, x13
sext.b x13, x13
fsqrt.s f17, f17, rup
csrrs x16, fflags, x0
sraw x14, x17, x17
fsgnjn.s f18, f19, f19
csrrs x13, fflags, x0
li x12, 2415919035
lh x17, 8(x12)
addi x14, x19, -865
fence ir, iow
li x8, 2415919063
amoswap.w.rl x14, x17, (x8)
c.xor x13, x13
fleq.s x13, f14, f14
csrrs x19, fflags, x0
c.li x18, 18
fmv.d.x f20, x20
csrrs x14, fflags, x0
fli.d f14, nan
csrrs x20, fflags, x0
remu x15, x19, x19
rem x19, x14, x19
sh2add x19, x19, x13
fle.s x18, f20, f20
csrrs x19, fflags, x0
sltiu x18, x15, -1639
fle.s x20, f19, f17
csrrs x17, fflags, x0
sh1add x18, x13, x19
c.srli x15, 54
li x8, 2415919039
c.sw x15, 16(x8)
sltiu x15, x13, 1576
li x9, 2415919052
fsw f14, 7(x9)
csrrs x18, fflags, x0
sh3add.uw x13, x19, x16
min x17, x20, x16
min x16, x16, x16
c.add x14, x15
mul x17, x17, x16
fcvt.l.s x15, f18, rmm
csrrs x18, fflags, x0
remu x18, x19, x14
fcvt.d.lu f17, x16, dyn
csrrs x20, fflags, x0
fsgnj.s f18, f17, f14
csrrs x20, fflags, x0
sraw x19, x14, x19
fence w, iow
li x8, 2415919063
sw x20, 11(x8)
sll x20, x16, x19
fmin.d f13, f16, f20
csrrs x20, fflags, x0
fmsub.d f14, f14, f19, f14, rmm
csrrs x14, fflags, x0
fmv.d.x f19, x14
csrrs x16, fflags, x0
fli.d f16, -1.0
csrrs x16, fflags, x0
li x8, 2415919069
fsw f20, 11(x8)
csrrs x20, fflags, x0
li x9, 2415919071
fsd f18, 6(x9)
csrrs x16, fflags, x0
fnmsub.s f19, f19, f19, f14, rmm
csrrs x18, fflags, x0
li x9, 2415919041
sh x18, 10(x9)
fmv.w.x f16, x20
csrrs x15, fflags, x0
c.addi16sp sp, 16
clz x13, x15
c.ebreak
li x11, 2415919046
lbu x15, 5(x11)
fence.tso
li x9, 2415919057
lb x19, 0(x9)
fsub.d f18, f17, f15, rup
csrrs x15, fflags, x0
li x12, 2415919051
lw x15, 5(x12)
fleq.d x16, f20, f13
csrrs x16, fflags, x0
fence w, io
srli x18, x13, 61
ori x14, x14, -53
orc.b x13, x18
mulhsu x17, x16, x20
fcvt.lu.d x18, f14, rmm
csrrs x20, fflags, x0
divu x17, x17, x17
orc.b x14, x14
sub x15, x20, x19
add x18, x19, x13
c.sub x15, x15
fsgnjn.d f18, f20, f15
csrrs x20, fflags, x0
fence.i
addiw x14, x16, 1406
and x14, x19, x19
c.add x14, x20
min x13, x18, x20
csrrsi x16, mcause, 13
li x10, 2415919055
fld f13, 12(x10)
csrrs x13, fflags, x0
feq.d x20, f15, f19
csrrs x20, fflags, x0
divuw x18, x16, x16
c.lui x16, 0x1c
fcvtmod.w.d x19, f16, rtz
csrrs x18, fflags, x0
li x11, 2415919036
lbu x19, 5(x11)
c.lui x14, 0xffffb
mulhu x17, x17, x19
fcvt.d.s f20, f20
csrrs x18, fflags, x0
fcvt.s.wu f19, x16, dyn
csrrs x16, fflags, x0
sltiu x19, x17, 1461
li x11, 2415919041
amomax.w.aqrl x13, x15, (x11)
li x2, 2415919059
c.swsp x20, 8(sp)
and x17, x14, x17
li x10, 2415919053
amomaxu.d.rl x20, x15, (x10)
li x12, 2415919039
amoand.w.aqrl x17, x15, (x12)
remw x15, x14, x16
li x12, 2415919069
lwu x19, 3(x12)
li x2, 2415919051
c.ldsp x17, 16(sp)
li x9, 2415919046
sb x13, 9(x9)
slli.uw x15, x16, 61
binv x14, x15, x13
bclr x16, x20, x15
fclass.s x17, f18
csrrs x18, fflags, x0
c.xor x13, x13
fclass.s x17, f20
csrrs x17, fflags, x0
li x11, 2415919050
amoadd.w.rl x16, x18, (x11)
fence.tso
fence.i
li x8, 2415919062
amomaxu.d.aqrl x14, x20, (x8)
rem x18, x18, x17
srli x19, x20, 25
li x11, 2415919033
flw f19, 2(x11)
csrrs x17, fflags, x0
fmaxm.d f19, f19, f17
csrrs x18, fflags, x0
fcvt.lu.s x16, f16, rup
csrrs x15, fflags, x0
li x10, 2415919055
amominu.d.aqrl x20, x15, (x10)
c.mv x18, x14
fence.i
add.uw x19, x18, x16
bset x15, x20, x19
li x19, 1124141852
csrrs x17, dcsr, x19
c.add x18, x20
addi x17, x16, -294
fnmadd.s f19, f14, f13, f14, rmm
csrrs x14, fflags, x0
fcvt.s.l f17, x17, rup
csrrs x15, fflags, x0
clz x14, x13
c.ebreak
fsub.s f20, f16, f13, dyn
csrrs x16, fflags, x0
ctzw x13, x15
ori x17, x18, -1335
sltu x18, x20, x19
li x11, 2415919050
amoor.w.rl x13, x13, (x11)
li x2, 2415919056
c.ldsp x17, 0(sp)
flt.s x14, f15, f15
csrrs x19, fflags, x0
fcvt.d.w f16, x16
csrrs x18, fflags, x0
fence.i
fence.tso
fround.d f20, f13, dyn
csrrs x16, fflags, x0
fnmadd.s f19, f15, f18, f15, rne
csrrs x17, fflags, x0
li x8, 2415919053
amomaxu.d.aq x16, x15, (x8)
fcvtmod.w.d x18, f17, rtz
csrrs x14, fflags, x0
mulw x20, x18, x18
li x8, 2415919034
c.lw x14, 12(x8)
cpopw x19, x14
sh3add x19, x14, x15
c.sub x15, x14
sh1add.uw x13, x20, x18
fltq.d x14, f19, f20
csrrs x19, fflags, x0
fminm.d f14, f14, f13
csrrs x18, fflags, x0
li x12, 2415919036
lbu x14, 12(x12)
li x12, 2415919059
amoadd.d.aq x19, x13, (x12)
sll x16, x20, x18
fence.i
fli.s f18, 2.5
csrrs x16, fflags, x0
fdiv.s f20, f16, f16, dyn
csrrs x13, fflags, x0
add x20, x13, x20
fround.d f17, f18, rtz
csrrs x13, fflags, x0
li x8, 2415919036
amomax.w x17, x18, (x8)
remuw x13, x15, x18
fadd.d f15, f15, f17, rmm
csrrs x17, fflags, x0
add.uw x13, x16, x19
fsgnj.d f13, f19, f16
csrrs x15, fflags, x0
fcvt.d.s f16, f13
csrrs x19, fflags, x0
fsgnjn.d f20, f18, f19
csrrs x15, fflags, x0
fmax.d f15, f15, f20
csrrs x18, fflags, x0
fle.s x13, f19, f13
csrrs x18, fflags, x0
sh3add.uw x14, x14, x13
fle.d x18, f13, f17
csrrs x14, fflags, x0
fmaxm.s f19, f16, f19
csrrs x18, fflags, x0
bseti x20, x18, 39
divu x20, x16, x14
fmv.w.x f18, x17
csrrs x15, fflags, x0
fclass.s x18, f16
csrrs x19, fflags, x0
sh1add.uw x18, x13, x18
zext.h x17, x16
mulhu x17, x13, x16
li x11, 2415919050
flw f13, 14(x11)
csrrs x13, fflags, x0
li x2, 2415919065
c.lwsp x14, 16(sp)
li x13, -6117607120678916114
csrrs x15, mtval, x13
fmv.d.x f17, x18
csrrs x20, fflags, x0
srlw x15, x16, x19
fsub.s f16, f16, f13, dyn
csrrs x18, fflags, x0
fround.s f14, f15, rne
csrrs x18, fflags, x0
fsqrt.s f14, f16, dyn
csrrs x14, fflags, x0
li x11, 2415919047
amoxor.w.aqrl x17, x20, (x11)
fence.i
fmv.d.x f19, x18
csrrs x13, fflags, x0
sltu x15, x17, x14
sext.h x20, x14
li x9, 2415919070
c.ld x15, 16(x9)
srli x20, x18, 35
li x11, 2415919039
c.sw x13, 16(x11)
divw x13, x13, x19
fround.d f17, f18, rtz
csrrs x16, fflags, x0
c.sub x13, x13
sll x13, x13, x14
fleq.s x16, f17, f13
csrrs x19, fflags, x0
fence.i
li x11, 2415919061
amomax.w x20, x16, (x11)
fmv.d.x f13, x16
csrrs x18, fflags, x0
c.add x15, x14
li x12, 2415919066
amominu.d.aqrl x14, x19, (x12)
fmax.s f15, f17, f14
csrrs x17, fflags, x0
slli.uw x16, x20, 41
fcvt.d.w f18, x19
csrrs x15, fflags, x0
sra x13, x17, x13
or x18, x15, x15
c.srli x15, 30
fmul.d f14, f16, f13, rtz
csrrs x16, fflags, x0
fcvt.s.d f20, f17, rtz
csrrs x17, fflags, x0
c.and x14, x14
sext.b x16, x15
fmadd.s f18, f15, f15, f18, dyn
csrrs x20, fflags, x0
li x16, 2
csrrc x15, frm, x16
fli.s f19, 256.0
csrrs x13, fflags, x0
li x8, 2415919067
lhu x19, 1(x8)
addiw x19, x17, 1183
fcvt.wu.d x13, f15, dyn
csrrs x15, fflags, x0
fsqrt.s f14, f13, rup
csrrs x18, fflags, x0
li x9, 2415919060
fld f17, 10(x9)
csrrs x20, fflags, x0
fadd.d f14, f13, f20, rdn
csrrs x17, fflags, x0
li x9, 2415919041
amoor.d.aqrl x16, x19, (x9)
divu x19, x19, x18
li x8, 2415919064
amoxor.w.rl x19, x15, (x8)
c.nop
li x10, 2415919049
amoadd.w.aqrl x16, x19, (x10)
srai x16, x13, 42
c.slli x15, 45
slli x13, x20, 1
li x8, 2415919067
amoadd.d x16, x20, (x8)
or x19, x18, x13
sub x17, x15, x18
c.andi x14, -18
fmadd.d f13, f14, f19, f14, rdn
csrrs x15, fflags, x0
c.mv x15, x16
fle.d x20, f16, f17
csrrs x18, fflags, x0
mulhsu x17, x15, x13
fcvt.d.s f20, f14
csrrs x20, fflags, x0
fcvt.wu.d x18, f16, rmm
csrrs x15, fflags, x0
c.addi x16, -21
fsgnjn.s f14, f15, f17
csrrs x13, fflags, x0
li x12, 2415919061
amominu.d.rl x20, x18, (x12)
flt.s x18, f15, f18
csrrs x14, fflags, x0
maxu x16, x14, x20
sra x14, x18, x14
li x12, 2415919037
amoand.d.aq x20, x20, (x12)
bseti x15, x15, 45
c.sub x13, x14
fli.s f14, 0x1.0p-16
csrrs x14, fflags, x0
fmv.x.w x18, f19
csrrs x17, fflags, x0
li x2, 2415919072
c.swsp x20, 0(sp)
sh1add.uw x18, x13, x17
fcvt.lu.s x19, f14, rtz
csrrs x18, fflags, x0
subw x15, x15, x18
c.addi16sp sp, 16
ctzw x13, x20
li x12, 2415919042
fsd f19, 14(x12)
csrrs x19, fflags, x0
srai x15, x16, 38
fleq.s x20, f19, f17
csrrs x15, fflags, x0
c.addi16sp sp, 16
fsgnjn.s f20, f13, f19
csrrs x18, fflags, x0
c.li x17, 12
xori x14, x13, -216
fmv.d.x f15, x18
csrrs x16, fflags, x0
c.xor x14, x13
li x17, -3641234684214755415
csrrs x18, dscratch1, x17
li x12, 2415919061
amominu.d.aq x13, x13, (x12)
clzw x19, x16
feq.d x17, f16, f17
csrrs x19, fflags, x0
minu x14, x19, x20
feq.s x15, f13, f19
csrrs x19, fflags, x0
li x2, 2415919039
c.lwsp x20, 8(sp)
fle.s x13, f18, f16
csrrs x19, fflags, x0
li x20, -7435297572672519937
csrrc x13, mscratch, x20
li x9, 2415919052
amominu.w.aqrl x20, x19, (x9)
fsqrt.d f19, f16, dyn
csrrs x16, fflags, x0
li x9, 2415919034
c.sw x14, 0(x9)
add x15, x15, x16
fcvt.lu.d x15, f17, rup
csrrs x17, fflags, x0
fence.i
fcvt.wu.s x14, f14, dyn
csrrs x19, fflags, x0
c.li x18, -17
fsgnjx.s f18, f20, f15
csrrs x14, fflags, x0
c.andi x13, -24
clz x15, x19
fleq.s x17, f15, f20
csrrs x16, fflags, x0
sext.h x13, x13
fcvt.d.w f15, x18
csrrs x20, fflags, x0
fcvt.wu.d x19, f18, dyn
csrrs x15, fflags, x0
froundnx.s f15, f20, dyn
csrrs x16, fflags, x0
add x19, x19, x19
fmv.x.d x17, f16
csrrs x17, fflags, x0
li x10, 2415919058
lhu x13, 2(x10)
fdiv.s f20, f18, f16, dyn
csrrs x18, fflags, x0
bseti x18, x16, 14
li x11, 2415919037
flw f16, 2(x11)
csrrs x17, fflags, x0
fclass.d x14, f18
csrrs x16, fflags, x0
bclri x19, x20, 7
fltq.s x16, f19, f18
csrrs x15, fflags, x0
fcvt.s.lu f14, x17, dyn
csrrs x14, fflags, x0
fence.i
fcvt.d.wu f14, x13
csrrs x17, fflags, x0
li x11, 2415919057
c.sw x13, 4(x11)
remu x14, x18, x20
sllw x13, x19, x19
li x10, 2415919050
lh x19, 6(x10)
slliw x17, x19, 10
mulh x16, x14, x14
fmadd.d f17, f17, f16, f15, rmm
csrrs x18, fflags, x0
fround.s f16, f15, dyn
csrrs x18, fflags, x0
mulw x17, x13, x13
sll x17, x16, x14
fcvt.l.d x13, f14, rtz
csrrs x13, fflags, x0
li x8, 2415919069
fsd f19, 10(x8)
csrrs x17, fflags, x0
fcvt.w.s x16, f15, rne
csrrs x20, fflags, x0
li x12, 2415919032
lb x19, 7(x12)
fence.i
feq.d x18, f15, f17
csrrs x20, fflags, x0
fcvt.d.l f13, x19, dyn
csrrs x16, fflags, x0
sub x13, x18, x20
rem x18, x15, x19
froundnx.s f20, f17, rdn
csrrs x17, fflags, x0
sext.b x13, x13
fcvt.lu.d x16, f16, dyn
csrrs x19, fflags, x0
srli x14, x20, 29
c.addiw x14, 17
li x12, 2415919064
lwu x17, 2(x12)
minu x18, x20, x15
fcvt.s.d f13, f19, rtz
csrrs x15, fflags, x0
li x10, 2415919041
fld f14, 10(x10)
csrrs x17, fflags, x0
lui x19, 331776
li x10, 2415919045
amoand.w.aqrl x15, x19, (x10)
divu x13, x19, x18
fence.tso
fcvt.d.wu f14, x13
csrrs x20, fflags, x0
li x8, 2415919061
c.ld x15, 8(x8)
li x9, 2415919049
amomaxu.w x15, x15, (x9)
cpop x13, x14
fnmadd.d f16, f19, f14, f16, rtz
csrrs x13, fflags, x0
fli.s f14, 3.0
csrrs x16, fflags, x0
fmaxm.s f20, f20, f16
csrrs x13, fflags, x0
fcvt.s.l f17, x14, dyn
csrrs x19, fflags, x0
max x17, x15, x17
fround.s f19, f16, rtz
csrrs x19, fflags, x0
fdiv.d f18, f15, f20, rmm
csrrs x15, fflags, x0
c.li x15, -6
c.srli x15, 8
li x8, 2415919072
amomin.d.aqrl x20, x20, (x8)
fcvt.s.l f13, x20, rtz
csrrs x20, fflags, x0
c.subw x15, x13
li x9, 2415919070
fld f19, 15(x9)
csrrs x16, fflags, x0
li x11, 2415919066
amoor.w.aqrl x20, x19, (x11)
li x9, 2415919068
sh x20, 5(x9)
andi x17, x19, 1882
c.mv x13, x17
li x11, 2415919049
fsd f18, 13(x11)
csrrs x15, fflags, x0
mulw x15, x17, x17
lui x19, 962560
li x15, 387196358517275290
csrrs x20, mscratch, x15
bseti x20, x16, 28
fcvt.w.s x14, f20, dyn
csrrs x17, fflags, x0
flt.s x20, f17, f15
csrrs x20, fflags, x0
fmadd.s f15, f15, f19, f17, dyn
csrrs x17, fflags, x0
sraiw x17, x16, 17
fnmsub.s f14, f14, f18, f15, rdn
csrrs x15, fflags, x0
fsgnjn.d f14, f14, f13
csrrs x13, fflags, x0
srli x18, x15, 41
li x12, 2415919059
amominu.w.aq x16, x17, (x12)
fmax.s f16, f13, f18
csrrs x17, fflags, x0
bexti x16, x14, 23
fclass.d x14, f19
csrrs x16, fflags, x0
feq.s x20, f15, f17
csrrs x17, fflags, x0
li x9, 2415919042
amoor.w.aq x19, x19, (x9)
c.xor x15, x15
max x15, x18, x17
li x2, 2415919069
c.sdsp x15, 0(sp)
max x19, x18, x13
c.mv x18, x18
fcvt.s.l f14, x13, rtz
csrrs x16, fflags, x0
sra x18, x13, x18
fence.tso
bclr x20, x19, x16
fround.s f15, f20, rdn
csrrs x13, fflags, x0
add x14, x20, x20
bclr x19, x17, x15
ori x17, x20, -1076
li x2, 2415919060
c.swsp x17, 0(sp)
fnmsub.d f19, f17, f17, f17, dyn
csrrs x18, fflags, x0
sh1add x17, x13, x14
ctzw x18, x18
li x9, 2415919039
amoadd.d.aq x14, x13, (x9)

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