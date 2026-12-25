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
li x13, 0xbf193d1767042269
li x14, 0xbdc12b62756f6e08
li x15, 0x808acced6437f23b
li x16, 0x116ee57f3b153d70
li x17, 0x43ee234ad8ede1dd
li x18, 0x3894b90214860056
li x19, 0x39cd4d0f11d07a1d
li x20, 0x31c731732fb7c96d
li x8, 0xfa3ab900de92c3e6
fmv.d.x f13, x8
li x8, 0xa39c30eb2f745b72
fmv.d.x f14, x8
li x8, 0x9b3436e009ab665a
fmv.d.x f15, x8
li x8, 0x816c61c22e13869e
fmv.d.x f16, x8
li x8, 0x2ca2bd78a17b39e0
fmv.d.x f17, x8
li x8, 0x8881f7869f6c84d2
fmv.d.x f18, x8
li x8, 0xc1b47f7484dc07df
fmv.d.x f19, x8
li x8, 0x4f2c39808866e01
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfb0f246c09b2df9
sd x10, 0(x9)
li x10, 0xbf596b37f3fa69d0
sd x10, 8(x9)
li x10, 0x61a572a87176081c
sd x10, 16(x9)
li x10, 0xd9d34362e2e27689
sd x10, 24(x9)
li x10, 0xf73602e1cfb01ffc
sd x10, 32(x9)
li x10, 0x7669201e094afe20
sd x10, 40(x9)
li x10, 0xe0959d7bc1d80f63
sd x10, 48(x9)
li x10, 0x3ec357dc0c51656f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.addw x14, x13
li x10, 2415919038
amomax.d.rl x20, x15, (x10)
xori x17, x17, 1019
fcvt.d.l f15, x18, rdn
csrrs x15, fflags, x0
remuw x20, x14, x16
fmin.s f16, f15, f17
csrrs x19, fflags, x0
c.sub x14, x13
addw x14, x20, x17
ori x16, x19, 1892
and x17, x18, x17
fcvt.w.d x14, f17, rdn
csrrs x20, fflags, x0
fle.s x18, f17, f18
csrrs x19, fflags, x0
flt.s x18, f15, f14
csrrs x20, fflags, x0
fence.i
fcvt.s.w f16, x19, rdn
csrrs x17, fflags, x0
sltu x18, x16, x14
feq.s x18, f20, f18
csrrs x16, fflags, x0
xor x18, x16, x19
remuw x16, x17, x20
fltq.s x16, f13, f13
csrrs x17, fflags, x0
fcvt.lu.d x15, f18, rne
csrrs x18, fflags, x0
ctzw x18, x13
srli x17, x14, 22
fmsub.s f17, f18, f19, f17, rtz
csrrs x20, fflags, x0
fmul.s f17, f14, f17, dyn
csrrs x13, fflags, x0
minu x16, x20, x15
add.uw x13, x13, x15
fcvt.l.s x15, f20, dyn
csrrs x13, fflags, x0
fnmadd.s f20, f17, f20, f15, rtz
csrrs x15, fflags, x0
slti x18, x15, 278
minu x15, x16, x16
fnmsub.s f19, f17, f13, f18, rdn
csrrs x15, fflags, x0
sllw x18, x16, x20
c.add x13, x14
li x8, 2415919072
lh x16, 16(x8)
fsgnjx.d f17, f17, f15
csrrs x19, fflags, x0
subw x16, x16, x19
fmin.s f14, f16, f20
csrrs x13, fflags, x0
mulh x20, x17, x19
fmadd.d f16, f18, f13, f18, dyn
csrrs x20, fflags, x0
fmv.x.d x17, f18
csrrs x14, fflags, x0
fmaxm.d f18, f17, f13
csrrs x17, fflags, x0
fadd.d f17, f13, f14, rmm
csrrs x15, fflags, x0
c.and x14, x15
slti x14, x14, -1741
li x9, 2415919052
amomax.w.aqrl x16, x20, (x9)
fcvt.s.wu f15, x18, rne
csrrs x19, fflags, x0
froundnx.s f16, f18, rup
csrrs x16, fflags, x0
fmv.d.x f20, x18
csrrs x14, fflags, x0
fcvt.d.l f17, x13, rne
csrrs x16, fflags, x0
fmaxm.s f20, f18, f18
csrrs x15, fflags, x0
fcvt.d.wu f20, x15
csrrs x14, fflags, x0
li x9, 2415919049
amoand.d x15, x13, (x9)
li x11, 2415919070
amomin.d.aqrl x17, x19, (x11)
mulhu x16, x19, x14
li x12, 2415919040
amoswap.d.aqrl x18, x18, (x12)
xor x13, x18, x18
li x9, 2415919052
fsd f16, 12(x9)
csrrs x13, fflags, x0
slli.uw x14, x16, 19
fltq.d x17, f20, f17
csrrs x15, fflags, x0
sh1add x13, x15, x19
c.li x20, 3
fmin.d f16, f13, f20
csrrs x17, fflags, x0
sh1add x20, x14, x14
fcvt.w.d x19, f14, rdn
csrrs x13, fflags, x0
fsgnjx.s f20, f15, f13
csrrs x13, fflags, x0
fsgnj.d f16, f15, f16
csrrs x16, fflags, x0
c.or x13, x14
fle.s x14, f14, f18
csrrs x13, fflags, x0
fmax.s f16, f15, f15
csrrs x16, fflags, x0
fcvt.d.s f16, f19
csrrs x19, fflags, x0
sllw x20, x14, x15
sraw x17, x14, x18
fle.s x14, f16, f19
csrrs x19, fflags, x0
li x9, 2415919064
lbu x13, 11(x9)
remw x16, x16, x14
andi x19, x13, 1949
fmsub.s f17, f15, f14, f15, dyn
csrrs x16, fflags, x0
fsgnjn.s f18, f18, f18
csrrs x18, fflags, x0
clz x18, x19
c.or x13, x14
froundnx.d f17, f13, rdn
csrrs x13, fflags, x0
fcvt.s.l f16, x14, rne
csrrs x15, fflags, x0
fcvt.s.wu f13, x13, rup
csrrs x14, fflags, x0
li x11, 2415919043
amomaxu.w.rl x13, x18, (x11)
li x2, 2415919035
c.lwsp x13, 12(sp)
bexti x18, x16, 26
c.xor x13, x15
li x9, 2415919059
amomin.w.aq x15, x13, (x9)
bclr x18, x18, x17
fence.i
andi x13, x14, 582
divu x15, x20, x13
li x2, 2415919037
c.ldsp x16, 8(sp)
sraw x19, x15, x18
fcvt.wu.s x13, f14, dyn
csrrs x16, fflags, x0
fcvt.w.d x14, f13, rup
csrrs x19, fflags, x0
ctzw x20, x17
slti x13, x13, -379
c.addiw x17, 9
froundnx.d f18, f18, rmm
csrrs x15, fflags, x0
fmax.d f15, f16, f16
csrrs x13, fflags, x0
slliw x19, x13, 0
andi x13, x19, 598
c.subw x14, x14
li x11, 2415919034
amoswap.w x14, x14, (x11)
fence.tso
div x19, x15, x13
fmsub.d f15, f17, f13, f15, rne
csrrs x16, fflags, x0
cpopw x19, x19
mulw x20, x14, x15
sh3add x14, x15, x20
li x2, 2415919033
c.ldsp x16, 0(sp)
fsqrt.s f13, f18, rmm
csrrs x17, fflags, x0
sltiu x15, x20, -357
fcvt.d.l f15, x15, dyn
csrrs x14, fflags, x0
fsqrt.s f14, f13, rmm
csrrs x14, fflags, x0
fmadd.d f17, f17, f15, f20, dyn
csrrs x16, fflags, x0
mulhu x17, x17, x13
sh1add x19, x19, x13
flt.s x14, f17, f17
csrrs x18, fflags, x0
ctzw x13, x20
fnmadd.s f20, f14, f13, f13, rdn
csrrs x20, fflags, x0
li x9, 2415919040
amoadd.w x19, x15, (x9)
li x11, 2415919061
lb x17, 14(x11)
c.or x15, x15
li x2, 2415919042
c.swsp x14, 0(sp)
c.add x16, x18
c.and x15, x13
fence.i
sllw x14, x18, x16
mulhsu x17, x16, x13
fcvt.s.wu f14, x19, rdn
csrrs x18, fflags, x0
sh3add.uw x14, x14, x19
fcvt.s.d f18, f17, dyn
csrrs x15, fflags, x0
divuw x17, x14, x14
li x11, 2415919066
sh x17, 13(x11)
li x2, 2415919035
c.swsp x13, 16(sp)
mulhu x16, x19, x17
fcvtmod.w.d x18, f14, rtz
csrrs x19, fflags, x0
c.sub x13, x13
add x17, x17, x15
li x2, 2415919054
c.lwsp x19, 12(sp)
li x10, 2415919038
lb x18, 0(x10)
sllw x20, x13, x13
add x14, x20, x13
clz x18, x16
fle.s x16, f17, f14
csrrs x17, fflags, x0
div x15, x19, x17
fcvt.wu.s x18, f17, dyn
csrrs x16, fflags, x0
subw x19, x18, x15
fsub.d f15, f18, f16, rtz
csrrs x17, fflags, x0
flt.s x15, f17, f14
csrrs x15, fflags, x0
mulhu x14, x16, x18
lui x14, 507904
fmul.s f17, f13, f14, dyn
csrrs x20, fflags, x0
li x12, 2415919056
amomax.w x17, x13, (x12)
fnmadd.s f18, f13, f15, f20, rtz
csrrs x16, fflags, x0
fminm.d f20, f16, f15
csrrs x15, fflags, x0
li x10, 2415919058
flw f18, 8(x10)
csrrs x17, fflags, x0
fli.d f15, 0x1.0p-8
csrrs x13, fflags, x0
fcvt.d.lu f18, x19, dyn
csrrs x13, fflags, x0
bext x20, x15, x13
fnmadd.d f20, f20, f20, f17, dyn
csrrs x15, fflags, x0
fence.i
bexti x15, x16, 30
fli.s f17, 0.875
csrrs x19, fflags, x0
clzw x18, x13
li x11, 2415919054
sw x13, 15(x11)
fcvt.d.lu f20, x13, dyn
csrrs x17, fflags, x0
li x9, 2415919041
lhu x16, 11(x9)
fence.i
sltu x15, x13, x17
max x16, x17, x13
addw x15, x17, x13
addi x13, x19, 413
fmin.d f18, f20, f17
csrrs x20, fflags, x0
fmadd.d f19, f14, f19, f14, rmm
csrrs x20, fflags, x0
li x12, 2415919033
flw f17, 4(x12)
csrrs x14, fflags, x0
remuw x13, x13, x13
fmin.s f15, f13, f19
csrrs x16, fflags, x0
li x11, 2415919032
amoxor.w x13, x18, (x11)
c.srli x15, 17
fence.i
fround.d f14, f13, dyn
csrrs x18, fflags, x0
xori x19, x17, 1654
slli.uw x16, x15, 48
sraw x14, x19, x14
binv x19, x20, x18
c.srli x13, 22
bclr x14, x20, x17
slti x13, x19, -273
clz x17, x13
sh1add.uw x18, x15, x13
c.srli x13, 52
or x20, x18, x17
fsgnj.d f18, f19, f20
csrrs x20, fflags, x0
fmul.d f16, f17, f16, rne
csrrs x15, fflags, x0
sltu x14, x19, x19
fmin.d f15, f16, f18
csrrs x18, fflags, x0
li x2, 2415919068
c.lwsp x14, 12(sp)
li x12, 2415919058
sw x15, 7(x12)
li x12, 2415919057
lh x14, 10(x12)
bexti x18, x20, 12
bclr x14, x20, x20
li x11, 2415919052
amomaxu.w.rl x13, x19, (x11)
cpopw x18, x20
fmadd.s f15, f13, f18, f16, dyn
csrrs x13, fflags, x0
add x17, x20, x14
c.add x19, x17
lui x16, 1028096
sll x19, x16, x20
c.ebreak
li x9, 2415919052
amoadd.w.rl x16, x18, (x9)
c.sub x13, x14
fsgnjx.d f13, f13, f20
csrrs x20, fflags, x0
clzw x17, x16
ctz x20, x16
c.and x13, x13
fcvt.d.lu f20, x18, rup
csrrs x18, fflags, x0
fclass.s x16, f19
csrrs x20, fflags, x0
fcvt.s.w f19, x16, rdn
csrrs x19, fflags, x0
li x9, 2415919070
lbu x14, 4(x9)
fcvt.lu.d x19, f16, dyn
csrrs x14, fflags, x0
froundnx.s f17, f15, rmm
csrrs x16, fflags, x0
li x10, 2415919047
fsd f17, 10(x10)
csrrs x15, fflags, x0
fence.i
fcvtmod.w.d x14, f19, rtz
csrrs x14, fflags, x0
sh3add x18, x17, x13
bset x13, x14, x20
sra x14, x15, x17
bset x18, x18, x14
sltu x15, x18, x16
divuw x16, x17, x19
fence.tso
c.srli x15, 44
zext.h x20, x17
li x11, 2415919043
fld f14, 1(x11)
csrrs x15, fflags, x0
fcvt.w.d x15, f16, rtz
csrrs x14, fflags, x0
fmv.d.x f16, x18
csrrs x15, fflags, x0
fle.d x17, f15, f14
csrrs x19, fflags, x0
li x9, 2415919062
c.sw x13, 4(x9)
c.li x17, -1
div x15, x19, x20
fcvt.s.lu f19, x19, rmm
csrrs x13, fflags, x0
c.addw x13, x15
fmin.d f14, f15, f17
csrrs x19, fflags, x0
fence io, w
fence.i
fmax.s f19, f19, f15
csrrs x14, fflags, x0
c.addw x15, x15
li x8, 2415919038
sh x20, 3(x8)
clzw x14, x13
sub x17, x20, x16
fcvt.lu.s x19, f18, dyn
csrrs x19, fflags, x0
li x10, 2415919058
c.sd x13, 0(x10)
fmaxm.s f14, f17, f17
csrrs x19, fflags, x0
fmul.d f15, f15, f15, rtz
csrrs x13, fflags, x0
sh3add x15, x20, x15
mulh x14, x15, x18
li x11, 2415919033
amoxor.w.rl x14, x14, (x11)
fminm.d f14, f15, f14
csrrs x18, fflags, x0
c.li x14, -17
fmin.d f18, f19, f20
csrrs x13, fflags, x0
fmul.s f18, f14, f14, dyn
csrrs x13, fflags, x0
li x9, 2415919057
c.lw x15, 0(x9)
li x2, 2415919044
c.lwsp x13, 8(sp)
fence.i
fence.tso
fminm.d f15, f18, f16
csrrs x18, fflags, x0
fnmadd.d f15, f15, f15, f17, rne
csrrs x20, fflags, x0
divw x14, x13, x13
sraiw x18, x14, 4
fnmsub.s f16, f19, f18, f20, rup
csrrs x16, fflags, x0
c.subw x13, x13
fadd.d f20, f19, f19, rne
csrrs x19, fflags, x0
fcvt.d.wu f19, x16
csrrs x14, fflags, x0
li x10, 2415919065
fsw f18, 15(x10)
csrrs x16, fflags, x0
fmax.d f14, f19, f18
csrrs x16, fflags, x0
sh1add.uw x15, x20, x19
fcvt.s.d f16, f14, dyn
csrrs x13, fflags, x0
fleq.s x17, f18, f18
csrrs x18, fflags, x0
sltiu x20, x16, 1869
li x12, 2415919035
amomin.w.aq x19, x18, (x12)
li x2, 2415919056
c.lwsp x17, 0(sp)
fdiv.d f18, f16, f19, rtz
csrrs x18, fflags, x0
li x11, 2415919066
sh x20, 9(x11)
subw x19, x17, x16
fmv.w.x f20, x20
csrrs x18, fflags, x0
binv x17, x18, x14
cpop x15, x13
sltu x20, x16, x20
fminm.d f16, f16, f17
csrrs x16, fflags, x0
li x12, 2415919037
amomin.d x13, x20, (x12)
fmv.w.x f16, x17
csrrs x16, fflags, x0
li x9, 2415919044
sh x14, 0(x9)
li x12, 2415919068
amomin.w.aqrl x18, x18, (x12)
sllw x13, x18, x14
fence.i
c.add x18, x14
c.and x13, x15
minu x14, x14, x20
sh2add x13, x16, x20
li x10, 2415919042
amoswap.w.aqrl x19, x17, (x10)
addw x15, x15, x18
li x10, 2415919061
amoor.w.rl x14, x16, (x10)
fmv.d.x f18, x20
csrrs x16, fflags, x0
slliw x13, x17, 15
fsgnj.s f16, f19, f19
csrrs x14, fflags, x0
maxu x15, x18, x13
bclr x20, x17, x16
clz x15, x17
fle.s x18, f14, f16
csrrs x16, fflags, x0
fleq.d x14, f14, f19
csrrs x18, fflags, x0
fcvt.d.l f18, x18, rmm
csrrs x19, fflags, x0
li x12, 2415919038
c.ld x15, 16(x12)
bext x18, x13, x16
and x16, x13, x13
li x9, 2415919063
sw x20, 9(x9)
fcvt.d.l f20, x17, rdn
csrrs x16, fflags, x0
lui x20, 618496
bseti x18, x20, 63
fmv.d.x f13, x18
csrrs x18, fflags, x0
mulhsu x16, x18, x13
c.nop
fdiv.s f20, f20, f17, dyn
csrrs x18, fflags, x0
fmaxm.d f18, f16, f17
csrrs x15, fflags, x0
sh1add.uw x18, x16, x14
sh1add x14, x18, x15
fsgnjx.d f18, f13, f17
csrrs x15, fflags, x0
fmax.d f19, f17, f16
csrrs x19, fflags, x0
fsgnjn.d f20, f17, f14
csrrs x15, fflags, x0
fle.d x19, f13, f20
csrrs x20, fflags, x0
fcvt.w.s x14, f18, dyn
csrrs x14, fflags, x0
li x9, 2415919063
amoor.w.aqrl x16, x13, (x9)
fsgnj.s f20, f13, f19
csrrs x18, fflags, x0
fmul.s f19, f15, f17, dyn
csrrs x14, fflags, x0
fltq.d x14, f17, f16
csrrs x20, fflags, x0
fsgnj.s f14, f19, f15
csrrs x19, fflags, x0
fltq.d x14, f14, f16
csrrs x20, fflags, x0
c.andi x13, 30
subw x18, x17, x14
fround.s f13, f13, dyn
csrrs x14, fflags, x0
addi x18, x14, -278
li x12, 2415919051
amoxor.w.aq x17, x18, (x12)
fli.d f17, 16.0
csrrs x19, fflags, x0
li x10, 2415919056
lhu x15, 15(x10)
bclri x20, x17, 35
fclass.d x17, f20
csrrs x20, fflags, x0
flt.s x20, f16, f17
csrrs x20, fflags, x0
fle.s x19, f16, f20
csrrs x16, fflags, x0
fcvt.s.wu f17, x13, rup
csrrs x19, fflags, x0
clz x14, x20
remw x20, x14, x20
subw x18, x15, x19
fsqrt.d f18, f19, rdn
csrrs x18, fflags, x0
li x15, -9223372036854775787
csrrs x17, mcause, x15
sub x15, x19, x13
fmaxm.s f16, f20, f16
csrrs x18, fflags, x0
sltiu x13, x19, 701
c.and x15, x15
fmv.x.w x19, f19
csrrs x17, fflags, x0
li x10, 2415919058
amomaxu.w.aq x17, x18, (x10)
sraiw x18, x18, 9
li x11, 2415919062
c.lw x14, 16(x11)
c.srli x14, 31
fcvtmod.w.d x14, f13, rtz
csrrs x19, fflags, x0
mulhu x19, x13, x16
srlw x15, x19, x15
li x12, 2415919032
amominu.w.aq x18, x20, (x12)
c.ebreak
li x12, 2415919066
amomax.d x17, x15, (x12)
sraw x17, x14, x13
c.add x14, x13
fmul.s f19, f16, f14, rtz
csrrs x18, fflags, x0
srai x13, x14, 36
li x9, 2415919041
sw x18, 11(x9)
li x8, 2415919055
amoand.w.aqrl x17, x13, (x8)
fcvt.s.lu f16, x13, rne
csrrs x18, fflags, x0
fcvt.s.lu f19, x17, rdn
csrrs x16, fflags, x0
subw x13, x14, x18
fsgnjn.s f19, f14, f17
csrrs x17, fflags, x0
li x9, 2415919045
c.sd x15, 8(x9)
fmin.s f13, f16, f14
csrrs x19, fflags, x0
c.addiw x13, -5
li x11, 2415919038
amoswap.d x13, x18, (x11)
slli x20, x19, 46
fence.i
cpop x20, x13
bset x17, x14, x15
fence.i
srl x20, x13, x20
fltq.d x19, f16, f14
csrrs x19, fflags, x0
fminm.s f17, f14, f19
csrrs x13, fflags, x0
fcvt.s.wu f15, x20, rtz
csrrs x17, fflags, x0
fclass.d x17, f13
csrrs x13, fflags, x0
addi x18, x16, 1239
remuw x15, x17, x20
li x11, 2415919054
fld f17, 16(x11)
csrrs x13, fflags, x0
froundnx.d f14, f19, rdn
csrrs x18, fflags, x0
li x11, 2415919032
c.sd x13, 16(x11)
and x17, x13, x20
binv x18, x15, x18
fcvtmod.w.d x20, f13, rtz
csrrs x19, fflags, x0
fcvt.d.s f16, f15
csrrs x19, fflags, x0
c.sub x15, x13
fsqrt.d f13, f19, rtz
csrrs x14, fflags, x0
c.addiw x14, 8
li x8, 2415919038
c.lw x14, 4(x8)
ctz x20, x20
li x9, 2415919049
amominu.d.aq x15, x18, (x9)
zext.h x13, x15
fcvt.lu.s x16, f14, dyn
csrrs x14, fflags, x0
divuw x15, x20, x14
sltiu x13, x16, -298
li x11, 2415919056
amominu.w x17, x14, (x11)
fmadd.s f15, f17, f19, f16, dyn
csrrs x17, fflags, x0
li x9, 2415919057
amoor.w.aqrl x15, x19, (x9)
fcvt.lu.s x19, f18, rdn
csrrs x19, fflags, x0
fminm.d f13, f16, f14
csrrs x18, fflags, x0
li x12, 2415919066
c.sw x14, 0(x12)
fleq.d x17, f18, f13
csrrs x17, fflags, x0
add.uw x19, x15, x15
fcvt.s.w f19, x16, rtz
csrrs x16, fflags, x0
li x11, 2415919068
amomin.d x19, x20, (x11)
c.srai x14, 11
divu x14, x18, x18
slt x20, x20, x20
fcvt.d.wu f14, x18
csrrs x19, fflags, x0
fround.d f17, f13, dyn
csrrs x13, fflags, x0
max x18, x15, x20
max x13, x14, x20
fsqrt.d f19, f16, dyn
csrrs x17, fflags, x0
fcvt.wu.d x14, f15, rne
csrrs x18, fflags, x0
fcvt.s.w f19, x15, dyn
csrrs x20, fflags, x0
li x11, 2415919061
lhu x16, 13(x11)
li x10, 2415919042
amoxor.w.rl x13, x20, (x10)
sh2add x16, x19, x19
li x10, 2415919033
amoand.d.aqrl x13, x20, (x10)
xor x17, x14, x16
li x12, 2415919035
c.lw x15, 0(x12)
froundnx.s f20, f15, rup
csrrs x20, fflags, x0
fsgnj.s f19, f20, f20
csrrs x17, fflags, x0
li x11, 2415919070
amoand.d.aq x14, x17, (x11)
ori x15, x16, 264
fmaxm.s f17, f20, f17
csrrs x16, fflags, x0
fleq.s x14, f20, f16
csrrs x18, fflags, x0
li x9, 2415919065
amomax.w.aq x16, x14, (x9)
fence.i
flt.s x16, f20, f18
csrrs x19, fflags, x0
c.xor x15, x14
fmax.d f20, f16, f16
csrrs x20, fflags, x0
fcvt.w.s x16, f19, dyn
csrrs x13, fflags, x0
sltiu x17, x20, -1333
c.add x15, x17
clz x19, x19
mulh x19, x18, x19
bseti x18, x19, 3
fmv.w.x f13, x20
csrrs x19, fflags, x0
fcvt.s.d f20, f15, dyn
csrrs x13, fflags, x0
bclr x14, x13, x14
li x9, 2415919043
ld x14, 16(x9)
c.lui x13, 0xfffe9
slli.uw x13, x18, 11
sllw x15, x17, x18
bext x17, x20, x17
ctz x20, x13
li x10, 2415919059
amoadd.w.aq x16, x18, (x10)
bclr x19, x15, x16
xor x15, x16, x19
fle.d x20, f17, f14
csrrs x13, fflags, x0
li x9, 2415919056
amoadd.d x17, x17, (x9)
li x9, 2415919042
sd x19, 8(x9)
li x11, 2415919072
amomax.d.aqrl x13, x16, (x11)
sltiu x17, x19, -553
fdiv.d f13, f16, f18, dyn
csrrs x17, fflags, x0
li x11, 2415919042
sh x19, 10(x11)
li x12, 2415919041
amoadd.d.rl x13, x20, (x12)
xori x19, x20, -941
fcvt.wu.s x17, f13, dyn
csrrs x17, fflags, x0
li x12, 2415919053
amoxor.d x20, x15, (x12)
fcvt.w.d x16, f14, rdn
csrrs x17, fflags, x0
fmin.d f20, f14, f16
csrrs x16, fflags, x0
fence.i
xori x18, x15, -960
mulhu x13, x15, x15
li x11, 2415919055
amoswap.w x18, x20, (x11)
fence io, i
li x13, 74
csrrc x20, fcsr, x13
srli x16, x18, 31
fcvt.d.w f19, x20
csrrs x16, fflags, x0
li x2, 2415919065
c.sdsp x20, 0(sp)
fltq.d x13, f16, f19
csrrs x18, fflags, x0
fcvt.d.lu f20, x16, dyn
csrrs x16, fflags, x0
xori x14, x16, 110
zext.h x19, x20
subw x18, x14, x14
max x16, x17, x20
ctz x13, x18
fli.d f17, 0x1.0p-8
csrrs x14, fflags, x0
mulw x16, x13, x17
li x2, 2415919036
c.sdsp x14, 8(sp)
lui x17, 806912
fence.i
fmsub.d f15, f20, f18, f13, rdn
csrrs x19, fflags, x0
fsub.d f19, f13, f20, rne
csrrs x15, fflags, x0
sh3add.uw x20, x17, x16
fsgnjx.d f16, f20, f15
csrrs x18, fflags, x0
sh3add x14, x18, x19
li x2, 2415919071
c.lwsp x14, 16(sp)
ctz x15, x14
fnmadd.s f14, f13, f20, f16, rup
csrrs x18, fflags, x0
fcvt.s.lu f15, x19, rdn
csrrs x20, fflags, x0
fadd.s f17, f18, f20, dyn
csrrs x15, fflags, x0
li x12, 2415919035
amomaxu.w.rl x14, x13, (x12)
fclass.s x17, f16
csrrs x16, fflags, x0
rem x19, x20, x17
fence.i
divu x17, x14, x15
flt.s x18, f14, f13
csrrs x13, fflags, x0
fmax.d f15, f18, f19
csrrs x19, fflags, x0
fdiv.d f18, f15, f15, dyn
csrrs x13, fflags, x0
c.slli x15, 20
remu x15, x16, x17
c.mv x14, x17
fsgnjn.d f19, f20, f13
csrrs x13, fflags, x0
fminm.d f17, f19, f15
csrrs x13, fflags, x0
mulh x15, x16, x20
bclri x19, x13, 38
li x13, 7956832453469740099
csrrc x19, time, x13
mulh x19, x19, x17
sext.h x16, x20
feq.d x13, f20, f19
csrrs x15, fflags, x0
fence.i
c.sub x14, x14
fli.s f14, 0x1.0p-4
csrrs x14, fflags, x0
mul x15, x20, x17
feq.s x15, f13, f16
csrrs x15, fflags, x0
c.srli x13, 54
fleq.d x17, f16, f14
csrrs x14, fflags, x0
li x8, 2415919038
lbu x16, 15(x8)
c.xor x14, x13
c.addi16sp sp, 16
min x19, x15, x17
fmin.s f17, f16, f13
csrrs x20, fflags, x0
clz x18, x17
mulw x13, x15, x19
fmul.s f13, f14, f18, rup
csrrs x16, fflags, x0
fence.i
fcvt.d.l f19, x14, dyn
csrrs x19, fflags, x0
c.mv x16, x18
li x10, 2415919069
lbu x13, 5(x10)
c.add x18, x14
srlw x19, x19, x17
li x12, 2415919032
fld f16, 3(x12)
csrrs x20, fflags, x0
feq.s x16, f15, f13
csrrs x16, fflags, x0
fence iw, w
fsqrt.s f19, f17, rdn
csrrs x14, fflags, x0
sra x16, x17, x20
li x12, 2415919065
c.ld x14, 0(x12)
li x10, 2415919063
amoswap.d.aqrl x15, x19, (x10)
srai x20, x20, 43
fsgnjn.d f20, f14, f19
csrrs x17, fflags, x0
sh1add.uw x16, x16, x20
c.or x13, x14
sext.b x18, x17
c.and x14, x15
c.addi x16, 7
li x12, 2415919065
flw f15, 16(x12)
csrrs x16, fflags, x0
srai x18, x18, 44
sext.b x17, x19
li x11, 2415919060
amomax.d.aqrl x17, x17, (x11)
li x9, 2415919044
amominu.d.rl x20, x15, (x9)
fence.i
add x20, x17, x14
li x11, 2415919034
amoadd.w.rl x19, x13, (x11)
li x12, 2415919054
amomax.d x17, x18, (x12)
min x16, x19, x19
li x10, 2415919064
amoswap.d x17, x15, (x10)
sub x16, x18, x13
c.srli x15, 44
li x9, 2415919070
sd x16, 7(x9)
fcvt.wu.d x17, f13, rdn
csrrs x14, fflags, x0
li x12, 2415919072
sd x20, 8(x12)
fmv.w.x f19, x14
csrrs x20, fflags, x0
fminm.s f19, f16, f15
csrrs x16, fflags, x0
mulh x19, x17, x17
li x9, 2415919046
amomin.d.aqrl x15, x14, (x9)
li x8, 2415919040
lh x18, 14(x8)
andi x17, x15, -816
sraiw x15, x18, 4
sub x13, x17, x16
fsgnj.s f14, f13, f20
csrrs x13, fflags, x0
fltq.s x16, f15, f13
csrrs x13, fflags, x0
remw x13, x16, x19
sh1add x17, x15, x16
li x11, 2415919054
amomax.w x13, x13, (x11)
add.uw x19, x17, x14
add x19, x15, x15
c.ebreak
xor x14, x19, x18
fmax.s f16, f19, f13
csrrs x18, fflags, x0
sraiw x18, x16, 0
li x11, 2415919060
fsw f19, 7(x11)
csrrs x13, fflags, x0
mulh x20, x13, x17
csrrsi x13, dscratch1, 26
li x9, 2415919057
c.lw x14, 8(x9)
fle.d x18, f20, f18
csrrs x13, fflags, x0
li x9, 2415919047
lhu x16, 12(x9)
fcvt.d.l f14, x16, rup
csrrs x15, fflags, x0
fence.i
rem x20, x16, x14
fcvt.s.wu f20, x17, dyn
csrrs x18, fflags, x0
li x11, 2415919035
lw x18, 10(x11)
li x11, 2415919070
c.lw x13, 0(x11)
fmaxm.s f16, f14, f16
csrrs x13, fflags, x0
fnmadd.s f13, f20, f18, f15, dyn
csrrs x14, fflags, x0
fmv.d.x f14, x20
csrrs x16, fflags, x0
sraw x18, x15, x17
li x8, 2415919047
amoadd.w x17, x13, (x8)
li x2, 2415919051
c.lwsp x19, 16(sp)
li x12, 2415919033
amoxor.w x13, x14, (x12)
fmsub.d f13, f17, f16, f16, dyn
csrrs x19, fflags, x0
maxu x14, x18, x15
li x12, 2415919039
amoxor.d x16, x18, (x12)
fmv.x.d x17, f17
csrrs x15, fflags, x0
sh1add x16, x16, x14
zext.h x16, x17
fleq.d x14, f19, f19
csrrs x19, fflags, x0
slliw x16, x19, 11
fsgnjx.d f15, f18, f14
csrrs x19, fflags, x0
c.xor x13, x13
fminm.s f17, f20, f14
csrrs x19, fflags, x0
cpopw x13, x18
fsgnjn.s f17, f14, f20
csrrs x19, fflags, x0
c.or x13, x13
or x14, x15, x15
sltiu x19, x17, -610
li x2, 2415919054
c.sdsp x17, 0(sp)
bext x17, x13, x17
li x8, 2415919065
amoxor.w.rl x15, x18, (x8)
max x20, x14, x13
fcvt.w.s x16, f14, rdn
csrrs x15, fflags, x0
li x8, 2415919036
amoand.d.aqrl x16, x17, (x8)
fleq.s x15, f20, f19
csrrs x15, fflags, x0
sraiw x14, x20, 17
fsgnjx.d f13, f16, f20
csrrs x20, fflags, x0
sub x14, x14, x20
fmaxm.s f18, f20, f17
csrrs x16, fflags, x0
bclr x15, x19, x17
fminm.d f14, f16, f18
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