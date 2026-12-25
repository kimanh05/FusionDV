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
li x13, 0x113f17677d58b362
li x14, 0x1fec4c33affb328c
li x15, 0x8534eadb41049a3a
li x16, 0x71053e355ca1befa
li x17, 0x6633d18376fdb445
li x18, 0xe85f2f5ebe1e9484
li x19, 0xabec68dad689f67b
li x20, 0xecde1dfd68c9ee5b
li x8, 0x180b166a87fffd27
fmv.d.x f13, x8
li x8, 0xd03a4cb2ca3027de
fmv.d.x f14, x8
li x8, 0x36e49d79986a0ed7
fmv.d.x f15, x8
li x8, 0x23372f0eb4ab019a
fmv.d.x f16, x8
li x8, 0x83bf7f398fd70ae9
fmv.d.x f17, x8
li x8, 0xaba8f85d9a08d48e
fmv.d.x f18, x8
li x8, 0x971b5007de42db17
fmv.d.x f19, x8
li x8, 0x4566c2178f4b4a5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa4eafd5e463c7d60
sd x10, 0(x9)
li x10, 0x215c1d3f00c71cbd
sd x10, 8(x9)
li x10, 0xcb0c2069153c1dc8
sd x10, 16(x9)
li x10, 0xc6a9d944c33d2c1f
sd x10, 24(x9)
li x10, 0xe2da2d864b347e5d
sd x10, 32(x9)
li x10, 0xa0364523ef9fd0cf
sd x10, 40(x9)
li x10, 0xd19f34dc7123d36
sd x10, 48(x9)
li x10, 0xed200219c28e9843
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919039
amoadd.w.rl x15, x19, (x11)
zext.h x19, x20
maxu x17, x13, x16
fence.i
fcvt.s.l f20, x20, rup
csrrs x18, fflags, x0
bset x18, x20, x15
fcvt.s.lu f18, x15, rup
csrrs x16, fflags, x0
fmsub.d f16, f17, f18, f17, dyn
csrrs x13, fflags, x0
fcvt.s.l f19, x20, dyn
csrrs x18, fflags, x0
c.add x19, x16
fclass.s x16, f19
csrrs x13, fflags, x0
sh2add.uw x13, x19, x14
sext.h x16, x20
li x11, 2415919070
amoxor.d.aqrl x20, x16, (x11)
fcvt.l.s x19, f19, rtz
csrrs x19, fflags, x0
li x2, 2415919064
c.ldsp x17, 8(sp)
li x2, 2415919046
c.sdsp x19, 16(sp)
c.srli x14, 57
sh1add x18, x17, x19
slliw x16, x18, 18
li x8, 2415919043
amominu.w.rl x16, x13, (x8)
fcvt.l.d x18, f15, rne
csrrs x20, fflags, x0
li x10, 2415919062
amominu.w.aqrl x13, x13, (x10)
fsgnjn.s f13, f17, f18
csrrs x19, fflags, x0
slli x16, x16, 49
fleq.d x20, f14, f20
csrrs x17, fflags, x0
min x18, x19, x15
fsgnj.d f14, f16, f16
csrrs x16, fflags, x0
fsgnjn.d f19, f15, f19
csrrs x19, fflags, x0
c.lui x15, 0xffffd
rem x14, x13, x19
div x16, x13, x17
fdiv.s f18, f18, f15, dyn
csrrs x16, fflags, x0
mulw x15, x15, x16
fcvt.s.d f15, f17, dyn
csrrs x20, fflags, x0
fnmadd.s f18, f18, f20, f15, rup
csrrs x16, fflags, x0
li x2, 2415919037
c.lwsp x20, 4(sp)
slt x13, x15, x19
li x9, 2415919055
c.ld x14, 0(x9)
fmv.d.x f14, x20
csrrs x13, fflags, x0
li x9, 2415919050
c.lw x13, 16(x9)
c.and x14, x13
li x12, 2415919035
amoor.w.rl x18, x13, (x12)
fminm.s f17, f17, f19
csrrs x18, fflags, x0
minu x16, x13, x17
c.srai x14, 35
li x9, 2415919069
lhu x16, 16(x9)
fsub.s f16, f18, f17, rtz
csrrs x18, fflags, x0
c.srli x13, 31
fmv.w.x f18, x19
csrrs x13, fflags, x0
li x9, 2415919052
amominu.d x13, x18, (x9)
fcvt.d.wu f20, x20
csrrs x20, fflags, x0
li x10, 2415919041
amoswap.w.aqrl x19, x15, (x10)
c.addi x13, -31
sra x13, x19, x15
bset x14, x16, x20
fmax.d f14, f13, f19
csrrs x16, fflags, x0
bclri x13, x16, 24
li x2, 2415919057
c.sdsp x17, 8(sp)
li x12, 2415919051
fsd f18, 2(x12)
csrrs x19, fflags, x0
fmv.x.d x17, f16
csrrs x19, fflags, x0
fclass.d x19, f15
csrrs x17, fflags, x0
addi x13, x17, 1579
li x11, 2415919046
amomax.d.aqrl x13, x13, (x11)
fcvt.d.s f19, f15
csrrs x19, fflags, x0
fmul.s f13, f14, f15, dyn
csrrs x16, fflags, x0
li x8, 2415919034
lhu x15, 0(x8)
fmsub.d f15, f15, f13, f13, rup
csrrs x13, fflags, x0
sh2add x20, x15, x18
li x9, 2415919065
amoor.w x14, x20, (x9)
mulhu x15, x15, x13
flt.s x20, f15, f19
csrrs x15, fflags, x0
li x11, 2415919032
amomin.d.aq x13, x20, (x11)
fmsub.d f17, f18, f17, f15, dyn
csrrs x17, fflags, x0
subw x19, x17, x13
feq.s x17, f16, f13
csrrs x17, fflags, x0
fence.i
addiw x17, x18, 731
fsgnjx.d f14, f19, f20
csrrs x13, fflags, x0
fcvt.lu.s x19, f18, dyn
csrrs x14, fflags, x0
fmv.x.w x18, f13
csrrs x18, fflags, x0
lui x16, 28672
fmax.d f18, f13, f14
csrrs x14, fflags, x0
fmadd.d f17, f13, f17, f16, rmm
csrrs x14, fflags, x0
c.srli x14, 12
fence.tso
li x11, 2415919054
amoswap.w.rl x17, x17, (x11)
xor x20, x15, x20
srai x16, x15, 32
sh3add.uw x20, x13, x19
fmsub.s f19, f16, f15, f16, rne
csrrs x19, fflags, x0
sllw x14, x15, x13
c.nop
fcvt.d.l f20, x17, rne
csrrs x17, fflags, x0
ctz x18, x18
fcvt.s.w f17, x16, rne
csrrs x18, fflags, x0
sllw x18, x15, x15
fmax.s f13, f19, f18
csrrs x15, fflags, x0
mulhsu x13, x14, x14
c.li x13, 11
froundnx.d f16, f18, rtz
csrrs x19, fflags, x0
sh1add x13, x19, x17
fcvtmod.w.d x17, f19, rtz
csrrs x14, fflags, x0
fcvt.l.s x15, f19, rne
csrrs x18, fflags, x0
cpop x13, x17
xori x15, x18, -1491
xor x18, x20, x15
li x9, 2415919037
sd x17, 14(x9)
mulhu x18, x14, x20
fmv.x.d x14, f16
csrrs x17, fflags, x0
fsub.s f15, f14, f18, dyn
csrrs x14, fflags, x0
c.addi x14, -5
c.xor x14, x14
lui x20, 638976
mulhsu x17, x15, x18
li x14, -7431915020711980980
csrrw x14, dscratch1, x14
fcvt.s.lu f20, x20, rtz
csrrs x16, fflags, x0
sra x13, x15, x16
li x10, 2415919058
amoswap.w x13, x16, (x10)
sraiw x14, x20, 20
fcvt.s.lu f14, x17, dyn
csrrs x16, fflags, x0
srl x15, x15, x15
div x19, x13, x18
slli x13, x20, 15
sltiu x16, x19, -1447
c.or x15, x14
c.add x20, x15
li x10, 2415919050
ld x17, 8(x10)
mulhsu x18, x17, x19
c.srli x15, 2
srliw x18, x20, 12
li x12, 2415919043
amomin.w.aqrl x16, x20, (x12)
fmax.d f15, f20, f14
csrrs x14, fflags, x0
cpop x13, x17
fsgnj.s f14, f15, f14
csrrs x15, fflags, x0
fcvt.wu.s x17, f13, rdn
csrrs x13, fflags, x0
fcvt.s.l f19, x16, rtz
csrrs x14, fflags, x0
li x10, 2415919041
c.sd x13, 8(x10)
froundnx.s f13, f16, rdn
csrrs x16, fflags, x0
li x10, 2415919068
sw x15, 14(x10)
fence.i
fence.i
fence.i
or x19, x15, x20
c.lui x14, 0x12
bexti x17, x15, 20
ori x14, x17, 109
sh3add x16, x15, x20
slliw x20, x16, 14
mulw x15, x15, x19
fdiv.d f16, f18, f20, dyn
csrrs x13, fflags, x0
li x9, 2415919034
lh x18, 4(x9)
srliw x17, x19, 22
li x8, 2415919065
amoxor.w x14, x15, (x8)
sh3add.uw x14, x19, x16
fadd.s f20, f19, f14, rtz
csrrs x18, fflags, x0
ctz x14, x19
fsgnjx.d f14, f13, f20
csrrs x19, fflags, x0
li x8, 2415919056
amoxor.d.rl x20, x19, (x8)
divuw x17, x20, x13
c.sub x15, x13
slti x19, x16, -1093
bclr x13, x20, x16
fmin.d f17, f15, f19
csrrs x16, fflags, x0
fcvt.l.d x19, f16, dyn
csrrs x13, fflags, x0
minu x16, x20, x17
li x10, 2415919069
amomax.d.aq x20, x14, (x10)
bclr x14, x18, x19
li x2, 2415919061
c.lwsp x14, 12(sp)
srlw x15, x20, x15
sh2add.uw x17, x15, x19
li x2, 2415919048
c.swsp x15, 0(sp)
fltq.s x15, f19, f14
csrrs x14, fflags, x0
li x10, 2415919060
amominu.d x16, x18, (x10)
andi x20, x15, -1676
cpop x17, x16
fcvt.s.lu f20, x16, dyn
csrrs x15, fflags, x0
c.addi x18, -24
fsgnj.d f14, f14, f18
csrrs x13, fflags, x0
fcvt.w.s x18, f20, rtz
csrrs x13, fflags, x0
srliw x17, x18, 22
fmaxm.d f14, f13, f14
csrrs x14, fflags, x0
fadd.s f17, f13, f17, dyn
csrrs x15, fflags, x0
cpopw x14, x14
li x9, 2415919036
amoxor.d.aq x15, x19, (x9)
li x10, 2415919048
lhu x20, 1(x10)
addi x16, x20, -2027
bclr x18, x13, x20
fltq.s x15, f13, f17
csrrs x20, fflags, x0
fmv.w.x f17, x19
csrrs x16, fflags, x0
ctzw x19, x20
c.addi x15, -31
slti x14, x16, -1965
li x11, 2415919062
sd x17, 2(x11)
fltq.d x16, f18, f14
csrrs x17, fflags, x0
li x10, 2415919060
sh x19, 3(x10)
fmv.x.w x13, f14
csrrs x15, fflags, x0
maxu x15, x17, x16
fnmadd.s f20, f14, f17, f13, rmm
csrrs x13, fflags, x0
c.addw x15, x13
fence.i
divu x18, x15, x15
fcvtmod.w.d x14, f15, rtz
csrrs x17, fflags, x0
fcvt.lu.s x13, f16, rtz
csrrs x18, fflags, x0
clz x15, x16
li x9, 2415919063
lb x20, 14(x9)
bseti x17, x17, 42
add x18, x19, x18
sext.b x16, x16
fence.tso
li x10, 2415919032
amoswap.w.aqrl x14, x18, (x10)
fsub.s f14, f16, f18, dyn
csrrs x15, fflags, x0
zext.h x15, x15
srl x18, x13, x14
li x12, 2415919072
lh x15, 13(x12)
fmin.d f16, f20, f15
csrrs x20, fflags, x0
li x11, 2415919039
lh x15, 10(x11)
li x12, 2415919061
lwu x18, 8(x12)
sllw x15, x18, x15
mulw x13, x14, x16
slti x15, x16, 483
fmadd.s f15, f13, f16, f15, dyn
csrrs x15, fflags, x0
fmaxm.d f20, f15, f14
csrrs x20, fflags, x0
fcvt.s.w f17, x18, rmm
csrrs x15, fflags, x0
sra x18, x19, x13
li x2, 2415919039
c.swsp x15, 16(sp)
fence.tso
csrrwi x16, mcause, 0
clz x19, x20
fltq.d x20, f17, f20
csrrs x17, fflags, x0
c.lui x17, 0x12
fence.i
li x8, 2415919060
c.ld x13, 8(x8)
li x11, 2415919072
amoadd.d.rl x14, x16, (x11)
fence.i
c.slli x15, 21
fcvt.lu.s x18, f19, rtz
csrrs x20, fflags, x0
fcvt.d.wu f17, x13
csrrs x17, fflags, x0
c.addiw x19, -11
li x9, 2415919059
amoand.w x14, x20, (x9)
sh3add x16, x16, x19
fdiv.d f20, f20, f14, dyn
csrrs x16, fflags, x0
li x11, 2415919038
amomin.w x17, x17, (x11)
fcvt.w.s x15, f16, rup
csrrs x15, fflags, x0
fmax.s f19, f18, f14
csrrs x14, fflags, x0
c.addi16sp sp, 16
li x8, 2415919036
lwu x20, 2(x8)
fltq.d x14, f13, f15
csrrs x17, fflags, x0
fsub.d f19, f14, f19, rup
csrrs x17, fflags, x0
li x8, 2415919034
amomaxu.d.aq x14, x16, (x8)
fnmsub.s f20, f13, f14, f17, rtz
csrrs x16, fflags, x0
fmaxm.s f15, f18, f17
csrrs x17, fflags, x0
slt x18, x19, x20
addi x16, x20, 707
c.sub x13, x13
li x8, 2415919052
fld f17, 5(x8)
csrrs x15, fflags, x0
sh2add x17, x14, x15
fcvt.lu.d x13, f19, dyn
csrrs x16, fflags, x0
li x9, 2415919060
amoand.w x20, x20, (x9)
fleq.s x20, f19, f19
csrrs x19, fflags, x0
fmin.d f18, f19, f16
csrrs x14, fflags, x0
li x2, 2415919046
c.ldsp x14, 16(sp)
fli.s f13, 2.5
csrrs x14, fflags, x0
fround.s f18, f14, dyn
csrrs x13, fflags, x0
fsqrt.d f15, f19, rtz
csrrs x20, fflags, x0
li x12, 2415919052
fsd f14, 16(x12)
csrrs x16, fflags, x0
c.addiw x17, 23
sub x13, x13, x20
fnmadd.d f13, f17, f17, f19, rdn
csrrs x16, fflags, x0
fcvtmod.w.d x16, f13, rtz
csrrs x19, fflags, x0
fsqrt.d f19, f20, dyn
csrrs x14, fflags, x0
fsub.s f20, f14, f20, rup
csrrs x13, fflags, x0
fdiv.d f14, f17, f17, rdn
csrrs x17, fflags, x0
csrrsi x14, mcause, 14
slli x18, x15, 43
fsqrt.d f14, f18, rup
csrrs x19, fflags, x0
sllw x16, x20, x16
bclr x13, x20, x20
fadd.d f16, f18, f18, dyn
csrrs x17, fflags, x0
mulhu x20, x17, x18
li x12, 2415919067
c.lw x13, 12(x12)
li x8, 2415919067
amoand.d.aqrl x18, x13, (x8)
fcvt.d.w f14, x14
csrrs x19, fflags, x0
li x11, 2415919066
amomaxu.w.aqrl x14, x20, (x11)
sraiw x15, x15, 28
csrrci x19, fcsr, 20
fmv.x.d x14, f18
csrrs x17, fflags, x0
fence.i
sraw x17, x18, x13
fsqrt.d f13, f13, rup
csrrs x16, fflags, x0
fltq.d x18, f13, f17
csrrs x13, fflags, x0
div x20, x18, x15
fsgnj.s f15, f15, f20
csrrs x19, fflags, x0
fcvt.d.s f16, f17
csrrs x18, fflags, x0
fcvt.s.lu f15, x19, rup
csrrs x18, fflags, x0
xor x19, x19, x16
li x8, 2415919052
sw x20, 1(x8)
minu x20, x19, x20
feq.d x15, f20, f13
csrrs x19, fflags, x0
li x14, -8042441054566822247
csrrc x16, mtval2, x14
fsqrt.s f17, f16, rdn
csrrs x16, fflags, x0
sltu x13, x14, x13
fsgnj.s f20, f17, f16
csrrs x20, fflags, x0
fsub.s f14, f13, f20, rne
csrrs x15, fflags, x0
sh3add x19, x14, x20
fsub.s f13, f19, f17, rdn
csrrs x20, fflags, x0
binvi x14, x15, 32
fsub.s f20, f18, f19, rtz
csrrs x13, fflags, x0
li x8, 2415919071
c.sd x14, 0(x8)
bset x17, x17, x13
sh1add x20, x18, x13
li x10, 2415919058
amoand.d x18, x17, (x10)
mulh x13, x20, x17
fence.tso
sh3add x20, x18, x16
fcvt.s.d f17, f18, dyn
csrrs x19, fflags, x0
c.andi x14, -31
rem x13, x17, x20
li x9, 2415919051
amoor.d.aqrl x15, x15, (x9)
li x2, 2415919038
c.swsp x18, 0(sp)
fcvt.w.d x16, f20, rne
csrrs x15, fflags, x0
fmul.d f15, f20, f17, rne
csrrs x13, fflags, x0
orc.b x13, x17
c.or x15, x13
slli.uw x16, x15, 55
c.andi x13, -25
fsqrt.d f17, f18, dyn
csrrs x16, fflags, x0
c.nop
csrrci x18, fcsr, 27
li x11, 2415919063
sw x16, 0(x11)
remw x18, x20, x16
c.or x13, x15
li x8, 2415919043
amoswap.d.aqrl x14, x17, (x8)
fcvt.w.d x17, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919059
fsd f15, 5(x10)
csrrs x15, fflags, x0
bext x19, x14, x19
addiw x19, x19, -610
minu x15, x16, x19
feq.d x18, f14, f14
csrrs x13, fflags, x0
sub x14, x18, x14
addiw x19, x18, -884
bexti x17, x19, 52
li x11, 2415919068
amoxor.d.rl x20, x18, (x11)
fadd.d f17, f16, f13, rne
csrrs x14, fflags, x0
fcvt.lu.d x16, f18, rne
csrrs x14, fflags, x0
fsgnjn.s f17, f17, f16
csrrs x13, fflags, x0
bexti x17, x17, 35
srl x13, x20, x14
srl x14, x19, x19
subw x20, x13, x19
fcvt.s.wu f18, x17, rdn
csrrs x18, fflags, x0
fcvt.s.lu f17, x17, rup
csrrs x13, fflags, x0
li x9, 2415919042
ld x18, 10(x9)
c.srai x14, 55
li x9, 2415919038
amoand.w x20, x19, (x9)
clz x18, x19
c.addw x14, x15
fadd.s f16, f18, f19, dyn
csrrs x20, fflags, x0
bexti x20, x20, 18
li x11, 2415919039
sw x17, 13(x11)
fence.i
li x2, 2415919055
c.swsp x18, 16(sp)
fsgnj.d f15, f15, f18
csrrs x16, fflags, x0
fltq.d x18, f16, f15
csrrs x16, fflags, x0
bseti x17, x17, 27
maxu x14, x14, x15
slliw x15, x14, 20
orc.b x19, x14
fsgnjx.d f16, f18, f13
csrrs x19, fflags, x0
li x9, 2415919070
c.ld x14, 0(x9)
fence.i
fsub.s f15, f17, f18, rup
csrrs x20, fflags, x0
xor x17, x16, x18
li x9, 2415919061
lw x15, 0(x9)
fcvt.d.l f20, x16, rmm
csrrs x13, fflags, x0
li x2, 2415919070
c.lwsp x13, 4(sp)
sext.b x15, x15
fmsub.s f17, f19, f14, f14, rmm
csrrs x15, fflags, x0
fmv.x.w x18, f15
csrrs x17, fflags, x0
flt.s x14, f14, f15
csrrs x16, fflags, x0
flt.s x15, f15, f20
csrrs x14, fflags, x0
fsqrt.d f16, f16, dyn
csrrs x14, fflags, x0
fmin.d f13, f13, f16
csrrs x13, fflags, x0
lui x17, 737280
fence.i
xori x15, x16, -145
sext.b x14, x17
fmv.x.w x20, f14
csrrs x20, fflags, x0
c.or x14, x13
fcvt.d.l f17, x20, dyn
csrrs x19, fflags, x0
fmsub.d f14, f15, f14, f14, dyn
csrrs x14, fflags, x0
fcvt.d.wu f18, x13
csrrs x15, fflags, x0
fmv.x.d x14, f19
csrrs x18, fflags, x0
li x12, 2415919053
fsw f13, 4(x12)
csrrs x18, fflags, x0
fcvt.l.d x17, f15, rtz
csrrs x16, fflags, x0
feq.d x13, f13, f19
csrrs x20, fflags, x0
fsgnjn.s f17, f18, f14
csrrs x17, fflags, x0
fcvt.lu.s x18, f14, rmm
csrrs x17, fflags, x0
fcvt.w.d x18, f15, rup
csrrs x18, fflags, x0
fence.i
bclri x18, x13, 16
maxu x13, x14, x16
sh3add.uw x15, x20, x18
fround.d f20, f19, dyn
csrrs x17, fflags, x0
fmin.s f20, f14, f13
csrrs x18, fflags, x0
li x8, 2415919055
lbu x15, 12(x8)
fle.s x18, f18, f19
csrrs x19, fflags, x0
fcvt.w.s x18, f13, rne
csrrs x20, fflags, x0
fcvt.lu.d x18, f19, dyn
csrrs x13, fflags, x0
li x10, 2415919033
fld f19, 8(x10)
csrrs x19, fflags, x0
remuw x19, x18, x15
li x8, 2415919034
amomax.d.rl x16, x15, (x8)
c.and x15, x13
c.and x14, x14
and x19, x13, x16
fsqrt.s f19, f16, rne
csrrs x16, fflags, x0
sraiw x19, x19, 17
zext.h x20, x13
li x9, 2415919059
fsw f15, 16(x9)
csrrs x13, fflags, x0
mul x18, x20, x16
fcvt.d.w f15, x15
csrrs x16, fflags, x0
addi x15, x13, -1278
max x20, x19, x17
fcvt.d.w f13, x14
csrrs x14, fflags, x0
fadd.s f15, f15, f13, dyn
csrrs x14, fflags, x0
li x8, 2415919058
amomin.d.aq x15, x18, (x8)
li x10, 2415919057
sb x17, 5(x10)
sext.b x15, x14
c.srli x13, 6
remu x17, x18, x13
srliw x13, x17, 25
divw x16, x20, x16
li x12, 2415919064
amomaxu.d.aq x15, x19, (x12)
maxu x14, x13, x13
li x10, 2415919067
amomin.w x15, x17, (x10)
fmaxm.d f17, f20, f16
csrrs x19, fflags, x0
divu x17, x15, x19
li x12, 2415919047
amominu.d.aqrl x16, x17, (x12)
xor x20, x16, x13
li x12, 2415919035
amomaxu.w.aqrl x17, x17, (x12)
sltu x13, x13, x19
fence.tso
binvi x18, x14, 54
fmv.x.d x16, f19
csrrs x18, fflags, x0
bset x16, x14, x17
fmadd.s f18, f19, f15, f19, rmm
csrrs x13, fflags, x0
fsgnj.s f18, f18, f17
csrrs x15, fflags, x0
fround.s f18, f20, dyn
csrrs x13, fflags, x0
bclri x16, x19, 11
fcvt.lu.s x14, f14, rne
csrrs x15, fflags, x0
fcvt.d.lu f17, x17, rmm
csrrs x16, fflags, x0
li x14, 20
csrrs x20, fflags, x14
c.sub x15, x14
li x9, 2415919046
ld x16, 7(x9)
fmv.x.w x18, f16
csrrs x13, fflags, x0
fltq.s x20, f15, f15
csrrs x14, fflags, x0
fence.i
add.uw x20, x17, x14
flt.s x19, f20, f20
csrrs x20, fflags, x0
fnmadd.s f15, f14, f17, f16, dyn
csrrs x13, fflags, x0
c.addiw x20, 0
fmul.s f19, f20, f20, dyn
csrrs x16, fflags, x0
sh1add x17, x17, x15
li x9, 2415919065
lbu x16, 10(x9)
fcvt.s.wu f20, x20, rne
csrrs x20, fflags, x0
rem x16, x13, x18
fsgnj.d f14, f20, f20
csrrs x18, fflags, x0
ori x18, x14, -1237
fminm.s f20, f16, f16
csrrs x17, fflags, x0
fltq.d x18, f13, f13
csrrs x14, fflags, x0
li x9, 2415919065
amomin.d.rl x19, x18, (x9)
binv x20, x14, x16
addiw x20, x16, -1372
c.srai x14, 19
li x10, 2415919049
amomax.w x16, x20, (x10)
li x11, 2415919032
c.ld x14, 0(x11)
fle.d x20, f15, f15
csrrs x14, fflags, x0
addw x15, x16, x16
li x12, 2415919033
fld f16, 7(x12)
csrrs x15, fflags, x0
fmadd.d f17, f20, f18, f19, rmm
csrrs x16, fflags, x0
li x8, 2415919039
amoswap.d.aq x13, x18, (x8)
ori x15, x15, 237
sh2add x15, x15, x17
fmv.w.x f17, x14
csrrs x15, fflags, x0
li x9, 2415919039
amoswap.d x16, x16, (x9)
fmul.s f18, f15, f19, rne
csrrs x15, fflags, x0
fle.s x15, f18, f13
csrrs x17, fflags, x0
flt.d x14, f19, f18
csrrs x13, fflags, x0
li x9, 2415919044
amoor.d.rl x15, x15, (x9)
bseti x19, x16, 33
fclass.s x13, f15
csrrs x18, fflags, x0
sh2add x16, x17, x16
c.and x15, x13
fclass.d x13, f20
csrrs x14, fflags, x0
fsub.s f17, f20, f19, rmm
csrrs x17, fflags, x0
li x10, 2415919071
amominu.w.rl x16, x13, (x10)
fmaxm.s f17, f20, f13
csrrs x20, fflags, x0
fclass.d x20, f15
csrrs x20, fflags, x0
srli x15, x17, 8
c.li x17, 15
li x2, 2415919057
c.ldsp x18, 16(sp)
fmsub.d f19, f19, f14, f14, rtz
csrrs x18, fflags, x0
divuw x14, x15, x19
c.and x13, x13
fadd.d f13, f13, f15, rdn
csrrs x19, fflags, x0
fsgnjx.s f16, f13, f15
csrrs x14, fflags, x0
fsqrt.d f14, f13, dyn
csrrs x14, fflags, x0
fmul.s f13, f17, f13, dyn
csrrs x20, fflags, x0
fcvt.w.s x14, f13, rdn
csrrs x19, fflags, x0
srliw x15, x16, 5
sltu x13, x14, x15
c.srli x13, 13
fcvt.d.s f17, f13
csrrs x14, fflags, x0
fsgnj.s f18, f18, f20
csrrs x19, fflags, x0
c.subw x15, x13
max x15, x19, x13
c.xor x13, x15
c.srli x13, 30
fmax.d f19, f17, f13
csrrs x17, fflags, x0
c.addiw x18, 1
sh3add x19, x18, x13
fnmadd.s f20, f19, f17, f20, dyn
csrrs x18, fflags, x0
fltq.d x16, f20, f20
csrrs x14, fflags, x0
sltiu x13, x18, 1264
li x18, 3
csrrc x18, frm, x18
fmax.d f13, f14, f18
csrrs x16, fflags, x0
fsqrt.s f15, f19, rmm
csrrs x13, fflags, x0
c.addi x19, -15
max x18, x15, x18
li x10, 2415919039
sd x16, 1(x10)
ctz x19, x16
fadd.d f14, f17, f18, rdn
csrrs x17, fflags, x0
sllw x17, x15, x16
fclass.d x18, f15
csrrs x19, fflags, x0
fence.i
addiw x14, x18, 367
li x2, 2415919049
c.swsp x18, 0(sp)
mulw x18, x17, x16
fmin.s f13, f20, f16
csrrs x20, fflags, x0
fence ior, ior
fnmsub.s f20, f16, f16, f20, rtz
csrrs x20, fflags, x0
fence.tso
c.xor x14, x13
sraiw x13, x19, 16
divuw x19, x13, x20
li x11, 2415919046
lbu x14, 15(x11)
clzw x18, x14
ctzw x13, x16
fmv.d.x f19, x15
csrrs x13, fflags, x0
fmadd.d f20, f19, f16, f19, dyn
csrrs x17, fflags, x0
li x10, 2415919061
sd x18, 11(x10)
li x10, 2415919056
amomax.w.aqrl x18, x18, (x10)
sh2add.uw x14, x16, x16
c.mv x16, x19
sh1add.uw x14, x18, x20
fsgnj.d f20, f20, f17
csrrs x19, fflags, x0
slli x14, x15, 55
cpop x19, x15
fle.s x13, f20, f14
csrrs x19, fflags, x0
srlw x15, x18, x19
fleq.s x14, f19, f14
csrrs x20, fflags, x0
bexti x17, x20, 47
mulhsu x15, x19, x20
fmadd.s f15, f20, f15, f18, dyn
csrrs x17, fflags, x0
rem x18, x13, x19
fcvt.lu.d x15, f15, dyn
csrrs x20, fflags, x0
sraw x19, x15, x13
li x11, 2415919045
amomaxu.w.rl x13, x16, (x11)
li x9, 2415919061
c.sw x14, 12(x9)
sra x13, x20, x13
sraw x14, x16, x19
fmv.d.x f17, x13
csrrs x18, fflags, x0
li x12, 2415919050
amomax.w.aq x20, x17, (x12)
fcvt.w.s x19, f20, dyn
csrrs x18, fflags, x0
fcvt.w.s x14, f17, rtz
csrrs x17, fflags, x0
li x11, 2415919037
amoadd.w.aq x19, x15, (x11)
remu x14, x15, x13
li x8, 2415919033
sb x13, 0(x8)
sh2add x17, x19, x16
ori x14, x19, -1052
remuw x18, x13, x18
fli.s f16, 8.0
csrrs x18, fflags, x0
bext x15, x15, x18
li x2, 2415919039
c.lwsp x17, 4(sp)
li x11, 2415919035
amoand.w.aq x15, x19, (x11)
xor x17, x13, x20
feq.d x19, f18, f13
csrrs x13, fflags, x0
li x11, 2415919059
amomin.d x20, x14, (x11)
fadd.d f18, f18, f18, dyn
csrrs x13, fflags, x0
and x20, x20, x16
li x2, 2415919069
c.ldsp x20, 8(sp)
fcvt.wu.d x17, f16, dyn
csrrs x18, fflags, x0
li x11, 2415919043
c.ld x13, 16(x11)
mulw x19, x13, x18
add x17, x20, x18
divu x19, x13, x19
fmul.d f19, f18, f18, rup
csrrs x15, fflags, x0
li x10, 2415919033
amomin.w x15, x14, (x10)
li x8, 2415919070
amoor.w.aqrl x17, x15, (x8)
mulh x16, x18, x19
li x8, 2415919034
amoswap.d.rl x13, x16, (x8)
fle.d x15, f13, f18
csrrs x17, fflags, x0
srli x13, x13, 51
c.addi16sp sp, 16
fcvt.d.l f15, x18, dyn
csrrs x13, fflags, x0
c.mv x14, x17
fmv.w.x f14, x18
csrrs x15, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x18, fflags, x0
min x16, x16, x13
fence.i
sext.h x15, x18
c.srli x14, 61
or x19, x19, x17
ctzw x15, x19
li x12, 2415919058
lhu x20, 15(x12)
cpop x16, x18
fence.i
fdiv.d f13, f14, f19, dyn
csrrs x16, fflags, x0
sh3add.uw x17, x17, x17
fcvt.w.s x17, f16, rdn
csrrs x14, fflags, x0
fence.i
fence.i
li x12, 2415919060
amoxor.d.aqrl x17, x15, (x12)
c.andi x15, -22
li x12, 2415919035
amominu.d.aq x18, x15, (x12)
li x11, 2415919059
fsw f18, 1(x11)
csrrs x20, fflags, x0
fcvtmod.w.d x15, f20, rtz
csrrs x19, fflags, x0
c.add x16, x17
divuw x16, x15, x18
feq.d x13, f16, f15
csrrs x15, fflags, x0
c.or x14, x13
fsgnj.d f18, f16, f13
csrrs x19, fflags, x0
fround.s f13, f16, dyn
csrrs x18, fflags, x0
mul x16, x18, x18
fence.i
srl x14, x15, x16
div x20, x18, x18
divuw x19, x18, x16
fsgnj.d f20, f16, f19
csrrs x20, fflags, x0
cpopw x18, x17
sltiu x17, x16, -611
fcvt.lu.s x18, f17, dyn
csrrs x18, fflags, x0
fcvt.d.lu f19, x20, dyn
csrrs x16, fflags, x0
div x13, x19, x14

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