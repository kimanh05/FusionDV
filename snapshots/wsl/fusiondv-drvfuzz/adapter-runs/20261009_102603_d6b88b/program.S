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
li x13, 0x8fc88c3344358ed8
li x14, 0xaebbb3bc475b7261
li x15, 0x67be884ebe266b69
li x16, 0x5685b9f477878364
li x17, 0x9e86da052ccde767
li x18, 0xced176234d679106
li x19, 0x66d387b6ffc7eac7
li x20, 0x13bfa49b6b2cb999
li x8, 0x8774a198ea9f89d5
fmv.d.x f13, x8
li x8, 0x984b8958b7014e71
fmv.d.x f14, x8
li x8, 0x59369c179e314fde
fmv.d.x f15, x8
li x8, 0xe8de7bdf34d9e1bf
fmv.d.x f16, x8
li x8, 0x32bc1ef3300b9dd1
fmv.d.x f17, x8
li x8, 0xa677d29192f1f6d9
fmv.d.x f18, x8
li x8, 0xad7b3d6364e519a3
fmv.d.x f19, x8
li x8, 0x96f0a8a193fa6c9d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x37f8448d6583d453
sd x10, 0(x9)
li x10, 0xdb586372140d3c3
sd x10, 8(x9)
li x10, 0x869dc5969059dc89
sd x10, 16(x9)
li x10, 0x59c6a56156bcf59f
sd x10, 24(x9)
li x10, 0x16d5af0b3a45e861
sd x10, 32(x9)
li x10, 0x9004e07d4f3c47d9
sd x10, 40(x9)
li x10, 0x77ac040f60cf1471
sd x10, 48(x9)
li x10, 0x2dcb24d4ad1c6f42
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fnmadd.s f13, f19, f18, f17, rne
csrrs x13, fflags, x0
mulhu x16, x19, x13
li x8, 2415919053
amoadd.w.aqrl x14, x18, (x8)
fleq.d x19, f20, f16
csrrs x20, fflags, x0
c.addi16sp sp, 16
fcvt.w.s x20, f13, dyn
csrrs x15, fflags, x0
rem x15, x14, x16
fminm.d f17, f15, f17
csrrs x18, fflags, x0
fence.i
fcvt.s.w f18, x14, rdn
csrrs x20, fflags, x0
fsub.d f15, f15, f16, rtz
csrrs x17, fflags, x0
c.and x14, x13
fleq.s x15, f16, f13
csrrs x16, fflags, x0
fcvtmod.w.d x20, f14, rtz
csrrs x20, fflags, x0
c.mv x13, x19
li x12, 2415919059
c.lw x14, 12(x12)
remuw x15, x15, x17
c.addi x13, 14
fmaxm.s f15, f14, f20
csrrs x14, fflags, x0
li x10, 2415919047
lh x19, 8(x10)
li x8, 2415919032
sh x14, 12(x8)
sh3add.uw x15, x13, x17
li x10, 2415919063
amoswap.d.rl x14, x13, (x10)
fcvt.d.l f18, x13, rdn
csrrs x19, fflags, x0
sext.h x16, x17
mul x20, x16, x19
li x8, 2415919059
amoadd.w x19, x17, (x8)
sltiu x18, x18, 1217
li x8, 2415919046
c.ld x15, 16(x8)
srai x19, x14, 11
sub x17, x16, x14
min x14, x14, x18
mulhu x16, x13, x20
bclri x16, x19, 19
li x9, 2415919034
sd x13, 14(x9)
li x12, 2415919043
amomaxu.d.aqrl x20, x19, (x12)
li x8, 2415919058
flw f14, 8(x8)
csrrs x18, fflags, x0
li x2, 2415919036
c.ldsp x13, 8(sp)
binv x16, x19, x15
fmax.d f20, f20, f19
csrrs x19, fflags, x0
li x12, 2415919041
sd x14, 15(x12)
fence.i
li x9, 2415919070
sd x16, 3(x9)
fence.i
li x11, 2415919062
lw x15, 12(x11)
and x15, x20, x18
li x9, 2415919040
c.ld x14, 16(x9)
fsgnjx.d f19, f15, f17
csrrs x18, fflags, x0
fence.i
bclri x17, x20, 40
divw x18, x20, x19
add x19, x13, x16
add.uw x13, x14, x20
fcvt.l.d x13, f18, rmm
csrrs x19, fflags, x0
sh3add.uw x19, x16, x18
li x10, 2415919056
amoxor.w.rl x16, x17, (x10)
li x11, 2415919069
amomaxu.d x18, x14, (x11)
fminm.s f15, f18, f17
csrrs x13, fflags, x0
mulhsu x14, x18, x15
fnmadd.s f17, f15, f14, f19, rmm
csrrs x20, fflags, x0
c.slli x16, 49
fcvt.d.wu f16, x16
csrrs x13, fflags, x0
fence rw, rw
c.lui x15, 0x15
xori x15, x16, 1407
bext x16, x14, x15
fcvt.d.w f19, x14
csrrs x18, fflags, x0
fcvt.l.d x13, f13, rtz
csrrs x18, fflags, x0
fcvt.wu.d x16, f17, dyn
csrrs x17, fflags, x0
sraiw x14, x19, 29
sh1add x14, x20, x16
li x12, 2415919032
sh x18, 9(x12)
c.addw x15, x13
min x15, x14, x14
fdiv.d f15, f17, f16, dyn
csrrs x16, fflags, x0
cpop x19, x17
fcvt.d.wu f19, x20
csrrs x18, fflags, x0
fltq.s x19, f18, f15
csrrs x13, fflags, x0
fence or, orw
li x8, 2415919068
amomax.w x13, x17, (x8)
sext.h x15, x15
csrrsi x13, frm, 9
li x11, 2415919057
amoadd.w x19, x19, (x11)
sltiu x17, x19, 1327
fcvt.d.lu f13, x19, dyn
csrrs x13, fflags, x0
c.sub x15, x13
c.nop
fcvt.d.wu f19, x20
csrrs x18, fflags, x0
fcvt.l.s x16, f20, dyn
csrrs x18, fflags, x0
divw x13, x15, x16
fmadd.s f16, f15, f13, f13, rdn
csrrs x17, fflags, x0
zext.h x16, x15
clz x16, x19
flt.s x18, f17, f15
csrrs x18, fflags, x0
li x11, 2415919034
amomin.w.aq x17, x19, (x11)
li x8, 2415919042
lb x13, 4(x8)
fnmadd.d f13, f20, f17, f17, rup
csrrs x18, fflags, x0
fcvt.lu.s x18, f20, dyn
csrrs x13, fflags, x0
srl x14, x17, x13
li x10, 2415919065
amomin.d.rl x13, x18, (x10)
fsgnjx.d f17, f16, f17
csrrs x20, fflags, x0
binvi x15, x13, 10
sllw x19, x14, x20
fclass.s x16, f13
csrrs x14, fflags, x0
fmaxm.d f17, f17, f17
csrrs x18, fflags, x0
fmadd.d f14, f16, f14, f19, rne
csrrs x16, fflags, x0
fmin.s f17, f17, f14
csrrs x15, fflags, x0
bseti x18, x19, 13
mul x17, x17, x20
li x12, 2415919064
fsw f20, 6(x12)
csrrs x14, fflags, x0
li x11, 2415919048
flw f18, 15(x11)
csrrs x18, fflags, x0
fence.tso
fli.s f16, 256.0
csrrs x18, fflags, x0
sra x15, x13, x17
li x8, 2415919035
c.ld x13, 0(x8)
slli.uw x16, x13, 34
c.slli x19, 49
fcvt.d.w f15, x19
csrrs x14, fflags, x0
fcvt.d.wu f17, x17
csrrs x14, fflags, x0
addiw x14, x14, -417
sext.b x19, x16
fdiv.d f15, f17, f15, rtz
csrrs x17, fflags, x0
sltu x18, x18, x18
remw x20, x20, x16
fmsub.s f13, f20, f18, f18, rdn
csrrs x18, fflags, x0
fnmadd.s f18, f14, f18, f17, rne
csrrs x15, fflags, x0
li x8, 2415919062
lwu x14, 5(x8)
divu x13, x19, x13
fleq.s x14, f18, f15
csrrs x17, fflags, x0
li x10, 2415919052
c.ld x15, 8(x10)
fmsub.s f19, f15, f19, f13, rup
csrrs x18, fflags, x0
or x19, x19, x14
li x12, 2415919047
c.ld x14, 8(x12)
fltq.s x15, f19, f16
csrrs x19, fflags, x0
sll x18, x18, x16
sraiw x17, x19, 10
sext.h x18, x20
c.nop
sext.h x20, x16
ori x18, x17, 5
li x11, 2415919061
amoswap.w x18, x17, (x11)
c.slli x16, 20
li x8, 2415919045
amoor.w.aq x20, x16, (x8)
cpop x15, x20
fltq.d x15, f14, f14
csrrs x15, fflags, x0
fsqrt.d f15, f19, rdn
csrrs x15, fflags, x0
fli.d f19, 4.0
csrrs x13, fflags, x0
div x18, x13, x20
li x14, 16
csrrw x16, mcause, x14
fence.i
div x20, x17, x19
fence irw, orw
fcvt.wu.s x15, f16, dyn
csrrs x16, fflags, x0
divuw x13, x15, x14
c.subw x15, x14
sext.b x16, x16
li x10, 2415919049
amoand.w.aq x15, x13, (x10)
c.srli x14, 40
fcvtmod.w.d x19, f18, rtz
csrrs x15, fflags, x0
fcvt.s.lu f20, x20, rdn
csrrs x13, fflags, x0
fround.d f19, f19, rtz
csrrs x16, fflags, x0
slli.uw x16, x19, 2
fnmadd.s f18, f20, f14, f13, rup
csrrs x14, fflags, x0
fcvt.s.l f14, x13, rmm
csrrs x17, fflags, x0
or x15, x13, x15
c.or x15, x13
csrrsi x14, dpc, 14
bclr x17, x18, x14
fli.s f19, 0.5
csrrs x14, fflags, x0
feq.d x14, f13, f19
csrrs x17, fflags, x0
clzw x15, x13
fmsub.d f20, f19, f15, f17, dyn
csrrs x16, fflags, x0
li x12, 2415919033
amomax.w.rl x17, x15, (x12)
flt.d x18, f16, f15
csrrs x20, fflags, x0
lui x14, 794624
cpop x20, x13
sllw x16, x16, x13
sh3add x15, x13, x14
fmadd.d f15, f17, f13, f15, rmm
csrrs x16, fflags, x0
fmv.w.x f18, x20
csrrs x13, fflags, x0
fsub.d f20, f15, f16, dyn
csrrs x16, fflags, x0
c.lui x19, 0xb
remu x20, x16, x16
fmaxm.d f19, f15, f16
csrrs x20, fflags, x0
li x9, 2415919049
amomaxu.d x14, x17, (x9)
li x10, 2415919037
amoadd.d x14, x16, (x10)
fround.s f13, f15, rmm
csrrs x13, fflags, x0
srai x19, x14, 63
clzw x20, x20
sext.b x14, x20
sra x19, x14, x20
fcvt.w.s x15, f19, rdn
csrrs x16, fflags, x0
c.addi16sp sp, 16
div x13, x14, x13
clz x20, x20
li x9, 2415919055
amomaxu.w.aq x17, x15, (x9)
froundnx.d f13, f18, rdn
csrrs x15, fflags, x0
fmul.d f20, f19, f14, dyn
csrrs x19, fflags, x0
divw x19, x18, x16
sh1add x19, x18, x18
c.or x13, x14
flt.s x19, f19, f14
csrrs x14, fflags, x0
li x12, 2415919048
fsd f15, 6(x12)
csrrs x13, fflags, x0
c.addw x15, x15
slli.uw x20, x15, 13
fence.i
li x2, 2415919058
c.sdsp x15, 0(sp)
c.xor x14, x14
fleq.d x20, f18, f16
csrrs x20, fflags, x0
fmaxm.s f14, f13, f17
csrrs x17, fflags, x0
fcvt.lu.d x13, f20, rdn
csrrs x20, fflags, x0
fence.i
c.andi x14, -19
li x8, 2415919042
flw f20, 14(x8)
csrrs x13, fflags, x0
div x13, x20, x19
bclr x13, x20, x16
fmax.d f20, f17, f20
csrrs x14, fflags, x0
fmv.d.x f18, x19
csrrs x20, fflags, x0
fmv.d.x f17, x16
csrrs x19, fflags, x0
fence.tso
fcvt.l.d x16, f15, rmm
csrrs x17, fflags, x0
fence.i
csrrci x15, cycle, 13
c.srli x14, 43
fence.i
fcvt.w.d x20, f14, dyn
csrrs x19, fflags, x0
add x20, x15, x20
fmul.d f14, f16, f20, dyn
csrrs x20, fflags, x0
fltq.d x14, f13, f19
csrrs x19, fflags, x0
fle.d x14, f15, f19
csrrs x19, fflags, x0
fsub.s f14, f19, f18, rdn
csrrs x16, fflags, x0
fadd.s f14, f17, f19, rup
csrrs x19, fflags, x0
c.subw x14, x13
li x8, 2415919053
amoor.d.rl x14, x20, (x8)
froundnx.d f20, f20, dyn
csrrs x17, fflags, x0
fence.i
slti x17, x16, 270
li x8, 2415919069
amoor.d.aqrl x20, x18, (x8)
sh1add x20, x19, x20
sext.h x15, x20
bexti x16, x20, 48
fmadd.s f14, f19, f16, f13, rup
csrrs x16, fflags, x0
fcvt.lu.d x19, f20, rtz
csrrs x20, fflags, x0
sltiu x15, x17, 53
mulh x17, x19, x16
fli.s f19, 0.375
csrrs x19, fflags, x0
sh1add.uw x15, x17, x15
fle.d x18, f19, f17
csrrs x14, fflags, x0
fmadd.d f20, f19, f17, f17, rmm
csrrs x20, fflags, x0
c.lui x16, 0xfffe4
fcvt.s.wu f15, x19, rmm
csrrs x17, fflags, x0
slti x14, x17, -687
li x10, 2415919059
ld x19, 8(x10)
sext.b x20, x15
c.li x18, 6
bset x16, x19, x14
addw x15, x16, x15
fcvt.d.wu f20, x20
csrrs x13, fflags, x0
fdiv.s f16, f17, f16, rup
csrrs x19, fflags, x0
fltq.s x13, f13, f14
csrrs x15, fflags, x0
c.slli x15, 11
xori x13, x16, 1612
li x10, 2415919035
lbu x17, 10(x10)
sh2add.uw x20, x17, x13
li x11, 2415919068
amoand.w.aq x14, x15, (x11)
or x15, x19, x13
fmul.s f14, f13, f15, rdn
csrrs x17, fflags, x0
c.slli x15, 9
srli x14, x20, 21
fmax.s f20, f17, f19
csrrs x18, fflags, x0
sh2add.uw x19, x17, x16
bseti x18, x20, 61
li x2, 2415919072
c.lwsp x16, 16(sp)
li x8, 2415919058
amoand.d.rl x17, x14, (x8)
li x9, 2415919056
c.sd x14, 0(x9)
li x12, 2415919058
amoadd.w x15, x14, (x12)
sh1add.uw x15, x17, x19
fcvt.s.l f15, x13, rne
csrrs x15, fflags, x0
fnmsub.s f20, f19, f20, f16, rtz
csrrs x20, fflags, x0
srai x16, x13, 38
li x10, 2415919057
sd x19, 6(x10)
fcvt.w.d x15, f14, rdn
csrrs x13, fflags, x0
sext.b x18, x20
sext.b x15, x15
fsgnjn.s f15, f18, f19
csrrs x15, fflags, x0
divw x13, x18, x17
fmv.x.d x18, f13
csrrs x18, fflags, x0
fcvt.wu.d x13, f18, rup
csrrs x14, fflags, x0
fli.s f20, 65536.0
csrrs x18, fflags, x0
fmv.d.x f19, x17
csrrs x17, fflags, x0
fsqrt.d f18, f19, rmm
csrrs x19, fflags, x0
fence.i
c.slli x14, 57
fmadd.s f18, f15, f17, f18, rdn
csrrs x18, fflags, x0
fsqrt.d f14, f15, rmm
csrrs x18, fflags, x0
bset x14, x19, x16
sraiw x16, x14, 20
froundnx.s f15, f17, rup
csrrs x17, fflags, x0
c.srai x13, 9
orc.b x17, x18
fmv.x.d x18, f19
csrrs x19, fflags, x0
c.addw x13, x14
li x11, 2415919059
lh x18, 14(x11)
li x9, 2415919054
lw x19, 13(x9)
andi x18, x20, 853
c.or x13, x14
mulh x16, x17, x17
fcvt.lu.d x20, f15, dyn
csrrs x14, fflags, x0
fcvt.lu.d x15, f19, rne
csrrs x15, fflags, x0
li x10, 2415919063
lw x16, 1(x10)
li x12, 2415919033
ld x14, 11(x12)
sext.b x15, x16
fsgnj.s f17, f14, f14
csrrs x15, fflags, x0
addw x20, x14, x13
li x8, 2415919059
amoand.d x20, x14, (x8)
flt.d x18, f14, f13
csrrs x14, fflags, x0
li x10, 2415919070
amoswap.d x18, x17, (x10)
sh1add.uw x19, x20, x20
fsgnjx.d f16, f19, f13
csrrs x19, fflags, x0
li x10, 2415919042
amoxor.d.aqrl x15, x19, (x10)
fclass.d x18, f17
csrrs x15, fflags, x0
fcvt.wu.s x13, f14, rup
csrrs x19, fflags, x0
fcvt.d.s f19, f19
csrrs x16, fflags, x0
lui x19, 360448
fmin.s f15, f16, f13
csrrs x20, fflags, x0
feq.d x14, f18, f18
csrrs x16, fflags, x0
flt.d x14, f20, f17
csrrs x17, fflags, x0
bclri x18, x15, 16
froundnx.d f16, f17, rup
csrrs x17, fflags, x0
addi x20, x19, 1024
flt.d x14, f15, f17
csrrs x20, fflags, x0
xor x17, x18, x19
srlw x16, x20, x18
ctzw x19, x16
c.xor x13, x13
fcvt.lu.d x14, f14, rtz
csrrs x19, fflags, x0
li x9, 2415919047
sd x18, 14(x9)
li x10, 2415919035
amoor.w x18, x20, (x10)
ori x18, x17, -1467
feq.s x17, f13, f19
csrrs x17, fflags, x0
c.add x15, x14
li x11, 2415919040
c.ld x15, 16(x11)
fclass.s x18, f13
csrrs x15, fflags, x0
mulhsu x13, x20, x19
srai x18, x17, 56
li x8, 2415919043
sb x15, 6(x8)
bext x18, x15, x15
fround.s f17, f20, dyn
csrrs x16, fflags, x0
li x11, 2415919070
lb x17, 10(x11)
bseti x18, x15, 28
fmin.s f14, f15, f15
csrrs x16, fflags, x0
fdiv.s f13, f20, f16, dyn
csrrs x13, fflags, x0
li x9, 2415919057
amoadd.w x20, x17, (x9)
fmsub.s f17, f18, f13, f15, rtz
csrrs x16, fflags, x0
c.or x14, x13
slli x16, x20, 34
binv x20, x17, x20
fcvtmod.w.d x18, f20, rtz
csrrs x17, fflags, x0
fcvt.s.l f15, x17, rtz
csrrs x17, fflags, x0
li x10, 2415919059
fsd f14, 15(x10)
csrrs x20, fflags, x0
subw x15, x16, x13
subw x20, x15, x18
c.addi x17, -5
c.add x20, x13
fcvt.d.s f16, f16
csrrs x13, fflags, x0
sraw x15, x19, x20
fmax.s f19, f14, f17
csrrs x13, fflags, x0
li x10, 2415919065
amomax.d.aqrl x15, x20, (x10)
clz x14, x18
li x12, 2415919061
amoand.w.aqrl x14, x20, (x12)
ctzw x13, x20
li x8, 2415919034
ld x16, 9(x8)
minu x19, x16, x19
add x20, x14, x13
c.addi16sp sp, 16
fmv.w.x f18, x13
csrrs x19, fflags, x0
li x12, 2415919046
amoor.d.aq x20, x18, (x12)
srl x13, x13, x17
and x17, x19, x13
fence.i
li x8, 2415919040
amoand.w x16, x18, (x8)
sh2add x20, x18, x18
c.addiw x17, -20
and x13, x17, x15
fcvt.d.s f15, f19
csrrs x18, fflags, x0
li x8, 2415919036
fld f15, 2(x8)
csrrs x20, fflags, x0
fcvt.w.s x16, f18, dyn
csrrs x14, fflags, x0
sll x16, x19, x18
max x20, x17, x20
fsub.s f17, f16, f14, dyn
csrrs x16, fflags, x0
fdiv.d f15, f15, f17, rup
csrrs x16, fflags, x0
fcvt.lu.d x20, f18, dyn
csrrs x13, fflags, x0
fround.s f19, f15, rne
csrrs x20, fflags, x0
c.and x13, x13
c.and x13, x14
fli.d f14, 128.0
csrrs x14, fflags, x0
srli x17, x13, 22
sllw x20, x20, x14
clz x13, x13
fence.i
rem x16, x13, x19
fclass.s x15, f13
csrrs x13, fflags, x0
fsub.d f19, f17, f14, dyn
csrrs x18, fflags, x0
li x2, 2415919066
c.lwsp x13, 12(sp)
div x20, x19, x16
sltu x20, x20, x18
fsgnjn.s f17, f20, f20
csrrs x14, fflags, x0
ori x16, x19, 1235
sltu x18, x19, x13
srlw x13, x16, x14
mulhsu x19, x17, x15
sh1add x19, x13, x14
c.li x14, 19
divuw x17, x15, x18
fence.tso
fdiv.d f14, f18, f17, rdn
csrrs x18, fflags, x0
fence.i
sll x19, x17, x17
fence.i
fcvt.s.wu f15, x19, rmm
csrrs x20, fflags, x0
sh2add x19, x17, x14
divw x20, x14, x16
mulhu x20, x17, x16
li x11, 2415919055
sb x16, 6(x11)
cpop x14, x19
li x10, 2415919063
amoand.w.rl x13, x15, (x10)
li x12, 2415919035
fsw f18, 4(x12)
csrrs x17, fflags, x0
li x11, 2415919039
sw x15, 9(x11)
li x8, 2415919050
sb x13, 1(x8)
fcvt.d.wu f15, x19
csrrs x13, fflags, x0
fcvt.d.lu f17, x14, rdn
csrrs x20, fflags, x0
li x8, 2415919060
flw f14, 5(x8)
csrrs x15, fflags, x0
fminm.d f19, f17, f19
csrrs x15, fflags, x0
srliw x17, x18, 21
fminm.s f14, f16, f20
csrrs x15, fflags, x0
li x10, 2415919040
c.ld x15, 0(x10)
c.li x14, 7
fcvt.w.s x20, f16, dyn
csrrs x19, fflags, x0
li x2, 2415919040
c.swsp x18, 4(sp)
froundnx.s f18, f20, rtz
csrrs x20, fflags, x0
li x10, 2415919053
amomaxu.d.rl x20, x19, (x10)
fsqrt.d f16, f16, rtz
csrrs x18, fflags, x0
add x13, x15, x13
li x8, 2415919040
amominu.d.aq x14, x13, (x8)
li x11, 2415919071
flw f19, 6(x11)
csrrs x20, fflags, x0
fclass.s x17, f19
csrrs x16, fflags, x0
li x9, 2415919050
lb x16, 6(x9)
fmsub.s f17, f17, f16, f20, rmm
csrrs x19, fflags, x0
fclass.s x18, f20
csrrs x20, fflags, x0
li x13, 4
csrrs x16, frm, x13
div x19, x14, x14
addiw x15, x15, -1096
srl x14, x19, x19
sra x17, x20, x18
feq.s x18, f19, f13
csrrs x19, fflags, x0
sltiu x19, x20, 977
fnmsub.d f13, f19, f19, f15, rne
csrrs x14, fflags, x0
c.addw x15, x14
fmsub.d f16, f15, f13, f14, dyn
csrrs x19, fflags, x0
fsgnjn.d f16, f16, f13
csrrs x17, fflags, x0
addiw x13, x18, 54
minu x15, x15, x19
li x11, 2415919059
fsw f18, 11(x11)
csrrs x14, fflags, x0
bset x20, x17, x16
fcvt.wu.d x17, f19, rup
csrrs x15, fflags, x0
fcvt.d.w f18, x20
csrrs x16, fflags, x0
sh3add.uw x13, x15, x15
froundnx.d f20, f13, rtz
csrrs x18, fflags, x0
fdiv.s f20, f15, f15, rtz
csrrs x16, fflags, x0
remuw x20, x14, x13
li x9, 2415919055
amomaxu.w.rl x17, x15, (x9)
li x11, 2415919032
lw x16, 9(x11)
fence.i
fnmsub.d f16, f17, f15, f13, dyn
csrrs x17, fflags, x0
fmaxm.d f13, f19, f17
csrrs x15, fflags, x0
li x11, 2415919063
lh x13, 8(x11)
sltu x18, x14, x14
fence.tso
addw x13, x20, x20
li x8, 2415919035
amomax.w.aqrl x17, x16, (x8)
fsqrt.d f15, f14, rup
csrrs x18, fflags, x0
fence.i
li x11, 2415919056
c.sw x13, 0(x11)
maxu x13, x18, x13
fsgnjn.d f16, f13, f16
csrrs x17, fflags, x0
srl x17, x16, x14
fsgnjn.s f19, f20, f13
csrrs x18, fflags, x0
sh3add.uw x19, x19, x16
add x18, x19, x18
li x11, 2415919046
fsw f18, 10(x11)
csrrs x18, fflags, x0
li x11, 2415919066
amoor.w.rl x18, x19, (x11)
fdiv.s f14, f13, f18, rne
csrrs x18, fflags, x0
c.addw x13, x15
fmv.x.w x15, f18
csrrs x18, fflags, x0
li x9, 2415919049
amoadd.d.aq x19, x14, (x9)
slliw x18, x18, 17
li x10, 2415919060
amoor.w.aq x17, x16, (x10)
sllw x19, x19, x13
zext.h x14, x17
c.andi x14, 28
fminm.d f14, f13, f15
csrrs x19, fflags, x0
li x8, 2415919065
amoswap.w x16, x15, (x8)
c.lui x16, 0x3
fence.i
srlw x16, x17, x16
fminm.d f19, f13, f18
csrrs x19, fflags, x0
li x10, 2415919056
amoswap.d x17, x20, (x10)
fsqrt.d f18, f16, dyn
csrrs x14, fflags, x0
fsub.s f14, f20, f14, dyn
csrrs x15, fflags, x0
remw x17, x14, x13
feq.s x20, f20, f14
csrrs x17, fflags, x0
xori x14, x17, -1761
fmv.x.d x13, f17
csrrs x19, fflags, x0
fltq.s x19, f13, f13
csrrs x17, fflags, x0
sra x18, x14, x17
fmul.s f15, f20, f20, rdn
csrrs x19, fflags, x0
fence.i
fcvt.s.l f18, x18, rtz
csrrs x17, fflags, x0
fcvt.d.s f15, f14
csrrs x13, fflags, x0
binv x16, x15, x15
li x12, 2415919038
c.sd x14, 0(x12)
fnmadd.d f19, f20, f16, f13, dyn
csrrs x14, fflags, x0
clz x16, x17
fminm.s f14, f15, f13
csrrs x17, fflags, x0
srli x19, x19, 53
li x10, 2415919032
amomax.w.aq x14, x13, (x10)
feq.d x16, f20, f13
csrrs x15, fflags, x0
srlw x19, x19, x19
li x11, 2415919053
amomax.w.aq x13, x18, (x11)
divw x20, x14, x16
sh3add.uw x14, x15, x13
c.slli x14, 14
fcvt.s.w f17, x14, rne
csrrs x18, fflags, x0
fence.i
c.add x20, x16
fcvt.s.d f17, f18, dyn
csrrs x20, fflags, x0
flt.s x20, f19, f20
csrrs x19, fflags, x0
fminm.s f20, f15, f19
csrrs x18, fflags, x0
fmul.d f19, f16, f20, rmm
csrrs x15, fflags, x0
li x11, 2415919063
sh x16, 13(x11)
li x11, 2415919051
sh x19, 7(x11)
froundnx.s f14, f13, dyn
csrrs x19, fflags, x0
xori x19, x14, -1458
flt.d x17, f15, f14
csrrs x20, fflags, x0
c.srai x14, 46
fcvt.d.lu f18, x14, rmm
csrrs x20, fflags, x0
lui x20, 180224
fcvt.s.wu f19, x15, dyn
csrrs x16, fflags, x0
li x12, 2415919069
amoadd.w.rl x19, x18, (x12)
li x9, 2415919069
sh x18, 7(x9)
sltu x19, x20, x16
fsgnj.d f14, f14, f15
csrrs x14, fflags, x0
fence.tso
fcvt.w.s x20, f13, dyn
csrrs x18, fflags, x0
bset x13, x16, x14
div x20, x16, x17
li x8, 2415919068
fsd f13, 0(x8)
csrrs x13, fflags, x0
sext.b x18, x19
divuw x18, x15, x16
li x10, 2415919050
amomax.w.rl x15, x14, (x10)
c.li x13, -18
bext x14, x14, x18
li x2, 2415919040
c.swsp x18, 4(sp)
c.addi x13, -2
fnmadd.s f13, f19, f20, f14, dyn
csrrs x19, fflags, x0
ctz x19, x20
addiw x15, x14, 1380
fcvt.s.lu f14, x16, dyn
csrrs x19, fflags, x0
slliw x19, x17, 5
slti x18, x19, -1764
li x12, 2415919072
fld f16, 6(x12)
csrrs x17, fflags, x0
fmax.s f19, f14, f18
csrrs x20, fflags, x0
sub x15, x18, x14
binvi x18, x20, 60
fsub.s f14, f18, f14, rtz
csrrs x17, fflags, x0
sra x20, x19, x19
binv x16, x14, x16
fminm.d f15, f17, f18
csrrs x17, fflags, x0
fli.d f19, 0.3125
csrrs x13, fflags, x0
froundnx.d f16, f19, rtz
csrrs x18, fflags, x0
li x8, 2415919056
amoswap.d.rl x15, x18, (x8)
c.andi x14, -30
fltq.s x16, f13, f18
csrrs x20, fflags, x0
fleq.s x17, f14, f20
csrrs x18, fflags, x0
li x11, 2415919053
amoswap.w.aq x15, x19, (x11)
fence ow, ior
li x2, 2415919067
c.lwsp x20, 8(sp)
li x2, 2415919049
c.ldsp x14, 0(sp)
fclass.s x19, f14
csrrs x16, fflags, x0
sllw x18, x15, x17
fmul.s f13, f14, f19, rmm
csrrs x18, fflags, x0
li x8, 2415919071
flw f13, 12(x8)
csrrs x18, fflags, x0
li x8, 2415919054
lw x20, 6(x8)
or x15, x15, x14
c.li x15, 0
fcvt.wu.d x13, f14, rtz
csrrs x17, fflags, x0
fcvtmod.w.d x14, f13, rtz
csrrs x13, fflags, x0
li x2, 2415919063
c.lwsp x19, 0(sp)
fclass.d x13, f19
csrrs x14, fflags, x0
fmadd.d f16, f20, f19, f18, rtz
csrrs x16, fflags, x0
fminm.d f20, f17, f13
csrrs x18, fflags, x0
min x17, x20, x20
or x17, x19, x18
fsgnjn.s f16, f16, f16
csrrs x15, fflags, x0
fminm.s f20, f13, f19
csrrs x15, fflags, x0
li x2, 2415919051
c.lwsp x20, 0(sp)
max x18, x18, x14
li x8, 2415919036
lbu x13, 7(x8)
fdiv.s f20, f16, f14, rdn
csrrs x16, fflags, x0
bexti x15, x14, 26
remuw x16, x16, x17
li x8, 2415919034
amominu.w.aqrl x16, x16, (x8)
li x11, 2415919061
amomax.d.aq x14, x18, (x11)
fnmadd.s f19, f19, f17, f20, dyn
csrrs x16, fflags, x0
c.slli x20, 44
mulhu x16, x14, x16
slliw x17, x20, 10
remw x19, x19, x13
cpopw x19, x15
li x11, 2415919041
amoswap.d.aq x19, x15, (x11)
li x12, 2415919048
c.ld x13, 0(x12)
c.addi x16, -5
fcvt.lu.s x20, f17, dyn
csrrs x13, fflags, x0
li x12, 2415919033
amoxor.d x17, x17, (x12)
li x15, -8727050064735947855
csrrc x17, time, x15
fltq.d x17, f14, f18
csrrs x19, fflags, x0
divu x17, x20, x18
c.addw x14, x15
binv x17, x17, x20
sh1add x14, x14, x14
remuw x16, x20, x14
fcvt.d.w f17, x13
csrrs x13, fflags, x0
c.mv x13, x15
c.sub x15, x14
li x8, 2415919069
amoor.d.aq x20, x18, (x8)
c.addw x15, x14
li x2, 2415919035
c.lwsp x15, 4(sp)
fcvt.lu.s x20, f13, dyn
csrrs x13, fflags, x0
clzw x14, x18
froundnx.d f13, f18, rtz
csrrs x15, fflags, x0
c.addi16sp sp, 16
fli.s f19, 0.375
csrrs x18, fflags, x0
fsgnjn.d f13, f19, f18
csrrs x13, fflags, x0
li x8, 2415919068
amominu.w.aqrl x14, x17, (x8)
li x8, 2415919068
c.lw x13, 4(x8)
li x8, 2415919063
amoadd.d.aq x16, x16, (x8)
li x10, 2415919046
lwu x13, 4(x10)
sh2add.uw x14, x16, x19
minu x14, x13, x20
sext.h x14, x15
sh1add x17, x13, x16
sub x15, x15, x16
c.srli x14, 41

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