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
li x13, 0x1543ed5f61c5c799
li x14, 0x4fc70dfea37fe5f6
li x15, 0x73d50e018eb464a6
li x16, 0x95e4f04ecac687f9
li x17, 0x567989be3b6c7be8
li x18, 0x65474aa421b7c061
li x19, 0x88c01cace84221f4
li x20, 0xc7e6bc2d9e0c5a49
li x8, 0x3bb092d450104b19
fmv.d.x f13, x8
li x8, 0x96b36e7687ae7164
fmv.d.x f14, x8
li x8, 0x31d5155f58302588
fmv.d.x f15, x8
li x8, 0xb3044848da98ab85
fmv.d.x f16, x8
li x8, 0x48dfcabbf9b9c42
fmv.d.x f17, x8
li x8, 0x67b70049e2a1d09
fmv.d.x f18, x8
li x8, 0xfca40482b4b7e22d
fmv.d.x f19, x8
li x8, 0x43de3138e8563360
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x69784720c2550ab4
sd x10, 0(x9)
li x10, 0xb863898b1bdcefa9
sd x10, 8(x9)
li x10, 0xa968a4904f9ea680
sd x10, 16(x9)
li x10, 0x8e92418fdd8ece42
sd x10, 24(x9)
li x10, 0xed5749a1313600bd
sd x10, 32(x9)
li x10, 0x2057378f71dade42
sd x10, 40(x9)
li x10, 0xbf839870625c2d88
sd x10, 48(x9)
li x10, 0x319e700904e55e5c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919056
amoor.w.aq x14, x15, (x8)
fltq.d x15, f18, f16
csrrs x19, fflags, x0
mulhsu x13, x17, x13
fmin.s f18, f17, f19
csrrs x19, fflags, x0
li x16, 27
csrrc x18, mcause, x16
fmv.x.w x20, f13
csrrs x15, fflags, x0
xori x17, x16, -3
mulh x17, x18, x19
fcvt.d.w f15, x14
csrrs x13, fflags, x0
fltq.s x18, f13, f18
csrrs x19, fflags, x0
divw x16, x20, x18
li x10, 2415919070
amoand.w.rl x17, x14, (x10)
mul x19, x14, x18
li x12, 2415919050
amoand.d.rl x15, x16, (x12)
li x11, 2415919071
amomax.d.aqrl x17, x13, (x11)
li x12, 2415919046
lbu x20, 7(x12)
fcvt.wu.s x20, f19, dyn
csrrs x18, fflags, x0
fmin.s f13, f13, f18
csrrs x17, fflags, x0
fmsub.d f19, f16, f16, f16, dyn
csrrs x17, fflags, x0
li x10, 2415919066
amominu.d.aqrl x20, x19, (x10)
ctzw x19, x19
remuw x17, x13, x14
fle.d x14, f15, f19
csrrs x14, fflags, x0
li x12, 2415919045
sb x15, 3(x12)
csrrci x16, dcsr, 28
fle.s x18, f15, f15
csrrs x20, fflags, x0
clz x18, x19
sltu x18, x13, x13
or x18, x14, x14
bexti x20, x14, 48
sh3add.uw x16, x20, x13
fadd.d f19, f20, f17, dyn
csrrs x19, fflags, x0
c.subw x14, x13
fadd.d f14, f14, f17, rtz
csrrs x17, fflags, x0
fmsub.d f18, f17, f17, f17, rne
csrrs x20, fflags, x0
li x9, 2415919044
c.ld x13, 0(x9)
fmv.w.x f18, x16
csrrs x18, fflags, x0
c.slli x20, 5
li x10, 2415919053
sw x15, 11(x10)
fcvt.l.s x14, f15, rup
csrrs x16, fflags, x0
ctzw x15, x13
bexti x16, x16, 15
sraw x15, x13, x18
fence.i
li x12, 2415919053
amominu.d x17, x14, (x12)
li x12, 2415919049
fsd f18, 15(x12)
csrrs x18, fflags, x0
li x10, 2415919032
amoswap.w.rl x15, x13, (x10)
li x9, 2415919068
lh x15, 13(x9)
c.addiw x14, -30
fli.d f15, 0.5
csrrs x13, fflags, x0
sh2add.uw x15, x19, x13
fminm.s f15, f18, f16
csrrs x20, fflags, x0
li x18, 126
csrrw x18, fcsr, x18
fence.i
c.addi16sp sp, 16
fence.i
fsgnj.s f18, f18, f15
csrrs x13, fflags, x0
fmv.d.x f14, x17
csrrs x15, fflags, x0
c.add x18, x19
li x2, 2415919034
c.lwsp x15, 0(sp)
fnmsub.d f14, f18, f17, f16, dyn
csrrs x19, fflags, x0
minu x20, x20, x15
divu x13, x18, x15
li x9, 2415919071
lw x14, 16(x9)
li x9, 2415919042
amomaxu.d.aqrl x19, x14, (x9)
li x9, 2415919048
fsd f16, 5(x9)
csrrs x13, fflags, x0
fcvt.w.d x14, f18, rdn
csrrs x16, fflags, x0
clz x13, x14
li x9, 2415919045
sw x14, 11(x9)
slli.uw x13, x14, 1
and x14, x20, x17
fence.i
li x2, 2415919055
c.ldsp x17, 8(sp)
fcvt.d.l f15, x15, dyn
csrrs x16, fflags, x0
fmul.s f19, f18, f19, rdn
csrrs x16, fflags, x0
fcvt.lu.d x20, f19, rdn
csrrs x13, fflags, x0
c.li x14, 15
ori x13, x15, -1502
li x12, 2415919067
amoadd.d.aqrl x14, x17, (x12)
c.mv x18, x18
fcvt.d.lu f13, x20, dyn
csrrs x13, fflags, x0
and x17, x14, x15
fadd.s f15, f13, f18, dyn
csrrs x19, fflags, x0
c.or x14, x14
addiw x13, x18, 736
lui x18, 827392
li x9, 2415919048
fsd f16, 12(x9)
csrrs x16, fflags, x0
c.srli x14, 25
mulhu x20, x14, x20
li x10, 2415919066
amomax.d.rl x13, x17, (x10)
fmul.d f20, f16, f13, rdn
csrrs x20, fflags, x0
fmax.s f13, f18, f15
csrrs x16, fflags, x0
subw x18, x16, x14
fmv.x.d x15, f15
csrrs x15, fflags, x0
li x11, 2415919053
amomin.w.rl x17, x15, (x11)
cpopw x14, x17
zext.h x16, x17
addi x18, x19, -1867
remw x15, x18, x14
addw x14, x15, x14
fdiv.d f20, f15, f17, dyn
csrrs x13, fflags, x0
fdiv.d f17, f19, f16, rtz
csrrs x16, fflags, x0
bset x18, x18, x18
li x12, 2415919068
sh x18, 11(x12)
li x10, 2415919033
lb x20, 6(x10)
fence i, iow
fcvt.w.s x17, f20, dyn
csrrs x15, fflags, x0
c.subw x14, x15
fcvt.w.d x14, f19, rdn
csrrs x14, fflags, x0
cpop x15, x15
csrrwi x20, mtval2, 19
sllw x15, x18, x17
fmax.s f20, f15, f13
csrrs x16, fflags, x0
sraw x15, x13, x13
sh3add x14, x19, x17
bclri x14, x19, 48
fmaxm.d f19, f17, f18
csrrs x15, fflags, x0
bexti x18, x14, 38
divuw x18, x16, x19
froundnx.s f19, f19, dyn
csrrs x16, fflags, x0
li x10, 2415919057
c.sw x14, 0(x10)
sllw x19, x19, x19
fcvt.wu.d x19, f14, rdn
csrrs x17, fflags, x0
rem x16, x14, x18
sh2add x17, x19, x20
li x10, 2415919060
c.lw x13, 12(x10)
div x15, x19, x13
sext.h x15, x16
c.ebreak
fcvt.wu.d x20, f14, rup
csrrs x19, fflags, x0
fmv.x.w x15, f14
csrrs x16, fflags, x0
fcvt.d.l f16, x18, dyn
csrrs x18, fflags, x0
mulw x19, x14, x20
fadd.d f20, f20, f16, dyn
csrrs x18, fflags, x0
fnmadd.d f16, f13, f13, f15, dyn
csrrs x13, fflags, x0
fmsub.s f19, f13, f15, f20, rmm
csrrs x15, fflags, x0
li x2, 2415919040
c.ldsp x19, 8(sp)
c.srli x14, 40
bset x19, x15, x17
fclass.s x20, f20
csrrs x17, fflags, x0
li x11, 2415919050
lw x20, 8(x11)
fminm.d f13, f16, f18
csrrs x14, fflags, x0
maxu x17, x18, x16
fsgnj.s f16, f19, f13
csrrs x14, fflags, x0
c.andi x15, 4
fltq.s x16, f15, f13
csrrs x19, fflags, x0
slliw x14, x17, 18
li x12, 2415919070
sh x16, 12(x12)
fmv.w.x f16, x15
csrrs x18, fflags, x0
li x8, 2415919072
amoxor.w.aq x13, x20, (x8)
flt.s x20, f14, f18
csrrs x19, fflags, x0
bclri x19, x15, 3
max x13, x20, x18
fcvt.lu.d x19, f20, dyn
csrrs x19, fflags, x0
li x9, 2415919065
lbu x16, 13(x9)
fdiv.s f14, f19, f17, rdn
csrrs x19, fflags, x0
xori x17, x17, -2039
min x13, x16, x17
fsgnj.d f19, f19, f18
csrrs x20, fflags, x0
li x12, 2415919061
amoand.d.rl x14, x13, (x12)
sltiu x16, x15, 586
li x11, 2415919055
amomaxu.d.aq x19, x13, (x11)
fcvt.lu.s x14, f17, rmm
csrrs x14, fflags, x0
fmaxm.s f20, f19, f18
csrrs x17, fflags, x0
fclass.d x17, f13
csrrs x19, fflags, x0
fclass.d x16, f16
csrrs x14, fflags, x0
fence iw, irw
fcvt.d.l f14, x14, dyn
csrrs x18, fflags, x0
c.lui x20, 0xffff3
fminm.d f13, f17, f19
csrrs x14, fflags, x0
li x2, 2415919061
c.sdsp x17, 8(sp)
slli.uw x16, x15, 36
li x8, 2415919055
fsw f16, 5(x8)
csrrs x20, fflags, x0
binv x20, x14, x18
sh1add.uw x13, x20, x18
fnmsub.s f18, f15, f15, f14, dyn
csrrs x19, fflags, x0
andi x15, x13, 599
xor x17, x16, x19
froundnx.d f17, f18, rne
csrrs x20, fflags, x0
fmv.x.w x17, f15
csrrs x20, fflags, x0
li x9, 2415919046
amomaxu.d.aqrl x13, x16, (x9)
fleq.d x14, f17, f19
csrrs x19, fflags, x0
fcvt.d.s f17, f13
csrrs x18, fflags, x0
divuw x19, x18, x16
fnmadd.s f20, f16, f18, f17, rne
csrrs x13, fflags, x0
fcvt.s.wu f17, x15, rtz
csrrs x18, fflags, x0
li x11, 2415919049
c.sd x15, 0(x11)
fcvt.d.l f18, x20, rne
csrrs x16, fflags, x0
c.lui x16, 0x1
ctzw x20, x16
c.andi x13, -15
bseti x20, x19, 40
fleq.s x18, f18, f20
csrrs x18, fflags, x0
sub x16, x15, x13
froundnx.d f16, f17, rmm
csrrs x20, fflags, x0
c.addiw x14, 6
bclr x14, x16, x13
fsqrt.s f16, f17, rmm
csrrs x20, fflags, x0
fence.i
li x8, 2415919042
fsd f16, 12(x8)
csrrs x14, fflags, x0
sraiw x14, x13, 11
fsgnjx.s f15, f15, f13
csrrs x20, fflags, x0
xor x15, x16, x14
li x12, 2415919046
fsd f13, 13(x12)
csrrs x15, fflags, x0
li x9, 2415919057
amoswap.d.rl x14, x17, (x9)
sh3add.uw x16, x17, x14
li x10, 2415919048
amominu.d.rl x14, x16, (x10)
li x12, 2415919065
amomin.d.aqrl x20, x18, (x12)
fsgnjn.s f13, f13, f17
csrrs x16, fflags, x0
min x15, x20, x15
c.sub x15, x14
li x11, 2415919064
amoxor.w.rl x18, x14, (x11)
bexti x20, x17, 50
ori x14, x19, 99
fsgnj.s f14, f17, f13
csrrs x13, fflags, x0
fsub.s f18, f15, f16, rmm
csrrs x14, fflags, x0
froundnx.s f20, f15, dyn
csrrs x17, fflags, x0
li x10, 2415919057
amoxor.w.aqrl x18, x18, (x10)
add x17, x19, x14
c.or x14, x15
fmv.d.x f15, x16
csrrs x17, fflags, x0
li x15, 5291916881463134294
csrrw x15, mscratch, x15
fltq.d x18, f16, f17
csrrs x16, fflags, x0
clz x14, x14
li x10, 2415919057
fsw f15, 9(x10)
csrrs x18, fflags, x0
min x15, x17, x18
fli.d f17, 0x1.0p-4
csrrs x15, fflags, x0
fcvt.wu.s x20, f17, dyn
csrrs x17, fflags, x0
li x9, 2415919042
c.sw x14, 12(x9)
lui x18, 950272
c.srai x13, 30
sltiu x16, x19, -772
fmadd.d f17, f19, f19, f13, rtz
csrrs x16, fflags, x0
fmin.s f16, f13, f16
csrrs x13, fflags, x0
li x8, 2415919069
amoor.w x15, x20, (x8)
divw x16, x13, x19
sh2add x13, x19, x16
fltq.d x20, f13, f13
csrrs x19, fflags, x0
li x11, 2415919043
sh x20, 6(x11)
sh1add.uw x19, x15, x13
srli x17, x15, 34
li x9, 2415919050
amomax.d.aq x13, x18, (x9)
fminm.d f13, f13, f19
csrrs x20, fflags, x0
li x9, 2415919052
amomax.w.aq x18, x13, (x9)
c.li x15, 9
fmin.s f20, f20, f15
csrrs x17, fflags, x0
binv x18, x15, x17
c.slli x20, 54
li x18, 1107965012
csrrs x13, dcsr, x18
xor x18, x18, x19
zext.h x20, x15
fsqrt.s f18, f15, rtz
csrrs x18, fflags, x0
fsub.d f16, f13, f15, rne
csrrs x19, fflags, x0
fcvt.d.s f20, f16
csrrs x14, fflags, x0
sllw x13, x13, x15
fcvt.d.w f16, x14
csrrs x14, fflags, x0
froundnx.d f20, f18, rtz
csrrs x13, fflags, x0
li x11, 2415919050
amoand.d.aq x17, x19, (x11)
c.subw x14, x15
fcvt.s.w f20, x14, rup
csrrs x16, fflags, x0
or x14, x18, x15
mulw x14, x15, x13
froundnx.d f18, f15, rdn
csrrs x20, fflags, x0
clz x18, x20
fence orw, rw
srlw x17, x13, x13
fnmadd.s f14, f16, f17, f13, dyn
csrrs x15, fflags, x0
fmax.s f15, f13, f13
csrrs x20, fflags, x0
fmsub.s f13, f15, f14, f18, rdn
csrrs x18, fflags, x0
fmaxm.d f14, f15, f19
csrrs x19, fflags, x0
li x11, 2415919054
amoswap.w.rl x14, x13, (x11)
fcvt.l.s x19, f15, rtz
csrrs x17, fflags, x0
fence.i
fleq.s x14, f13, f13
csrrs x19, fflags, x0
clz x18, x13
fence.i
or x17, x16, x14
sltu x18, x14, x16
feq.s x15, f14, f14
csrrs x17, fflags, x0
fadd.d f15, f13, f18, dyn
csrrs x15, fflags, x0
bset x18, x20, x14
fle.s x19, f20, f13
csrrs x16, fflags, x0
li x10, 2415919059
amoxor.w.aq x16, x19, (x10)
bseti x20, x13, 36
li x12, 2415919038
amoxor.d x18, x15, (x12)
sraw x16, x13, x15
sext.b x18, x18
fcvt.s.lu f17, x18, rdn
csrrs x14, fflags, x0
fence.i
lui x15, 352256
fminm.s f18, f16, f14
csrrs x20, fflags, x0
li x12, 2415919067
c.sw x14, 0(x12)
binv x15, x19, x15
remuw x19, x18, x16
fmv.x.d x17, f15
csrrs x14, fflags, x0
bset x15, x13, x14
fclass.s x19, f20
csrrs x13, fflags, x0
xor x13, x13, x19
fence.i
fcvt.w.d x16, f19, dyn
csrrs x18, fflags, x0
sext.h x19, x19
li x2, 2415919035
c.sdsp x18, 8(sp)
li x2, 2415919033
c.lwsp x16, 12(sp)
li x8, 2415919045
amomin.d.aqrl x18, x13, (x8)
c.xor x13, x14
srliw x16, x16, 5
c.subw x14, x15
divw x18, x16, x18
sraiw x14, x20, 11
divuw x19, x14, x14
remuw x20, x13, x16
srli x17, x13, 62
c.srli x15, 7
c.xor x15, x13
fence.i
li x2, 2415919047
c.swsp x15, 12(sp)
li x9, 2415919067
lw x18, 9(x9)
fle.d x13, f15, f15
csrrs x16, fflags, x0
li x11, 2415919054
lh x16, 8(x11)
fcvt.lu.s x14, f20, dyn
csrrs x14, fflags, x0
fadd.s f17, f19, f20, rtz
csrrs x19, fflags, x0
fclass.d x19, f13
csrrs x19, fflags, x0
li x11, 2415919040
amoand.w x16, x18, (x11)
remw x16, x20, x19
fmax.s f16, f17, f14
csrrs x16, fflags, x0
fcvt.lu.d x17, f17, rdn
csrrs x19, fflags, x0
flt.s x17, f14, f19
csrrs x16, fflags, x0
sh2add x19, x18, x18
li x11, 2415919039
amoand.d.rl x20, x15, (x11)
mulhu x20, x15, x17
li x8, 2415919065
amomax.w.aq x14, x15, (x8)
sll x20, x14, x18
li x9, 2415919070
c.sd x14, 0(x9)
sra x15, x14, x17
c.addw x13, x14
add x15, x13, x15
fmv.d.x f20, x13
csrrs x20, fflags, x0
srl x15, x16, x14
srliw x13, x15, 2
minu x14, x20, x15
sext.h x16, x16
li x2, 2415919035
c.lwsp x19, 0(sp)
fminm.s f14, f16, f18
csrrs x19, fflags, x0
flt.d x15, f14, f17
csrrs x13, fflags, x0
binvi x16, x13, 29
srli x15, x18, 16
c.li x17, -8
fsub.s f18, f16, f19, rne
csrrs x14, fflags, x0
sra x18, x19, x15
slli.uw x14, x19, 59
c.xor x15, x15
xori x19, x19, -391
li x19, -6684970529367654608
csrrw x16, cycle, x19
fmsub.s f15, f13, f14, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919050
sd x20, 9(x10)
li x9, 2415919068
c.sd x13, 16(x9)
li x11, 2415919042
amoswap.w.aqrl x19, x20, (x11)
li x11, 2415919035
lhu x13, 12(x11)
fence or, or
fmsub.d f15, f18, f16, f17, rne
csrrs x18, fflags, x0
remuw x20, x20, x14
fcvt.wu.d x20, f16, rup
csrrs x14, fflags, x0
c.mv x19, x17
rem x18, x20, x18
fmul.s f18, f15, f14, dyn
csrrs x13, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x15, fflags, x0
fdiv.d f18, f20, f17, rmm
csrrs x16, fflags, x0
addw x14, x13, x14
sra x16, x15, x14
li x9, 2415919048
amoadd.w x20, x19, (x9)
li x2, 2415919055
c.ldsp x20, 0(sp)
remuw x16, x19, x13
fminm.d f17, f17, f14
csrrs x17, fflags, x0
andi x15, x15, 1998
fsqrt.d f13, f13, dyn
csrrs x15, fflags, x0
li x11, 2415919060
amomaxu.d.aqrl x19, x15, (x11)
fmaxm.s f14, f15, f19
csrrs x15, fflags, x0
fence.i
li x11, 2415919056
amominu.w.rl x19, x17, (x11)
lui x15, 159744
fence.i
froundnx.s f14, f16, rdn
csrrs x18, fflags, x0
fcvt.l.d x13, f20, rdn
csrrs x19, fflags, x0
fdiv.d f14, f16, f20, dyn
csrrs x19, fflags, x0
lui x13, 155648
rem x17, x20, x13
fnmadd.d f18, f17, f14, f13, rtz
csrrs x19, fflags, x0
div x15, x19, x14
remw x17, x17, x19
binvi x16, x20, 24
li x9, 2415919055
c.ld x13, 16(x9)
fcvt.lu.s x15, f20, dyn
csrrs x18, fflags, x0
add.uw x16, x16, x20
fsgnj.s f13, f19, f17
csrrs x19, fflags, x0
froundnx.d f16, f15, rne
csrrs x16, fflags, x0
li x9, 2415919054
lhu x19, 15(x9)
c.srli x15, 53
fcvt.d.s f15, f19
csrrs x18, fflags, x0
sra x17, x16, x18
c.or x13, x13
binv x18, x15, x20
li x9, 2415919041
fsd f20, 0(x9)
csrrs x19, fflags, x0
li x9, 2415919072
amoswap.w x19, x17, (x9)
sraw x16, x17, x15
fcvt.d.s f20, f20
csrrs x15, fflags, x0
sra x18, x14, x15
slti x15, x18, 1695
sh1add x14, x20, x20
fsgnj.s f20, f16, f20
csrrs x18, fflags, x0
fnmadd.s f16, f13, f19, f20, rmm
csrrs x17, fflags, x0
froundnx.d f18, f15, dyn
csrrs x15, fflags, x0
ori x18, x19, -662
fence.i
fmax.d f16, f19, f15
csrrs x14, fflags, x0
c.addiw x20, -4
fnmsub.s f15, f20, f17, f14, rdn
csrrs x20, fflags, x0
li x12, 2415919053
flw f20, 16(x12)
csrrs x14, fflags, x0
xor x17, x17, x17
andi x18, x16, 660
fcvt.s.lu f18, x20, rup
csrrs x13, fflags, x0
li x11, 2415919044
amoor.d.aqrl x19, x16, (x11)
and x16, x16, x16
fcvt.d.s f16, f14
csrrs x20, fflags, x0
c.or x15, x15
li x8, 2415919058
amoand.d.aq x13, x20, (x8)
clz x18, x16
li x2, 2415919035
c.lwsp x18, 12(sp)
addiw x17, x19, 1673
c.mv x18, x18
li x9, 2415919068
amomaxu.w.aq x14, x13, (x9)
sh3add x16, x19, x13
div x13, x15, x13
add.uw x14, x14, x16
slt x15, x20, x15
fltq.d x15, f13, f20
csrrs x15, fflags, x0
c.srai x14, 40
divw x13, x18, x20
lui x17, 786432
froundnx.d f14, f18, rup
csrrs x15, fflags, x0
froundnx.s f19, f13, rup
csrrs x18, fflags, x0
fence.tso
andi x13, x20, -1811
fcvt.d.l f16, x20, rdn
csrrs x15, fflags, x0
li x11, 2415919058
amoxor.w.aqrl x20, x17, (x11)
c.subw x13, x14
fltq.s x19, f17, f14
csrrs x20, fflags, x0
fmaxm.d f15, f20, f13
csrrs x13, fflags, x0
fence.i
fsqrt.s f15, f14, dyn
csrrs x14, fflags, x0
fli.s f13, 16.0
csrrs x19, fflags, x0
maxu x14, x13, x15
srlw x18, x17, x18
minu x16, x19, x17
fence irw, ir
remw x17, x14, x20
mulhu x17, x19, x19
li x12, 2415919065
amomin.w.rl x17, x17, (x12)
li x9, 2415919050
sd x20, 14(x9)
li x9, 2415919072
sb x15, 16(x9)
fcvt.d.l f13, x17, dyn
csrrs x14, fflags, x0
addiw x14, x18, 1013
li x12, 2415919051
c.ld x14, 8(x12)
c.addi16sp sp, 16
sext.h x16, x17
c.srai x14, 58
li x9, 2415919032
amominu.w.rl x16, x19, (x9)
add x16, x16, x13
fltq.s x13, f14, f16
csrrs x20, fflags, x0
c.addi16sp sp, 16
fdiv.d f18, f18, f17, rmm
csrrs x18, fflags, x0
sub x14, x14, x17
li x10, 2415919047
sw x16, 0(x10)
c.srli x15, 42
fmul.s f17, f19, f20, rne
csrrs x16, fflags, x0
li x11, 2415919062
amominu.w x14, x13, (x11)
sra x14, x13, x16
c.sub x13, x15
c.addw x13, x13
c.srli x13, 19
fcvt.d.l f17, x19, rtz
csrrs x15, fflags, x0
sraw x14, x15, x17
fcvt.s.w f20, x20, dyn
csrrs x20, fflags, x0
fence.i
fnmsub.s f16, f17, f15, f19, dyn
csrrs x17, fflags, x0
fmax.d f16, f14, f20
csrrs x18, fflags, x0
li x12, 2415919055
fsd f13, 16(x12)
csrrs x14, fflags, x0
slli.uw x17, x18, 58
divw x15, x15, x13
fround.s f18, f13, rmm
csrrs x17, fflags, x0
feq.s x16, f14, f17
csrrs x13, fflags, x0
minu x16, x20, x19
fcvt.lu.d x15, f16, rne
csrrs x19, fflags, x0
fclass.d x13, f15
csrrs x18, fflags, x0
c.or x15, x13
fsgnjn.s f17, f14, f15
csrrs x20, fflags, x0
fmul.d f16, f14, f20, dyn
csrrs x17, fflags, x0
li x12, 2415919054
fsw f17, 0(x12)
csrrs x18, fflags, x0
li x12, 2415919061
amomin.w.rl x16, x20, (x12)
fence i, i
li x9, 2415919035
fsd f13, 4(x9)
csrrs x19, fflags, x0
li x9, 2415919064
amominu.d.aq x14, x18, (x9)
fsub.d f20, f14, f14, dyn
csrrs x13, fflags, x0
fcvtmod.w.d x17, f16, rtz
csrrs x16, fflags, x0
xor x19, x20, x14
fmaxm.d f18, f20, f18
csrrs x18, fflags, x0
sltiu x13, x17, 480
li x11, 2415919055
lhu x15, 7(x11)
fleq.d x13, f13, f15
csrrs x15, fflags, x0
fence.i
fcvt.s.w f14, x19, rtz
csrrs x20, fflags, x0
ctzw x13, x20
li x2, 2415919051
c.ldsp x15, 0(sp)
bexti x18, x18, 32
xor x19, x15, x17
sub x15, x20, x20
remu x16, x15, x16
fmin.s f16, f18, f14
csrrs x17, fflags, x0
fltq.s x13, f20, f13
csrrs x20, fflags, x0
fence.i
fcvt.s.w f17, x18, dyn
csrrs x14, fflags, x0
fcvt.s.lu f13, x15, dyn
csrrs x18, fflags, x0
c.or x14, x15
sraiw x19, x17, 1
fdiv.d f15, f13, f13, rtz
csrrs x18, fflags, x0
min x20, x20, x13
rem x19, x15, x18
slli.uw x19, x16, 10
add.uw x16, x15, x17
fsgnjn.s f19, f13, f18
csrrs x17, fflags, x0
fcvt.d.wu f20, x18
csrrs x19, fflags, x0
fcvt.s.w f16, x13, rup
csrrs x13, fflags, x0
li x9, 2415919038
c.ld x13, 16(x9)
c.addi16sp sp, 16
c.slli x16, 30
c.addi x16, -8
addi x13, x13, 1860
fsgnjn.s f14, f17, f17
csrrs x15, fflags, x0
fence.tso
csrrwi x16, instret, 27
sext.b x13, x13
fcvt.l.d x19, f19, dyn
csrrs x16, fflags, x0
fcvt.s.w f13, x18, rdn
csrrs x20, fflags, x0
bset x19, x20, x17
feq.s x19, f16, f20
csrrs x13, fflags, x0
li x8, 2415919061
flw f17, 10(x8)
csrrs x16, fflags, x0
fcvt.d.lu f18, x14, dyn
csrrs x19, fflags, x0
fcvt.lu.d x17, f16, dyn
csrrs x16, fflags, x0
fmadd.s f20, f18, f16, f16, dyn
csrrs x19, fflags, x0
li x8, 2415919048
amomax.d.aqrl x20, x14, (x8)
li x8, 2415919032
amoadd.d x16, x17, (x8)
sraw x16, x14, x17
c.xor x13, x15
c.or x14, x15
fcvt.s.d f18, f18, rdn
csrrs x20, fflags, x0
zext.h x13, x18
fnmsub.d f20, f15, f16, f15, rdn
csrrs x19, fflags, x0
fcvt.s.l f14, x19, rmm
csrrs x15, fflags, x0
li x12, 2415919039
amomin.d x15, x13, (x12)
li x9, 2415919061
flw f19, 16(x9)
csrrs x13, fflags, x0
fnmsub.s f18, f19, f16, f18, dyn
csrrs x20, fflags, x0
bclr x16, x13, x13
bclri x13, x15, 18
sh1add.uw x19, x18, x14
fence ow, or
fcvt.d.l f14, x20, rmm
csrrs x18, fflags, x0
li x11, 2415919068
amomax.w.aqrl x18, x13, (x11)
li x10, 2415919046
amominu.d.aq x16, x13, (x10)
fsgnjx.d f19, f20, f16
csrrs x20, fflags, x0
li x9, 2415919051
amoand.d.rl x18, x18, (x9)
fcvt.wu.d x15, f13, dyn
csrrs x18, fflags, x0
clzw x14, x19
c.addi x19, 13
fcvt.s.l f15, x18, rdn
csrrs x20, fflags, x0
min x20, x16, x15
slt x14, x16, x15
c.and x13, x13
li x9, 2415919054
fsw f19, 10(x9)
csrrs x16, fflags, x0
xor x13, x18, x13
li x8, 2415919043
ld x14, 10(x8)
divuw x18, x16, x14
fence.i
fsqrt.d f16, f17, rtz
csrrs x20, fflags, x0
froundnx.d f14, f14, rtz
csrrs x19, fflags, x0
fmin.s f19, f18, f17
csrrs x20, fflags, x0
sh3add x18, x18, x16
sh1add.uw x16, x13, x13
li x10, 2415919060
sh x17, 3(x10)
feq.d x17, f17, f18
csrrs x17, fflags, x0
li x9, 2415919057
lw x15, 5(x9)
fleq.s x14, f17, f14
csrrs x15, fflags, x0
li x11, 2415919069
lw x18, 4(x11)
li x9, 2415919036
amoor.w x14, x20, (x9)
fmaxm.s f17, f18, f15
csrrs x17, fflags, x0
fcvt.wu.d x19, f14, rdn
csrrs x18, fflags, x0
sh3add.uw x19, x18, x14
fmul.s f19, f17, f13, dyn
csrrs x13, fflags, x0
fcvt.d.l f16, x16, rmm
csrrs x17, fflags, x0
li x8, 2415919051
lw x15, 11(x8)
fcvt.l.d x19, f14, rtz
csrrs x20, fflags, x0
binvi x14, x19, 16
orc.b x16, x14
fround.s f13, f14, rdn
csrrs x20, fflags, x0
fmax.d f18, f15, f18
csrrs x17, fflags, x0
fmsub.s f13, f17, f18, f14, rmm
csrrs x19, fflags, x0
fmaxm.s f15, f13, f15
csrrs x13, fflags, x0
sltiu x13, x20, 1776
fcvt.d.l f13, x18, rne
csrrs x18, fflags, x0
li x2, 2415919044
c.swsp x15, 4(sp)
fence.tso
cpop x20, x18
li x11, 2415919045
lhu x19, 3(x11)
remw x17, x15, x13
li x11, 2415919039
lw x16, 6(x11)
c.srai x15, 37
li x9, 2415919052
amoswap.d.rl x20, x16, (x9)
sh1add.uw x17, x17, x16
li x2, 2415919045
c.lwsp x19, 8(sp)
fcvt.lu.d x15, f16, dyn
csrrs x13, fflags, x0
fli.d f17, -1.0
csrrs x14, fflags, x0
fcvt.l.s x13, f15, rdn
csrrs x17, fflags, x0
addiw x18, x15, -1358
ctz x20, x17
fmin.d f20, f20, f20
csrrs x17, fflags, x0
sext.h x15, x18
c.lui x19, 0xffff4
zext.h x15, x19
li x2, 2415919045
c.sdsp x20, 8(sp)
li x9, 2415919032
amoor.w.aq x20, x16, (x9)
fadd.d f17, f14, f13, rup
csrrs x17, fflags, x0
div x14, x17, x16
fmax.s f15, f20, f18
csrrs x19, fflags, x0
li x8, 2415919066
flw f19, 12(x8)
csrrs x18, fflags, x0
zext.h x16, x20
fround.s f19, f18, rmm
csrrs x20, fflags, x0
fcvt.wu.d x13, f19, dyn
csrrs x14, fflags, x0
fence.i
fmsub.d f18, f14, f20, f15, rmm
csrrs x16, fflags, x0
maxu x16, x13, x18
sltu x16, x16, x20
rem x15, x18, x15
fround.d f14, f19, dyn
csrrs x17, fflags, x0
csrrwi x18, mscratch, 21
mulh x16, x15, x19
fence.i
zext.h x18, x16
sll x14, x19, x15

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