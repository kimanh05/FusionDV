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
li x13, 0xce8455639cb18b3f
li x14, 0xb78c7d69fdef8a90
li x15, 0x53526f7bff129fd7
li x16, 0x1bb940f501362aa5
li x17, 0x58b668e884ff1ae2
li x18, 0xb6e12b7992d7128e
li x19, 0x4fe9bb3de4702f5
li x20, 0xf1ac3e7c30b3c348
li x8, 0x3ec64eb1f34b9dbe
fmv.d.x f13, x8
li x8, 0x8a3b97567ef442e4
fmv.d.x f14, x8
li x8, 0x524a87409a884927
fmv.d.x f15, x8
li x8, 0x7a78dc97161b28fd
fmv.d.x f16, x8
li x8, 0xda6ce76968c68339
fmv.d.x f17, x8
li x8, 0x315aa2b5fb51bb0e
fmv.d.x f18, x8
li x8, 0x2dec71edc9f08590
fmv.d.x f19, x8
li x8, 0x4e650528fd9ee905
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca28e3501ea0c32e
sd x10, 0(x9)
li x10, 0x70db57688e9f77ef
sd x10, 8(x9)
li x10, 0xc93ca4e47a7f3883
sd x10, 16(x9)
li x10, 0x2bd15567f69bcea6
sd x10, 24(x9)
li x10, 0xc10af89ac488bc72
sd x10, 32(x9)
li x10, 0xb5392d6bebd9d7ef
sd x10, 40(x9)
li x10, 0x8e2b0d8707d07b96
sd x10, 48(x9)
li x10, 0x45daefc89069a907
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
xori x14, x20, 836
fcvt.s.wu f13, x14, rdn
csrrs x20, fflags, x0
fcvt.d.w f16, x16
csrrs x19, fflags, x0
fcvt.wu.s x20, f16, dyn
csrrs x14, fflags, x0
fmv.w.x f15, x14
csrrs x20, fflags, x0
slliw x13, x15, 0
fnmsub.d f13, f14, f13, f16, dyn
csrrs x20, fflags, x0
fence.i
rem x13, x20, x18
c.sub x13, x13
fround.d f19, f19, rmm
csrrs x19, fflags, x0
fcvt.l.d x18, f13, dyn
csrrs x17, fflags, x0
fence.i
mul x14, x20, x14
fadd.d f13, f18, f14, rmm
csrrs x14, fflags, x0
c.addw x13, x15
minu x18, x19, x18
fcvt.lu.d x14, f14, dyn
csrrs x17, fflags, x0
fmv.d.x f14, x15
csrrs x16, fflags, x0
li x13, -4496039489075177439
csrrw x17, instret, x13
c.or x14, x13
fmul.d f18, f20, f15, rdn
csrrs x20, fflags, x0
c.srli x15, 63
fsub.d f19, f16, f19, rup
csrrs x13, fflags, x0
li x11, 2415919036
amomaxu.d.aq x15, x14, (x11)
fence.tso
fsgnjx.d f18, f13, f18
csrrs x19, fflags, x0
c.lui x14, 0xffff8
fsub.s f18, f17, f19, dyn
csrrs x14, fflags, x0
c.nop
fence.i
fsgnj.d f17, f16, f18
csrrs x15, fflags, x0
clzw x14, x19
c.addiw x19, 18
c.li x16, 4
c.add x17, x20
li x9, 2415919052
c.lw x14, 0(x9)
li x9, 2415919055
sh x16, 0(x9)
sltiu x14, x18, 1926
c.srli x13, 32
fsgnjx.d f15, f18, f16
csrrs x14, fflags, x0
fclass.s x17, f18
csrrs x13, fflags, x0
fmaxm.s f17, f16, f17
csrrs x20, fflags, x0
ctz x14, x14
li x10, 2415919041
amomin.w.rl x18, x18, (x10)
li x11, 2415919042
amoxor.w.aq x19, x15, (x11)
fcvt.d.wu f18, x20
csrrs x17, fflags, x0
zext.h x19, x17
c.andi x14, 10
fround.s f18, f19, rtz
csrrs x13, fflags, x0
fsgnjx.s f20, f14, f13
csrrs x19, fflags, x0
li x8, 2415919047
sd x19, 7(x8)
sra x15, x15, x19
li x9, 2415919070
lhu x20, 7(x9)
srli x18, x14, 8
li x12, 2415919057
lw x14, 1(x12)
c.srli x15, 34
sext.h x19, x20
li x12, 2415919033
c.sw x15, 4(x12)
sub x15, x13, x18
c.srli x14, 47
c.andi x13, -30
feq.s x13, f17, f17
csrrs x18, fflags, x0
divu x20, x19, x20
or x15, x17, x17
fminm.s f17, f16, f18
csrrs x17, fflags, x0
mul x17, x15, x20
addi x14, x16, -1540
fmsub.d f19, f20, f17, f15, rdn
csrrs x13, fflags, x0
li x12, 2415919051
amoxor.w.aq x17, x14, (x12)
sh2add.uw x14, x20, x14
mulhu x15, x17, x17
fsgnjn.d f14, f13, f20
csrrs x14, fflags, x0
c.srai x14, 23
fsgnjx.s f18, f17, f18
csrrs x20, fflags, x0
slti x18, x19, 1944
fmv.x.d x16, f16
csrrs x20, fflags, x0
fcvt.s.w f20, x20, dyn
csrrs x18, fflags, x0
addiw x14, x16, 2018
xor x15, x15, x14
fcvt.d.lu f16, x20, rmm
csrrs x13, fflags, x0
fcvtmod.w.d x20, f19, rtz
csrrs x17, fflags, x0
sh3add x19, x13, x16
li x9, 2415919064
lbu x18, 16(x9)
fcvt.w.d x19, f20, dyn
csrrs x16, fflags, x0
fltq.d x18, f14, f19
csrrs x20, fflags, x0
fmaxm.d f20, f13, f14
csrrs x18, fflags, x0
sraw x16, x16, x16
fsgnj.d f19, f16, f14
csrrs x16, fflags, x0
li x12, 2415919037
amoand.d.aqrl x16, x19, (x12)
fsgnj.s f15, f14, f17
csrrs x16, fflags, x0
fcvt.w.d x13, f14, rmm
csrrs x17, fflags, x0
li x9, 2415919064
lb x19, 7(x9)
li x10, 2415919065
amoand.d.rl x18, x16, (x10)
li x11, 2415919060
flw f14, 1(x11)
csrrs x13, fflags, x0
fcvt.d.l f16, x16, dyn
csrrs x17, fflags, x0
fcvt.s.wu f13, x17, rne
csrrs x13, fflags, x0
sh2add x16, x14, x18
c.addiw x14, -12
sllw x14, x18, x20
c.slli x14, 39
sh2add.uw x15, x13, x13
li x2, 2415919052
c.ldsp x15, 0(sp)
fnmadd.s f18, f19, f16, f14, dyn
csrrs x20, fflags, x0
fround.d f16, f15, dyn
csrrs x17, fflags, x0
div x13, x16, x14
li x16, 4
csrrc x18, mcause, x16
li x9, 2415919032
lhu x15, 4(x9)
fsgnjx.s f15, f20, f19
csrrs x16, fflags, x0
bexti x16, x14, 39
div x14, x13, x13
sraw x14, x19, x15
bseti x17, x14, 50
li x12, 2415919040
amoswap.d x20, x20, (x12)
minu x13, x20, x14
sub x18, x16, x19
li x12, 2415919050
amoadd.w.rl x18, x16, (x12)
srl x19, x18, x13
fmaxm.d f13, f13, f20
csrrs x13, fflags, x0
li x11, 2415919061
amomin.w.aq x17, x20, (x11)
slli x18, x19, 41
binvi x16, x19, 36
sext.b x20, x17
sext.b x20, x14
fence.i
froundnx.s f19, f20, rtz
csrrs x15, fflags, x0
fcvt.s.w f13, x17, rup
csrrs x15, fflags, x0
fdiv.d f17, f17, f17, dyn
csrrs x15, fflags, x0
fcvt.s.wu f14, x15, rup
csrrs x18, fflags, x0
li x10, 2415919055
lwu x17, 4(x10)
fsub.s f14, f14, f15, dyn
csrrs x16, fflags, x0
c.li x17, -2
fmul.s f13, f18, f15, rup
csrrs x17, fflags, x0
maxu x17, x13, x14
fcvt.l.d x14, f15, dyn
csrrs x20, fflags, x0
cpop x16, x20
cpop x20, x20
bclri x19, x19, 25
fminm.s f16, f20, f15
csrrs x17, fflags, x0
li x10, 2415919066
c.sd x15, 16(x10)
fcvt.lu.d x13, f14, dyn
csrrs x15, fflags, x0
fclass.d x15, f16
csrrs x13, fflags, x0
li x12, 2415919033
c.ld x15, 16(x12)
mulhu x15, x16, x19
maxu x13, x16, x14
c.mv x17, x20
fcvt.l.d x13, f14, dyn
csrrs x20, fflags, x0
froundnx.d f15, f16, rup
csrrs x17, fflags, x0
fround.s f16, f15, dyn
csrrs x19, fflags, x0
li x10, 2415919038
flw f17, 14(x10)
csrrs x19, fflags, x0
fence.tso
fcvt.lu.d x18, f20, rdn
csrrs x19, fflags, x0
minu x19, x16, x14
li x10, 2415919045
amoand.w.aq x17, x17, (x10)
csrrsi x20, dpc, 20
c.addiw x17, 13
li x10, 2415919038
amoswap.w.rl x19, x20, (x10)
minu x17, x16, x14
binv x16, x15, x18
c.mv x14, x17
li x2, 2415919032
c.swsp x19, 8(sp)
fmax.s f13, f17, f14
csrrs x20, fflags, x0
fcvtmod.w.d x18, f17, rtz
csrrs x14, fflags, x0
ctz x17, x14
li x9, 2415919059
c.sd x14, 16(x9)
addi x16, x15, -1885
li x2, 2415919046
c.swsp x18, 4(sp)
cpopw x14, x18
c.addi x17, 12
slti x19, x19, -1796
fcvt.d.wu f18, x20
csrrs x16, fflags, x0
cpop x14, x17
sh2add.uw x15, x17, x18
and x13, x15, x17
li x12, 2415919060
lbu x16, 11(x12)
c.srai x15, 28
sh1add.uw x13, x13, x13
fcvt.lu.s x19, f14, rtz
csrrs x13, fflags, x0
li x12, 2415919039
amoxor.w x19, x17, (x12)
fdiv.s f16, f20, f20, dyn
csrrs x15, fflags, x0
fsgnjn.d f16, f20, f15
csrrs x17, fflags, x0
fround.d f14, f18, dyn
csrrs x15, fflags, x0
feq.d x14, f17, f15
csrrs x13, fflags, x0
sh3add x13, x17, x13
fround.d f16, f14, rne
csrrs x13, fflags, x0
bclri x16, x15, 27
div x13, x16, x20
slli.uw x16, x18, 50
srli x20, x18, 12
lui x20, 483328
fmv.w.x f17, x13
csrrs x15, fflags, x0
fli.d f17, 4.0
csrrs x18, fflags, x0
fmaxm.d f14, f14, f13
csrrs x14, fflags, x0
min x19, x17, x20
fmax.d f18, f17, f17
csrrs x18, fflags, x0
fcvt.s.l f17, x17, rtz
csrrs x14, fflags, x0
orc.b x18, x19
fence.i
remuw x15, x17, x13
c.ebreak
li x9, 2415919058
lwu x16, 10(x9)
ctzw x17, x13
bext x14, x18, x14
li x12, 2415919056
amoadd.d.rl x16, x20, (x12)
li x15, 15
csrrs x14, fflags, x15
fence.i
fnmsub.d f20, f15, f18, f14, rne
csrrs x18, fflags, x0
li x10, 2415919066
amoand.d.rl x14, x18, (x10)
fmsub.d f15, f14, f18, f14, rmm
csrrs x14, fflags, x0
fsgnj.d f16, f17, f15
csrrs x14, fflags, x0
fcvt.s.l f14, x16, rmm
csrrs x19, fflags, x0
fsgnjn.s f16, f18, f14
csrrs x20, fflags, x0
li x12, 2415919045
amoadd.d.aqrl x19, x19, (x12)
li x12, 2415919053
sh x14, 2(x12)
fsub.d f15, f13, f15, rup
csrrs x15, fflags, x0
binv x16, x17, x17
andi x18, x17, 1654
fcvt.l.s x20, f16, rne
csrrs x18, fflags, x0
mulhsu x15, x15, x17
orc.b x18, x15
fcvt.wu.d x20, f20, rdn
csrrs x17, fflags, x0
xori x17, x17, -1565
ori x18, x17, -1233
lui x19, 258048
fadd.d f15, f17, f15, rup
csrrs x18, fflags, x0
c.andi x13, 27
c.slli x16, 37
slliw x17, x18, 19
binvi x20, x16, 44
li x9, 2415919053
lw x20, 6(x9)
li x11, 2415919033
amoswap.d.rl x19, x18, (x11)
li x2, 2415919058
c.swsp x14, 12(sp)
li x8, 2415919035
c.sw x14, 4(x8)
sext.b x20, x19
c.mv x20, x15
fmin.d f19, f19, f19
csrrs x14, fflags, x0
c.and x13, x14
orc.b x13, x13
fnmsub.s f19, f14, f20, f15, rup
csrrs x15, fflags, x0
bclri x16, x13, 14
slli.uw x14, x14, 1
li x11, 2415919032
lb x14, 14(x11)
li x10, 2415919070
fld f19, 16(x10)
csrrs x14, fflags, x0
fmsub.s f20, f15, f16, f16, dyn
csrrs x15, fflags, x0
li x9, 2415919046
amoand.d x18, x13, (x9)
fleq.s x17, f18, f19
csrrs x14, fflags, x0
li x11, 2415919052
fld f20, 15(x11)
csrrs x16, fflags, x0
li x11, 2415919044
fsd f13, 5(x11)
csrrs x14, fflags, x0
slti x20, x17, 1815
srliw x15, x14, 7
fnmadd.d f19, f13, f20, f15, rmm
csrrs x17, fflags, x0
bseti x16, x19, 2
mulhu x14, x15, x15
sh2add.uw x13, x14, x13
bclr x18, x13, x15
fmax.s f20, f16, f16
csrrs x19, fflags, x0
c.and x15, x14
mulw x14, x17, x18
fcvt.d.s f19, f13
csrrs x17, fflags, x0
div x14, x17, x18
fcvt.s.w f14, x18, rmm
csrrs x14, fflags, x0
fcvt.s.d f18, f14, rne
csrrs x18, fflags, x0
fsgnj.s f16, f17, f20
csrrs x14, fflags, x0
srlw x14, x17, x14
minu x19, x16, x16
fli.d f18, 0x1.0p-3
csrrs x17, fflags, x0
c.srai x15, 18
xori x18, x15, -163
li x10, 2415919052
amoxor.w x14, x14, (x10)
fmsub.d f15, f17, f13, f14, dyn
csrrs x13, fflags, x0
c.and x14, x13
sll x19, x15, x17
li x8, 2415919038
amoadd.w.aqrl x13, x19, (x8)
c.or x13, x15
lui x18, 802816
mulh x19, x13, x18
ori x19, x15, 766
li x12, 2415919070
fsw f15, 1(x12)
csrrs x16, fflags, x0
fmaxm.d f17, f14, f17
csrrs x17, fflags, x0
li x11, 2415919037
amoswap.w.rl x14, x15, (x11)
fmaxm.d f17, f15, f16
csrrs x17, fflags, x0
fcvt.wu.d x13, f20, rne
csrrs x17, fflags, x0
fcvt.s.lu f18, x17, rtz
csrrs x15, fflags, x0
fsgnjx.s f16, f16, f13
csrrs x19, fflags, x0
fsgnjn.d f16, f13, f19
csrrs x14, fflags, x0
li x9, 2415919033
sb x19, 4(x9)
slt x19, x13, x15
fmv.x.d x17, f13
csrrs x13, fflags, x0
rem x18, x16, x19
or x20, x20, x17
li x12, 2415919033
sh x20, 12(x12)
li x12, 2415919034
fsw f13, 14(x12)
csrrs x17, fflags, x0
orc.b x19, x17
bset x18, x14, x18
fcvt.wu.d x20, f20, rne
csrrs x14, fflags, x0
li x10, 2415919045
amomax.d.rl x13, x20, (x10)
fadd.s f18, f16, f13, rne
csrrs x13, fflags, x0
li x8, 2415919065
lh x20, 12(x8)
li x10, 2415919036
ld x17, 1(x10)
fcvt.l.d x17, f13, dyn
csrrs x13, fflags, x0
fcvt.s.wu f19, x17, dyn
csrrs x13, fflags, x0
fcvt.d.wu f17, x15
csrrs x20, fflags, x0
addw x13, x13, x16
sh3add x13, x14, x13
li x8, 2415919057
amomin.w x17, x20, (x8)
subw x13, x19, x16
li x9, 2415919057
c.sw x15, 16(x9)
li x12, 2415919036
amoor.w x16, x14, (x12)
fsqrt.d f20, f20, rdn
csrrs x19, fflags, x0
fround.s f13, f13, rdn
csrrs x18, fflags, x0
fcvt.s.w f19, x17, rmm
csrrs x16, fflags, x0
fcvt.wu.d x17, f17, rtz
csrrs x17, fflags, x0
clzw x14, x16
li x10, 2415919061
amoadd.d.aqrl x17, x15, (x10)
fcvt.s.lu f19, x17, rdn
csrrs x14, fflags, x0
fround.s f13, f16, dyn
csrrs x16, fflags, x0
sh1add x14, x16, x17
c.and x15, x13
fcvt.d.s f18, f14
csrrs x20, fflags, x0
flt.d x13, f16, f20
csrrs x13, fflags, x0
sraw x19, x16, x14
li x8, 2415919056
lbu x13, 13(x8)
fence iow, r
fsub.s f19, f14, f15, rup
csrrs x13, fflags, x0
li x18, 27
csrrc x14, fcsr, x18
fsqrt.s f13, f17, dyn
csrrs x18, fflags, x0
fence.i
fcvt.w.s x14, f15, dyn
csrrs x14, fflags, x0
flt.d x18, f13, f15
csrrs x15, fflags, x0
fcvt.s.wu f18, x20, rdn
csrrs x20, fflags, x0
orc.b x18, x18
c.xor x14, x13
li x8, 2415919053
fsw f13, 9(x8)
csrrs x17, fflags, x0
mul x15, x13, x19
sh2add x14, x19, x16
fmadd.s f14, f14, f18, f18, rmm
csrrs x16, fflags, x0
rem x18, x17, x14
fcvt.l.s x16, f19, dyn
csrrs x18, fflags, x0
srai x13, x19, 7
fcvt.d.lu f13, x13, dyn
csrrs x18, fflags, x0
mulw x18, x16, x18
li x2, 2415919057
c.swsp x13, 0(sp)
c.sub x14, x15
li x9, 2415919062
amoxor.w.aq x13, x14, (x9)
sraw x13, x15, x18
li x8, 2415919060
amoswap.d.aq x13, x20, (x8)
flt.s x20, f19, f15
csrrs x19, fflags, x0
mulw x19, x13, x16
fleq.d x17, f16, f20
csrrs x13, fflags, x0
c.srli x13, 54
fcvt.s.lu f13, x15, dyn
csrrs x17, fflags, x0
div x17, x14, x16
c.li x20, -2
fmsub.d f14, f16, f18, f19, rup
csrrs x13, fflags, x0
addw x14, x18, x18
fminm.d f20, f20, f15
csrrs x15, fflags, x0
c.subw x13, x13
li x12, 2415919046
c.sd x15, 8(x12)
c.addi x17, -29
fcvt.lu.d x14, f20, rtz
csrrs x17, fflags, x0
li x8, 2415919051
amoadd.d.aqrl x14, x20, (x8)
fdiv.d f19, f16, f15, dyn
csrrs x19, fflags, x0
li x2, 2415919042
c.ldsp x17, 16(sp)
fnmadd.d f20, f18, f17, f20, rdn
csrrs x16, fflags, x0
fsgnjx.d f16, f17, f14
csrrs x13, fflags, x0
srliw x14, x13, 31
feq.s x20, f18, f16
csrrs x17, fflags, x0
li x8, 2415919054
sb x18, 12(x8)
fence.i
fcvt.wu.d x15, f15, rmm
csrrs x20, fflags, x0
li x8, 2415919066
lh x15, 15(x8)
fnmsub.s f15, f14, f13, f13, rdn
csrrs x17, fflags, x0
fsgnjn.s f16, f14, f18
csrrs x13, fflags, x0
addw x15, x13, x13
sltiu x18, x18, -803
fmax.s f15, f16, f15
csrrs x14, fflags, x0
mulw x19, x13, x14
fence.i
maxu x18, x13, x15
li x12, 2415919059
c.lw x15, 8(x12)
li x10, 2415919060
lb x14, 5(x10)
feq.s x15, f14, f16
csrrs x17, fflags, x0
mul x13, x13, x13
li x10, 2415919065
amominu.w.aq x20, x14, (x10)
fence w, o
fcvt.wu.d x20, f16, rmm
csrrs x16, fflags, x0
sh1add.uw x13, x20, x17
fence.i
c.lui x20, 0x15
orc.b x18, x20
flt.d x17, f14, f18
csrrs x13, fflags, x0
fsub.s f13, f16, f17, rmm
csrrs x17, fflags, x0
bset x14, x18, x14
fround.d f14, f18, dyn
csrrs x20, fflags, x0
fmul.s f16, f17, f15, rup
csrrs x18, fflags, x0
feq.d x13, f17, f14
csrrs x14, fflags, x0
fsub.s f20, f13, f13, dyn
csrrs x15, fflags, x0
li x10, 2415919068
amoswap.d.rl x16, x20, (x10)
fmax.s f19, f19, f14
csrrs x16, fflags, x0
sraiw x15, x15, 23
slti x19, x13, -1323
li x9, 2415919047
amoxor.w.aqrl x14, x16, (x9)
sh1add.uw x13, x19, x19
fmsub.d f14, f15, f18, f20, rne
csrrs x15, fflags, x0
fleq.d x16, f17, f17
csrrs x14, fflags, x0
c.or x13, x14
li x10, 2415919068
fsd f17, 11(x10)
csrrs x18, fflags, x0
fcvt.w.s x13, f17, dyn
csrrs x18, fflags, x0
fli.d f18, 65536.0
csrrs x15, fflags, x0
bclr x14, x20, x13
slti x20, x18, 1843
c.subw x15, x14
li x8, 2415919056
lw x15, 6(x8)
addw x16, x18, x13
c.addi x20, -29
subw x17, x15, x14
fdiv.s f18, f14, f15, dyn
csrrs x16, fflags, x0
srli x13, x20, 2
li x9, 2415919061
amoand.w.aq x18, x20, (x9)
sltu x20, x15, x18
fminm.d f17, f17, f18
csrrs x13, fflags, x0
andi x16, x20, 578
li x9, 2415919072
amoswap.d.aq x17, x13, (x9)
li x10, 2415919040
ld x17, 15(x10)
fdiv.s f20, f19, f15, dyn
csrrs x13, fflags, x0
sh1add.uw x13, x19, x16
bclri x20, x17, 45
fadd.s f15, f16, f20, dyn
csrrs x20, fflags, x0
srli x16, x17, 52
mulh x16, x16, x20
lui x16, 139264
li x2, 2415919057
c.lwsp x15, 0(sp)
clz x14, x16
fmaxm.s f16, f20, f14
csrrs x19, fflags, x0
fadd.d f17, f19, f18, rdn
csrrs x18, fflags, x0
bexti x20, x16, 16
li x12, 2415919056
lw x13, 3(x12)
li x11, 2415919071
flw f18, 15(x11)
csrrs x14, fflags, x0
fminm.s f18, f14, f16
csrrs x14, fflags, x0
li x11, 2415919067
amoswap.w x16, x20, (x11)
li x9, 2415919051
lwu x15, 15(x9)
fclass.s x20, f16
csrrs x20, fflags, x0
li x11, 2415919072
amoand.d.aqrl x20, x14, (x11)
fmsub.s f15, f20, f13, f15, rne
csrrs x14, fflags, x0
fcvt.s.l f13, x16, rup
csrrs x16, fflags, x0
mulw x16, x14, x15
c.subw x14, x15
li x12, 2415919049
amomaxu.w.aqrl x20, x14, (x12)
sh3add x18, x18, x18
clzw x15, x17
mulw x13, x17, x20
add.uw x13, x14, x20
bclr x15, x18, x17
fence.i
c.andi x13, 25
max x19, x20, x16
li x10, 2415919070
c.sd x15, 8(x10)
c.mv x13, x18
slli.uw x19, x14, 59
bset x14, x18, x17
li x10, 2415919047
lw x14, 16(x10)
fadd.d f18, f15, f17, dyn
csrrs x19, fflags, x0
fsqrt.d f17, f18, dyn
csrrs x14, fflags, x0
add.uw x14, x20, x17
mulh x17, x16, x19
mul x13, x17, x13
fcvt.d.l f13, x15, dyn
csrrs x19, fflags, x0
li x9, 2415919039
amomaxu.w x16, x17, (x9)
li x12, 2415919049
amoswap.w.aqrl x14, x13, (x12)
fsub.s f16, f20, f13, rup
csrrs x19, fflags, x0
fcvtmod.w.d x15, f15, rtz
csrrs x15, fflags, x0
li x9, 2415919067
fsd f18, 14(x9)
csrrs x19, fflags, x0
addiw x18, x19, -772
cpop x16, x20
fence.i
add x17, x13, x13
slli x17, x13, 59
li x9, 2415919050
amoadd.d x13, x19, (x9)
fdiv.d f13, f19, f19, dyn
csrrs x16, fflags, x0
sllw x19, x13, x16
sh2add.uw x18, x20, x18
c.xor x14, x13
sh3add x14, x20, x18
fence rw, i
li x8, 2415919043
amomaxu.w.rl x18, x14, (x8)
addw x16, x16, x19
fclass.s x15, f19
csrrs x17, fflags, x0
li x8, 2415919042
amoadd.w.aq x20, x20, (x8)
subw x17, x16, x14
fcvt.lu.s x17, f18, dyn
csrrs x15, fflags, x0
fsqrt.s f17, f13, dyn
csrrs x20, fflags, x0
fence.i
li x10, 2415919035
amoor.w.rl x16, x19, (x10)
li x10, 2415919042
amomax.d.aq x18, x14, (x10)
li x12, 2415919063
amoand.w.aqrl x20, x20, (x12)
bclr x17, x15, x16
binvi x14, x16, 30
li x9, 2415919050
sb x15, 8(x9)
slt x13, x18, x18
c.addi16sp sp, 16
fnmadd.d f20, f19, f19, f16, dyn
csrrs x19, fflags, x0
feq.d x15, f13, f15
csrrs x13, fflags, x0
fcvt.s.d f17, f18, rne
csrrs x15, fflags, x0
fsgnjn.s f17, f16, f16
csrrs x14, fflags, x0
fnmsub.d f19, f17, f14, f14, rdn
csrrs x14, fflags, x0
mul x13, x18, x16
fmv.x.w x17, f17
csrrs x13, fflags, x0
c.ebreak
sraw x20, x15, x19
fence.i
fence r, orw
fcvt.s.l f13, x16, rmm
csrrs x14, fflags, x0
fcvt.s.w f16, x17, rtz
csrrs x18, fflags, x0
li x11, 2415919054
lbu x20, 10(x11)
srli x18, x20, 12
fdiv.s f18, f18, f14, rne
csrrs x16, fflags, x0
li x9, 2415919063
c.sd x15, 16(x9)
c.li x18, -15
fcvt.lu.s x15, f16, dyn
csrrs x19, fflags, x0
srlw x15, x14, x16
add x16, x13, x14
li x9, 2415919041
amominu.d.aq x15, x14, (x9)
feq.d x15, f15, f19
csrrs x17, fflags, x0
cpopw x19, x14
li x12, 2415919055
amomin.d.aq x14, x13, (x12)
c.xor x15, x13
and x13, x17, x15
c.mv x16, x19
li x12, 2415919067
amoor.w.aq x15, x15, (x12)
li x12, 2415919041
c.lw x13, 12(x12)
fmadd.d f17, f17, f13, f19, rdn
csrrs x16, fflags, x0
li x12, 2415919070
amomaxu.d.aqrl x20, x17, (x12)
max x15, x17, x14
c.nop
li x8, 2415919055
fld f18, 0(x8)
csrrs x16, fflags, x0
bclr x20, x20, x14
ctz x14, x13
c.mv x13, x15
fnmsub.d f18, f14, f14, f20, rne
csrrs x13, fflags, x0
li x10, 2415919032
lh x17, 16(x10)
flt.s x15, f17, f15
csrrs x17, fflags, x0
min x18, x16, x18
sub x15, x19, x20
fcvt.wu.d x13, f18, dyn
csrrs x16, fflags, x0
fence.i
srliw x13, x17, 3
c.and x13, x13
fmv.w.x f16, x18
csrrs x13, fflags, x0
li x11, 2415919071
sw x15, 10(x11)
li x12, 2415919054
sw x14, 2(x12)
li x9, 2415919058
fld f18, 15(x9)
csrrs x18, fflags, x0
fsgnj.d f17, f15, f17
csrrs x20, fflags, x0
li x10, 2415919032
fld f13, 15(x10)
csrrs x17, fflags, x0
fsgnjx.s f17, f17, f14
csrrs x19, fflags, x0
cpopw x17, x16
or x19, x18, x17
mulw x15, x17, x15
li x11, 2415919060
fsw f16, 14(x11)
csrrs x18, fflags, x0
fence.i
divu x17, x14, x17
srliw x14, x17, 2
li x11, 2415919066
flw f15, 14(x11)
csrrs x16, fflags, x0
li x10, 2415919055
amoxor.d.aqrl x17, x16, (x10)
fnmsub.d f15, f18, f16, f18, rup
csrrs x15, fflags, x0
fclass.s x15, f17
csrrs x13, fflags, x0
fltq.s x17, f18, f15
csrrs x20, fflags, x0
sraiw x20, x15, 31
fltq.d x14, f19, f17
csrrs x17, fflags, x0
srliw x13, x19, 18
divuw x16, x18, x17
c.addiw x13, 29
li x19, -1780649659283529580
csrrc x13, mtval2, x19
fmv.x.d x14, f14
csrrs x19, fflags, x0
flt.s x17, f20, f18
csrrs x20, fflags, x0
fsgnjn.s f18, f16, f13
csrrs x17, fflags, x0
fcvt.lu.d x19, f18, dyn
csrrs x18, fflags, x0
fnmsub.s f20, f14, f20, f15, rmm
csrrs x13, fflags, x0
divw x16, x15, x20
flt.s x13, f18, f20
csrrs x14, fflags, x0
c.slli x18, 57
sraiw x13, x18, 14
c.sub x13, x14
li x10, 2415919051
ld x13, 4(x10)
c.srai x15, 33
li x12, 2415919062
amomaxu.w x19, x19, (x12)
li x9, 2415919068
ld x14, 1(x9)
sh1add x18, x18, x14
binvi x19, x13, 44
li x12, 2415919040
amoand.d x13, x17, (x12)
fltq.s x20, f19, f13
csrrs x13, fflags, x0
fence.i
fmax.s f17, f13, f15
csrrs x20, fflags, x0
fence.i
fdiv.s f17, f13, f20, dyn
csrrs x17, fflags, x0
sh3add x15, x14, x19
li x10, 2415919059
fld f20, 11(x10)
csrrs x20, fflags, x0
or x15, x14, x19
fsgnj.d f16, f14, f14
csrrs x20, fflags, x0
flt.d x15, f20, f15
csrrs x13, fflags, x0
fminm.d f20, f19, f16
csrrs x19, fflags, x0
fmv.x.w x16, f17
csrrs x15, fflags, x0
li x17, -187973065632661705
csrrs x13, time, x17
srliw x16, x14, 15
sltiu x13, x15, -961
fcvt.s.d f14, f17, dyn
csrrs x14, fflags, x0
bclri x18, x17, 10
fcvt.lu.d x19, f18, dyn
csrrs x14, fflags, x0
fcvt.l.s x14, f17, dyn
csrrs x20, fflags, x0
mulhsu x17, x16, x14
fround.s f18, f20, rtz
csrrs x20, fflags, x0
flt.s x18, f15, f14
csrrs x15, fflags, x0
sext.b x19, x18
li x10, 2415919042
flw f20, 16(x10)
csrrs x15, fflags, x0
fmv.x.d x20, f13
csrrs x16, fflags, x0
divw x17, x16, x13
fsgnjx.s f17, f16, f14
csrrs x20, fflags, x0
addw x15, x17, x15
li x12, 2415919053
amomax.w.aqrl x20, x16, (x12)
fsgnjn.s f13, f14, f15
csrrs x16, fflags, x0
divuw x14, x16, x13
c.and x13, x13
c.addi x15, -2
li x12, 2415919041
amoor.w x18, x15, (x12)
li x8, 2415919056
amoswap.w.rl x20, x15, (x8)
li x11, 2415919033
amomax.d.rl x19, x13, (x11)
fence.i
sraw x17, x19, x19
c.lui x14, 0x9
fdiv.d f13, f20, f14, rmm
csrrs x19, fflags, x0
divw x18, x17, x20
fadd.s f13, f14, f13, dyn
csrrs x20, fflags, x0
rem x14, x18, x15
orc.b x14, x14
srliw x13, x15, 13
li x8, 2415919072
fld f15, 6(x8)
csrrs x20, fflags, x0
fnmadd.s f14, f13, f19, f14, rmm
csrrs x15, fflags, x0
add x19, x16, x19
li x2, 2415919051
c.swsp x17, 8(sp)
clzw x13, x17
li x12, 2415919071
ld x13, 16(x12)
fence.i
mulhu x16, x16, x20
addiw x13, x17, -35
c.xor x14, x15
minu x18, x20, x20
c.slli x13, 59
sra x13, x18, x19
fmv.w.x f20, x20
csrrs x15, fflags, x0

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