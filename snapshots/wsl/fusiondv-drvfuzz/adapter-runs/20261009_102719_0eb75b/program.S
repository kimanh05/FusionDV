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
li x13, 0x33f3232370006e54
li x14, 0x66fb57afa8607394
li x15, 0x7416185b905ded3d
li x16, 0x674afedeb95d64e4
li x17, 0xea806ceb818d2d5f
li x18, 0x34dd81c5dd1b198e
li x19, 0x84de031322261eb3
li x20, 0x79f63bce1618727d
li x8, 0x5d2372ee3c7ab996
fmv.d.x f13, x8
li x8, 0x857a3506f928e35f
fmv.d.x f14, x8
li x8, 0x68ad74538ae95d1d
fmv.d.x f15, x8
li x8, 0x9782256b4aafa576
fmv.d.x f16, x8
li x8, 0xc4c6ef0b484e1208
fmv.d.x f17, x8
li x8, 0xdb86d705be8ca2c8
fmv.d.x f18, x8
li x8, 0x3c3df68cc03fee78
fmv.d.x f19, x8
li x8, 0x332ce9223c3557c9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x228b7bca3d423921
sd x10, 0(x9)
li x10, 0x93fb98379b8a19e8
sd x10, 8(x9)
li x10, 0xeaf4a814e089b931
sd x10, 16(x9)
li x10, 0x67bb8c26152a653f
sd x10, 24(x9)
li x10, 0xa42014f706a743bb
sd x10, 32(x9)
li x10, 0x3f9007cee7aeb6f5
sd x10, 40(x9)
li x10, 0xd206e1d82a246e6b
sd x10, 48(x9)
li x10, 0xce5698baa3ce0c4e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
add.uw x15, x16, x17
remuw x20, x14, x16
div x15, x15, x17
li x2, 2415919055
c.lwsp x18, 0(sp)
fence.i
bclri x14, x17, 56
zext.h x15, x20
fsgnjn.s f15, f14, f19
csrrs x19, fflags, x0
li x8, 2415919063
sb x15, 7(x8)
fle.s x18, f17, f20
csrrs x20, fflags, x0
li x10, 2415919055
amoxor.d.aqrl x15, x13, (x10)
zext.h x17, x14
bclr x15, x16, x20
li x9, 2415919060
amominu.d.aqrl x20, x17, (x9)
xori x18, x19, -1432
c.slli x15, 22
fcvt.d.w f15, x15
csrrs x19, fflags, x0
srai x17, x16, 25
fcvt.l.s x13, f13, dyn
csrrs x19, fflags, x0
fnmsub.d f18, f14, f14, f13, rup
csrrs x18, fflags, x0
orc.b x18, x13
fround.s f17, f17, dyn
csrrs x16, fflags, x0
slliw x15, x20, 10
fround.s f13, f15, dyn
csrrs x16, fflags, x0
fence.i
c.add x14, x14
li x10, 2415919072
fsd f16, 14(x10)
csrrs x15, fflags, x0
fence.i
and x19, x13, x19
bext x19, x20, x16
li x10, 2415919045
amoxor.d.rl x13, x20, (x10)
li x8, 2415919040
amoadd.w.rl x16, x13, (x8)
fmin.d f14, f15, f16
csrrs x18, fflags, x0
li x9, 2415919065
sw x18, 6(x9)
sltu x14, x19, x13
fcvt.w.s x20, f14, rne
csrrs x13, fflags, x0
fence.tso
fcvt.w.d x17, f16, dyn
csrrs x19, fflags, x0
li x8, 2415919046
amomaxu.d.aq x18, x19, (x8)
li x10, 2415919055
amoor.w.aq x17, x20, (x10)
fmv.d.x f17, x16
csrrs x18, fflags, x0
c.addiw x13, -13
fdiv.d f13, f13, f20, dyn
csrrs x20, fflags, x0
sext.h x16, x14
fence.i
fadd.s f16, f19, f15, dyn
csrrs x18, fflags, x0
fcvt.lu.d x13, f15, rdn
csrrs x15, fflags, x0
sraiw x15, x13, 9
fcvt.s.wu f20, x16, rdn
csrrs x16, fflags, x0
cpopw x19, x16
li x10, 2415919048
amoswap.d.aqrl x14, x20, (x10)
or x15, x14, x19
froundnx.s f20, f18, rdn
csrrs x15, fflags, x0
zext.h x19, x20
fdiv.d f19, f13, f20, rtz
csrrs x13, fflags, x0
fcvt.wu.d x13, f20, rdn
csrrs x13, fflags, x0
c.slli x16, 37
cpopw x13, x18
c.subw x15, x15
fmv.x.w x18, f13
csrrs x19, fflags, x0
orc.b x13, x13
fclass.s x13, f13
csrrs x16, fflags, x0
li x2, 2415919062
c.ldsp x20, 8(sp)
fmax.s f19, f20, f13
csrrs x14, fflags, x0
sh3add x16, x20, x17
li x10, 2415919036
c.lw x15, 12(x10)
li x2, 2415919047
c.lwsp x18, 4(sp)
li x12, 2415919045
amoor.d.rl x16, x16, (x12)
fcvt.lu.d x15, f14, dyn
csrrs x18, fflags, x0
divuw x18, x18, x20
li x10, 2415919046
amoand.w x20, x13, (x10)
li x8, 2415919035
fsw f17, 3(x8)
csrrs x14, fflags, x0
sll x18, x19, x18
li x12, 2415919047
amoand.d x13, x19, (x12)
li x12, 2415919064
sh x20, 4(x12)
sh3add x13, x15, x17
fclass.d x17, f14
csrrs x16, fflags, x0
srl x18, x20, x19
fadd.d f14, f15, f16, rne
csrrs x16, fflags, x0
fmaxm.s f17, f14, f16
csrrs x13, fflags, x0
mul x14, x17, x19
li x9, 2415919055
c.sd x13, 16(x9)
li x12, 2415919044
amoand.d.aqrl x18, x14, (x12)
c.lui x20, 0xffff5
mulhu x14, x16, x18
li x8, 2415919069
c.sw x15, 16(x8)
fround.s f14, f18, dyn
csrrs x20, fflags, x0
li x12, 2415919051
amoor.w.aq x18, x16, (x12)
bext x20, x20, x13
addw x15, x16, x14
fcvt.d.s f16, f16
csrrs x14, fflags, x0
lui x20, 401408
fsgnjn.d f17, f18, f17
csrrs x19, fflags, x0
froundnx.s f17, f19, rtz
csrrs x13, fflags, x0
fli.s f20, 0.875
csrrs x20, fflags, x0
addi x20, x17, 1162
sh1add.uw x18, x13, x15
lui x13, 503808
fcvt.wu.s x17, f15, dyn
csrrs x17, fflags, x0
fsqrt.s f13, f14, dyn
csrrs x16, fflags, x0
fclass.d x17, f20
csrrs x19, fflags, x0
li x8, 2415919041
amomaxu.d.rl x16, x16, (x8)
fence.i
c.add x13, x17
fence iw, ow
slti x16, x14, -1075
rem x17, x13, x13
fnmadd.s f20, f15, f20, f13, rdn
csrrs x20, fflags, x0
add x16, x19, x16
c.nop
li x10, 2415919036
amomaxu.d.rl x16, x19, (x10)
fmin.s f17, f15, f13
csrrs x15, fflags, x0
c.addiw x13, 19
li x2, 2415919071
c.sdsp x13, 8(sp)
fsub.s f15, f15, f18, rne
csrrs x17, fflags, x0
li x10, 2415919070
amoswap.w x20, x17, (x10)
li x8, 2415919070
amomin.w x16, x13, (x8)
mulhsu x19, x13, x14
fle.s x20, f13, f19
csrrs x13, fflags, x0
fleq.d x20, f19, f17
csrrs x18, fflags, x0
slli.uw x19, x16, 50
fminm.d f19, f13, f20
csrrs x14, fflags, x0
sh1add.uw x14, x14, x16
srliw x15, x16, 3
ori x14, x19, 883
fadd.d f18, f18, f14, rne
csrrs x20, fflags, x0
fcvt.s.lu f17, x13, rdn
csrrs x14, fflags, x0
sh1add x19, x19, x15
fence.i
fsub.s f15, f18, f17, rne
csrrs x15, fflags, x0
li x11, 2415919044
amoadd.d.aqrl x13, x15, (x11)
li x10, 2415919041
amomaxu.d.rl x19, x13, (x10)
fcvt.s.d f19, f17, rmm
csrrs x16, fflags, x0
sra x13, x13, x20
li x10, 2415919051
amoadd.w.rl x18, x15, (x10)
fle.s x17, f15, f17
csrrs x20, fflags, x0
fround.d f17, f14, dyn
csrrs x17, fflags, x0
li x2, 2415919037
c.lwsp x15, 16(sp)
li x8, 2415919059
lbu x20, 7(x8)
li x10, 2415919038
ld x15, 7(x10)
li x9, 2415919056
lb x15, 4(x9)
c.addi x20, 15
srlw x13, x17, x18
sh2add.uw x14, x16, x19
mulh x20, x18, x15
feq.s x14, f17, f14
csrrs x16, fflags, x0
li x12, 2415919032
sh x17, 4(x12)
mulhu x15, x13, x17
c.sub x13, x14
fcvt.d.w f19, x17
csrrs x13, fflags, x0
xori x14, x13, -615
ori x19, x17, 218
fclass.d x15, f16
csrrs x19, fflags, x0
sext.b x18, x14
srlw x15, x15, x17
or x17, x15, x14
slli x15, x20, 0
li x8, 2415919062
amoor.w.rl x17, x13, (x8)
binv x18, x14, x20
remu x18, x16, x17
fcvt.d.wu f13, x18
csrrs x13, fflags, x0
li x9, 2415919040
c.sd x15, 16(x9)
sh2add x19, x14, x14
sll x18, x18, x13
csrrci x20, frm, 10
fence.i
sub x16, x20, x16
c.nop
fcvt.d.lu f15, x16, dyn
csrrs x15, fflags, x0
srai x14, x16, 58
fcvt.wu.s x19, f15, rtz
csrrs x17, fflags, x0
srl x18, x13, x20
fnmsub.s f13, f15, f13, f13, rtz
csrrs x15, fflags, x0
c.add x16, x15
fmaxm.d f13, f18, f19
csrrs x20, fflags, x0
sltu x17, x15, x13
fminm.s f19, f14, f19
csrrs x16, fflags, x0
li x11, 2415919066
amoxor.d.aqrl x19, x18, (x11)
sh1add x13, x20, x13
fsub.s f13, f20, f15, rmm
csrrs x13, fflags, x0
li x10, 2415919034
amoxor.w.rl x13, x16, (x10)
fround.s f19, f18, rup
csrrs x18, fflags, x0
fsub.d f20, f18, f14, rmm
csrrs x18, fflags, x0
fminm.d f15, f13, f17
csrrs x18, fflags, x0
fsqrt.d f16, f15, dyn
csrrs x17, fflags, x0
bclr x13, x14, x20
c.slli x16, 47
c.xor x14, x14
c.andi x15, -10
li x9, 2415919071
lbu x14, 6(x9)
li x11, 2415919040
c.ld x14, 0(x11)
fsgnjn.d f17, f13, f18
csrrs x17, fflags, x0
fence.i
li x8, 2415919050
c.sw x14, 4(x8)
binvi x18, x19, 61
fround.d f18, f18, rne
csrrs x19, fflags, x0
fence.i
fle.d x18, f14, f16
csrrs x16, fflags, x0
li x2, 2415919036
c.swsp x18, 16(sp)
or x15, x15, x19
fcvt.wu.d x17, f14, dyn
csrrs x18, fflags, x0
fcvt.s.w f13, x15, rne
csrrs x16, fflags, x0
c.subw x15, x14
li x12, 2415919060
sw x15, 6(x12)
fcvt.wu.s x15, f13, rmm
csrrs x18, fflags, x0
li x10, 2415919042
c.sw x13, 12(x10)
li x10, 2415919056
amoand.d x20, x18, (x10)
c.andi x13, -17
fmul.d f18, f18, f17, dyn
csrrs x15, fflags, x0
fcvt.lu.d x19, f16, rmm
csrrs x19, fflags, x0
bset x16, x15, x17
li x11, 2415919049
fld f15, 2(x11)
csrrs x17, fflags, x0
csrrsi x15, instret, 20
remu x14, x16, x17
li x9, 2415919037
amoswap.d.rl x17, x15, (x9)
froundnx.d f18, f20, dyn
csrrs x18, fflags, x0
fcvt.l.s x14, f15, dyn
csrrs x15, fflags, x0
srai x18, x18, 21
subw x16, x18, x14
li x2, 2415919071
c.sdsp x18, 0(sp)
feq.d x15, f13, f17
csrrs x17, fflags, x0
fmax.d f18, f17, f20
csrrs x16, fflags, x0
c.or x13, x14
fence.i
sraiw x15, x20, 14
froundnx.s f17, f15, dyn
csrrs x20, fflags, x0
fcvt.s.wu f18, x20, rne
csrrs x18, fflags, x0
sh2add x14, x18, x20
remuw x16, x19, x16
fmax.s f16, f14, f13
csrrs x14, fflags, x0
mulhsu x20, x17, x20
li x10, 2415919046
amoswap.w.aq x19, x16, (x10)
fltq.d x18, f14, f14
csrrs x19, fflags, x0
binv x14, x13, x16
fcvt.s.d f15, f20, dyn
csrrs x17, fflags, x0
srl x16, x19, x15
fle.s x18, f13, f20
csrrs x15, fflags, x0
bexti x14, x18, 30
sltiu x18, x18, 661
fsgnjn.d f16, f20, f13
csrrs x19, fflags, x0
li x9, 2415919058
c.sw x13, 8(x9)
fcvt.l.d x16, f17, dyn
csrrs x16, fflags, x0
lui x18, 188416
fmax.s f16, f13, f17
csrrs x20, fflags, x0
c.li x16, -13
c.addi16sp sp, 16
fence i, irw
sllw x20, x13, x14
fcvt.d.lu f14, x16, dyn
csrrs x15, fflags, x0
fmul.s f16, f16, f18, rmm
csrrs x18, fflags, x0
li x10, 2415919045
amominu.d x17, x14, (x10)
csrrwi x16, dpc, 31
fli.d f20, min
csrrs x15, fflags, x0
bexti x19, x16, 32
rem x18, x17, x20
mulh x13, x15, x19
flt.s x20, f14, f15
csrrs x19, fflags, x0
clz x17, x18
li x12, 2415919059
amominu.w.aq x16, x17, (x12)
sll x17, x14, x14
c.ebreak
bext x17, x16, x17
fence.i
sraw x16, x18, x14
bclri x15, x14, 60
li x2, 2415919049
c.sdsp x18, 16(sp)
ctzw x18, x13
sh1add.uw x16, x16, x15
c.srli x13, 4
li x17, 86
csrrc x16, fcsr, x17
subw x15, x20, x19
li x2, 2415919043
c.lwsp x13, 4(sp)
li x2, 2415919033
c.ldsp x15, 0(sp)
cpop x16, x17
li x11, 2415919032
amomin.w.rl x13, x17, (x11)
csrrsi x15, mtval2, 2
c.srli x14, 47
froundnx.d f15, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919053
lhu x13, 8(x12)
li x12, 2415919062
lwu x18, 16(x12)
c.addi x18, 9
fence.i
li x12, 2415919058
flw f18, 9(x12)
csrrs x15, fflags, x0
addi x16, x18, -1320
fmv.x.w x15, f15
csrrs x15, fflags, x0
li x11, 2415919052
amomaxu.w.rl x17, x20, (x11)
fmadd.s f18, f17, f17, f17, rtz
csrrs x17, fflags, x0
fround.s f18, f19, dyn
csrrs x14, fflags, x0
remuw x14, x19, x16
li x9, 2415919053
lb x18, 2(x9)
froundnx.d f20, f18, rmm
csrrs x15, fflags, x0
fsub.d f13, f19, f18, rup
csrrs x14, fflags, x0
c.ebreak
fsgnjx.s f20, f18, f15
csrrs x17, fflags, x0
feq.s x15, f18, f20
csrrs x15, fflags, x0
li x9, 2415919064
amomax.d x17, x14, (x9)
fclass.s x16, f13
csrrs x14, fflags, x0
li x8, 2415919062
amomax.d.aqrl x13, x20, (x8)
add x15, x13, x17
froundnx.d f13, f18, rtz
csrrs x16, fflags, x0
sext.h x13, x15
maxu x19, x15, x14
fmaxm.s f20, f14, f13
csrrs x18, fflags, x0
max x17, x20, x18
remu x15, x17, x18
li x9, 2415919068
amoand.w.aqrl x13, x15, (x9)
fcvt.lu.d x20, f16, dyn
csrrs x18, fflags, x0
fcvt.d.l f13, x19, rdn
csrrs x15, fflags, x0
srli x19, x19, 52
and x19, x15, x13
li x12, 2415919037
amomin.w.rl x19, x13, (x12)
div x19, x16, x20
c.ebreak
fsgnj.d f15, f17, f17
csrrs x19, fflags, x0
divuw x20, x13, x13
orc.b x13, x16
fmax.d f17, f14, f14
csrrs x13, fflags, x0
li x9, 2415919051
c.sd x15, 16(x9)
remw x14, x14, x14
li x2, 2415919069
c.lwsp x16, 12(sp)
slli x20, x20, 35
min x14, x17, x14
c.lui x19, 0x13
sh2add.uw x20, x20, x13
rem x18, x14, x15
addw x18, x20, x20
bext x18, x14, x13
sltu x13, x13, x18
li x10, 2415919072
lh x14, 5(x10)
c.srai x15, 3
sltiu x17, x14, 474
xor x14, x14, x14
xori x15, x16, -133
fsqrt.s f13, f20, rmm
csrrs x20, fflags, x0
fence.i
binv x16, x17, x18
fcvt.s.wu f17, x18, dyn
csrrs x13, fflags, x0
mulhu x16, x18, x17
fcvt.wu.d x14, f16, rtz
csrrs x19, fflags, x0
li x9, 2415919033
amominu.w.aq x18, x19, (x9)
li x11, 2415919066
fsd f15, 0(x11)
csrrs x14, fflags, x0
fmax.s f19, f16, f14
csrrs x19, fflags, x0
fltq.d x18, f20, f13
csrrs x16, fflags, x0
srlw x18, x16, x15
li x11, 2415919059
amoor.d x14, x13, (x11)
add x17, x17, x15
li x8, 2415919070
lhu x19, 8(x8)
fli.d f18, 0.3125
csrrs x13, fflags, x0
sll x20, x20, x18
fcvt.d.wu f14, x15
csrrs x16, fflags, x0
zext.h x19, x13
li x10, 2415919046
sw x19, 11(x10)
fcvt.w.d x20, f18, rup
csrrs x13, fflags, x0
mul x19, x18, x18
c.addiw x19, 4
fclass.d x15, f15
csrrs x15, fflags, x0
rem x14, x13, x17
fmax.d f14, f15, f13
csrrs x20, fflags, x0
addw x16, x19, x17
sra x18, x17, x19
fltq.s x18, f14, f13
csrrs x16, fflags, x0
fdiv.s f18, f16, f15, rup
csrrs x20, fflags, x0
ctz x15, x13
fminm.s f19, f13, f19
csrrs x15, fflags, x0
c.addi x19, 1
c.nop
slli.uw x14, x19, 2
fence.tso
fminm.d f13, f19, f17
csrrs x14, fflags, x0
sh1add.uw x13, x20, x20
fmv.x.d x13, f17
csrrs x17, fflags, x0
li x2, 2415919057
c.lwsp x16, 4(sp)
fle.s x14, f15, f17
csrrs x20, fflags, x0
fmin.s f16, f17, f16
csrrs x17, fflags, x0
srli x14, x19, 24
fmsub.d f20, f17, f20, f17, rdn
csrrs x18, fflags, x0
fcvt.wu.s x14, f19, dyn
csrrs x20, fflags, x0
c.mv x20, x19
sext.h x14, x15
clzw x18, x16
max x13, x19, x18
fcvt.wu.d x13, f19, rtz
csrrs x18, fflags, x0
sltu x14, x14, x13
maxu x17, x19, x16
orc.b x19, x19
fadd.d f17, f14, f20, rdn
csrrs x19, fflags, x0
fence.i
fsub.s f14, f20, f14, dyn
csrrs x13, fflags, x0
fcvt.wu.s x18, f20, rtz
csrrs x20, fflags, x0
fsgnjn.d f20, f15, f19
csrrs x13, fflags, x0
fclass.d x14, f13
csrrs x16, fflags, x0
div x15, x18, x19
mulw x19, x14, x20
li x10, 2415919042
flw f18, 4(x10)
csrrs x13, fflags, x0
fmin.s f15, f15, f16
csrrs x19, fflags, x0
fcvt.l.d x19, f17, rtz
csrrs x17, fflags, x0
fround.s f13, f17, rdn
csrrs x20, fflags, x0
fmax.s f16, f13, f14
csrrs x18, fflags, x0
remu x15, x17, x17
fsgnjx.s f14, f18, f18
csrrs x16, fflags, x0
sext.b x13, x14
sub x19, x14, x20
li x8, 2415919063
amominu.d.aqrl x13, x18, (x8)
fmul.d f20, f20, f13, rtz
csrrs x13, fflags, x0
bext x13, x16, x16
fleq.s x16, f15, f15
csrrs x13, fflags, x0
fsgnjx.d f19, f17, f18
csrrs x16, fflags, x0
slliw x16, x19, 22
fclass.s x15, f20
csrrs x17, fflags, x0
li x12, 2415919055
c.sw x15, 4(x12)
mulhsu x15, x16, x18
mul x15, x16, x18
fcvtmod.w.d x16, f16, rtz
csrrs x18, fflags, x0
remu x20, x15, x20
li x9, 2415919056
amomin.w.rl x18, x13, (x9)
fcvt.d.w f20, x17
csrrs x14, fflags, x0
c.addw x14, x14
li x19, 1107364052
csrrc x16, dcsr, x19
fli.s f19, inf
csrrs x18, fflags, x0
fadd.s f17, f16, f17, rup
csrrs x13, fflags, x0
fmadd.d f13, f19, f15, f16, dyn
csrrs x18, fflags, x0
sub x20, x14, x13
fmsub.d f16, f15, f19, f16, rne
csrrs x13, fflags, x0
li x11, 2415919050
lhu x20, 15(x11)
li x8, 2415919040
sb x20, 13(x8)
fmv.d.x f17, x17
csrrs x16, fflags, x0
slti x16, x18, -1472
flt.s x18, f18, f20
csrrs x20, fflags, x0
fence.i
li x12, 2415919048
fsw f16, 6(x12)
csrrs x13, fflags, x0
li x11, 2415919068
amoand.d.aq x13, x15, (x11)
c.lui x19, 0x12
min x18, x15, x17
fsgnj.d f15, f14, f16
csrrs x20, fflags, x0
addiw x13, x13, 76
c.sub x14, x13
addi x13, x15, 1067
addw x16, x20, x16
li x8, 2415919060
fld f20, 16(x8)
csrrs x18, fflags, x0
fence.i
or x14, x17, x19
fle.d x13, f16, f18
csrrs x18, fflags, x0
fcvt.w.d x14, f17, rup
csrrs x13, fflags, x0
fcvt.l.d x16, f18, rdn
csrrs x14, fflags, x0
li x8, 2415919046
amoadd.d x13, x20, (x8)
fence.i
fle.d x16, f15, f17
csrrs x14, fflags, x0
li x10, 2415919035
amoadd.w.rl x16, x14, (x10)
c.mv x17, x16
fence.tso
fmv.d.x f19, x13
csrrs x20, fflags, x0
slliw x14, x19, 28
li x2, 2415919043
c.sdsp x19, 16(sp)
ctzw x19, x14
binv x13, x17, x17
fli.s f15, min
csrrs x16, fflags, x0
sh1add.uw x20, x14, x14
remu x19, x18, x20
bseti x20, x16, 17
fcvt.d.wu f17, x13
csrrs x14, fflags, x0
maxu x19, x20, x19
fmv.d.x f20, x16
csrrs x15, fflags, x0
fmv.w.x f19, x17
csrrs x18, fflags, x0
li x9, 2415919052
lbu x14, 15(x9)
fround.s f19, f18, dyn
csrrs x14, fflags, x0
fsgnjn.d f15, f14, f18
csrrs x15, fflags, x0
fsqrt.d f19, f16, dyn
csrrs x18, fflags, x0
li x9, 2415919065
fld f18, 7(x9)
csrrs x19, fflags, x0
max x19, x13, x16
slti x16, x16, -564
min x16, x14, x17
clz x15, x13
fmaxm.d f16, f16, f18
csrrs x14, fflags, x0
li x10, 2415919072
lbu x14, 12(x10)
divu x16, x19, x18
li x11, 2415919041
amomaxu.d.aq x18, x13, (x11)
sll x14, x14, x20
li x11, 2415919051
c.ld x13, 16(x11)
sh1add.uw x18, x14, x17
fcvt.s.d f13, f15, dyn
csrrs x17, fflags, x0
fcvt.d.s f13, f18
csrrs x19, fflags, x0
fcvt.s.d f17, f20, rdn
csrrs x16, fflags, x0
feq.s x19, f16, f15
csrrs x17, fflags, x0
fround.d f14, f15, rdn
csrrs x14, fflags, x0
fence.i
maxu x19, x18, x15
c.mv x15, x19
cpop x14, x16
fsqrt.s f16, f18, rtz
csrrs x18, fflags, x0
fnmadd.d f17, f18, f14, f19, rup
csrrs x13, fflags, x0
fsgnjn.d f14, f14, f16
csrrs x19, fflags, x0
fence w, o
fdiv.d f16, f15, f18, dyn
csrrs x14, fflags, x0
froundnx.d f15, f17, dyn
csrrs x19, fflags, x0
fsgnjx.s f18, f14, f16
csrrs x19, fflags, x0
fle.d x15, f20, f20
csrrs x18, fflags, x0
ctz x20, x20
fsgnjn.s f20, f13, f18
csrrs x15, fflags, x0
c.addw x14, x14
minu x18, x17, x16
fsqrt.s f13, f17, dyn
csrrs x14, fflags, x0
li x2, 2415919040
c.lwsp x20, 16(sp)
li x9, 2415919071
ld x15, 8(x9)
srlw x14, x14, x13
fmsub.s f16, f16, f18, f14, rdn
csrrs x17, fflags, x0
sext.h x18, x20
fnmsub.d f20, f20, f18, f15, rup
csrrs x17, fflags, x0
fmul.d f19, f20, f20, dyn
csrrs x17, fflags, x0
li x11, 2415919062
amomaxu.d.aqrl x16, x17, (x11)
fcvt.l.d x19, f20, dyn
csrrs x20, fflags, x0
froundnx.d f13, f19, rdn
csrrs x18, fflags, x0
c.srli x15, 53
c.addi x18, 21
fsgnjn.d f18, f13, f15
csrrs x13, fflags, x0
ori x20, x15, 1337
li x11, 2415919072
amoor.d.aq x19, x14, (x11)
addw x19, x15, x15
li x12, 2415919061
amoswap.d.aqrl x18, x15, (x12)
lui x16, 200704
c.xor x15, x13
li x11, 2415919062
sh x16, 3(x11)
c.lui x14, 0xfffee
froundnx.s f20, f19, dyn
csrrs x20, fflags, x0
srli x20, x19, 32
slli.uw x18, x15, 3
li x9, 2415919072
amomin.w x13, x18, (x9)
sh2add x18, x13, x18
fcvt.s.wu f20, x20, dyn
csrrs x18, fflags, x0
slti x15, x20, 833
c.add x19, x13
sra x19, x17, x20
fcvt.s.l f20, x17, dyn
csrrs x19, fflags, x0
li x12, 2415919041
lbu x19, 16(x12)
li x10, 2415919044
amomax.w.aq x16, x20, (x10)
bexti x14, x18, 48
sll x14, x16, x13
csrrwi x14, time, 22
fence.i
fround.s f19, f20, dyn
csrrs x19, fflags, x0
fmadd.d f17, f18, f13, f18, rtz
csrrs x15, fflags, x0
fence.i
c.and x13, x13
feq.s x15, f14, f13
csrrs x20, fflags, x0
fnmadd.s f13, f16, f15, f19, dyn
csrrs x19, fflags, x0
fcvt.wu.d x14, f16, rmm
csrrs x18, fflags, x0
bseti x18, x15, 27
fnmsub.d f20, f18, f19, f16, dyn
csrrs x14, fflags, x0
addi x14, x19, 694
sh2add x18, x13, x20
c.and x13, x14
minu x17, x18, x15
li x10, 2415919058
amomaxu.d x16, x19, (x10)
c.or x15, x14
li x12, 2415919055
c.sd x15, 16(x12)
li x10, 2415919034
sd x14, 3(x10)
fcvt.s.wu f19, x15, dyn
csrrs x19, fflags, x0
fcvt.s.wu f19, x15, rup
csrrs x13, fflags, x0
srl x13, x13, x20
c.subw x14, x14
mulhu x13, x17, x20
li x11, 2415919034
lhu x19, 8(x11)
fmaxm.s f13, f20, f20
csrrs x14, fflags, x0
li x12, 2415919033
lbu x18, 4(x12)
ctzw x14, x15
and x13, x18, x13
sltu x17, x15, x19
froundnx.s f16, f13, rup
csrrs x13, fflags, x0
lui x13, 389120
li x20, 6092237010614429399
csrrc x17, mtval2, x20
c.srli x14, 37
li x8, 2415919070
amoor.w.aqrl x18, x13, (x8)
c.add x20, x14
fmul.s f20, f20, f17, dyn
csrrs x18, fflags, x0
li x8, 2415919070
fsd f13, 6(x8)
csrrs x14, fflags, x0
fli.s f15, 0.625
csrrs x17, fflags, x0
li x10, 2415919072
amomaxu.d x15, x20, (x10)
addw x16, x19, x19
slt x15, x15, x20
fleq.s x15, f17, f20
csrrs x16, fflags, x0
sh1add x15, x16, x18
fnmadd.s f18, f14, f13, f18, rdn
csrrs x14, fflags, x0
li x12, 2415919063
fsw f18, 1(x12)
csrrs x18, fflags, x0
fsgnjx.s f16, f15, f19
csrrs x16, fflags, x0
fmadd.d f15, f16, f13, f18, rup
csrrs x18, fflags, x0
fmin.d f13, f16, f16
csrrs x16, fflags, x0
srliw x19, x19, 18
c.and x15, x15
feq.d x13, f18, f18
csrrs x13, fflags, x0
divuw x16, x16, x16
fmin.s f20, f20, f20
csrrs x18, fflags, x0
li x8, 2415919062
amoor.w.aqrl x14, x15, (x8)
fadd.d f15, f16, f19, rtz
csrrs x16, fflags, x0
fsub.s f14, f15, f19, dyn
csrrs x16, fflags, x0
sh2add x17, x14, x20
li x11, 2415919036
sh x20, 10(x11)
li x8, 2415919064
sw x13, 13(x8)
fcvt.d.l f16, x18, dyn
csrrs x15, fflags, x0
srlw x13, x13, x16
mul x19, x16, x16
li x9, 2415919044
sw x14, 15(x9)
c.add x15, x13
bseti x20, x18, 53
fcvtmod.w.d x19, f17, rtz
csrrs x17, fflags, x0
xor x16, x15, x13
li x12, 2415919055
amomaxu.d.rl x20, x14, (x12)
li x2, 2415919058
c.sdsp x15, 16(sp)
divw x16, x17, x16
fmsub.s f13, f14, f14, f18, rup
csrrs x16, fflags, x0
fcvt.lu.s x13, f13, rtz
csrrs x15, fflags, x0
slliw x16, x18, 2
li x10, 2415919038
amoxor.d.aqrl x18, x14, (x10)
srai x19, x14, 44
fsgnjx.s f16, f19, f15
csrrs x16, fflags, x0
fmin.d f13, f13, f14
csrrs x13, fflags, x0
slliw x15, x14, 23
fsgnjx.s f17, f13, f16
csrrs x16, fflags, x0
mul x13, x16, x15
c.add x18, x15
fmv.d.x f18, x20
csrrs x15, fflags, x0
bexti x16, x15, 16
sext.b x14, x15
feq.s x16, f20, f13
csrrs x13, fflags, x0
c.andi x13, 7
fltq.s x15, f16, f13
csrrs x20, fflags, x0
fcvt.s.l f13, x13, rne
csrrs x13, fflags, x0
c.subw x13, x13
fmadd.d f19, f18, f17, f16, rmm
csrrs x20, fflags, x0
li x11, 2415919064
amoadd.d.aqrl x13, x14, (x11)
li x8, 2415919050
amomax.d.rl x17, x16, (x8)
fsgnj.d f14, f15, f15
csrrs x17, fflags, x0
froundnx.s f14, f14, dyn
csrrs x18, fflags, x0
fcvt.w.s x15, f15, rtz
csrrs x20, fflags, x0
bexti x13, x13, 10
fcvt.lu.s x19, f18, dyn
csrrs x17, fflags, x0
sh1add x16, x20, x18
fence.tso
li x9, 2415919050
lh x13, 5(x9)
c.addw x13, x14
bset x13, x16, x13
fdiv.d f19, f16, f18, rtz
csrrs x13, fflags, x0
mulhu x19, x13, x19
fsub.s f16, f18, f13, dyn
csrrs x19, fflags, x0
fsqrt.d f16, f16, rtz
csrrs x14, fflags, x0
rem x20, x20, x20
slt x17, x16, x18
li x10, 2415919034
lhu x14, 6(x10)
fadd.s f19, f18, f17, dyn
csrrs x14, fflags, x0
slli.uw x13, x13, 9
cpop x20, x16
fround.d f13, f14, rmm
csrrs x18, fflags, x0
c.ebreak
sext.b x20, x16
cpopw x16, x20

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