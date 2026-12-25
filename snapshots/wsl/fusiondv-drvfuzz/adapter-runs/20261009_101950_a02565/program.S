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
li x13, 0xa4a3e49ba3349f8e
li x14, 0x255b637c22c800d5
li x15, 0x49d1697282bde532
li x16, 0x91049e8087f7a347
li x17, 0x98dc0e0a61d9ae76
li x18, 0x21605cdcf33d1acf
li x19, 0x3eacf3fb25c99b8b
li x20, 0xa2e971da720b72a0
li x8, 0x5a7bf36b2247c278
fmv.d.x f13, x8
li x8, 0x222e4aca161ef5f
fmv.d.x f14, x8
li x8, 0x7fdc93194ca2c863
fmv.d.x f15, x8
li x8, 0xb4f669cb239d103f
fmv.d.x f16, x8
li x8, 0x26099d0766865317
fmv.d.x f17, x8
li x8, 0xcf16971b412ce2a5
fmv.d.x f18, x8
li x8, 0xfa2a04a9b013f449
fmv.d.x f19, x8
li x8, 0x4da00f0efba39398
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc93844433a4470e7
sd x10, 0(x9)
li x10, 0xe263124e1de5fd3e
sd x10, 8(x9)
li x10, 0x9f72e7e633842104
sd x10, 16(x9)
li x10, 0x2bc8c7a4b9ac62f0
sd x10, 24(x9)
li x10, 0x3607eb81f5e0c6c3
sd x10, 32(x9)
li x10, 0xec9aaf515ae41a14
sd x10, 40(x9)
li x10, 0xcc05413a06801b5c
sd x10, 48(x9)
li x10, 0x381fc34f2079914
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
max x13, x14, x19
fmax.d f19, f18, f14
csrrs x15, fflags, x0
fmaxm.s f17, f19, f15
csrrs x18, fflags, x0
fadd.s f16, f13, f14, dyn
csrrs x16, fflags, x0
min x16, x18, x13
fdiv.d f13, f17, f18, dyn
csrrs x17, fflags, x0
mulw x14, x18, x17
slli.uw x14, x15, 42
sext.h x16, x20
c.addi16sp sp, 16
fcvtmod.w.d x15, f13, rtz
csrrs x13, fflags, x0
fcvt.lu.s x20, f16, rup
csrrs x17, fflags, x0
fcvt.d.l f17, x17, dyn
csrrs x18, fflags, x0
fdiv.s f19, f14, f18, dyn
csrrs x20, fflags, x0
c.srai x13, 28
li x11, 2415919041
amomin.w.rl x20, x17, (x11)
sraw x16, x16, x14
srl x17, x17, x17
fmadd.s f14, f19, f15, f19, rtz
csrrs x18, fflags, x0
fmax.d f17, f13, f20
csrrs x18, fflags, x0
fcvt.lu.d x17, f13, rne
csrrs x20, fflags, x0
sllw x20, x20, x14
li x8, 2415919051
amoor.d x14, x13, (x8)
bclri x17, x15, 8
li x8, 2415919044
sd x17, 4(x8)
fsgnjx.s f18, f18, f13
csrrs x19, fflags, x0
bexti x15, x20, 10
sh2add.uw x16, x16, x14
fnmsub.s f19, f20, f14, f18, dyn
csrrs x14, fflags, x0
cpop x14, x14
binv x17, x14, x13
c.subw x15, x14
fence.tso
fli.d f18, 65536.0
csrrs x18, fflags, x0
li x8, 2415919039
sd x13, 4(x8)
sh1add.uw x19, x16, x16
sext.h x18, x19
cpopw x18, x20
c.andi x14, -21
bexti x14, x16, 34
fsqrt.s f13, f14, dyn
csrrs x18, fflags, x0
sh3add.uw x14, x13, x19
lui x19, 724992
fence.i
fsqrt.s f13, f14, rne
csrrs x19, fflags, x0
add.uw x20, x14, x20
fmsub.d f18, f14, f18, f16, rne
csrrs x14, fflags, x0
li x2, 2415919033
c.swsp x16, 12(sp)
srl x16, x16, x13
fcvt.s.wu f15, x19, rne
csrrs x19, fflags, x0
c.sub x14, x15
flt.d x13, f18, f19
csrrs x19, fflags, x0
li x2, 2415919058
c.lwsp x14, 0(sp)
remu x18, x20, x16
c.and x14, x15
fence.i
c.mv x13, x18
c.addi x14, 13
sltu x15, x17, x20
fnmadd.s f19, f17, f16, f17, rdn
csrrs x19, fflags, x0
fmadd.s f19, f13, f20, f15, rdn
csrrs x15, fflags, x0
fmv.d.x f15, x20
csrrs x15, fflags, x0
sh3add x19, x18, x16
csrrwi x15, mscratch, 6
bext x15, x15, x13
c.slli x15, 31
subw x18, x17, x20
addi x20, x18, -956
li x9, 2415919059
fsw f17, 11(x9)
csrrs x14, fflags, x0
rem x13, x16, x17
fmv.x.d x16, f16
csrrs x20, fflags, x0
fmin.d f16, f13, f19
csrrs x16, fflags, x0
c.and x15, x15
fadd.s f16, f20, f18, dyn
csrrs x16, fflags, x0
csrrsi x18, mtval, 11
fmax.d f20, f13, f18
csrrs x17, fflags, x0
li x11, 2415919050
amominu.d x16, x20, (x11)
c.addiw x17, 22
fcvt.lu.d x15, f19, rdn
csrrs x19, fflags, x0
fsgnjn.s f18, f13, f13
csrrs x15, fflags, x0
rem x16, x15, x13
fmv.d.x f14, x16
csrrs x16, fflags, x0
li x2, 2415919072
c.ldsp x14, 16(sp)
srl x13, x16, x19
addw x18, x17, x13
fnmsub.s f13, f20, f16, f18, dyn
csrrs x18, fflags, x0
li x11, 2415919043
lh x19, 15(x11)
c.ebreak
li x9, 2415919046
c.lw x15, 8(x9)
fnmadd.d f16, f18, f19, f16, rne
csrrs x19, fflags, x0
zext.h x15, x20
fadd.d f18, f14, f20, dyn
csrrs x16, fflags, x0
fsgnjn.s f20, f13, f19
csrrs x15, fflags, x0
li x9, 2415919045
amoxor.d.aqrl x18, x19, (x9)
li x11, 2415919055
amominu.w.aq x17, x17, (x11)
divuw x15, x13, x18
bext x16, x19, x18
fltq.d x20, f18, f13
csrrs x15, fflags, x0
mulw x16, x16, x15
bset x18, x14, x15
orc.b x19, x14
li x2, 2415919040
c.ldsp x13, 16(sp)
li x9, 2415919032
amomax.w.aq x19, x13, (x9)
fmax.s f20, f18, f15
csrrs x20, fflags, x0
li x12, 2415919042
sb x18, 6(x12)
c.srai x15, 51
fmul.s f16, f13, f17, rtz
csrrs x16, fflags, x0
sltu x18, x13, x19
zext.h x15, x20
fence.i
fmv.x.d x20, f14
csrrs x13, fflags, x0
rem x15, x16, x19
fsgnj.s f16, f17, f14
csrrs x19, fflags, x0
li x10, 2415919068
lhu x19, 6(x10)
li x10, 2415919068
amoxor.w.aqrl x20, x19, (x10)
rem x14, x19, x19
srlw x17, x19, x19
andi x15, x15, -1341
fsgnjn.d f20, f14, f20
csrrs x16, fflags, x0
li x12, 2415919071
amomax.d.aq x13, x20, (x12)
li x10, 2415919036
lbu x18, 1(x10)
slti x18, x18, 2023
fminm.s f20, f20, f14
csrrs x16, fflags, x0
fcvt.d.w f17, x19
csrrs x15, fflags, x0
div x15, x15, x19
feq.d x16, f16, f14
csrrs x19, fflags, x0
c.sub x14, x13
addw x20, x18, x15
srlw x13, x19, x20
li x9, 2415919062
sb x16, 15(x9)
fsqrt.s f15, f15, dyn
csrrs x20, fflags, x0
bclr x17, x15, x20
fmin.d f16, f17, f20
csrrs x16, fflags, x0
fsub.s f15, f14, f18, dyn
csrrs x18, fflags, x0
bext x16, x13, x16
c.slli x17, 53
li x9, 2415919069
amoswap.w.rl x18, x14, (x9)
max x19, x15, x15
cpop x19, x17
maxu x14, x14, x19
fminm.s f14, f13, f13
csrrs x20, fflags, x0
li x9, 2415919055
amoswap.d.aqrl x15, x14, (x9)
fcvt.s.l f18, x13, rup
csrrs x15, fflags, x0
slt x19, x14, x17
minu x19, x13, x19
fnmsub.s f18, f13, f15, f16, rtz
csrrs x18, fflags, x0
fence.i
fence iow, orw
fmin.d f14, f17, f20
csrrs x15, fflags, x0
fcvt.l.d x18, f15, rmm
csrrs x16, fflags, x0
addw x16, x16, x16
fsqrt.d f14, f13, dyn
csrrs x15, fflags, x0
slti x20, x17, -1564
addiw x15, x15, -388
fmaxm.d f14, f19, f16
csrrs x16, fflags, x0
li x8, 2415919058
amoand.d.aq x20, x14, (x8)
mulhsu x19, x13, x13
c.addi x14, -19
fence.tso
bseti x14, x15, 13
fsqrt.d f15, f16, rdn
csrrs x13, fflags, x0
fmsub.s f18, f13, f18, f15, rmm
csrrs x13, fflags, x0
fltq.d x13, f15, f15
csrrs x20, fflags, x0
fltq.s x14, f13, f16
csrrs x15, fflags, x0
li x11, 2415919059
amomin.d.rl x17, x14, (x11)
slti x18, x15, 455
div x14, x18, x16
li x12, 2415919045
sw x14, 15(x12)
fsqrt.d f14, f17, rup
csrrs x20, fflags, x0
max x19, x15, x15
sub x17, x17, x15
remu x16, x16, x14
fcvt.s.lu f20, x14, rdn
csrrs x15, fflags, x0
li x11, 2415919045
amoswap.d x16, x18, (x11)
sext.h x16, x13
li x2, 2415919067
c.swsp x13, 8(sp)
froundnx.d f17, f19, rne
csrrs x17, fflags, x0
ori x13, x17, 1011
fsgnj.d f17, f20, f16
csrrs x13, fflags, x0
fence.i
fmv.x.d x14, f15
csrrs x19, fflags, x0
fli.s f13, 1.5
csrrs x17, fflags, x0
fmsub.s f15, f15, f18, f15, rdn
csrrs x17, fflags, x0
sh3add.uw x14, x14, x15
fleq.s x14, f13, f14
csrrs x17, fflags, x0
rem x13, x20, x17
c.addiw x15, 15
fcvt.d.l f15, x14, dyn
csrrs x13, fflags, x0
li x8, 2415919072
amoxor.d.aq x20, x19, (x8)
li x10, 2415919041
lw x15, 4(x10)
li x9, 2415919044
amoxor.d.aq x17, x15, (x9)
fnmadd.d f14, f19, f19, f17, rup
csrrs x14, fflags, x0
fsgnj.d f16, f19, f19
csrrs x14, fflags, x0
li x8, 2415919036
amomin.w.aq x19, x18, (x8)
binv x19, x15, x16
fmin.d f15, f14, f13
csrrs x15, fflags, x0
fcvt.w.d x15, f20, dyn
csrrs x17, fflags, x0
fence.i
li x2, 2415919043
c.sdsp x14, 0(sp)
li x8, 2415919052
lwu x14, 11(x8)
fli.s f19, 0x1.0p-3
csrrs x18, fflags, x0
cpopw x18, x13
mulhu x13, x16, x15
sh3add.uw x17, x20, x15
li x8, 2415919071
amoand.d.aqrl x17, x15, (x8)
andi x20, x17, -893
li x9, 2415919069
c.sw x14, 4(x9)
flt.s x14, f14, f18
csrrs x20, fflags, x0
sext.h x20, x16
c.sub x14, x14
c.xor x13, x15
remw x18, x14, x13
add.uw x15, x18, x15
li x8, 2415919033
amoand.w.rl x18, x18, (x8)
c.addiw x19, -31
ctz x13, x19
sh2add.uw x20, x14, x14
srlw x19, x16, x20
fadd.d f20, f19, f15, rdn
csrrs x20, fflags, x0
li x17, -5977101907390950353
csrrs x13, dscratch1, x17
fnmadd.s f17, f15, f18, f14, dyn
csrrs x14, fflags, x0
srai x14, x19, 50
ctzw x13, x19
fnmadd.d f17, f16, f14, f17, dyn
csrrs x15, fflags, x0
fmin.d f18, f18, f15
csrrs x20, fflags, x0
clzw x19, x20
fmin.s f17, f19, f16
csrrs x20, fflags, x0
c.addw x13, x15
li x10, 2415919034
c.lw x13, 4(x10)
bexti x13, x19, 40
fle.s x16, f14, f16
csrrs x14, fflags, x0
orc.b x20, x13
clz x17, x16
fnmsub.d f16, f17, f16, f14, rdn
csrrs x17, fflags, x0
cpopw x14, x15
maxu x20, x17, x20
slli.uw x17, x14, 9
fsgnjn.s f13, f20, f19
csrrs x13, fflags, x0
feq.d x13, f20, f13
csrrs x17, fflags, x0
c.lui x15, 0x2
fsgnjx.s f20, f16, f14
csrrs x17, fflags, x0
li x10, 2415919060
lbu x16, 16(x10)
fcvt.s.w f16, x14, dyn
csrrs x16, fflags, x0
fmaxm.s f15, f19, f18
csrrs x16, fflags, x0
li x8, 2415919056
amoadd.w x19, x19, (x8)
remu x19, x15, x16
fnmadd.d f14, f20, f18, f20, rup
csrrs x17, fflags, x0
bset x13, x16, x19
subw x18, x19, x19
fadd.d f19, f15, f19, rmm
csrrs x20, fflags, x0
c.nop
fnmsub.d f17, f19, f17, f19, dyn
csrrs x19, fflags, x0
fmul.s f14, f14, f14, dyn
csrrs x20, fflags, x0
sext.h x19, x19
fsub.s f13, f19, f13, rne
csrrs x18, fflags, x0
c.srli x13, 27
fsgnjx.d f13, f18, f16
csrrs x15, fflags, x0
fsgnjx.s f14, f18, f16
csrrs x13, fflags, x0
orc.b x16, x17
sra x19, x18, x14
fmin.d f14, f17, f18
csrrs x16, fflags, x0
fclass.d x16, f15
csrrs x14, fflags, x0
fcvt.s.d f17, f19, dyn
csrrs x14, fflags, x0
remu x16, x17, x16
fcvt.d.s f14, f16
csrrs x14, fflags, x0
li x9, 2415919071
amoor.w.aqrl x17, x16, (x9)
fence.i
li x11, 2415919044
amomax.d.aqrl x16, x13, (x11)
fltq.d x18, f13, f18
csrrs x20, fflags, x0
bexti x19, x17, 55
srli x15, x17, 2
li x12, 2415919049
sh x16, 10(x12)
fcvt.wu.d x16, f16, rup
csrrs x15, fflags, x0
li x8, 2415919045
amomax.d.aq x18, x14, (x8)
li x12, 2415919034
amomax.w.rl x13, x16, (x12)
fmin.d f20, f19, f13
csrrs x15, fflags, x0
xor x15, x19, x20
fence.i
c.xor x14, x15
fsgnj.s f17, f18, f16
csrrs x18, fflags, x0
divu x19, x18, x15
c.srai x15, 53
sll x19, x13, x19
li x2, 2415919042
c.sdsp x19, 16(sp)
addw x14, x19, x17
li x8, 2415919055
fsw f17, 8(x8)
csrrs x17, fflags, x0
li x10, 2415919041
amomin.d.rl x14, x15, (x10)
addi x16, x16, 247
mul x19, x14, x15
bseti x20, x19, 49
max x17, x14, x19
slt x20, x19, x20
fence.i
csrrci x15, mtval2, 5
cpop x18, x20
fminm.s f17, f14, f15
csrrs x14, fflags, x0
sh3add.uw x18, x20, x16
li x8, 2415919071
sd x15, 0(x8)
fcvt.w.s x18, f18, rdn
csrrs x15, fflags, x0
li x11, 2415919054
lhu x15, 9(x11)
li x9, 2415919035
amoswap.d.aqrl x14, x15, (x9)
flt.s x14, f18, f14
csrrs x15, fflags, x0
fmv.x.w x16, f16
csrrs x19, fflags, x0
clz x17, x17
sltu x16, x20, x20
fmadd.s f17, f19, f19, f14, dyn
csrrs x15, fflags, x0
fnmsub.s f15, f20, f20, f20, rne
csrrs x14, fflags, x0
li x12, 2415919041
amomin.d.aqrl x19, x14, (x12)
fcvt.d.wu f19, x20
csrrs x14, fflags, x0
fminm.s f20, f18, f17
csrrs x19, fflags, x0
c.addi16sp sp, 16
addw x19, x14, x16
div x16, x20, x20
c.srai x15, 28
li x11, 2415919032
lbu x16, 2(x11)
li x11, 2415919055
sb x17, 8(x11)
xori x18, x14, -166
c.srai x14, 17
c.ebreak
fcvt.d.s f16, f20
csrrs x14, fflags, x0
fcvt.w.s x20, f17, rtz
csrrs x18, fflags, x0
fcvt.w.d x14, f20, dyn
csrrs x15, fflags, x0
remw x17, x15, x16
sraiw x20, x13, 22
fmaxm.d f14, f13, f16
csrrs x19, fflags, x0
minu x19, x17, x19
li x2, 2415919065
c.swsp x16, 4(sp)
fmax.s f20, f19, f15
csrrs x20, fflags, x0
orc.b x20, x19
li x10, 2415919061
amoswap.w.rl x16, x14, (x10)
fnmsub.d f18, f19, f20, f16, rdn
csrrs x19, fflags, x0
fcvt.d.lu f20, x15, dyn
csrrs x14, fflags, x0
slt x16, x17, x13
li x10, 2415919065
sh x15, 2(x10)
fmax.d f19, f17, f20
csrrs x17, fflags, x0
divw x20, x18, x16
li x11, 2415919043
amoswap.d.aq x15, x18, (x11)
c.ebreak
remu x15, x17, x16
addw x14, x17, x20
li x2, 2415919070
c.ldsp x17, 0(sp)
cpop x15, x13
fcvt.d.lu f19, x19, rne
csrrs x17, fflags, x0
add x16, x19, x15
fcvt.s.w f13, x16, rne
csrrs x18, fflags, x0
fcvt.wu.d x20, f15, rtz
csrrs x15, fflags, x0
fleq.d x15, f17, f15
csrrs x17, fflags, x0
fcvt.s.lu f19, x17, rtz
csrrs x16, fflags, x0
fence.i
li x11, 2415919042
flw f14, 12(x11)
csrrs x18, fflags, x0
fence ir, orw
fleq.s x14, f17, f17
csrrs x13, fflags, x0
slti x15, x18, -766
sra x14, x15, x15
sh3add.uw x13, x13, x16
li x16, 4780886345990368463
csrrw x17, time, x16
li x12, 2415919069
amominu.w.aqrl x16, x13, (x12)
li x10, 2415919045
amomaxu.d x20, x17, (x10)
fcvt.s.d f17, f17, rtz
csrrs x15, fflags, x0
li x11, 2415919068
amominu.d x15, x16, (x11)
fcvt.s.l f16, x20, rmm
csrrs x18, fflags, x0
add x16, x13, x13
fence o, iw
divw x18, x19, x20
clzw x18, x15
clz x20, x14
li x9, 2415919046
amoand.w.aqrl x15, x14, (x9)
froundnx.s f14, f15, dyn
csrrs x18, fflags, x0
fnmsub.d f17, f18, f16, f16, rdn
csrrs x19, fflags, x0
fsub.d f13, f13, f13, dyn
csrrs x17, fflags, x0
fsgnjx.s f15, f16, f15
csrrs x15, fflags, x0
ctz x20, x19
fmul.s f16, f19, f16, rdn
csrrs x20, fflags, x0
fcvt.l.s x16, f19, rmm
csrrs x14, fflags, x0
fmin.s f17, f15, f13
csrrs x15, fflags, x0
fcvt.w.d x14, f18, rne
csrrs x17, fflags, x0
li x8, 2415919070
lb x15, 4(x8)
li x12, 2415919071
c.lw x14, 12(x12)
li x10, 2415919066
fsw f15, 7(x10)
csrrs x18, fflags, x0
li x8, 2415919040
amominu.w.aqrl x16, x18, (x8)
subw x19, x19, x15
sext.b x20, x13
bseti x15, x14, 8
min x20, x15, x13
c.addi16sp sp, 16
fmadd.d f18, f16, f13, f15, rmm
csrrs x18, fflags, x0
li x11, 2415919034
sh x18, 2(x11)
c.sub x15, x14
li x10, 2415919058
amomaxu.d.aqrl x18, x14, (x10)
c.nop
c.xor x13, x15
fltq.d x15, f14, f16
csrrs x20, fflags, x0
slli.uw x13, x19, 2
mulh x16, x20, x15
srli x15, x16, 13
fcvt.s.wu f17, x16, rtz
csrrs x18, fflags, x0
xor x19, x18, x20
li x2, 2415919045
c.swsp x15, 12(sp)
fsub.s f18, f19, f14, rdn
csrrs x15, fflags, x0
fleq.d x16, f16, f14
csrrs x18, fflags, x0
fcvt.w.d x17, f19, rdn
csrrs x18, fflags, x0
fsqrt.s f15, f20, rne
csrrs x17, fflags, x0
fcvt.d.s f16, f20
csrrs x13, fflags, x0
fdiv.s f16, f16, f19, rdn
csrrs x20, fflags, x0
fclass.s x20, f16
csrrs x19, fflags, x0
and x16, x20, x20
fround.d f13, f19, dyn
csrrs x18, fflags, x0
fround.s f14, f20, rup
csrrs x14, fflags, x0
andi x13, x16, -15
li x8, 2415919049
amoadd.w x19, x16, (x8)
c.mv x18, x16
li x10, 2415919036
fsw f19, 16(x10)
csrrs x20, fflags, x0
bclri x20, x15, 17
li x12, 2415919069
fld f15, 13(x12)
csrrs x13, fflags, x0
fmaxm.s f17, f16, f20
csrrs x20, fflags, x0
fence.i
li x11, 2415919042
lwu x16, 5(x11)
froundnx.s f15, f14, rup
csrrs x18, fflags, x0
fcvt.s.l f19, x13, rne
csrrs x20, fflags, x0
binv x18, x17, x14
li x9, 2415919037
sd x13, 13(x9)
li x2, 2415919063
c.sdsp x16, 0(sp)
mulw x20, x14, x16
fdiv.d f17, f16, f19, dyn
csrrs x20, fflags, x0
fround.d f18, f19, rup
csrrs x20, fflags, x0
li x8, 2415919032
amoadd.d x16, x15, (x8)
li x10, 2415919065
sh x16, 7(x10)
minu x20, x13, x18
xori x14, x14, 484
fmaxm.d f14, f20, f17
csrrs x19, fflags, x0
or x20, x15, x17
fcvt.s.d f17, f13, rup
csrrs x13, fflags, x0
fleq.s x17, f13, f16
csrrs x18, fflags, x0
c.ebreak
fence.i
sra x20, x17, x20
sub x16, x19, x19
srliw x16, x19, 8
fmsub.d f20, f15, f15, f16, rmm
csrrs x15, fflags, x0
froundnx.s f17, f18, rup
csrrs x18, fflags, x0
fcvt.l.s x14, f14, rup
csrrs x19, fflags, x0
sll x20, x19, x19
fli.d f16, 0x1.0p-15
csrrs x14, fflags, x0
fcvt.s.wu f13, x14, rup
csrrs x17, fflags, x0
li x11, 2415919062
lw x15, 13(x11)
fcvt.l.d x19, f13, rdn
csrrs x14, fflags, x0
andi x13, x19, -1079
c.li x14, -10
fadd.s f20, f18, f13, rne
csrrs x17, fflags, x0
li x9, 2415919036
amoadd.w.aq x17, x13, (x9)
fmadd.d f20, f13, f16, f15, rtz
csrrs x13, fflags, x0
fmadd.d f13, f18, f15, f15, rne
csrrs x17, fflags, x0
sraw x18, x15, x17
fcvt.d.s f14, f13
csrrs x18, fflags, x0
fsqrt.d f17, f19, rmm
csrrs x15, fflags, x0
bclri x13, x14, 50
fminm.s f20, f19, f17
csrrs x14, fflags, x0
fmin.d f16, f14, f20
csrrs x13, fflags, x0
fence.tso
remu x16, x17, x18
xor x14, x17, x14
fcvt.s.wu f13, x17, rne
csrrs x15, fflags, x0
fltq.d x18, f20, f20
csrrs x18, fflags, x0
slt x14, x20, x17
fmadd.s f16, f20, f16, f19, rup
csrrs x15, fflags, x0
li x9, 2415919062
lwu x13, 0(x9)
subw x13, x17, x14
add.uw x19, x17, x13
fence.i
li x11, 2415919062
amomin.w.rl x14, x15, (x11)
fltq.d x16, f13, f16
csrrs x20, fflags, x0
sraiw x13, x19, 2
slti x17, x17, 934
fnmsub.s f19, f19, f16, f13, rmm
csrrs x18, fflags, x0
li x10, 2415919056
fsd f19, 2(x10)
csrrs x16, fflags, x0
fcvt.wu.d x17, f17, dyn
csrrs x19, fflags, x0
fmv.w.x f14, x14
csrrs x13, fflags, x0
c.addiw x19, -12
flt.s x13, f13, f15
csrrs x20, fflags, x0
fence.i
fround.d f16, f18, dyn
csrrs x14, fflags, x0
c.addiw x14, -5
fcvt.lu.s x18, f16, rdn
csrrs x16, fflags, x0
add x14, x14, x19
sllw x19, x20, x15
c.nop
li x9, 2415919072
amomaxu.w x15, x15, (x9)
sh1add x17, x16, x19
fmul.s f14, f19, f18, rtz
csrrs x18, fflags, x0
fence.i
fcvt.s.lu f20, x20, dyn
csrrs x18, fflags, x0
li x8, 2415919055
c.sw x15, 4(x8)
fmv.d.x f18, x18
csrrs x19, fflags, x0
sub x19, x13, x18
fence.i
binv x13, x18, x13
li x12, 2415919054
amoand.w.aqrl x17, x18, (x12)
flt.d x19, f14, f20
csrrs x16, fflags, x0
remu x20, x16, x15
slli.uw x18, x13, 30
sraiw x20, x19, 11
fcvt.wu.s x19, f20, rup
csrrs x14, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x18, fflags, x0
li x2, 2415919071
c.lwsp x17, 4(sp)
xor x20, x15, x13
sh3add x13, x19, x18
fltq.d x15, f14, f17
csrrs x20, fflags, x0
binvi x13, x17, 47
sub x20, x15, x18
cpopw x20, x13
binv x14, x20, x20
add.uw x14, x16, x17
c.srai x13, 16
fleq.d x20, f18, f20
csrrs x17, fflags, x0
flt.s x15, f15, f18
csrrs x20, fflags, x0
fmsub.s f17, f16, f16, f20, rtz
csrrs x14, fflags, x0
li x12, 2415919051
lh x14, 4(x12)
fminm.d f13, f16, f16
csrrs x14, fflags, x0
fcvt.wu.d x13, f18, rup
csrrs x13, fflags, x0
li x8, 2415919072
c.sw x13, 12(x8)
fmv.x.d x14, f16
csrrs x19, fflags, x0
fence.i
rem x18, x18, x17
sh3add x16, x17, x15
fcvt.l.s x19, f16, rmm
csrrs x18, fflags, x0
csrrsi x14, frm, 8
fence.i
fltq.s x18, f13, f16
csrrs x16, fflags, x0
slti x13, x20, -119
feq.d x13, f18, f20
csrrs x15, fflags, x0
fnmadd.d f17, f19, f15, f14, dyn
csrrs x15, fflags, x0
li x8, 2415919061
fld f16, 6(x8)
csrrs x18, fflags, x0
slti x17, x13, 126
li x12, 2415919059
fsw f16, 2(x12)
csrrs x19, fflags, x0
li x12, 2415919068
amoor.w.aq x19, x13, (x12)
fmsub.s f18, f15, f13, f20, rdn
csrrs x16, fflags, x0
rem x20, x13, x20
fmv.x.d x15, f20
csrrs x20, fflags, x0
clzw x18, x14
fcvt.s.w f19, x13, dyn
csrrs x19, fflags, x0
sltiu x14, x13, 660
li x12, 2415919058
amoxor.d x14, x19, (x12)
sll x20, x17, x20
slt x20, x20, x17
li x10, 2415919049
amoand.w.aqrl x13, x16, (x10)
sh1add x19, x17, x14
bset x20, x13, x17
li x9, 2415919034
amomaxu.w x16, x20, (x9)
div x20, x18, x15
sra x17, x13, x14
c.andi x14, 0
csrrci x15, cycle, 29
li x10, 2415919036
amoor.d x19, x14, (x10)
srli x19, x16, 44
fcvt.s.lu f20, x19, rdn
csrrs x18, fflags, x0
li x10, 2415919060
amoand.d.aqrl x20, x14, (x10)
li x9, 2415919067
lb x19, 6(x9)
c.xor x13, x13
flt.s x20, f19, f15
csrrs x13, fflags, x0
fle.s x20, f14, f14
csrrs x20, fflags, x0
fcvt.s.d f16, f20, dyn
csrrs x18, fflags, x0
li x8, 2415919053
amoadd.d x18, x16, (x8)
c.addw x15, x14
li x9, 2415919062
fld f20, 9(x9)
csrrs x19, fflags, x0
li x9, 2415919037
amominu.w.aqrl x17, x15, (x9)
fsgnj.d f20, f13, f16
csrrs x20, fflags, x0
fcvt.l.s x13, f20, rne
csrrs x19, fflags, x0
fle.s x17, f19, f17
csrrs x17, fflags, x0
sh2add x17, x16, x17
sext.b x19, x13
fnmadd.d f20, f13, f13, f19, rne
csrrs x13, fflags, x0
sh3add x20, x13, x20
froundnx.d f19, f18, rtz
csrrs x15, fflags, x0
c.mv x18, x15
fdiv.s f14, f13, f18, rdn
csrrs x14, fflags, x0
fcvt.l.s x20, f16, rmm
csrrs x13, fflags, x0
fmv.d.x f19, x20
csrrs x20, fflags, x0
li x8, 2415919049
amoswap.d.aq x19, x14, (x8)
li x12, 2415919059
amoadd.d x19, x19, (x12)
and x17, x13, x14
bclr x13, x20, x20
divw x14, x20, x13
fround.s f19, f14, dyn
csrrs x14, fflags, x0
li x10, 2415919033
lh x13, 1(x10)
li x2, 2415919036
c.lwsp x14, 12(sp)
fmin.d f14, f14, f15
csrrs x15, fflags, x0
c.xor x15, x15
c.mv x18, x14
fmax.s f19, f16, f14
csrrs x17, fflags, x0
slli x16, x20, 63
c.addw x15, x15
fence.i
li x11, 2415919047
sh x16, 16(x11)
li x10, 2415919049
amomin.w.aq x20, x14, (x10)
c.srli x14, 32
li x2, 2415919067
c.ldsp x16, 0(sp)
div x15, x16, x13
mulh x14, x17, x17
xori x15, x19, -12
divuw x15, x13, x14
remu x16, x17, x16
fsgnjx.d f16, f14, f19
csrrs x18, fflags, x0
remu x17, x17, x20
fmin.d f16, f20, f14
csrrs x15, fflags, x0
remu x18, x13, x20
fsgnj.d f19, f20, f16
csrrs x20, fflags, x0
li x8, 2415919063
amomaxu.d.rl x16, x18, (x8)
fsgnjn.d f14, f18, f13
csrrs x16, fflags, x0
li x12, 2415919059
fsd f19, 0(x12)
csrrs x16, fflags, x0
divu x15, x17, x17
li x11, 2415919068
c.lw x14, 16(x11)
fcvt.l.d x14, f20, rtz
csrrs x18, fflags, x0
add x20, x20, x14
csrrsi x19, time, 1
fclass.s x16, f17
csrrs x14, fflags, x0
fcvt.s.wu f13, x16, dyn
csrrs x13, fflags, x0
fsub.d f19, f17, f16, dyn
csrrs x17, fflags, x0
fli.d f19, 256.0
csrrs x18, fflags, x0
c.addi16sp sp, 16
sraw x15, x13, x20
fcvt.l.d x14, f20, rne
csrrs x17, fflags, x0
slli.uw x13, x19, 31
li x10, 2415919052
sw x17, 11(x10)
lui x20, 794624
li x11, 2415919038
lbu x18, 7(x11)
li x10, 2415919036
amoswap.w.aq x13, x18, (x10)
fmv.x.d x20, f18
csrrs x18, fflags, x0
addi x20, x18, 1138
sraiw x16, x14, 26
fcvt.w.s x14, f19, rmm
csrrs x17, fflags, x0
sub x13, x17, x19
fence.i
li x11, 2415919072
amoadd.w x20, x19, (x11)
xor x14, x18, x16
ctz x17, x16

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