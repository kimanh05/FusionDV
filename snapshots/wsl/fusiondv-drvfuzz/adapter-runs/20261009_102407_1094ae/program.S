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
li x13, 0x3c7feb129180d043
li x14, 0x5e16464cda2ed5c5
li x15, 0xdb4cf9ad3ac495f6
li x16, 0xb0b8c831758885f3
li x17, 0xa6818c02019ff2a
li x18, 0xa6fea92411a5cf1
li x19, 0x175bde5d82fd8fc3
li x20, 0xed3217e279302fd7
li x8, 0x1ec5df6af27c8a78
fmv.d.x f13, x8
li x8, 0x12a130b0eb75fe9e
fmv.d.x f14, x8
li x8, 0x8d97d0cfd3dddb05
fmv.d.x f15, x8
li x8, 0xd287f87a897f0f81
fmv.d.x f16, x8
li x8, 0xb0a2e8780683f9bb
fmv.d.x f17, x8
li x8, 0x636c252f771ebbe9
fmv.d.x f18, x8
li x8, 0x2fcf0b414d506d68
fmv.d.x f19, x8
li x8, 0xf8f9822a1ad4d112
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a742a9501dc7916
sd x10, 0(x9)
li x10, 0x50da47ca415946ec
sd x10, 8(x9)
li x10, 0xf65bedd6bd58d3f5
sd x10, 16(x9)
li x10, 0x33f5bc7b356ed180
sd x10, 24(x9)
li x10, 0x35ef2af2a5faa6c8
sd x10, 32(x9)
li x10, 0xbc33d68f389fb48d
sd x10, 40(x9)
li x10, 0x31e1597bf8c68aaa
sd x10, 48(x9)
li x10, 0xbe251acc58f38e21
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmax.d f17, f19, f20
csrrs x17, fflags, x0
c.nop
add x18, x15, x19
remu x14, x19, x18
sraw x14, x17, x18
rem x14, x17, x18
srl x18, x20, x16
xor x20, x14, x15
binv x15, x14, x19
fence iow, io
fence.i
fdiv.s f15, f15, f13, dyn
csrrs x15, fflags, x0
addi x13, x20, -606
fcvt.d.l f17, x18, dyn
csrrs x18, fflags, x0
ctz x13, x18
fdiv.s f15, f15, f20, rmm
csrrs x14, fflags, x0
fsgnjx.d f20, f13, f19
csrrs x13, fflags, x0
sh2add.uw x16, x15, x19
clz x17, x20
li x11, 2415919072
amoand.w.aq x15, x17, (x11)
fsgnjx.d f17, f15, f17
csrrs x18, fflags, x0
and x19, x18, x15
fmin.d f13, f15, f19
csrrs x18, fflags, x0
li x12, 2415919038
sb x17, 8(x12)
slti x16, x15, -93
fsgnj.d f17, f15, f14
csrrs x13, fflags, x0
min x19, x17, x18
fsgnjx.s f15, f18, f20
csrrs x13, fflags, x0
fmaxm.s f14, f13, f16
csrrs x16, fflags, x0
fmul.s f15, f18, f20, rtz
csrrs x13, fflags, x0
fcvt.d.l f17, x14, dyn
csrrs x19, fflags, x0
csrrwi x18, mtval, 15
srai x15, x16, 43
mulw x13, x18, x19
maxu x20, x16, x16
ori x18, x15, 510
li x9, 2415919038
amomaxu.d.rl x17, x19, (x9)
fcvt.l.s x19, f19, dyn
csrrs x15, fflags, x0
fsgnj.d f17, f15, f18
csrrs x14, fflags, x0
li x19, -2999366257198248192
csrrs x17, dpc, x19
froundnx.d f19, f19, rne
csrrs x18, fflags, x0
fle.d x13, f14, f19
csrrs x18, fflags, x0
fcvt.l.d x14, f17, rtz
csrrs x18, fflags, x0
c.srai x14, 22
li x12, 2415919056
sh x14, 11(x12)
fsgnj.d f17, f16, f14
csrrs x16, fflags, x0
xori x17, x13, 418
xori x15, x19, -1333
cpopw x20, x14
c.li x20, 29
c.subw x13, x14
min x20, x13, x19
mulh x16, x17, x15
fsub.d f20, f14, f13, rup
csrrs x14, fflags, x0
sltiu x20, x16, 1659
minu x18, x16, x16
fnmadd.d f13, f16, f14, f16, dyn
csrrs x13, fflags, x0
addiw x19, x19, -149
fence.i
flt.s x13, f19, f14
csrrs x18, fflags, x0
li x8, 2415919054
amomin.d.rl x18, x14, (x8)
li x9, 2415919041
c.lw x15, 16(x9)
srliw x18, x13, 10
fcvt.s.l f13, x13, rne
csrrs x16, fflags, x0
fcvt.d.l f17, x16, dyn
csrrs x15, fflags, x0
li x11, 2415919052
lb x16, 13(x11)
slt x18, x13, x19
fcvt.l.s x13, f14, rmm
csrrs x17, fflags, x0
remuw x15, x15, x18
fmsub.s f20, f18, f19, f16, rne
csrrs x15, fflags, x0
fmv.x.w x19, f16
csrrs x20, fflags, x0
fsub.s f14, f16, f13, rup
csrrs x18, fflags, x0
c.addiw x19, 27
mulh x19, x15, x15
sh3add x20, x15, x19
cpop x19, x17
froundnx.d f14, f20, dyn
csrrs x17, fflags, x0
fcvt.s.wu f14, x13, rdn
csrrs x19, fflags, x0
fnmsub.d f15, f14, f14, f16, dyn
csrrs x17, fflags, x0
bset x15, x19, x15
fsqrt.d f17, f20, rtz
csrrs x15, fflags, x0
li x12, 2415919071
c.sw x14, 0(x12)
fround.s f17, f14, rup
csrrs x15, fflags, x0
minu x19, x15, x13
li x2, 2415919059
c.swsp x20, 4(sp)
subw x17, x17, x14
fdiv.s f15, f16, f20, rtz
csrrs x18, fflags, x0
fleq.s x16, f16, f18
csrrs x13, fflags, x0
srli x16, x16, 42
mulhu x16, x18, x14
srai x13, x13, 4
li x8, 2415919053
c.sd x15, 16(x8)
li x8, 2415919043
fld f20, 0(x8)
csrrs x16, fflags, x0
fcvt.s.wu f14, x20, dyn
csrrs x17, fflags, x0
flt.d x20, f14, f17
csrrs x16, fflags, x0
li x10, 2415919050
lwu x15, 3(x10)
fence.tso
fcvt.l.d x14, f13, rtz
csrrs x15, fflags, x0
fcvt.l.s x18, f18, rmm
csrrs x14, fflags, x0
add x14, x19, x15
li x11, 2415919039
c.lw x15, 12(x11)
fcvt.w.d x14, f20, dyn
csrrs x18, fflags, x0
fsgnjx.d f19, f20, f20
csrrs x19, fflags, x0
fcvtmod.w.d x18, f19, rtz
csrrs x18, fflags, x0
sraiw x14, x15, 20
fmadd.s f13, f20, f17, f18, rmm
csrrs x18, fflags, x0
min x20, x19, x15
c.addi x14, 4
li x9, 2415919039
amoswap.d x15, x18, (x9)
remuw x16, x20, x13
fcvt.s.w f20, x20, rne
csrrs x17, fflags, x0
bext x17, x18, x18
ctz x15, x16
bseti x17, x13, 33
li x12, 2415919072
amoadd.w.aq x19, x15, (x12)
c.addw x15, x15
flt.s x15, f18, f14
csrrs x18, fflags, x0
mulw x18, x18, x13
fence.i
fnmsub.d f15, f20, f19, f15, dyn
csrrs x20, fflags, x0
li x8, 2415919068
lbu x14, 1(x8)
li x2, 2415919041
c.ldsp x14, 8(sp)
addiw x17, x17, 191
andi x20, x19, 1875
binv x14, x16, x20
li x11, 2415919066
lh x19, 5(x11)
divw x17, x20, x18
fcvtmod.w.d x15, f20, rtz
csrrs x18, fflags, x0
fltq.d x17, f19, f19
csrrs x14, fflags, x0
max x17, x16, x16
li x9, 2415919060
c.sd x15, 0(x9)
addw x17, x17, x19
bclr x19, x14, x19
srl x13, x13, x15
fsqrt.s f13, f15, rdn
csrrs x17, fflags, x0
li x9, 2415919043
amoadd.w.rl x13, x16, (x9)
feq.d x13, f18, f16
csrrs x18, fflags, x0
fmaxm.s f17, f16, f14
csrrs x16, fflags, x0
li x11, 2415919058
amoand.w.aq x15, x19, (x11)
fadd.d f16, f19, f18, dyn
csrrs x20, fflags, x0
c.subw x13, x13
fclass.s x19, f13
csrrs x15, fflags, x0
fcvt.lu.s x17, f20, rne
csrrs x16, fflags, x0
mulh x17, x13, x20
fcvt.d.l f13, x13, dyn
csrrs x20, fflags, x0
flt.d x14, f19, f14
csrrs x19, fflags, x0
c.srai x14, 60
sext.h x18, x18
c.li x13, 18
li x8, 2415919054
amomaxu.w.rl x15, x15, (x8)
li x8, 2415919047
amoor.w x15, x16, (x8)
mul x17, x20, x14
mulh x17, x13, x17
li x10, 2415919052
amomin.d x14, x20, (x10)
fmul.s f17, f20, f15, dyn
csrrs x13, fflags, x0
fcvt.d.lu f14, x14, rtz
csrrs x14, fflags, x0
lui x18, 385024
flt.d x20, f19, f16
csrrs x17, fflags, x0
fence.i
li x11, 2415919034
lw x13, 13(x11)
c.subw x13, x14
fsqrt.d f13, f17, rtz
csrrs x13, fflags, x0
fcvt.d.w f13, x19
csrrs x19, fflags, x0
fence.i
fence ior, irw
fcvt.wu.d x14, f16, dyn
csrrs x17, fflags, x0
li x8, 2415919036
amoadd.d.rl x19, x18, (x8)
remu x19, x15, x18
fsgnjx.s f13, f14, f13
csrrs x19, fflags, x0
clzw x20, x17
fsgnj.s f17, f16, f16
csrrs x19, fflags, x0
min x17, x15, x20
fsgnjn.s f19, f20, f15
csrrs x18, fflags, x0
li x9, 2415919047
sb x14, 2(x9)
li x8, 2415919058
amoadd.d x16, x14, (x8)
slliw x19, x18, 13
remuw x18, x20, x18
or x13, x19, x15
fle.s x18, f15, f16
csrrs x18, fflags, x0
fmin.s f18, f18, f15
csrrs x13, fflags, x0
li x12, 2415919061
amoxor.d x20, x15, (x12)
fadd.d f14, f20, f17, rmm
csrrs x16, fflags, x0
fmsub.s f15, f20, f16, f15, rtz
csrrs x16, fflags, x0
li x11, 2415919050
lh x15, 0(x11)
fnmadd.d f18, f15, f17, f20, rtz
csrrs x20, fflags, x0
fcvtmod.w.d x18, f20, rtz
csrrs x18, fflags, x0
li x9, 2415919040
lb x18, 9(x9)
flt.d x16, f19, f20
csrrs x18, fflags, x0
c.li x17, -26
fle.d x20, f17, f13
csrrs x20, fflags, x0
andi x13, x20, 1854
c.sub x15, x14
li x11, 2415919064
amoadd.d x15, x17, (x11)
fence.i
c.srai x14, 15
flt.d x14, f17, f13
csrrs x15, fflags, x0
flt.d x20, f14, f14
csrrs x20, fflags, x0
fnmadd.s f19, f20, f16, f15, dyn
csrrs x13, fflags, x0
fminm.s f17, f13, f15
csrrs x17, fflags, x0
fdiv.s f14, f15, f13, dyn
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x11, 2415919054
amoxor.d.aqrl x19, x19, (x11)
fmsub.s f14, f16, f15, f20, rne
csrrs x20, fflags, x0
li x11, 2415919039
amoand.d.aq x18, x19, (x11)
sraw x19, x17, x16
srai x20, x15, 22
csrrsi x14, time, 10
slt x17, x20, x14
andi x19, x14, -1077
li x2, 2415919041
c.lwsp x18, 0(sp)
div x13, x14, x14
fle.s x18, f20, f19
csrrs x18, fflags, x0
fence.i
li x9, 2415919055
lb x20, 0(x9)
fcvt.w.s x14, f14, rne
csrrs x19, fflags, x0
sll x17, x15, x15
slt x19, x13, x16
fmul.d f17, f13, f16, rtz
csrrs x20, fflags, x0
li x10, 2415919071
fsd f15, 15(x10)
csrrs x19, fflags, x0
fmaxm.s f15, f16, f15
csrrs x16, fflags, x0
feq.s x18, f13, f17
csrrs x16, fflags, x0
li x10, 2415919068
lhu x18, 9(x10)
sh3add.uw x15, x16, x17
fminm.s f20, f18, f15
csrrs x15, fflags, x0
fclass.d x16, f14
csrrs x15, fflags, x0
fltq.d x16, f20, f13
csrrs x14, fflags, x0
fence.i
fcvtmod.w.d x19, f17, rtz
csrrs x17, fflags, x0
li x12, 2415919065
amomin.w.aq x20, x18, (x12)
bset x15, x18, x13
li x10, 2415919036
flw f17, 12(x10)
csrrs x15, fflags, x0
sra x18, x20, x14
fcvt.s.d f14, f18, dyn
csrrs x19, fflags, x0
c.lui x14, 0x1
sh3add.uw x14, x19, x19
li x11, 2415919052
amoor.d.rl x13, x18, (x11)
li x12, 2415919071
amominu.d x19, x16, (x12)
li x9, 2415919072
amomax.w.rl x19, x14, (x9)
fminm.d f17, f13, f19
csrrs x15, fflags, x0
li x12, 2415919038
amoand.d x17, x14, (x12)
c.sub x15, x13
li x11, 2415919068
lhu x16, 0(x11)
slti x14, x18, 269
divu x13, x13, x20
li x10, 2415919068
lhu x18, 12(x10)
fsub.d f19, f20, f20, rup
csrrs x15, fflags, x0
fence.i
mul x15, x18, x13
li x9, 2415919033
lwu x18, 1(x9)
fsqrt.d f14, f13, dyn
csrrs x15, fflags, x0
fsgnjx.d f17, f13, f20
csrrs x17, fflags, x0
li x12, 2415919057
amoadd.w.aq x17, x13, (x12)
sh2add x18, x16, x13
fmv.x.d x13, f14
csrrs x14, fflags, x0
bexti x20, x17, 38
remw x13, x15, x19
c.addi x16, -19
li x9, 2415919058
amoor.w x17, x14, (x9)
bclr x18, x19, x20
li x9, 2415919034
amoadd.d.aqrl x15, x17, (x9)
fmv.w.x f20, x14
csrrs x18, fflags, x0
li x11, 2415919068
c.ld x13, 8(x11)
li x2, 2415919062
c.ldsp x16, 16(sp)
srliw x17, x19, 0
fsgnjn.s f17, f16, f18
csrrs x17, fflags, x0
li x2, 2415919039
c.lwsp x20, 16(sp)
li x9, 2415919057
amoor.d x20, x18, (x9)
fmin.s f20, f19, f15
csrrs x20, fflags, x0
li x8, 2415919042
amoand.w.rl x19, x19, (x8)
fmadd.s f18, f18, f16, f20, rup
csrrs x16, fflags, x0
li x8, 2415919044
amoxor.w.rl x13, x15, (x8)
fcvt.lu.s x20, f20, rtz
csrrs x13, fflags, x0
li x10, 2415919067
amoxor.w.aq x20, x20, (x10)
li x9, 2415919045
amoand.w.aq x18, x13, (x9)
sh1add.uw x13, x19, x13
srli x20, x16, 60
c.srai x14, 23
c.sub x14, x13
slli.uw x15, x14, 25
li x9, 2415919052
amominu.w.aq x18, x19, (x9)
fsgnjx.s f20, f13, f14
csrrs x14, fflags, x0
fcvt.s.lu f14, x19, rmm
csrrs x16, fflags, x0
fadd.d f15, f20, f20, rmm
csrrs x20, fflags, x0
li x12, 2415919059
c.sw x13, 4(x12)
sraw x14, x20, x20
li x9, 2415919060
fld f13, 1(x9)
csrrs x16, fflags, x0
sra x15, x13, x16
binvi x16, x13, 28
fcvtmod.w.d x16, f16, rtz
csrrs x17, fflags, x0
li x11, 2415919041
ld x19, 0(x11)
li x12, 2415919068
fsw f14, 1(x12)
csrrs x14, fflags, x0
mulhsu x14, x16, x20
li x12, 2415919061
sw x16, 1(x12)
c.add x17, x16
li x17, 13
csrrs x17, fflags, x17
slliw x19, x17, 5
li x10, 2415919045
amomaxu.d.aqrl x20, x20, (x10)
fmv.d.x f13, x15
csrrs x20, fflags, x0
li x8, 2415919071
sd x20, 12(x8)
fsgnj.s f14, f16, f19
csrrs x20, fflags, x0
sra x18, x14, x17
fmadd.d f17, f18, f18, f16, dyn
csrrs x17, fflags, x0
li x8, 2415919059
sw x13, 14(x8)
fnmadd.s f20, f16, f15, f13, dyn
csrrs x18, fflags, x0
mul x13, x16, x14
c.sub x13, x15
and x14, x13, x19
sraw x16, x13, x17
fli.d f15, inf
csrrs x18, fflags, x0
add.uw x20, x13, x15
xor x17, x20, x15
sh2add x14, x18, x20
and x15, x20, x20
fsqrt.d f18, f14, dyn
csrrs x18, fflags, x0
sext.h x15, x20
c.addw x13, x15
fnmadd.s f16, f15, f18, f18, dyn
csrrs x19, fflags, x0
fltq.d x14, f20, f19
csrrs x14, fflags, x0
li x12, 2415919053
amomax.d x13, x16, (x12)
fcvt.d.wu f15, x13
csrrs x13, fflags, x0
csrrci x20, cycle, 30
fadd.s f18, f19, f14, rdn
csrrs x19, fflags, x0
cpop x14, x14
li x11, 2415919039
lhu x16, 9(x11)
fmv.w.x f20, x16
csrrs x20, fflags, x0
fmsub.s f15, f19, f13, f17, dyn
csrrs x20, fflags, x0
fsqrt.d f14, f20, dyn
csrrs x19, fflags, x0
clzw x20, x20
fsqrt.d f19, f17, rtz
csrrs x20, fflags, x0
li x2, 2415919048
c.swsp x17, 4(sp)
mulw x16, x19, x17
li x8, 2415919037
amoadd.d.rl x17, x17, (x8)
c.xor x15, x15
fle.d x18, f16, f19
csrrs x13, fflags, x0
li x2, 2415919066
c.ldsp x17, 0(sp)
mulhu x17, x13, x19
div x14, x18, x17
binv x16, x13, x16
fnmadd.d f13, f15, f14, f13, rmm
csrrs x13, fflags, x0
fcvt.lu.d x19, f19, rne
csrrs x13, fflags, x0
clzw x13, x16
fmul.s f20, f14, f13, rup
csrrs x17, fflags, x0
minu x16, x13, x19
sext.b x19, x15
binv x16, x20, x13
fcvt.s.wu f17, x18, dyn
csrrs x13, fflags, x0
fmv.d.x f17, x18
csrrs x19, fflags, x0
fmul.s f19, f20, f19, dyn
csrrs x14, fflags, x0
divu x17, x18, x17
fence io, w
add.uw x14, x13, x15
li x8, 2415919055
amoswap.w.aq x13, x20, (x8)
fmv.w.x f19, x14
csrrs x17, fflags, x0
fmul.d f19, f20, f16, rmm
csrrs x19, fflags, x0
remuw x20, x18, x17
li x10, 2415919051
fsw f16, 7(x10)
csrrs x20, fflags, x0
fround.d f19, f14, dyn
csrrs x13, fflags, x0
sh1add.uw x16, x15, x18
feq.d x13, f19, f17
csrrs x16, fflags, x0
c.andi x13, 0
fmul.d f20, f20, f18, dyn
csrrs x16, fflags, x0
bset x20, x14, x15
fence.i
bset x18, x16, x15
fsgnjx.s f13, f15, f13
csrrs x13, fflags, x0
fnmadd.d f15, f13, f19, f19, dyn
csrrs x16, fflags, x0
c.subw x14, x13
fleq.d x16, f13, f13
csrrs x15, fflags, x0
ori x15, x17, 1469
sraw x13, x20, x20
c.or x14, x15
fmaxm.d f17, f15, f14
csrrs x17, fflags, x0
fadd.d f16, f16, f19, rne
csrrs x18, fflags, x0
fmadd.d f19, f15, f17, f15, dyn
csrrs x17, fflags, x0
andi x14, x18, -1959
fcvt.d.wu f18, x19
csrrs x19, fflags, x0
bseti x14, x15, 56
fadd.s f15, f15, f19, dyn
csrrs x20, fflags, x0
c.addiw x19, 2
fmax.s f19, f13, f13
csrrs x20, fflags, x0
c.add x15, x18
divuw x17, x14, x19
fmv.x.w x15, f13
csrrs x17, fflags, x0
flt.d x20, f19, f19
csrrs x15, fflags, x0
fle.d x15, f14, f15
csrrs x20, fflags, x0
sh3add.uw x20, x15, x14
c.addi x15, -19
feq.s x13, f14, f17
csrrs x18, fflags, x0
cpopw x14, x14
li x9, 2415919056
amoxor.d x20, x17, (x9)
ctz x13, x20
zext.h x20, x15
sltu x15, x15, x18
srliw x15, x20, 28
fcvt.d.lu f18, x13, dyn
csrrs x14, fflags, x0
slt x19, x15, x19
zext.h x17, x14
clz x17, x14
li x2, 2415919038
c.ldsp x13, 8(sp)
fminm.s f20, f19, f18
csrrs x14, fflags, x0
c.srli x15, 26
slti x16, x14, -1918
c.andi x14, -29
fmaxm.d f19, f20, f17
csrrs x20, fflags, x0
fcvt.w.d x19, f14, dyn
csrrs x13, fflags, x0
min x18, x19, x13
slli.uw x19, x16, 48
c.andi x15, -32
fcvt.lu.s x19, f18, dyn
csrrs x18, fflags, x0
li x12, 2415919036
fsw f15, 5(x12)
csrrs x14, fflags, x0
fmadd.d f13, f13, f14, f17, dyn
csrrs x14, fflags, x0
sraiw x16, x14, 24
fclass.d x15, f13
csrrs x17, fflags, x0
cpopw x18, x16
li x9, 2415919054
amominu.d x18, x13, (x9)
sltiu x14, x14, -1938
fround.d f17, f14, rmm
csrrs x16, fflags, x0
fence.i
srliw x19, x20, 22
fcvt.d.w f17, x17
csrrs x15, fflags, x0
fnmadd.s f17, f17, f20, f16, rmm
csrrs x14, fflags, x0
li x2, 2415919038
c.lwsp x18, 4(sp)
fmax.d f20, f19, f17
csrrs x15, fflags, x0
fence.tso
c.add x18, x17
fcvt.d.l f14, x20, rup
csrrs x16, fflags, x0
fltq.d x14, f19, f16
csrrs x17, fflags, x0
fsgnjx.d f19, f15, f16
csrrs x13, fflags, x0
zext.h x19, x18
bset x15, x20, x19
orc.b x17, x18
remuw x13, x19, x17
addi x19, x18, -96
orc.b x13, x14
c.lui x14, 0x12
li x15, 3593975256867038076
csrrc x16, dpc, x15
fmv.w.x f16, x16
csrrs x15, fflags, x0
div x20, x18, x18
fmv.x.w x13, f15
csrrs x18, fflags, x0
fcvt.s.w f16, x20, rne
csrrs x14, fflags, x0
fcvt.l.d x16, f18, rup
csrrs x14, fflags, x0
mulhu x15, x16, x14
li x12, 2415919070
lhu x19, 7(x12)
fsgnj.d f19, f18, f13
csrrs x20, fflags, x0
li x9, 2415919056
fsw f15, 12(x9)
csrrs x16, fflags, x0
fmv.w.x f17, x19
csrrs x13, fflags, x0
zext.h x17, x15
or x18, x18, x17
sltu x13, x17, x14
slti x14, x13, -926
or x13, x19, x20
srliw x16, x20, 14
min x20, x15, x16
fence.i
bset x15, x17, x20
fmaxm.s f14, f17, f15
csrrs x13, fflags, x0
fnmsub.s f13, f19, f18, f20, dyn
csrrs x19, fflags, x0
fsgnjn.d f20, f19, f14
csrrs x19, fflags, x0
c.srai x15, 21
fsgnjn.d f19, f18, f18
csrrs x13, fflags, x0
slli.uw x17, x15, 10
sll x16, x18, x18
addiw x18, x16, 526
fcvt.w.s x14, f14, rup
csrrs x18, fflags, x0
fle.d x16, f15, f20
csrrs x15, fflags, x0
fnmadd.s f15, f20, f17, f19, rdn
csrrs x14, fflags, x0
fle.s x13, f19, f18
csrrs x17, fflags, x0
srliw x14, x13, 24
fle.s x14, f16, f17
csrrs x18, fflags, x0
fmaxm.s f18, f20, f18
csrrs x19, fflags, x0
fmin.s f16, f18, f18
csrrs x19, fflags, x0
c.ebreak
li x10, 2415919052
amoadd.w.aq x14, x15, (x10)
fcvt.s.w f15, x17, rmm
csrrs x20, fflags, x0
fli.d f15, 1.0
csrrs x18, fflags, x0
addw x19, x18, x20
fsgnjn.d f20, f20, f14
csrrs x18, fflags, x0
c.addi16sp sp, 16
fmadd.s f18, f19, f20, f18, dyn
csrrs x15, fflags, x0
li x9, 2415919045
sw x14, 11(x9)
bclri x13, x19, 52
andi x14, x13, 330
c.andi x14, 30
fsqrt.d f16, f13, dyn
csrrs x13, fflags, x0
fence.i
fcvt.s.w f17, x15, dyn
csrrs x14, fflags, x0
c.slli x16, 35
c.mv x13, x14
c.addw x14, x14
fence.i
clz x18, x14
bclri x13, x20, 7
li x11, 2415919041
amoadd.w x17, x16, (x11)
sraw x18, x15, x14
srl x16, x15, x18
fmv.d.x f19, x16
csrrs x16, fflags, x0
li x11, 2415919041
amoor.d x15, x16, (x11)
addiw x16, x13, 13
fnmadd.d f20, f19, f15, f14, dyn
csrrs x17, fflags, x0
c.addiw x20, 11
add.uw x14, x15, x17
c.srai x13, 9
flt.s x18, f14, f16
csrrs x15, fflags, x0
fleq.s x20, f17, f15
csrrs x20, fflags, x0
or x19, x17, x15
fadd.s f15, f13, f18, rdn
csrrs x13, fflags, x0
bexti x16, x15, 24
li x11, 2415919068
amoswap.w.aqrl x15, x15, (x11)
froundnx.d f14, f17, rtz
csrrs x17, fflags, x0
fcvt.lu.d x13, f14, rdn
csrrs x14, fflags, x0
fmadd.s f18, f17, f20, f20, dyn
csrrs x15, fflags, x0
feq.s x19, f16, f19
csrrs x18, fflags, x0
sh1add.uw x16, x14, x16
li x8, 2415919036
amoadd.d.aqrl x19, x19, (x8)
fltq.d x20, f20, f15
csrrs x14, fflags, x0
fcvt.s.lu f15, x15, dyn
csrrs x19, fflags, x0
sraiw x14, x13, 3
flt.s x18, f14, f17
csrrs x16, fflags, x0
fmul.d f13, f20, f19, rup
csrrs x20, fflags, x0
cpop x20, x17
add.uw x14, x18, x20
fsqrt.s f17, f16, dyn
csrrs x14, fflags, x0
fmin.s f17, f17, f17
csrrs x20, fflags, x0
mulhu x13, x20, x13
li x11, 2415919051
amomax.d x13, x19, (x11)
c.srai x14, 56
li x11, 2415919038
c.lw x13, 12(x11)
c.mv x17, x18
ctzw x19, x15
and x19, x16, x20
sub x17, x17, x19
binvi x13, x13, 8
fmv.x.w x15, f13
csrrs x20, fflags, x0
srlw x16, x20, x13
max x17, x13, x20
sllw x20, x18, x16
flt.s x14, f16, f18
csrrs x20, fflags, x0
minu x20, x16, x17
c.slli x14, 52
fle.s x16, f17, f15
csrrs x19, fflags, x0
fmv.x.w x16, f17
csrrs x13, fflags, x0
li x9, 2415919049
sw x16, 12(x9)
li x11, 2415919069
amoand.w.rl x14, x18, (x11)
maxu x16, x14, x14
c.slli x13, 11
sub x18, x19, x15
xori x20, x20, -895
fcvt.s.lu f16, x19, rmm
csrrs x13, fflags, x0
mulhu x16, x18, x20
li x12, 2415919051
c.sd x13, 16(x12)
li x9, 2415919038
lwu x19, 4(x9)
fsub.d f15, f20, f14, dyn
csrrs x14, fflags, x0
bclri x16, x15, 33
li x9, 2415919055
amoswap.d.aq x13, x17, (x9)
sh3add.uw x15, x16, x18
add x13, x17, x17
mulhsu x19, x14, x20
addiw x14, x15, -126
fminm.d f16, f19, f19
csrrs x16, fflags, x0
li x9, 2415919058
amoxor.w x17, x19, (x9)
li x11, 2415919041
amomaxu.w.aqrl x18, x16, (x11)
li x2, 2415919039
c.swsp x17, 12(sp)
add.uw x18, x16, x17
li x8, 2415919048
amomax.d.aqrl x14, x16, (x8)
ori x16, x17, 182
fltq.s x20, f15, f18
csrrs x15, fflags, x0
fround.s f19, f17, rne
csrrs x13, fflags, x0
fsub.d f19, f19, f20, rne
csrrs x19, fflags, x0
and x14, x17, x17
li x8, 2415919053
amoor.d.aq x20, x14, (x8)
c.mv x13, x13
fli.s f15, 0.375
csrrs x13, fflags, x0
c.andi x13, 10
fence.i
andi x15, x20, 1443
fcvt.d.w f14, x18
csrrs x15, fflags, x0
c.addiw x16, -1
fcvt.d.wu f18, x13
csrrs x16, fflags, x0
li x10, 2415919053
amominu.d x15, x13, (x10)
sllw x16, x16, x17
bclri x13, x19, 7
li x2, 2415919041
c.ldsp x19, 16(sp)
li x2, 2415919033
c.lwsp x18, 12(sp)
c.addw x15, x13
fcvt.d.lu f16, x15, rmm
csrrs x16, fflags, x0
bclri x13, x15, 3
fmv.w.x f14, x13
csrrs x15, fflags, x0
orc.b x16, x18
li x10, 2415919047
amomax.w.rl x14, x19, (x10)
li x2, 2415919034
c.ldsp x16, 0(sp)
fminm.d f16, f18, f16
csrrs x20, fflags, x0
remw x19, x18, x19
fsgnjn.d f16, f20, f15
csrrs x17, fflags, x0
fdiv.s f17, f15, f20, dyn
csrrs x17, fflags, x0
li x2, 2415919067
c.lwsp x17, 0(sp)
divu x14, x19, x19
feq.s x16, f17, f16
csrrs x13, fflags, x0
fadd.d f16, f18, f20, rtz
csrrs x17, fflags, x0
fence.i
fmv.d.x f19, x20
csrrs x13, fflags, x0
sext.b x20, x16
rem x19, x13, x17
and x15, x20, x13
sh1add x13, x17, x20
fmaxm.d f19, f17, f18
csrrs x17, fflags, x0
sh2add.uw x17, x19, x17
c.lui x17, 0x15
li x12, 2415919067
sw x15, 10(x12)
maxu x17, x20, x15
fsgnjn.s f15, f13, f18
csrrs x15, fflags, x0
fence.i
fence.i
divuw x18, x19, x18
c.addiw x18, -3
li x11, 2415919072
amoxor.w.aqrl x17, x20, (x11)
li x9, 2415919064
lbu x15, 15(x9)
sub x15, x17, x15
li x2, 2415919058
c.ldsp x15, 0(sp)
fence.i
li x8, 2415919045
amoadd.w x13, x15, (x8)
xor x13, x17, x14
fence iow, iorw
mulhu x14, x19, x15
c.li x20, -6
fdiv.s f15, f17, f19, rmm
csrrs x14, fflags, x0
sh2add x15, x18, x16
li x10, 2415919040
amoadd.d x16, x20, (x10)
sh3add x16, x14, x16
fltq.s x13, f18, f13
csrrs x17, fflags, x0
fcvtmod.w.d x15, f13, rtz
csrrs x15, fflags, x0
fcvt.d.w f17, x18
csrrs x19, fflags, x0
fence.i
or x15, x20, x19
add x17, x18, x17
fmax.s f14, f18, f20
csrrs x19, fflags, x0
sh1add x15, x14, x13
divw x13, x20, x16
c.ebreak
li x2, 2415919036
c.lwsp x13, 4(sp)
fclass.s x18, f13
csrrs x14, fflags, x0
c.addw x15, x13
fcvt.d.wu f14, x16
csrrs x16, fflags, x0
li x9, 2415919054
amoor.w.rl x20, x13, (x9)
li x13, 1141062228
csrrc x19, dcsr, x13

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