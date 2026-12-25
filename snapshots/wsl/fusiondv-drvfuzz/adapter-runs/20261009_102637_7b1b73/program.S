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
li x13, 0xf44c03ba32a6a5b9
li x14, 0xe8cfa6a73ebc6ed1
li x15, 0x8ad2ad6fdc428014
li x16, 0xdf1b9840d09308c9
li x17, 0x9286ffaf1989a297
li x18, 0xa4e0e0d849006258
li x19, 0xcccdd6fa10d0431f
li x20, 0x649ec824024d13dd
li x8, 0x8d23f45cac1d3fd5
fmv.d.x f13, x8
li x8, 0xf68ba58c8626785a
fmv.d.x f14, x8
li x8, 0xe33352c17ff8a1e0
fmv.d.x f15, x8
li x8, 0x9eb6dc80a1ce914d
fmv.d.x f16, x8
li x8, 0xf7bc7b5a0c332824
fmv.d.x f17, x8
li x8, 0x2cca0c45547b724e
fmv.d.x f18, x8
li x8, 0xe9bd6de553fdac06
fmv.d.x f19, x8
li x8, 0x1e4c6f48516ff1c9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf202f1363c679ef6
sd x10, 0(x9)
li x10, 0xabd2d0b07a4de184
sd x10, 8(x9)
li x10, 0x1aca1ee62d6ec217
sd x10, 16(x9)
li x10, 0x35f0fe2617fac8a
sd x10, 24(x9)
li x10, 0xcf8446276c0c855b
sd x10, 32(x9)
li x10, 0x28cb7508751972af
sd x10, 40(x9)
li x10, 0xf0ce87e25559ee19
sd x10, 48(x9)
li x10, 0x74f0038c52d87d6c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.d f19, f17, f13, dyn
csrrs x14, fflags, x0
fcvt.wu.d x13, f14, rne
csrrs x19, fflags, x0
fltq.s x19, f13, f17
csrrs x16, fflags, x0
sh2add x17, x18, x15
fmsub.d f14, f18, f20, f15, rup
csrrs x20, fflags, x0
fadd.s f19, f20, f20, dyn
csrrs x15, fflags, x0
fle.d x15, f17, f16
csrrs x15, fflags, x0
max x18, x14, x19
fadd.d f18, f14, f20, rtz
csrrs x19, fflags, x0
li x11, 2415919036
sw x13, 15(x11)
sraw x19, x18, x18
li x10, 2415919040
amoor.w.aqrl x16, x14, (x10)
fence.i
srli x15, x16, 16
fence.i
c.ebreak
fcvt.l.s x14, f14, rne
csrrs x15, fflags, x0
bext x18, x15, x15
srai x19, x13, 31
li x10, 2415919064
amoswap.d.aqrl x13, x14, (x10)
mul x18, x19, x13
fence.i
binv x14, x18, x19
fmv.w.x f18, x15
csrrs x20, fflags, x0
fminm.s f15, f16, f17
csrrs x20, fflags, x0
fmadd.s f16, f13, f20, f15, dyn
csrrs x16, fflags, x0
fence.i
fcvt.lu.s x17, f18, rup
csrrs x16, fflags, x0
c.add x19, x20
fmin.d f18, f13, f15
csrrs x13, fflags, x0
fdiv.s f18, f18, f14, rne
csrrs x14, fflags, x0
slliw x15, x15, 6
fleq.s x15, f14, f15
csrrs x17, fflags, x0
c.xor x14, x15
fsgnjx.s f17, f16, f20
csrrs x13, fflags, x0
fcvt.s.l f18, x16, dyn
csrrs x15, fflags, x0
fence.i
li x8, 2415919055
c.ld x14, 8(x8)
clz x17, x15
divuw x20, x17, x13
c.addi16sp sp, 16
sltu x16, x19, x20
fmaxm.s f13, f18, f19
csrrs x14, fflags, x0
zext.h x15, x13
li x8, 2415919072
amomaxu.w.rl x15, x16, (x8)
ctz x13, x20
fnmadd.s f14, f14, f20, f20, rmm
csrrs x16, fflags, x0
fence.tso
bseti x20, x14, 34
li x9, 2415919044
sb x20, 4(x9)
sll x16, x19, x20
max x16, x20, x13
ori x15, x14, 310
fmadd.s f19, f16, f20, f19, dyn
csrrs x13, fflags, x0
fmv.d.x f13, x15
csrrs x20, fflags, x0
sext.b x19, x15
addi x17, x13, 195
fadd.s f14, f18, f14, rup
csrrs x15, fflags, x0
fcvt.d.s f18, f14
csrrs x16, fflags, x0
mul x17, x20, x15
divw x19, x14, x13
fence.i
li x9, 2415919052
amominu.w x17, x18, (x9)
li x12, 2415919038
amoor.w.aqrl x15, x18, (x12)
fsgnjn.d f15, f15, f18
csrrs x19, fflags, x0
mulhu x15, x20, x14
li x8, 2415919034
amoxor.w.aqrl x20, x15, (x8)
fcvt.l.d x19, f16, rdn
csrrs x20, fflags, x0
sh1add x13, x18, x18
maxu x15, x16, x18
minu x17, x14, x14
divw x19, x18, x20
fmv.x.d x17, f14
csrrs x17, fflags, x0
c.nop
li x10, 2415919068
c.ld x15, 8(x10)
and x14, x13, x17
binv x17, x16, x16
csrrwi x16, dscratch1, 0
c.or x13, x13
sext.b x17, x17
slti x16, x14, -1272
li x12, 2415919052
amoor.d x16, x20, (x12)
mul x19, x15, x20
c.or x13, x14
fence.i
sll x17, x13, x17
minu x14, x20, x16
fleq.s x13, f18, f14
csrrs x13, fflags, x0
fence.i
li x10, 2415919032
amomin.d x13, x17, (x10)
fence.tso
fcvt.d.s f18, f13
csrrs x20, fflags, x0
li x2, 2415919034
c.lwsp x20, 4(sp)
fcvt.s.lu f17, x15, rmm
csrrs x13, fflags, x0
bclr x13, x17, x19
fli.d f13, 2.5
csrrs x17, fflags, x0
fence.i
li x11, 2415919066
lh x19, 11(x11)
li x14, 6
csrrs x14, mcause, x14
sraw x19, x14, x20
li x12, 2415919050
amomaxu.w x15, x16, (x12)
remu x16, x16, x16
srli x20, x17, 61
fsqrt.d f17, f18, dyn
csrrs x14, fflags, x0
li x11, 2415919042
amominu.w x16, x18, (x11)
fence.i
fcvt.l.s x18, f16, dyn
csrrs x15, fflags, x0
xori x18, x13, 1070
li x8, 2415919066
ld x14, 12(x8)
sh3add x15, x16, x14
li x2, 2415919060
c.swsp x19, 4(sp)
li x8, 2415919043
amoadd.d.aq x17, x19, (x8)
remw x17, x18, x20
fsgnjn.s f15, f15, f15
csrrs x14, fflags, x0
or x17, x15, x15
li x8, 2415919062
amoxor.d.aq x19, x15, (x8)
and x14, x19, x15
fnmsub.s f19, f16, f19, f20, rtz
csrrs x18, fflags, x0
li x12, 2415919065
amoor.d.aq x19, x20, (x12)
sub x15, x14, x17
li x8, 2415919065
amomaxu.d x16, x14, (x8)
fadd.s f15, f19, f19, rtz
csrrs x18, fflags, x0
li x8, 2415919065
amoswap.d.aq x15, x14, (x8)
fli.d f15, 256.0
csrrs x18, fflags, x0
li x9, 2415919053
amomax.d.rl x13, x14, (x9)
fmsub.s f15, f15, f15, f17, rtz
csrrs x13, fflags, x0
li x10, 2415919038
amomin.w.rl x18, x19, (x10)
li x12, 2415919032
ld x20, 3(x12)
fence iow, o
li x12, 2415919071
fsd f15, 7(x12)
csrrs x16, fflags, x0
fle.s x16, f20, f19
csrrs x14, fflags, x0
fsqrt.d f17, f18, rne
csrrs x16, fflags, x0
li x12, 2415919060
ld x14, 12(x12)
li x11, 2415919059
sd x19, 15(x11)
fsgnjx.s f20, f19, f19
csrrs x13, fflags, x0
fcvt.d.lu f15, x19, rup
csrrs x17, fflags, x0
fcvt.lu.d x15, f15, dyn
csrrs x18, fflags, x0
fcvt.wu.s x14, f20, rne
csrrs x18, fflags, x0
xor x20, x15, x18
fleq.d x16, f17, f20
csrrs x13, fflags, x0
li x2, 2415919053
c.ldsp x13, 0(sp)
fmaxm.s f19, f16, f17
csrrs x17, fflags, x0
div x16, x15, x13
li x10, 2415919056
amoor.d.aqrl x16, x16, (x10)
zext.h x15, x19
fnmsub.s f15, f15, f15, f16, rne
csrrs x15, fflags, x0
fleq.s x17, f14, f20
csrrs x20, fflags, x0
li x2, 2415919047
c.sdsp x13, 16(sp)
li x10, 2415919041
flw f17, 3(x10)
csrrs x15, fflags, x0
fmv.w.x f16, x17
csrrs x15, fflags, x0
ctzw x13, x14
sltu x17, x13, x15
fadd.s f18, f14, f14, rtz
csrrs x17, fflags, x0
sh1add.uw x20, x14, x15
fence.i
orc.b x19, x15
fmv.x.d x17, f15
csrrs x16, fflags, x0
cpopw x16, x20
fsgnj.s f16, f14, f20
csrrs x20, fflags, x0
c.addiw x14, 15
c.add x20, x20
fround.d f14, f19, rne
csrrs x14, fflags, x0
fminm.s f14, f16, f16
csrrs x13, fflags, x0
li x9, 2415919053
amomax.d.aq x13, x14, (x9)
fence.i
sraiw x14, x15, 20
fclass.s x17, f15
csrrs x17, fflags, x0
li x16, 1
csrrc x17, fcsr, x16
c.nop
slliw x13, x17, 15
sraw x17, x20, x17
li x2, 2415919069
c.ldsp x14, 16(sp)
c.subw x14, x14
sh1add.uw x14, x19, x17
bclri x15, x15, 49
remw x13, x16, x18
fsgnjn.d f16, f14, f13
csrrs x14, fflags, x0
fcvt.d.l f20, x20, rmm
csrrs x14, fflags, x0
fcvtmod.w.d x13, f17, rtz
csrrs x15, fflags, x0
fence.tso
li x8, 2415919061
ld x18, 4(x8)
li x10, 2415919037
amoswap.w.aq x19, x16, (x10)
c.and x15, x13
fsgnjx.s f14, f13, f17
csrrs x16, fflags, x0
mulw x18, x20, x17
fcvt.l.d x17, f20, rdn
csrrs x16, fflags, x0
addiw x14, x19, 1011
and x14, x17, x17
li x12, 2415919035
amoadd.w x19, x16, (x12)
bexti x15, x20, 42
fdiv.s f19, f16, f13, rdn
csrrs x15, fflags, x0
remw x14, x18, x20
xor x14, x14, x18
fence.i
sh2add x14, x16, x19
li x12, 2415919043
lw x20, 11(x12)
fround.s f17, f14, rdn
csrrs x14, fflags, x0
bset x20, x19, x14
fmin.d f16, f15, f20
csrrs x14, fflags, x0
li x8, 2415919071
lb x15, 8(x8)
fmv.x.d x19, f20
csrrs x16, fflags, x0
fcvt.wu.d x13, f20, rne
csrrs x18, fflags, x0
feq.s x18, f14, f17
csrrs x20, fflags, x0
slli x14, x17, 57
li x9, 2415919067
amoadd.d x17, x20, (x9)
c.or x13, x13
sltu x15, x13, x19
mulhu x15, x14, x14
li x12, 2415919066
lbu x16, 7(x12)
fcvtmod.w.d x15, f19, rtz
csrrs x20, fflags, x0
li x12, 2415919037
amomin.d.aq x15, x17, (x12)
li x2, 2415919033
c.lwsp x20, 12(sp)
fence.i
srli x14, x18, 47
li x8, 2415919038
ld x13, 7(x8)
fsqrt.d f16, f19, rdn
csrrs x13, fflags, x0
sltiu x17, x16, 408
sh2add x14, x16, x20
rem x13, x19, x13
sh3add.uw x15, x19, x16
fcvt.lu.s x19, f19, dyn
csrrs x13, fflags, x0
fmv.d.x f14, x19
csrrs x14, fflags, x0
sll x18, x16, x17
li x8, 2415919064
amoand.d.rl x18, x18, (x8)
andi x20, x15, -1307
min x13, x20, x13
fmv.x.w x18, f16
csrrs x18, fflags, x0
fmin.s f18, f15, f15
csrrs x17, fflags, x0
or x15, x16, x18
fence or, io
fsgnjn.d f20, f19, f15
csrrs x18, fflags, x0
li x12, 2415919052
lbu x14, 11(x12)
fnmsub.s f14, f14, f15, f19, rdn
csrrs x18, fflags, x0
sh2add x17, x19, x16
froundnx.s f14, f20, rup
csrrs x16, fflags, x0
li x12, 2415919066
lb x15, 9(x12)
li x10, 2415919040
amomax.w x15, x15, (x10)
c.lui x14, 0x2
c.xor x13, x15
clzw x15, x17
fnmadd.d f19, f15, f20, f19, dyn
csrrs x20, fflags, x0
fleq.d x20, f17, f14
csrrs x14, fflags, x0
fle.d x15, f19, f16
csrrs x17, fflags, x0
fmaxm.s f13, f19, f17
csrrs x17, fflags, x0
fmul.s f17, f16, f20, dyn
csrrs x13, fflags, x0
fcvt.s.w f19, x19, dyn
csrrs x13, fflags, x0
sh1add x19, x16, x13
li x8, 2415919060
amomax.d.rl x13, x14, (x8)
fsgnj.s f18, f19, f14
csrrs x14, fflags, x0
subw x20, x18, x17
sext.h x19, x20
li x11, 2415919071
amomin.w.rl x17, x18, (x11)
c.sub x14, x13
c.addi x13, -7
fsub.s f17, f16, f13, rmm
csrrs x13, fflags, x0
and x16, x15, x13
divuw x17, x18, x16
and x17, x15, x18
c.nop
bclr x14, x13, x19
fmadd.s f15, f16, f13, f15, rup
csrrs x16, fflags, x0
ori x20, x16, 386
c.subw x15, x14
srl x13, x16, x16
slti x17, x20, -458
li x8, 2415919041
c.sd x14, 16(x8)
c.sub x15, x13
mulhu x17, x13, x13
li x9, 2415919041
sh x18, 16(x9)
c.slli x15, 36
fmin.d f14, f20, f15
csrrs x15, fflags, x0
fence.i
sraiw x19, x17, 1
li x8, 2415919051
amomaxu.d x19, x17, (x8)
fcvt.lu.d x18, f16, dyn
csrrs x17, fflags, x0
fence or, io
sltiu x17, x15, -1132
fcvtmod.w.d x16, f15, rtz
csrrs x13, fflags, x0
div x13, x15, x15
fli.s f13, 0x1.0p-3
csrrs x19, fflags, x0
fcvt.d.s f13, f14
csrrs x15, fflags, x0
rem x18, x14, x14
bclri x20, x20, 24
fcvt.s.wu f17, x13, rdn
csrrs x14, fflags, x0
li x2, 2415919051
c.lwsp x18, 0(sp)
li x11, 2415919055
amomin.w.aqrl x19, x15, (x11)
fmv.w.x f17, x19
csrrs x17, fflags, x0
li x12, 2415919044
amomin.w x13, x19, (x12)
remuw x15, x17, x16
c.sub x13, x14
c.slli x15, 57
li x12, 2415919054
amomaxu.d x14, x18, (x12)
fmv.d.x f15, x17
csrrs x13, fflags, x0
c.sub x15, x14
fence.tso
sub x14, x18, x16
fence.i
bseti x18, x17, 61
c.addw x14, x14
bexti x17, x20, 43
fmsub.s f13, f13, f13, f14, dyn
csrrs x14, fflags, x0
fmv.d.x f18, x13
csrrs x17, fflags, x0
srl x13, x13, x14
fcvt.w.s x13, f20, dyn
csrrs x17, fflags, x0
sra x18, x16, x15
li x2, 2415919032
c.ldsp x13, 16(sp)
li x11, 2415919072
sd x16, 11(x11)
li x11, 2415919058
fsd f15, 13(x11)
csrrs x16, fflags, x0
fsqrt.s f19, f18, dyn
csrrs x20, fflags, x0
addw x14, x13, x14
c.ebreak
mulhsu x16, x14, x16
c.srli x14, 12
cpopw x13, x19
fmsub.s f13, f15, f13, f17, dyn
csrrs x15, fflags, x0
fle.d x15, f19, f14
csrrs x16, fflags, x0
slt x20, x16, x15
fmadd.s f13, f16, f18, f17, rtz
csrrs x16, fflags, x0
feq.s x20, f13, f15
csrrs x18, fflags, x0
fsgnjn.d f15, f19, f18
csrrs x20, fflags, x0
li x2, 2415919042
c.lwsp x19, 16(sp)
fcvt.s.lu f20, x15, dyn
csrrs x15, fflags, x0
sh1add x17, x15, x15
fround.d f16, f20, dyn
csrrs x18, fflags, x0
lui x13, 675840
remw x13, x17, x20
li x12, 2415919032
flw f13, 3(x12)
csrrs x15, fflags, x0
fmv.w.x f20, x16
csrrs x13, fflags, x0
sext.b x17, x15
fmaxm.d f19, f18, f15
csrrs x19, fflags, x0
clz x18, x16
li x11, 2415919042
c.sd x14, 16(x11)
c.addi x18, -20
bexti x13, x15, 7
bset x14, x19, x17
andi x13, x13, -1628
li x11, 2415919063
lhu x14, 6(x11)
li x10, 2415919046
amoxor.w.rl x18, x20, (x10)
li x9, 2415919071
amoswap.d x15, x14, (x9)
li x9, 2415919062
amoadd.w.aq x19, x14, (x9)
sh2add.uw x15, x19, x15
c.subw x13, x13
fence.tso
fcvt.s.w f14, x17, rtz
csrrs x14, fflags, x0
fcvt.s.d f17, f16, rne
csrrs x20, fflags, x0
bset x20, x13, x18
c.lui x17, 0xfffea
xor x14, x17, x19
fcvt.d.w f18, x15
csrrs x15, fflags, x0
li x2, 2415919057
c.lwsp x15, 4(sp)
froundnx.s f16, f20, dyn
csrrs x20, fflags, x0
fcvt.d.lu f13, x17, dyn
csrrs x13, fflags, x0
fsgnjn.d f19, f16, f14
csrrs x20, fflags, x0
bseti x19, x20, 10
fmadd.d f19, f14, f14, f18, rdn
csrrs x20, fflags, x0
sext.h x19, x19
sub x14, x20, x18
lui x17, 348160
remu x17, x17, x15
feq.d x17, f15, f13
csrrs x20, fflags, x0
feq.s x17, f19, f17
csrrs x16, fflags, x0
srl x13, x18, x20
li x16, 1
csrrs x19, fflags, x16
zext.h x18, x15
c.addi x15, 26
fcvt.l.s x15, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919042
amomax.d.aq x16, x18, (x10)
fmul.d f15, f15, f20, rne
csrrs x15, fflags, x0
fle.s x18, f15, f16
csrrs x16, fflags, x0
li x11, 2415919057
amoadd.d.rl x14, x20, (x11)
fmul.d f14, f15, f20, rmm
csrrs x13, fflags, x0
li x8, 2415919062
amoadd.w.rl x20, x15, (x8)
li x10, 2415919067
amoand.w x13, x16, (x10)
fltq.d x19, f14, f18
csrrs x18, fflags, x0
and x16, x17, x17
li x2, 2415919044
c.lwsp x19, 4(sp)
or x13, x18, x17
ctz x13, x20
li x12, 2415919045
lb x18, 0(x12)
sh1add.uw x14, x14, x18
slli x14, x17, 18
c.sub x14, x13
fcvt.lu.s x18, f16, rtz
csrrs x17, fflags, x0
fsgnjn.s f17, f18, f13
csrrs x14, fflags, x0
sh2add.uw x18, x17, x18
fmaxm.s f18, f14, f19
csrrs x20, fflags, x0
c.srai x14, 26
c.addi x19, -16
c.addiw x13, -17
fleq.s x16, f20, f17
csrrs x18, fflags, x0
fmadd.s f14, f19, f14, f13, dyn
csrrs x16, fflags, x0
c.and x14, x13
sub x14, x19, x14
fcvt.s.wu f13, x18, dyn
csrrs x15, fflags, x0
fcvt.d.l f16, x20, dyn
csrrs x18, fflags, x0
sext.h x19, x19
flt.d x17, f14, f16
csrrs x19, fflags, x0
c.and x13, x13
srlw x17, x18, x13
fmsub.s f14, f16, f18, f14, rmm
csrrs x16, fflags, x0
fadd.d f13, f20, f18, rup
csrrs x16, fflags, x0
fsgnjn.s f13, f19, f18
csrrs x18, fflags, x0
fli.s f16, 0.4375
csrrs x15, fflags, x0
fmul.s f14, f14, f15, rne
csrrs x20, fflags, x0
min x14, x13, x14
fmsub.d f17, f18, f13, f14, rtz
csrrs x17, fflags, x0
fmv.x.d x14, f17
csrrs x18, fflags, x0
li x9, 2415919052
sw x16, 9(x9)
addw x17, x19, x14
froundnx.d f16, f18, rne
csrrs x19, fflags, x0
li x11, 2415919053
amoswap.w.aqrl x16, x18, (x11)
c.or x13, x14
bset x19, x18, x13
ctz x17, x14
fmv.x.w x16, f17
csrrs x13, fflags, x0
li x10, 2415919072
amoor.d.rl x20, x20, (x10)
subw x13, x20, x14
sext.h x17, x16
fnmsub.d f18, f13, f20, f16, rne
csrrs x19, fflags, x0
fence.i
fsub.s f14, f17, f15, rtz
csrrs x13, fflags, x0
li x10, 2415919047
sw x19, 10(x10)
minu x19, x15, x13
c.subw x15, x15
fleq.s x16, f14, f18
csrrs x20, fflags, x0
fmadd.s f14, f17, f17, f19, rup
csrrs x15, fflags, x0
li x10, 2415919060
fsd f18, 11(x10)
csrrs x18, fflags, x0
ori x19, x17, -39
fcvt.wu.d x17, f13, rne
csrrs x19, fflags, x0
c.nop
zext.h x16, x13
ori x19, x16, -684
srai x18, x14, 58
sext.b x19, x18
c.ebreak
feq.d x19, f13, f19
csrrs x18, fflags, x0
fcvtmod.w.d x20, f18, rtz
csrrs x20, fflags, x0
c.addi x13, 1
sh2add x18, x19, x20
sraw x20, x17, x19
fltq.d x20, f14, f14
csrrs x13, fflags, x0
li x11, 2415919043
fsw f17, 3(x11)
csrrs x20, fflags, x0
li x8, 2415919040
amomin.d x14, x14, (x8)
fadd.s f20, f17, f15, rtz
csrrs x13, fflags, x0
fmaxm.s f20, f19, f16
csrrs x18, fflags, x0
c.nop
fcvt.s.wu f19, x17, dyn
csrrs x16, fflags, x0
fadd.d f14, f18, f19, rup
csrrs x17, fflags, x0
c.srai x13, 27
fcvt.wu.d x15, f19, dyn
csrrs x18, fflags, x0
mulhsu x14, x19, x16
xor x18, x20, x15
bext x14, x13, x18
li x9, 2415919054
lb x18, 3(x9)
fdiv.s f14, f18, f14, rtz
csrrs x16, fflags, x0
slt x13, x13, x15
mulhsu x14, x16, x18
c.mv x13, x16
fmsub.d f14, f18, f18, f15, rdn
csrrs x20, fflags, x0
slli x19, x15, 28
fadd.d f15, f20, f20, rtz
csrrs x20, fflags, x0
li x11, 2415919035
lw x16, 15(x11)
fcvt.d.l f20, x14, rtz
csrrs x18, fflags, x0
cpopw x14, x13
c.addiw x15, 16
slli x15, x18, 57
li x8, 2415919072
amoor.w.rl x18, x15, (x8)
li x9, 2415919062
amomax.d.rl x19, x19, (x9)
fcvt.d.s f15, f19
csrrs x19, fflags, x0
csrrsi x20, fflags, 28
binvi x18, x18, 24
c.slli x15, 58
divu x18, x19, x17
fmin.d f19, f18, f19
csrrs x20, fflags, x0
c.lui x18, 0xfffef
fmv.x.d x19, f15
csrrs x19, fflags, x0
fsgnjn.d f16, f13, f20
csrrs x16, fflags, x0
div x16, x20, x18
fmv.x.w x16, f14
csrrs x14, fflags, x0
fcvtmod.w.d x16, f19, rtz
csrrs x20, fflags, x0
c.srli x13, 57
fcvt.wu.s x19, f16, rne
csrrs x20, fflags, x0
fmax.d f20, f19, f19
csrrs x16, fflags, x0
slti x17, x13, 222
fmadd.d f15, f17, f18, f19, rtz
csrrs x17, fflags, x0
bexti x17, x20, 24
fmadd.d f20, f17, f17, f16, rtz
csrrs x15, fflags, x0
fmv.x.w x16, f19
csrrs x15, fflags, x0
c.and x14, x13
fcvt.s.lu f13, x18, dyn
csrrs x19, fflags, x0
li x14, 6202208249506253962
csrrw x13, dscratch0, x14
slli.uw x17, x19, 36
fmin.s f17, f20, f16
csrrs x20, fflags, x0
sub x13, x16, x16
fsub.d f17, f14, f20, rne
csrrs x15, fflags, x0
cpop x19, x15
remu x14, x14, x16
li x10, 2415919051
amomin.d.aqrl x19, x15, (x10)
feq.d x13, f18, f19
csrrs x16, fflags, x0
fmsub.d f18, f13, f16, f14, dyn
csrrs x19, fflags, x0
addi x15, x15, 910
fminm.s f16, f14, f18
csrrs x14, fflags, x0
li x10, 2415919061
amoadd.d.rl x13, x18, (x10)
fsqrt.s f14, f13, dyn
csrrs x14, fflags, x0
or x14, x14, x18
fence irw, rw
fround.d f18, f16, dyn
csrrs x18, fflags, x0
sh1add x19, x19, x13
sh1add x19, x17, x20
li x2, 2415919032
c.sdsp x15, 16(sp)
froundnx.s f17, f17, dyn
csrrs x14, fflags, x0
feq.d x19, f18, f13
csrrs x19, fflags, x0
fleq.d x20, f15, f15
csrrs x20, fflags, x0
fcvt.s.lu f17, x16, rmm
csrrs x17, fflags, x0
li x9, 2415919053
fld f14, 0(x9)
csrrs x16, fflags, x0
c.mv x16, x20
li x2, 2415919034
c.ldsp x17, 8(sp)
addiw x17, x14, -1971
li x2, 2415919036
c.swsp x16, 16(sp)
li x8, 2415919069
fsw f19, 8(x8)
csrrs x15, fflags, x0
fsgnj.d f17, f17, f19
csrrs x16, fflags, x0
li x10, 2415919041
amoadd.w.aqrl x15, x15, (x10)
bclr x16, x17, x20
sll x19, x20, x17
srliw x16, x19, 0
slli x14, x13, 49
c.xor x14, x14
div x16, x14, x13
divuw x14, x16, x19
srl x18, x13, x15
fltq.d x18, f15, f15
csrrs x18, fflags, x0
fdiv.d f17, f17, f13, rtz
csrrs x15, fflags, x0
fcvtmod.w.d x19, f15, rtz
csrrs x19, fflags, x0
mul x19, x13, x19
slli.uw x16, x19, 31
fcvt.s.l f18, x18, rmm
csrrs x15, fflags, x0
fcvt.d.wu f20, x20
csrrs x13, fflags, x0
li x10, 2415919058
amoand.w.aq x15, x17, (x10)
zext.h x17, x15
flt.s x17, f18, f20
csrrs x18, fflags, x0
sh2add.uw x20, x14, x16
fsub.d f17, f20, f17, rdn
csrrs x15, fflags, x0
fcvt.d.wu f18, x17
csrrs x15, fflags, x0
li x10, 2415919070
amoand.d x13, x13, (x10)
fmv.w.x f15, x19
csrrs x13, fflags, x0
li x10, 2415919058
lwu x19, 16(x10)
li x12, 2415919048
fld f15, 6(x12)
csrrs x19, fflags, x0
c.mv x16, x14
li x10, 2415919033
c.sd x15, 0(x10)
fmadd.s f13, f19, f18, f20, dyn
csrrs x16, fflags, x0
fnmadd.s f13, f14, f15, f15, dyn
csrrs x19, fflags, x0
ctz x17, x13
fdiv.d f16, f18, f14, rmm
csrrs x15, fflags, x0
xor x20, x15, x16
fleq.s x13, f19, f13
csrrs x15, fflags, x0
mul x19, x20, x15
fmax.d f17, f18, f18
csrrs x14, fflags, x0
fcvt.l.d x14, f19, rmm
csrrs x19, fflags, x0
sraiw x13, x18, 0
li x11, 2415919051
amoswap.d.rl x14, x20, (x11)
bext x17, x15, x13
li x9, 2415919046
fsw f16, 2(x9)
csrrs x16, fflags, x0
fmv.w.x f14, x19
csrrs x13, fflags, x0
fmadd.d f13, f19, f17, f18, dyn
csrrs x19, fflags, x0
fmv.d.x f20, x17
csrrs x18, fflags, x0
fcvt.s.d f19, f17, rdn
csrrs x13, fflags, x0
mul x19, x13, x18
mulh x13, x17, x15
srliw x19, x13, 25
fmul.d f19, f19, f18, rtz
csrrs x17, fflags, x0
li x2, 2415919066
c.swsp x17, 8(sp)
remuw x17, x14, x18
li x9, 2415919049
fsd f15, 16(x9)
csrrs x16, fflags, x0
fcvt.d.w f13, x18
csrrs x20, fflags, x0
slti x19, x17, -694
xor x14, x13, x16
li x11, 2415919072
amomin.d.aqrl x16, x17, (x11)
binvi x14, x20, 13
li x12, 2415919059
c.sw x15, 0(x12)
sub x17, x16, x18
feq.d x16, f18, f19
csrrs x18, fflags, x0
fround.d f15, f20, rdn
csrrs x18, fflags, x0
c.mv x19, x13
cpop x15, x15
cpop x15, x14
c.srai x14, 37
fcvt.s.w f17, x18, dyn
csrrs x16, fflags, x0
slli x16, x17, 2
lui x13, 421888
zext.h x13, x20
c.subw x15, x13
c.or x13, x15
li x9, 2415919056
c.sw x15, 16(x9)
slli.uw x20, x17, 28
fcvt.s.lu f18, x13, rup
csrrs x15, fflags, x0
fence.i
fli.s f15, 0x1.0p-3
csrrs x15, fflags, x0
or x15, x17, x16
li x16, 5
csrrw x20, fflags, x16
fence.i
fcvt.wu.d x14, f18, rmm
csrrs x16, fflags, x0
li x12, 2415919044
amominu.d.rl x15, x16, (x12)
and x20, x15, x20
li x12, 2415919054
amoand.w.aqrl x19, x18, (x12)
maxu x17, x13, x17
fltq.d x17, f17, f18
csrrs x19, fflags, x0
min x19, x18, x14
fcvt.s.d f14, f16, rup
csrrs x20, fflags, x0
fmv.d.x f19, x14
csrrs x14, fflags, x0
fleq.d x18, f14, f19
csrrs x18, fflags, x0
subw x14, x19, x17
li x18, 3929938784088495098
csrrs x16, time, x18
li x13, 6
csrrc x20, mcause, x13
sh2add.uw x16, x14, x15
fnmsub.d f20, f13, f20, f14, dyn
csrrs x18, fflags, x0
c.addw x14, x15
c.sub x14, x14
fcvt.s.wu f19, x13, dyn
csrrs x16, fflags, x0
li x10, 2415919042
amomin.d.aq x13, x13, (x10)
ctz x15, x15
fli.d f20, 0.625
csrrs x17, fflags, x0
fcvt.d.lu f14, x15, rne
csrrs x18, fflags, x0
li x12, 2415919059
amomin.w.rl x19, x14, (x12)
sh3add.uw x14, x14, x16
sh3add x19, x17, x17
c.and x13, x13
fence.i
fcvtmod.w.d x20, f15, rtz
csrrs x20, fflags, x0
fleq.s x15, f20, f16
csrrs x13, fflags, x0
fcvt.s.w f17, x18, dyn
csrrs x13, fflags, x0
cpop x13, x14
fcvt.d.s f15, f15
csrrs x19, fflags, x0
max x17, x17, x18
sub x15, x20, x16
mulw x20, x18, x16
andi x13, x14, -1772
divw x15, x14, x15
fdiv.d f19, f13, f19, dyn
csrrs x16, fflags, x0
li x8, 2415919033
lb x16, 4(x8)
fdiv.s f15, f17, f16, dyn
csrrs x14, fflags, x0
li x9, 2415919033
lwu x16, 10(x9)
fmaxm.s f13, f18, f14
csrrs x14, fflags, x0
divuw x17, x13, x20
remu x17, x19, x20
fcvt.d.wu f14, x14
csrrs x13, fflags, x0
fsub.d f20, f16, f15, rtz
csrrs x14, fflags, x0
bexti x14, x14, 61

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