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
li x13, 0x76b6e887ffe69b1d
li x14, 0x66dc345b2586e34d
li x15, 0x19614a30ecb7da73
li x16, 0xf36f26f2fd739596
li x17, 0x8074057e0bb4cd29
li x18, 0x6389ebace15cef57
li x19, 0x42856738e6318cbe
li x20, 0x5aebce996520a897
li x8, 0x446684ce4e40f23b
fmv.d.x f13, x8
li x8, 0x40b7681b68ab0b21
fmv.d.x f14, x8
li x8, 0x981411a7200c2721
fmv.d.x f15, x8
li x8, 0x3969f974371f0d42
fmv.d.x f16, x8
li x8, 0xa5ebba3c56bdf871
fmv.d.x f17, x8
li x8, 0xaa7c8e6cec1a2525
fmv.d.x f18, x8
li x8, 0x1d6eef8ebd2a82ad
fmv.d.x f19, x8
li x8, 0x15c566fa9b5a1efd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f859de103849baa
sd x10, 0(x9)
li x10, 0x4b244a3bfb5bf573
sd x10, 8(x9)
li x10, 0xe9b8d8d1a43e8ca9
sd x10, 16(x9)
li x10, 0xc7844a68f8c8cc89
sd x10, 24(x9)
li x10, 0xf40f40252050145f
sd x10, 32(x9)
li x10, 0xe045d53220b5e547
sd x10, 40(x9)
li x10, 0x5d434fa9db52a43f
sd x10, 48(x9)
li x10, 0xb7436886c20fd6d5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
sltu x16, x20, x16
divuw x16, x16, x17
c.ebreak
fltq.d x15, f19, f20
csrrs x16, fflags, x0
li x9, 2415919039
amomin.w.rl x19, x17, (x9)
slli.uw x15, x13, 10
sh1add.uw x18, x20, x17
li x10, 2415919058
c.sd x15, 0(x10)
c.lui x15, 0x1c
fmin.s f19, f18, f14
csrrs x16, fflags, x0
froundnx.d f13, f17, rtz
csrrs x15, fflags, x0
li x11, 2415919067
c.ld x14, 8(x11)
fadd.s f20, f17, f16, dyn
csrrs x17, fflags, x0
fdiv.s f16, f17, f17, dyn
csrrs x15, fflags, x0
fsub.s f17, f17, f20, rne
csrrs x20, fflags, x0
bseti x18, x13, 63
sraiw x19, x20, 26
li x12, 2415919044
amomin.d.aqrl x17, x19, (x12)
li x11, 2415919043
amoadd.w.aq x14, x20, (x11)
li x9, 2415919060
amomaxu.d.aq x17, x16, (x9)
fadd.d f15, f18, f19, dyn
csrrs x18, fflags, x0
mulhu x17, x15, x13
li x9, 2415919050
fld f14, 2(x9)
csrrs x14, fflags, x0
fmsub.d f14, f14, f15, f15, rdn
csrrs x18, fflags, x0
c.li x13, -7
li x12, 2415919035
lhu x14, 2(x12)
fmadd.d f14, f18, f16, f19, dyn
csrrs x18, fflags, x0
fmv.x.w x19, f18
csrrs x18, fflags, x0
srliw x19, x14, 10
li x11, 2415919038
fsw f15, 9(x11)
csrrs x20, fflags, x0
li x9, 2415919043
ld x17, 16(x9)
sh2add x20, x14, x20
fence.i
fsgnj.s f16, f13, f13
csrrs x13, fflags, x0
li x12, 2415919043
amoswap.d.aq x15, x13, (x12)
li x8, 2415919042
amoadd.d.aq x13, x17, (x8)
fsgnjn.d f15, f18, f13
csrrs x16, fflags, x0
and x15, x18, x20
fcvt.s.l f14, x13, rup
csrrs x16, fflags, x0
c.srai x15, 40
li x12, 2415919069
flw f18, 0(x12)
csrrs x13, fflags, x0
fcvt.w.d x19, f13, rtz
csrrs x19, fflags, x0
fmsub.s f16, f20, f18, f18, rne
csrrs x14, fflags, x0
fcvt.s.wu f17, x13, rtz
csrrs x13, fflags, x0
sext.h x20, x13
div x16, x20, x17
ctzw x17, x19
fsgnjx.s f19, f13, f15
csrrs x14, fflags, x0
cpop x14, x19
sltu x19, x13, x15
mul x20, x16, x14
addi x15, x15, 778
fcvt.s.l f18, x15, dyn
csrrs x17, fflags, x0
sltiu x13, x14, -1280
xori x13, x18, 1408
fcvt.d.s f19, f18
csrrs x13, fflags, x0
li x10, 2415919033
lw x17, 11(x10)
c.sub x15, x13
fnmsub.s f16, f20, f18, f19, dyn
csrrs x17, fflags, x0
bset x13, x13, x15
li x10, 2415919072
fld f13, 10(x10)
csrrs x15, fflags, x0
fmaxm.s f15, f14, f19
csrrs x17, fflags, x0
fence.i
xori x15, x18, 1661
c.xor x13, x15
srliw x14, x18, 8
li x12, 2415919050
amominu.w.aq x19, x13, (x12)
li x9, 2415919061
amominu.w x20, x13, (x9)
fmv.x.d x20, f16
csrrs x20, fflags, x0
addw x19, x14, x19
cpopw x13, x18
remw x15, x16, x19
li x11, 2415919071
amoadd.w x20, x16, (x11)
srlw x20, x18, x13
sh2add x18, x15, x17
fmv.d.x f17, x20
csrrs x14, fflags, x0
li x9, 2415919042
amoadd.d.aqrl x17, x13, (x9)
sraw x15, x14, x17
ctzw x16, x17
fsgnj.d f13, f13, f15
csrrs x14, fflags, x0
or x15, x19, x20
fround.d f17, f17, rmm
csrrs x14, fflags, x0
fmadd.d f15, f18, f16, f20, rmm
csrrs x14, fflags, x0
c.mv x17, x15
fsgnjx.d f18, f17, f19
csrrs x20, fflags, x0
sh3add x13, x16, x13
c.and x15, x13
froundnx.s f20, f13, rmm
csrrs x14, fflags, x0
add x19, x14, x16
sub x19, x13, x15
fence.tso
srl x19, x20, x20
fclass.s x20, f19
csrrs x17, fflags, x0
andi x20, x20, 1490
c.and x15, x13
fcvt.w.s x17, f20, rmm
csrrs x18, fflags, x0
fnmsub.s f18, f18, f16, f14, rne
csrrs x20, fflags, x0
addi x18, x15, -669
ctzw x15, x14
mulh x17, x15, x15
li x9, 2415919069
amoand.d.rl x15, x19, (x9)
fleq.d x20, f16, f16
csrrs x13, fflags, x0
bseti x14, x18, 41
fleq.d x18, f14, f14
csrrs x14, fflags, x0
sh1add x14, x16, x17
mulh x14, x13, x13
fcvtmod.w.d x17, f14, rtz
csrrs x15, fflags, x0
li x12, 2415919068
lhu x15, 4(x12)
li x12, 2415919032
sw x16, 9(x12)
srliw x20, x17, 4
slli.uw x18, x18, 43
slliw x18, x19, 1
fle.d x13, f14, f16
csrrs x16, fflags, x0
ctzw x19, x13
fmv.w.x f16, x19
csrrs x20, fflags, x0
li x9, 2415919044
lwu x16, 11(x9)
li x8, 2415919032
c.ld x14, 0(x8)
li x11, 2415919047
amoxor.w.aqrl x15, x15, (x11)
subw x20, x13, x18
addiw x16, x19, -399
fli.d f13, 0.5
csrrs x18, fflags, x0
fmin.d f17, f15, f18
csrrs x19, fflags, x0
sra x15, x18, x16
li x11, 2415919042
amoadd.d.rl x20, x18, (x11)
fnmsub.s f18, f17, f19, f14, rtz
csrrs x20, fflags, x0
fmv.d.x f16, x15
csrrs x15, fflags, x0
c.and x15, x13
fli.d f19, 32768.0
csrrs x19, fflags, x0
li x2, 2415919048
c.swsp x13, 16(sp)
andi x16, x19, -1446
fcvt.d.lu f15, x16, rup
csrrs x20, fflags, x0
bexti x20, x16, 16
fence.i
divuw x19, x15, x18
srai x20, x20, 46
slliw x16, x13, 7
fsgnj.d f19, f13, f15
csrrs x18, fflags, x0
fcvtmod.w.d x14, f18, rtz
csrrs x14, fflags, x0
li x9, 2415919046
amoadd.w.aq x20, x19, (x9)
li x12, 2415919056
amominu.w.aq x18, x20, (x12)
fmv.x.w x14, f14
csrrs x20, fflags, x0
fcvt.d.s f15, f19
csrrs x16, fflags, x0
min x14, x16, x20
addi x20, x15, 380
fcvt.wu.s x16, f19, rmm
csrrs x18, fflags, x0
feq.s x15, f14, f20
csrrs x13, fflags, x0
fle.d x17, f14, f19
csrrs x17, fflags, x0
fcvt.wu.s x16, f16, rdn
csrrs x15, fflags, x0
or x18, x19, x18
srliw x20, x18, 27
fmsub.s f19, f15, f13, f17, rne
csrrs x14, fflags, x0
slli.uw x16, x13, 42
fcvt.lu.s x13, f18, rup
csrrs x18, fflags, x0
c.sub x15, x13
c.li x19, -29
divw x20, x14, x20
srlw x16, x17, x17
fminm.s f19, f17, f17
csrrs x20, fflags, x0
fence.i
fcvt.lu.s x19, f17, dyn
csrrs x14, fflags, x0
li x8, 2415919036
amoxor.d x14, x20, (x8)
sh1add x16, x14, x20
fcvt.lu.s x20, f20, rmm
csrrs x20, fflags, x0
li x11, 2415919063
lbu x16, 14(x11)
addw x15, x13, x17
fmv.d.x f14, x16
csrrs x19, fflags, x0
c.li x15, -21
li x12, 2415919054
flw f20, 1(x12)
csrrs x18, fflags, x0
fcvt.d.l f16, x15, dyn
csrrs x17, fflags, x0
sext.b x13, x14
li x9, 2415919061
lwu x16, 6(x9)
li x12, 2415919043
fld f20, 1(x12)
csrrs x19, fflags, x0
li x10, 2415919063
amoxor.d.aq x16, x14, (x10)
sraiw x13, x19, 4
fsgnjx.s f19, f17, f19
csrrs x14, fflags, x0
li x2, 2415919043
c.ldsp x13, 0(sp)
li x9, 2415919070
amomax.d.rl x20, x17, (x9)
mulw x17, x17, x15
addw x17, x17, x15
divuw x16, x20, x18
bexti x13, x20, 47
li x12, 2415919057
c.ld x13, 0(x12)
fli.s f15, nan
csrrs x15, fflags, x0
li x10, 2415919055
c.sd x13, 16(x10)
li x9, 2415919034
fsw f16, 2(x9)
csrrs x13, fflags, x0
min x19, x13, x18
xor x18, x16, x16
fle.d x15, f17, f13
csrrs x18, fflags, x0
xor x15, x20, x15
fnmadd.s f17, f20, f13, f15, dyn
csrrs x19, fflags, x0
and x20, x18, x19
maxu x16, x14, x14
c.slli x20, 45
fence.tso
c.xor x15, x15
fence.i
li x8, 2415919059
amoor.w.aq x18, x20, (x8)
fnmsub.s f15, f19, f14, f20, rtz
csrrs x16, fflags, x0
li x8, 2415919046
sh x18, 5(x8)
mulh x18, x16, x16
fmul.d f16, f15, f16, rne
csrrs x20, fflags, x0
sllw x20, x13, x20
li x9, 2415919066
amomin.d.aq x18, x16, (x9)
sraw x17, x19, x19
zext.h x16, x14
csrrsi x15, mtval2, 9
sh2add x15, x16, x13
feq.s x15, f17, f19
csrrs x15, fflags, x0
sra x16, x13, x16
mulh x17, x15, x20
fcvt.d.l f17, x16, rup
csrrs x14, fflags, x0
li x12, 2415919069
sw x14, 4(x12)
fcvt.w.s x13, f13, rdn
csrrs x18, fflags, x0
maxu x19, x18, x16
li x2, 2415919060
c.ldsp x16, 16(sp)
c.srai x13, 58
c.srai x13, 46
c.srai x14, 53
slt x15, x15, x18
addi x13, x17, 1884
xor x17, x17, x16
froundnx.d f16, f15, rmm
csrrs x19, fflags, x0
fence.i
li x8, 2415919035
fsd f19, 10(x8)
csrrs x17, fflags, x0
c.sub x13, x14
fclass.d x18, f16
csrrs x16, fflags, x0
froundnx.d f13, f14, dyn
csrrs x20, fflags, x0
c.xor x13, x14
fclass.s x19, f14
csrrs x20, fflags, x0
add.uw x18, x14, x19
slti x13, x16, 1938
fcvt.lu.s x16, f13, rtz
csrrs x17, fflags, x0
fcvt.d.l f18, x17, dyn
csrrs x14, fflags, x0
li x11, 2415919041
amoadd.d.rl x18, x14, (x11)
bseti x14, x17, 59
li x10, 2415919042
lbu x16, 2(x10)
li x8, 2415919065
sd x17, 7(x8)
fcvt.lu.d x14, f17, dyn
csrrs x20, fflags, x0
li x9, 2415919044
amomax.d.aq x13, x17, (x9)
sll x18, x13, x20
fadd.s f20, f14, f15, dyn
csrrs x17, fflags, x0
fmsub.s f17, f16, f18, f19, rne
csrrs x18, fflags, x0
fsub.s f15, f18, f18, dyn
csrrs x15, fflags, x0
fadd.s f13, f14, f18, dyn
csrrs x15, fflags, x0
fmsub.d f18, f17, f15, f15, dyn
csrrs x16, fflags, x0
fli.d f13, 16.0
csrrs x20, fflags, x0
fmsub.s f19, f18, f16, f13, rup
csrrs x17, fflags, x0
sub x18, x15, x20
sraiw x13, x20, 9
fclass.s x14, f19
csrrs x13, fflags, x0
li x11, 2415919068
fld f16, 13(x11)
csrrs x14, fflags, x0
c.lui x14, 0xffffa
fsgnjx.d f19, f13, f17
csrrs x18, fflags, x0
mulh x19, x16, x13
bext x14, x17, x13
li x11, 2415919047
lbu x15, 11(x11)
li x10, 2415919058
fld f17, 9(x10)
csrrs x19, fflags, x0
li x11, 2415919048
amoxor.d x17, x17, (x11)
li x12, 2415919049
amomax.w.aqrl x14, x19, (x12)
csrrwi x17, fcsr, 3
fence.i
sh3add.uw x20, x18, x15
slli x15, x18, 51
fcvt.d.s f17, f14
csrrs x13, fflags, x0
feq.d x16, f16, f16
csrrs x13, fflags, x0
c.srai x15, 3
csrrci x19, fcsr, 22
rem x14, x19, x17
fadd.d f16, f16, f14, dyn
csrrs x16, fflags, x0
ori x18, x16, 538
li x11, 2415919033
amominu.d x16, x20, (x11)
li x2, 2415919040
c.sdsp x18, 16(sp)
minu x14, x15, x14
remw x19, x13, x18
c.subw x15, x15
fcvt.s.wu f17, x16, rdn
csrrs x13, fflags, x0
orc.b x13, x18
li x8, 2415919051
amomax.w.aqrl x17, x18, (x8)
fadd.s f16, f19, f17, dyn
csrrs x16, fflags, x0
li x9, 2415919068
flw f16, 2(x9)
csrrs x17, fflags, x0
fcvt.d.s f18, f16
csrrs x19, fflags, x0
divw x17, x18, x16
li x11, 2415919033
amomaxu.w.rl x19, x15, (x11)
li x8, 2415919041
c.sw x15, 16(x8)
fence irw, ior
li x10, 2415919063
fsd f19, 10(x10)
csrrs x14, fflags, x0
mulw x15, x18, x18
li x11, 2415919069
lb x14, 10(x11)
feq.d x17, f16, f15
csrrs x18, fflags, x0
li x17, 2809572112510950635
csrrc x18, time, x17
li x10, 2415919053
amomax.d x15, x20, (x10)
csrrci x18, dscratch1, 15
fsgnjx.s f13, f19, f14
csrrs x18, fflags, x0
fcvt.l.s x19, f14, rmm
csrrs x18, fflags, x0
fleq.s x14, f20, f19
csrrs x13, fflags, x0
c.andi x13, 20
fmadd.s f17, f18, f19, f18, rdn
csrrs x17, fflags, x0
fmsub.d f18, f13, f17, f16, rtz
csrrs x17, fflags, x0
ori x14, x17, 588
fmv.d.x f13, x13
csrrs x13, fflags, x0
bexti x20, x16, 35
bseti x20, x16, 45
li x10, 2415919061
sw x20, 15(x10)
fnmadd.d f18, f16, f16, f17, rup
csrrs x14, fflags, x0
fmv.d.x f16, x14
csrrs x14, fflags, x0
c.and x14, x13
c.ebreak
fcvt.s.w f19, x18, rdn
csrrs x18, fflags, x0
c.nop
fsgnjn.s f16, f13, f16
csrrs x18, fflags, x0
fminm.d f18, f18, f17
csrrs x15, fflags, x0
srlw x19, x15, x13
sra x17, x14, x17
csrrsi x13, mscratch, 5
feq.s x17, f14, f13
csrrs x13, fflags, x0
fcvt.lu.s x17, f14, rdn
csrrs x15, fflags, x0
fmsub.s f15, f13, f15, f20, rup
csrrs x19, fflags, x0
and x17, x14, x17
mul x20, x19, x13
fdiv.s f13, f15, f20, rtz
csrrs x15, fflags, x0
mulw x20, x19, x20
fclass.s x16, f14
csrrs x17, fflags, x0
c.lui x20, 0xfffe5
fsqrt.s f16, f17, rdn
csrrs x16, fflags, x0
sh3add x19, x15, x13
remu x17, x13, x17
li x2, 2415919047
c.sdsp x18, 0(sp)
fli.s f15, 0x1.0p-4
csrrs x19, fflags, x0
sllw x15, x14, x14
c.add x16, x20
li x11, 2415919040
c.sw x13, 12(x11)
fmadd.d f19, f20, f20, f16, rmm
csrrs x17, fflags, x0
sh1add x14, x15, x14
li x8, 2415919056
c.sd x15, 0(x8)
binv x17, x15, x20
sra x18, x18, x19
mulhu x14, x14, x15
li x11, 2415919062
amoand.d.rl x20, x13, (x11)
binvi x13, x19, 42
fcvt.s.l f17, x16, rne
csrrs x15, fflags, x0
fle.s x19, f18, f16
csrrs x16, fflags, x0
li x12, 2415919047
amominu.d.aqrl x14, x16, (x12)
fmv.d.x f19, x15
csrrs x19, fflags, x0
fclass.s x15, f14
csrrs x19, fflags, x0
fround.d f14, f13, rmm
csrrs x17, fflags, x0
c.srli x13, 13
li x8, 2415919070
c.sw x15, 12(x8)
li x12, 2415919042
lw x18, 5(x12)
fcvt.s.d f17, f19, rtz
csrrs x14, fflags, x0
li x2, 2415919048
c.lwsp x18, 12(sp)
fnmadd.d f20, f15, f18, f17, rtz
csrrs x13, fflags, x0
fcvt.l.d x15, f20, dyn
csrrs x20, fflags, x0
c.lui x14, 0xffffc
fsub.d f17, f15, f16, dyn
csrrs x15, fflags, x0
fence io, r
mulh x13, x13, x16
li x9, 2415919037
amomin.w x15, x15, (x9)
addiw x20, x20, -1061
feq.d x17, f19, f19
csrrs x20, fflags, x0
sext.b x20, x20
sltiu x13, x14, 1307
fdiv.s f14, f15, f19, dyn
csrrs x14, fflags, x0
fsqrt.d f18, f15, dyn
csrrs x19, fflags, x0
fcvt.l.s x18, f13, dyn
csrrs x18, fflags, x0
fcvt.l.d x16, f19, rmm
csrrs x14, fflags, x0
fsgnjn.d f16, f20, f17
csrrs x19, fflags, x0
sh1add.uw x15, x15, x14
xor x19, x14, x17
andi x16, x15, -1805
fmin.d f15, f20, f15
csrrs x13, fflags, x0
csrrsi x13, frm, 22
maxu x15, x13, x20
ctz x17, x14
fence.i
froundnx.s f14, f13, dyn
csrrs x13, fflags, x0
c.or x15, x13
froundnx.d f16, f15, dyn
csrrs x17, fflags, x0
li x8, 2415919072
amoadd.d x16, x17, (x8)
mulhu x13, x13, x19
fnmadd.d f19, f17, f13, f15, rmm
csrrs x13, fflags, x0
and x15, x18, x19
c.xor x13, x15
fmv.x.d x18, f18
csrrs x14, fflags, x0
fadd.s f19, f19, f19, rdn
csrrs x16, fflags, x0
fcvt.d.lu f14, x18, dyn
csrrs x13, fflags, x0
li x10, 2415919032
c.sw x14, 0(x10)
fence.i
fmv.w.x f18, x14
csrrs x17, fflags, x0
fence.i
fnmadd.d f16, f16, f18, f15, rtz
csrrs x19, fflags, x0
fence.i
lui x17, 798720
c.addi x14, 1
fmax.d f18, f18, f13
csrrs x15, fflags, x0
fround.d f13, f16, dyn
csrrs x20, fflags, x0
c.nop
fmv.x.w x15, f15
csrrs x15, fflags, x0
addiw x19, x13, -1269
fmin.d f17, f16, f15
csrrs x15, fflags, x0
fmsub.s f19, f17, f13, f17, rmm
csrrs x13, fflags, x0
li x11, 2415919042
amoxor.d.aq x17, x13, (x11)
fcvt.d.w f20, x15
csrrs x18, fflags, x0
c.or x13, x15
fcvt.s.w f18, x18, rup
csrrs x15, fflags, x0
fsgnjx.d f17, f20, f17
csrrs x20, fflags, x0
li x11, 2415919059
c.ld x13, 8(x11)
slt x18, x19, x13
li x2, 2415919065
c.ldsp x19, 0(sp)
li x12, 2415919064
amoadd.d.rl x20, x17, (x12)
fsub.s f15, f19, f14, dyn
csrrs x20, fflags, x0
binvi x13, x13, 26
fence.i
max x14, x15, x16
bclri x15, x20, 7
addw x17, x15, x15
c.add x16, x16
fmul.s f17, f17, f16, dyn
csrrs x15, fflags, x0
c.li x18, 5
li x10, 2415919070
amomaxu.w.aqrl x13, x17, (x10)
sext.h x16, x16
fcvt.lu.d x15, f18, rup
csrrs x20, fflags, x0
fcvt.s.lu f13, x13, rup
csrrs x15, fflags, x0
c.slli x14, 8
bclr x18, x17, x19
fcvt.s.lu f16, x14, rmm
csrrs x19, fflags, x0
fence.i
fmadd.s f18, f15, f16, f15, dyn
csrrs x20, fflags, x0
li x9, 2415919058
sd x16, 1(x9)
subw x14, x20, x13
fli.s f20, 0x1.0p-8
csrrs x18, fflags, x0
addw x14, x14, x18
slt x20, x14, x15
li x11, 2415919035
ld x13, 11(x11)
c.addiw x14, 8
sext.b x16, x13
c.addiw x19, 9
fmin.d f17, f18, f19
csrrs x20, fflags, x0
divuw x17, x20, x16
bset x17, x19, x18
sraiw x15, x18, 4
sh2add.uw x17, x18, x17
fnmsub.s f17, f20, f16, f18, dyn
csrrs x17, fflags, x0
bseti x16, x13, 4
rem x15, x14, x15
addi x20, x18, -938
li x9, 2415919056
c.sd x13, 8(x9)
xori x15, x20, -720
clz x17, x13
c.nop
fmaxm.d f14, f17, f18
csrrs x14, fflags, x0
fcvt.s.wu f20, x16, dyn
csrrs x15, fflags, x0
fence.tso
fsgnjx.s f20, f20, f13
csrrs x13, fflags, x0
li x10, 2415919040
lh x17, 16(x10)
fcvtmod.w.d x20, f14, rtz
csrrs x19, fflags, x0
andi x20, x18, -1392
c.addw x15, x13
li x8, 2415919070
amoadd.d.aqrl x13, x13, (x8)
c.subw x13, x15
fcvt.l.s x16, f17, rne
csrrs x13, fflags, x0
mulhsu x13, x15, x14
divuw x20, x18, x14
fmsub.s f16, f18, f18, f18, rtz
csrrs x18, fflags, x0
and x19, x15, x14
fleq.d x14, f19, f15
csrrs x16, fflags, x0
li x10, 2415919058
amoxor.d.aqrl x15, x20, (x10)
fmul.s f15, f19, f19, dyn
csrrs x15, fflags, x0
fcvt.d.wu f16, x15
csrrs x14, fflags, x0
fence.i
fnmsub.d f16, f15, f15, f13, dyn
csrrs x15, fflags, x0
li x12, 2415919054
lb x18, 14(x12)
fnmsub.s f18, f19, f16, f20, rdn
csrrs x20, fflags, x0
minu x17, x15, x13
sll x18, x14, x13
clz x20, x17
bext x16, x13, x17
fadd.s f20, f18, f20, rmm
csrrs x20, fflags, x0
li x11, 2415919043
amoand.d.rl x15, x14, (x11)
addiw x19, x20, -134
fround.d f16, f19, rmm
csrrs x14, fflags, x0
c.addiw x20, 25
fcvt.s.lu f17, x14, dyn
csrrs x20, fflags, x0
fmsub.s f13, f16, f13, f17, rdn
csrrs x15, fflags, x0
fmv.d.x f15, x13
csrrs x18, fflags, x0
c.mv x17, x20
remu x16, x18, x19
fence.i
li x8, 2415919071
amominu.w x17, x14, (x8)
li x2, 2415919049
c.swsp x19, 8(sp)
max x17, x19, x16
fli.d f14, 8.0
csrrs x17, fflags, x0
addiw x13, x13, -39
c.xor x14, x13
li x9, 2415919047
fld f16, 14(x9)
csrrs x14, fflags, x0
srlw x13, x13, x20
li x10, 2415919051
amoand.d.rl x17, x13, (x10)
addiw x13, x13, -1382
srliw x13, x16, 0
div x16, x14, x19
lui x15, 421888
fence.i
c.srli x14, 9
c.add x17, x15
sraiw x17, x16, 15
fminm.d f14, f18, f15
csrrs x18, fflags, x0
fmul.s f15, f15, f14, rup
csrrs x13, fflags, x0
li x9, 2415919045
amoand.w x18, x13, (x9)
sltiu x13, x18, 1548
fence.i
li x11, 2415919069
amoxor.w.aqrl x20, x16, (x11)
li x2, 2415919035
c.ldsp x15, 16(sp)
li x9, 2415919044
amoadd.w.rl x14, x17, (x9)
bexti x20, x15, 22
slti x14, x17, -818
addw x15, x16, x20
fcvt.s.l f20, x14, rtz
csrrs x19, fflags, x0
divw x17, x18, x19
ctzw x16, x20
fcvtmod.w.d x16, f18, rtz
csrrs x18, fflags, x0
li x9, 2415919059
amoadd.d.aq x14, x18, (x9)
divuw x13, x15, x14
srlw x16, x19, x15
srli x15, x19, 48
andi x18, x20, -297
binv x16, x17, x15
li x11, 2415919049
amoswap.w x14, x13, (x11)
li x8, 2415919057
amominu.w.aqrl x14, x13, (x8)
c.xor x13, x13
fmul.d f16, f13, f16, dyn
csrrs x20, fflags, x0
fmul.s f15, f18, f15, dyn
csrrs x14, fflags, x0
fence iow, rw
fcvt.w.s x19, f16, rtz
csrrs x13, fflags, x0
cpopw x14, x18
c.srai x15, 53
sltu x20, x20, x19
c.mv x19, x13
fence.i
fcvt.w.s x15, f13, dyn
csrrs x17, fflags, x0
fdiv.d f17, f20, f20, rmm
csrrs x18, fflags, x0
fnmsub.d f13, f20, f15, f15, dyn
csrrs x17, fflags, x0
div x20, x17, x18
fmadd.d f17, f13, f16, f13, dyn
csrrs x19, fflags, x0
rem x19, x14, x20
li x12, 2415919071
amoadd.w.aqrl x19, x17, (x12)
c.add x20, x14
fcvt.s.l f15, x19, dyn
csrrs x18, fflags, x0
sh1add x14, x20, x15
or x13, x19, x14
sh2add x17, x14, x13
fcvt.lu.s x20, f13, dyn
csrrs x14, fflags, x0
fcvt.l.d x17, f14, rup
csrrs x14, fflags, x0
csrrci x19, mscratch, 30
li x17, -5155709659521316896
csrrs x17, dpc, x17
srl x17, x13, x19
li x10, 2415919058
amomax.w x20, x19, (x10)
fadd.d f19, f15, f15, rmm
csrrs x20, fflags, x0
sh2add x15, x16, x17
li x12, 2415919032
amominu.w x19, x13, (x12)
fmv.w.x f15, x17
csrrs x20, fflags, x0
fadd.d f17, f16, f19, rup
csrrs x15, fflags, x0
div x15, x13, x19
sraw x17, x17, x20
fdiv.s f17, f13, f18, rmm
csrrs x20, fflags, x0
sext.b x19, x16
li x2, 2415919057
c.swsp x16, 4(sp)
li x9, 2415919071
amoand.w.rl x20, x15, (x9)
binv x17, x17, x14
cpop x19, x19
li x2, 2415919048
c.sdsp x14, 0(sp)
c.addi x19, 18
fmul.d f14, f20, f19, rne
csrrs x20, fflags, x0
c.addiw x15, 16
fclass.d x18, f14
csrrs x16, fflags, x0
binv x19, x18, x15
clzw x16, x18
li x9, 2415919034
sd x16, 12(x9)
fsgnjn.d f15, f16, f14
csrrs x15, fflags, x0
fmul.d f14, f15, f18, rdn
csrrs x18, fflags, x0
c.andi x14, -24
addiw x20, x15, -1291
divuw x15, x20, x15
maxu x18, x18, x16
flt.s x17, f20, f17
csrrs x20, fflags, x0
fnmsub.d f19, f20, f18, f15, dyn
csrrs x14, fflags, x0
fsgnjn.d f15, f13, f19
csrrs x14, fflags, x0
fround.d f13, f18, rmm
csrrs x20, fflags, x0
fclass.d x16, f18
csrrs x18, fflags, x0
clz x13, x20
c.nop
sh1add x19, x13, x13
fence.i
fmul.d f19, f13, f14, rmm
csrrs x17, fflags, x0
binvi x19, x19, 53
c.addi16sp sp, 16
minu x17, x13, x17
fmul.s f17, f20, f14, dyn
csrrs x14, fflags, x0
fmax.s f17, f17, f19
csrrs x13, fflags, x0
min x15, x18, x20
sh1add.uw x13, x19, x13
fcvt.s.wu f18, x17, rmm
csrrs x14, fflags, x0
divuw x13, x14, x15
fmv.x.d x18, f15
csrrs x13, fflags, x0
li x16, -201654975897095191
csrrw x17, mtval, x16
sext.h x17, x16
binv x13, x16, x18
fcvt.d.wu f20, x14
csrrs x16, fflags, x0
binv x14, x20, x16
fmadd.s f14, f17, f13, f16, dyn
csrrs x13, fflags, x0
li x9, 2415919068
amoswap.w.aq x20, x19, (x9)
andi x20, x15, 989
li x8, 2415919054
amoswap.w x19, x18, (x8)
fmul.d f15, f20, f19, rne
csrrs x16, fflags, x0
slti x15, x19, -1710
fround.d f13, f19, rmm
csrrs x18, fflags, x0
fsqrt.d f14, f20, rne
csrrs x13, fflags, x0
fmax.d f17, f14, f17
csrrs x13, fflags, x0
fmsub.s f20, f15, f13, f15, dyn
csrrs x14, fflags, x0
maxu x18, x15, x19
fminm.d f20, f15, f13
csrrs x19, fflags, x0
cpopw x17, x13
fsqrt.s f18, f20, rdn
csrrs x18, fflags, x0
c.nop
orc.b x18, x13
cpop x14, x14
flt.s x18, f14, f15
csrrs x19, fflags, x0
fcvtmod.w.d x19, f18, rtz
csrrs x19, fflags, x0
sltu x13, x17, x17
minu x20, x17, x15
fadd.s f19, f16, f18, rtz
csrrs x15, fflags, x0
flt.d x18, f18, f14
csrrs x14, fflags, x0
li x9, 2415919059
amoor.d.rl x14, x20, (x9)
sraw x13, x19, x14
fsgnjx.s f13, f15, f14
csrrs x15, fflags, x0
sh1add x17, x16, x14
slli.uw x18, x19, 9
fcvt.w.d x18, f16, dyn
csrrs x17, fflags, x0
clzw x18, x16
c.addw x13, x13
fence.i
mulhu x14, x15, x14
sh2add x13, x14, x15
froundnx.s f20, f20, dyn
csrrs x19, fflags, x0
c.addiw x15, 9
fence iow, o
fli.d f18, 256.0
csrrs x15, fflags, x0
zext.h x15, x13
rem x17, x19, x17
fdiv.s f20, f13, f15, rmm
csrrs x19, fflags, x0
fcvt.w.d x20, f15, rmm
csrrs x20, fflags, x0
fround.s f18, f13, dyn
csrrs x18, fflags, x0
li x11, 2415919059
amominu.w.aqrl x20, x15, (x11)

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