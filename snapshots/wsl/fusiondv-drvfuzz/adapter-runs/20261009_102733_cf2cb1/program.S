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
li x13, 0x55280fa14ce9b5b2
li x14, 0xd4578f8ca9623b57
li x15, 0xecc3992941abfc07
li x16, 0xad26b184f5dd460b
li x17, 0xcb9eaf28bd726089
li x18, 0xf47ce70a2ef5520b
li x19, 0x17ddfbb8b270ff
li x20, 0xc5155bb1c608bb
li x8, 0x78efdd4274f3599e
fmv.d.x f13, x8
li x8, 0xc5b1b618f33b1769
fmv.d.x f14, x8
li x8, 0x8b1259112a94a5f8
fmv.d.x f15, x8
li x8, 0x8682811e6730a469
fmv.d.x f16, x8
li x8, 0xaff7806e4be6352c
fmv.d.x f17, x8
li x8, 0x8e0185ac1dd5a1bf
fmv.d.x f18, x8
li x8, 0x817b56dc70429dfb
fmv.d.x f19, x8
li x8, 0x816ef45eb7f8bfa6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc9ede93a132bc865
sd x10, 0(x9)
li x10, 0xe18d0488a41049ad
sd x10, 8(x9)
li x10, 0xcc55748ab18b7c23
sd x10, 16(x9)
li x10, 0xf218a3f8a883e35d
sd x10, 24(x9)
li x10, 0xdcb08aa363ceef6b
sd x10, 32(x9)
li x10, 0x316c9b4097239b4f
sd x10, 40(x9)
li x10, 0xb0ee19fbdbcb4677
sd x10, 48(x9)
li x10, 0x228c63066899bd31
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fle.d x19, f15, f19
csrrs x14, fflags, x0
li x8, 2415919048
ld x20, 14(x8)
minu x15, x20, x18
sh1add x17, x14, x15
li x10, 2415919051
c.ld x14, 8(x10)
fcvt.d.w f15, x16
csrrs x15, fflags, x0
fsgnj.d f15, f20, f16
csrrs x19, fflags, x0
minu x15, x16, x20
minu x17, x13, x15
fence.i
fsgnj.d f14, f13, f19
csrrs x20, fflags, x0
li x13, 5
csrrw x16, fflags, x13
andi x17, x14, -709
li x11, 2415919036
amomaxu.d x19, x19, (x11)
srli x20, x17, 31
fsgnj.s f13, f18, f18
csrrs x13, fflags, x0
li x9, 2415919043
amoor.w.rl x13, x13, (x9)
sraiw x18, x18, 2
fmv.w.x f19, x14
csrrs x14, fflags, x0
divu x20, x14, x20
fnmsub.d f17, f17, f20, f14, dyn
csrrs x16, fflags, x0
froundnx.d f13, f13, rne
csrrs x17, fflags, x0
fadd.s f20, f19, f15, rtz
csrrs x16, fflags, x0
or x16, x16, x16
li x12, 2415919043
amoand.w.aq x19, x15, (x12)
bseti x17, x20, 19
li x11, 2415919041
amomax.w.aqrl x15, x20, (x11)
li x9, 2415919061
amoor.d.rl x19, x14, (x9)
fcvt.w.d x16, f16, rdn
csrrs x17, fflags, x0
li x8, 2415919034
amoand.w.aqrl x17, x14, (x8)
li x2, 2415919051
c.swsp x13, 12(sp)
li x12, 2415919033
lwu x14, 6(x12)
fmin.d f17, f16, f17
csrrs x16, fflags, x0
c.li x19, 19
fcvt.w.d x16, f13, rdn
csrrs x20, fflags, x0
srl x18, x20, x19
fleq.s x17, f20, f15
csrrs x16, fflags, x0
divu x18, x13, x13
li x12, 2415919034
fld f13, 12(x12)
csrrs x20, fflags, x0
fminm.d f16, f19, f14
csrrs x16, fflags, x0
fcvt.d.wu f16, x13
csrrs x18, fflags, x0
fmv.x.d x20, f16
csrrs x16, fflags, x0
ori x18, x18, 969
li x12, 2415919058
lwu x18, 12(x12)
fsqrt.s f20, f15, rmm
csrrs x20, fflags, x0
addiw x18, x19, -121
c.addiw x17, 18
subw x19, x13, x13
fcvt.d.wu f19, x19
csrrs x13, fflags, x0
c.addw x13, x13
fence.i
fence.i
c.mv x19, x16
fli.s f16, 4.0
csrrs x16, fflags, x0
fmv.x.d x15, f17
csrrs x16, fflags, x0
add x17, x13, x16
fmsub.s f16, f18, f18, f17, dyn
csrrs x17, fflags, x0
li x8, 2415919047
lw x20, 8(x8)
li x8, 2415919061
amominu.w.rl x16, x14, (x8)
fsqrt.s f16, f18, dyn
csrrs x14, fflags, x0
clz x18, x17
fcvtmod.w.d x18, f13, rtz
csrrs x15, fflags, x0
fmax.s f13, f14, f14
csrrs x18, fflags, x0
sext.b x14, x19
srlw x16, x13, x14
sext.h x19, x15
min x18, x14, x20
mulhsu x20, x17, x20
fsgnj.d f18, f17, f20
csrrs x15, fflags, x0
sra x14, x19, x20
c.srli x14, 1
feq.s x14, f14, f17
csrrs x17, fflags, x0
fmsub.d f17, f16, f19, f16, dyn
csrrs x20, fflags, x0
li x10, 2415919055
lw x17, 2(x10)
srlw x13, x14, x15
froundnx.d f20, f18, rne
csrrs x14, fflags, x0
sext.h x18, x17
fmadd.s f17, f16, f20, f18, dyn
csrrs x20, fflags, x0
fadd.d f19, f14, f13, rup
csrrs x15, fflags, x0
fence.tso
c.addw x14, x14
fcvt.s.w f15, x18, dyn
csrrs x20, fflags, x0
fclass.d x17, f14
csrrs x15, fflags, x0
fli.d f18, 0.625
csrrs x16, fflags, x0
fround.s f19, f17, rtz
csrrs x20, fflags, x0
c.add x16, x19
c.add x16, x17
addiw x16, x14, 1483
li x8, 2415919069
c.ld x15, 16(x8)
sh3add x15, x15, x17
li x10, 2415919044
sb x18, 3(x10)
mulhsu x20, x18, x18
feq.s x18, f13, f16
csrrs x18, fflags, x0
fmv.d.x f19, x17
csrrs x17, fflags, x0
fmax.d f16, f14, f15
csrrs x15, fflags, x0
froundnx.s f15, f16, rtz
csrrs x15, fflags, x0
clz x14, x13
binv x14, x18, x18
add x18, x20, x13
srli x16, x19, 7
sub x18, x18, x14
remw x18, x14, x20
sltu x15, x14, x18
fminm.d f14, f18, f13
csrrs x18, fflags, x0
sll x15, x15, x16
srliw x14, x20, 2
fle.s x16, f17, f13
csrrs x15, fflags, x0
fcvt.s.wu f15, x19, dyn
csrrs x20, fflags, x0
div x15, x18, x20
fmul.s f16, f20, f16, dyn
csrrs x17, fflags, x0
c.ebreak
li x12, 2415919032
sh x14, 15(x12)
sh1add x17, x18, x14
min x14, x13, x20
li x17, -9223372036854775778
csrrs x13, mcause, x17
fmsub.s f15, f16, f17, f18, dyn
csrrs x17, fflags, x0
li x11, 2415919062
amominu.d.aqrl x15, x19, (x11)
fclass.d x16, f14
csrrs x13, fflags, x0
sh3add.uw x13, x13, x13
fence.tso
feq.s x18, f17, f15
csrrs x14, fflags, x0
remu x14, x17, x15
li x8, 2415919066
amoxor.d.rl x14, x19, (x8)
fsqrt.s f13, f17, rtz
csrrs x20, fflags, x0
fmsub.s f14, f17, f19, f17, rtz
csrrs x18, fflags, x0
li x8, 2415919052
amoxor.w.aqrl x16, x15, (x8)
fminm.s f20, f16, f17
csrrs x17, fflags, x0
fadd.s f19, f13, f19, dyn
csrrs x19, fflags, x0
li x9, 2415919032
lbu x14, 12(x9)
li x11, 2415919040
amoswap.w.aq x18, x20, (x11)
srl x13, x13, x14
binvi x13, x18, 62
li x9, 2415919038
flw f16, 16(x9)
csrrs x20, fflags, x0
remu x14, x19, x13
maxu x20, x18, x18
and x18, x14, x20
binv x14, x14, x14
li x9, 2415919036
lhu x16, 12(x9)
li x2, 2415919066
c.swsp x16, 16(sp)
fence.tso
addi x13, x16, 2017
li x9, 2415919040
amoor.w.aq x16, x18, (x9)
clz x17, x18
fmin.s f17, f18, f17
csrrs x15, fflags, x0
fmin.s f20, f20, f17
csrrs x13, fflags, x0
li x8, 2415919062
lb x13, 1(x8)
sll x17, x14, x14
fcvt.s.lu f15, x15, dyn
csrrs x15, fflags, x0
sext.b x15, x18
c.addiw x16, 29
div x20, x14, x20
c.lui x18, 0xfffe6
divuw x13, x13, x20
fmadd.d f19, f14, f19, f18, rdn
csrrs x15, fflags, x0
andi x16, x18, 1283
fmin.d f13, f20, f15
csrrs x15, fflags, x0
sltu x19, x14, x20
c.lui x19, 0xfffe3
fmaxm.s f15, f19, f14
csrrs x17, fflags, x0
li x9, 2415919072
amominu.w.aqrl x15, x20, (x9)
fcvtmod.w.d x15, f19, rtz
csrrs x13, fflags, x0
fround.s f17, f15, dyn
csrrs x20, fflags, x0
fence.tso
li x12, 2415919071
lwu x19, 4(x12)
slli.uw x17, x18, 41
fsgnjx.d f20, f20, f13
csrrs x13, fflags, x0
fcvt.s.d f19, f17, rtz
csrrs x16, fflags, x0
csrrsi x20, dpc, 25
fcvtmod.w.d x18, f13, rtz
csrrs x14, fflags, x0
bexti x17, x19, 6
li x2, 2415919053
c.lwsp x20, 12(sp)
froundnx.d f15, f15, dyn
csrrs x13, fflags, x0
li x9, 2415919070
lh x17, 7(x9)
maxu x17, x18, x15
slliw x15, x14, 0
li x10, 2415919038
amoadd.w.aq x15, x18, (x10)
c.subw x15, x13
rem x16, x15, x19
sext.h x18, x15
li x11, 2415919034
amomaxu.w.aq x15, x17, (x11)
sext.b x20, x14
divw x17, x14, x14
fmaxm.d f14, f18, f17
csrrs x19, fflags, x0
fmsub.s f17, f16, f19, f13, rup
csrrs x14, fflags, x0
fle.s x16, f18, f13
csrrs x20, fflags, x0
fnmsub.d f19, f19, f13, f20, rup
csrrs x18, fflags, x0
fmax.d f18, f18, f15
csrrs x15, fflags, x0
and x19, x20, x16
fcvt.s.w f13, x13, rtz
csrrs x16, fflags, x0
c.add x19, x20
fmsub.d f20, f18, f17, f17, rtz
csrrs x19, fflags, x0
mulh x16, x19, x19
div x15, x17, x19
li x8, 2415919036
amominu.w.rl x14, x17, (x8)
xor x14, x18, x13
c.li x13, 1
fence.i
remu x18, x15, x20
li x10, 2415919054
amoand.w x15, x13, (x10)
rem x18, x19, x19
fsgnjn.s f13, f16, f18
csrrs x17, fflags, x0
li x10, 2415919062
amomaxu.w x20, x17, (x10)
li x9, 2415919063
sh x18, 4(x9)
feq.d x14, f13, f18
csrrs x17, fflags, x0
fmax.s f14, f18, f19
csrrs x18, fflags, x0
li x8, 2415919056
flw f19, 7(x8)
csrrs x19, fflags, x0
fsqrt.s f16, f19, rtz
csrrs x17, fflags, x0
fdiv.d f15, f15, f19, rmm
csrrs x17, fflags, x0
fsub.s f20, f20, f18, rne
csrrs x20, fflags, x0
c.addi x16, 8
bclri x17, x18, 38
fsub.s f20, f14, f14, rtz
csrrs x19, fflags, x0
fmv.w.x f20, x16
csrrs x14, fflags, x0
divu x18, x18, x13
c.addi16sp sp, 16
bclri x18, x19, 9
li x11, 2415919067
sh x18, 2(x11)
mulhsu x13, x18, x20
divu x18, x16, x16
fround.s f15, f16, rne
csrrs x17, fflags, x0
fcvt.d.lu f14, x13, rdn
csrrs x17, fflags, x0
li x8, 2415919054
c.sw x13, 0(x8)
fdiv.s f14, f20, f19, dyn
csrrs x13, fflags, x0
fnmadd.d f19, f15, f19, f14, rne
csrrs x19, fflags, x0
li x10, 2415919068
sw x18, 4(x10)
fsgnjx.d f15, f16, f18
csrrs x18, fflags, x0
addw x19, x14, x13
li x12, 2415919052
amomax.d x19, x20, (x12)
c.add x14, x15
c.add x13, x13
fcvt.wu.s x19, f18, dyn
csrrs x16, fflags, x0
c.addi16sp sp, 16
maxu x19, x13, x20
c.mv x13, x15
slli.uw x18, x13, 24
slli x15, x18, 47
li x11, 2415919039
amomax.w.aqrl x19, x18, (x11)
fmaxm.d f16, f18, f19
csrrs x13, fflags, x0
fnmsub.s f19, f17, f15, f13, rmm
csrrs x16, fflags, x0
fsgnj.s f17, f18, f20
csrrs x20, fflags, x0
fmv.d.x f15, x13
csrrs x15, fflags, x0
sh2add.uw x18, x20, x16
fsgnjx.d f20, f19, f19
csrrs x13, fflags, x0
fclass.d x19, f19
csrrs x19, fflags, x0
li x8, 2415919067
c.ld x13, 8(x8)
fcvt.d.s f16, f16
csrrs x17, fflags, x0
addiw x18, x19, 1277
fleq.d x15, f18, f19
csrrs x19, fflags, x0
li x10, 2415919048
c.ld x13, 16(x10)
srlw x19, x20, x14
fnmadd.s f17, f15, f17, f16, dyn
csrrs x19, fflags, x0
li x12, 2415919067
flw f15, 6(x12)
csrrs x19, fflags, x0
slti x18, x16, 1829
srai x14, x13, 10
minu x20, x18, x14
flt.d x18, f15, f19
csrrs x19, fflags, x0
sext.h x19, x18
bext x13, x17, x19
fmadd.d f15, f16, f18, f14, rtz
csrrs x20, fflags, x0
li x10, 2415919053
ld x17, 1(x10)
fcvt.wu.d x19, f18, dyn
csrrs x16, fflags, x0
srliw x20, x16, 4
fleq.d x16, f18, f19
csrrs x16, fflags, x0
li x8, 2415919036
lh x19, 9(x8)
binv x13, x14, x17
fmul.s f17, f20, f15, dyn
csrrs x18, fflags, x0
bclr x18, x13, x18
li x8, 2415919038
lhu x16, 10(x8)
fmv.d.x f18, x18
csrrs x13, fflags, x0
bexti x18, x14, 42
sltu x13, x16, x16
fence.i
sh2add x14, x17, x14
ctz x19, x14
addw x18, x14, x17
flt.d x16, f19, f17
csrrs x13, fflags, x0
fcvt.wu.s x16, f18, rtz
csrrs x14, fflags, x0
bexti x14, x13, 7
li x12, 2415919053
amominu.d.aqrl x18, x17, (x12)
li x9, 2415919072
fsw f15, 0(x9)
csrrs x20, fflags, x0
mulhsu x20, x17, x19
fdiv.s f19, f18, f13, rdn
csrrs x19, fflags, x0
clzw x16, x20
li x10, 2415919043
sh x15, 12(x10)
subw x14, x18, x18
mulw x13, x16, x20
fmadd.d f16, f18, f13, f17, rne
csrrs x14, fflags, x0
slli.uw x20, x17, 42
fmsub.s f19, f13, f16, f18, rne
csrrs x18, fflags, x0
addiw x18, x19, -1273
froundnx.d f15, f19, rtz
csrrs x20, fflags, x0
add x20, x13, x18
c.add x14, x17
fcvt.wu.s x19, f13, rdn
csrrs x15, fflags, x0
subw x16, x17, x13
sraiw x13, x17, 22
fle.s x15, f18, f20
csrrs x17, fflags, x0
orc.b x13, x17
li x9, 2415919041
lhu x13, 15(x9)
c.xor x15, x13
c.andi x15, 17
fence.i
slli.uw x17, x20, 23
sext.b x18, x15
sltu x19, x13, x16
fmul.d f20, f17, f17, rup
csrrs x14, fflags, x0
sraw x19, x15, x14
max x20, x14, x14
sh2add x16, x19, x17
minu x17, x20, x18
fence.i
binvi x15, x14, 14
binvi x19, x13, 6
fsgnj.d f20, f17, f15
csrrs x19, fflags, x0
fence.i
li x9, 2415919040
amoswap.w.aq x17, x18, (x9)
li x9, 2415919050
lhu x20, 15(x9)
fcvt.s.wu f17, x17, rmm
csrrs x20, fflags, x0
fmin.d f16, f19, f14
csrrs x19, fflags, x0
sh3add x20, x17, x16
mulhu x19, x19, x20
li x18, 1074310912
csrrw x14, dcsr, x18
mulhsu x15, x17, x17
li x11, 2415919039
amomin.w.aqrl x19, x17, (x11)
cpop x14, x15
li x12, 2415919054
lw x18, 16(x12)
fmax.s f13, f14, f14
csrrs x17, fflags, x0
fcvt.w.s x18, f17, dyn
csrrs x16, fflags, x0
li x8, 2415919064
flw f14, 8(x8)
csrrs x16, fflags, x0
fmadd.s f16, f18, f16, f15, rdn
csrrs x20, fflags, x0
srli x18, x15, 45
fcvt.s.lu f19, x20, dyn
csrrs x16, fflags, x0
fmax.s f18, f17, f13
csrrs x20, fflags, x0
li x10, 2415919052
lb x15, 0(x10)
fli.s f13, 0x1.0p-4
csrrs x20, fflags, x0
remw x15, x20, x19
bclri x13, x19, 21
fence r, iow
li x12, 2415919065
amomax.d.rl x13, x19, (x12)
fmv.d.x f14, x14
csrrs x16, fflags, x0
cpopw x16, x20
c.srai x15, 40
min x15, x18, x17
fltq.s x13, f18, f14
csrrs x20, fflags, x0
fcvtmod.w.d x17, f18, rtz
csrrs x14, fflags, x0
fminm.d f17, f17, f14
csrrs x19, fflags, x0
c.subw x13, x14
fcvt.d.l f14, x19, rtz
csrrs x18, fflags, x0
li x9, 2415919047
amominu.w.aqrl x19, x19, (x9)
li x8, 2415919042
amomin.d.aq x13, x18, (x8)
c.srli x15, 5
slli.uw x17, x19, 62
li x11, 2415919049
amomin.w x20, x18, (x11)
orc.b x18, x20
fence.i
fnmsub.s f13, f16, f15, f17, dyn
csrrs x13, fflags, x0
fmin.d f20, f14, f19
csrrs x13, fflags, x0
li x12, 2415919040
amoand.w.aqrl x20, x17, (x12)
fnmadd.d f13, f19, f15, f18, dyn
csrrs x19, fflags, x0
li x8, 2415919045
ld x13, 2(x8)
li x9, 2415919065
fsw f16, 8(x9)
csrrs x18, fflags, x0
li x8, 2415919069
lwu x18, 13(x8)
li x12, 2415919051
amomaxu.d.aqrl x16, x20, (x12)
addiw x15, x20, -1959
fltq.d x20, f17, f13
csrrs x14, fflags, x0
li x2, 2415919062
c.ldsp x20, 8(sp)
fminm.d f16, f13, f14
csrrs x18, fflags, x0
li x10, 2415919070
amoadd.w.rl x16, x18, (x10)
fence.i
li x11, 2415919068
amoand.w x15, x17, (x11)
li x10, 2415919058
amoor.d.rl x14, x15, (x10)
fmadd.s f20, f20, f14, f13, dyn
csrrs x19, fflags, x0
div x15, x19, x15
fcvt.l.s x13, f15, rdn
csrrs x15, fflags, x0
or x19, x18, x17
fence orw, orw
sll x16, x19, x16
fcvt.lu.s x18, f15, rdn
csrrs x16, fflags, x0
fnmadd.s f19, f14, f19, f19, dyn
csrrs x14, fflags, x0
li x12, 2415919072
amoxor.d x17, x15, (x12)
ctzw x18, x16
feq.s x16, f13, f18
csrrs x16, fflags, x0
sh3add x16, x16, x18
li x2, 2415919056
c.ldsp x16, 0(sp)
sh2add.uw x16, x20, x13
li x2, 2415919064
c.sdsp x16, 8(sp)
fmv.x.w x20, f13
csrrs x16, fflags, x0
c.or x13, x14
srli x18, x20, 30
li x8, 2415919055
amomaxu.d x15, x14, (x8)
sraiw x20, x16, 3
fence.i
divw x14, x17, x15
fmin.s f20, f18, f18
csrrs x16, fflags, x0
bclri x18, x18, 12
c.srai x15, 15
li x11, 2415919055
c.ld x15, 8(x11)
divuw x18, x16, x17
slli x14, x18, 47
li x9, 2415919052
amoadd.d x18, x20, (x9)
li x12, 2415919039
flw f15, 4(x12)
csrrs x18, fflags, x0
fsub.s f17, f17, f18, dyn
csrrs x14, fflags, x0
mulw x19, x13, x17
li x8, 2415919058
sw x15, 3(x8)
fmv.w.x f16, x18
csrrs x17, fflags, x0
fsub.d f16, f14, f14, dyn
csrrs x17, fflags, x0
fsgnjn.d f15, f19, f17
csrrs x14, fflags, x0
sh3add x18, x17, x18
fcvt.d.s f15, f14
csrrs x16, fflags, x0
li x2, 2415919069
c.lwsp x14, 16(sp)
divu x19, x16, x17
fli.s f14, 0.5
csrrs x15, fflags, x0
maxu x19, x18, x20
fmin.d f15, f16, f20
csrrs x19, fflags, x0
and x13, x13, x14
fcvt.s.w f14, x13, rne
csrrs x20, fflags, x0
add.uw x13, x15, x13
srl x16, x19, x16
fminm.d f16, f15, f18
csrrs x14, fflags, x0
c.mv x14, x20
li x8, 2415919067
lw x15, 8(x8)
zext.h x20, x13
li x9, 2415919033
amoor.d.aq x16, x18, (x9)
c.lui x14, 0xffff6
sext.h x13, x18
sltiu x14, x13, -883
li x9, 2415919040
amomin.d x20, x14, (x9)
fltq.s x14, f16, f19
csrrs x13, fflags, x0
fmsub.d f17, f16, f16, f16, rup
csrrs x13, fflags, x0
fminm.d f20, f18, f20
csrrs x20, fflags, x0
srl x18, x14, x14
li x11, 2415919067
amoswap.w x15, x15, (x11)
sext.h x20, x20
li x12, 2415919047
amoor.d.rl x20, x18, (x12)
froundnx.d f18, f14, dyn
csrrs x18, fflags, x0
fround.s f13, f14, rup
csrrs x13, fflags, x0
bclr x13, x17, x19
li x10, 2415919068
sw x20, 4(x10)
c.srli x14, 62
addiw x20, x19, -34
addiw x20, x20, -1636
fcvt.lu.s x20, f18, dyn
csrrs x16, fflags, x0
fmaxm.d f17, f18, f17
csrrs x20, fflags, x0
fsub.s f19, f16, f19, dyn
csrrs x18, fflags, x0
fnmadd.d f15, f17, f14, f20, dyn
csrrs x14, fflags, x0
fleq.d x17, f15, f17
csrrs x13, fflags, x0
max x13, x14, x17
sllw x20, x14, x18
fadd.s f16, f19, f18, dyn
csrrs x20, fflags, x0
mulhu x14, x14, x13
li x8, 2415919060
flw f16, 10(x8)
csrrs x15, fflags, x0
zext.h x14, x13
fcvt.s.d f15, f17, dyn
csrrs x14, fflags, x0
fsgnjx.d f19, f15, f17
csrrs x19, fflags, x0
slliw x13, x19, 30
li x10, 2415919054
amoswap.w.aqrl x17, x13, (x10)
li x11, 2415919061
amomin.d.rl x14, x16, (x11)
fmsub.d f15, f19, f20, f18, dyn
csrrs x13, fflags, x0
fsgnj.s f13, f16, f13
csrrs x15, fflags, x0
csrrwi x16, mtval2, 23
fadd.d f20, f16, f19, rdn
csrrs x14, fflags, x0
fround.d f15, f19, rtz
csrrs x20, fflags, x0
and x17, x16, x13
li x9, 2415919060
amoand.d x15, x18, (x9)
bexti x16, x13, 54
li x10, 2415919036
amoor.d.rl x16, x15, (x10)
sraw x15, x15, x20
fmadd.d f17, f20, f17, f15, rdn
csrrs x18, fflags, x0
rem x14, x14, x14
c.nop
fcvt.d.wu f19, x17
csrrs x13, fflags, x0
fcvt.w.d x13, f19, rne
csrrs x17, fflags, x0
fence.tso
fcvt.l.d x14, f20, rmm
csrrs x20, fflags, x0
cpop x16, x15
c.lui x15, 0x10
fmadd.d f20, f19, f20, f20, dyn
csrrs x15, fflags, x0
mulw x15, x13, x18
c.addi x15, -4
ori x15, x15, 4
bset x14, x16, x15
c.subw x14, x13
fcvt.d.w f14, x20
csrrs x17, fflags, x0
fcvt.s.l f13, x14, rdn
csrrs x15, fflags, x0
sh1add.uw x15, x13, x20
fdiv.s f17, f18, f16, rne
csrrs x13, fflags, x0
fcvt.d.lu f18, x15, dyn
csrrs x16, fflags, x0
li x9, 2415919048
amomaxu.w.aq x19, x13, (x9)
li x8, 2415919059
amomax.w x19, x19, (x8)
fcvt.s.l f16, x19, dyn
csrrs x20, fflags, x0
fadd.s f14, f17, f19, rup
csrrs x18, fflags, x0
c.mv x17, x17
fmin.d f14, f13, f19
csrrs x16, fflags, x0
li x8, 2415919066
flw f17, 4(x8)
csrrs x18, fflags, x0
c.srli x13, 23
li x12, 2415919048
fsw f18, 14(x12)
csrrs x15, fflags, x0
li x8, 2415919057
fsd f18, 9(x8)
csrrs x20, fflags, x0
bset x16, x17, x18
c.srli x14, 1
divw x18, x17, x13
fclass.d x15, f15
csrrs x14, fflags, x0
fmin.s f14, f14, f20
csrrs x15, fflags, x0
li x10, 2415919067
fld f13, 2(x10)
csrrs x13, fflags, x0
li x2, 2415919061
c.swsp x14, 8(sp)
fadd.s f14, f20, f18, rmm
csrrs x15, fflags, x0
fcvt.d.l f15, x15, rtz
csrrs x17, fflags, x0
sll x18, x14, x19
fmv.w.x f14, x17
csrrs x18, fflags, x0
fclass.d x20, f13
csrrs x20, fflags, x0
li x11, 2415919059
amoadd.w.aqrl x15, x14, (x11)
fence.i
remw x13, x17, x14
fcvtmod.w.d x13, f13, rtz
csrrs x18, fflags, x0
li x2, 2415919058
c.swsp x19, 8(sp)
c.add x13, x17
sraw x18, x20, x18
li x9, 2415919052
c.ld x14, 8(x9)
fltq.s x14, f19, f15
csrrs x16, fflags, x0
srlw x15, x15, x16
sub x14, x13, x19
bexti x16, x13, 5
fence.tso
li x9, 2415919072
amoand.d.aqrl x13, x17, (x9)
fle.s x13, f13, f20
csrrs x18, fflags, x0
fcvt.s.l f20, x17, rmm
csrrs x13, fflags, x0
li x9, 2415919040
fld f14, 0(x9)
csrrs x18, fflags, x0
li x2, 2415919033
c.lwsp x17, 4(sp)
c.srai x14, 41
fclass.d x16, f19
csrrs x19, fflags, x0
sh1add.uw x19, x15, x14
c.add x17, x17
li x9, 2415919035
flw f13, 12(x9)
csrrs x19, fflags, x0
fnmsub.s f20, f16, f18, f13, rne
csrrs x18, fflags, x0
li x10, 2415919038
c.lw x15, 8(x10)
fcvt.d.wu f18, x19
csrrs x19, fflags, x0
li x9, 2415919059
lb x13, 7(x9)
li x8, 2415919033
sd x13, 13(x8)
li x9, 2415919043
lhu x18, 0(x9)
li x10, 2415919072
amomin.w.rl x15, x20, (x10)
fsub.s f14, f18, f20, rmm
csrrs x18, fflags, x0
ori x14, x14, -957
remw x20, x15, x16
li x12, 2415919041
amominu.w.aq x17, x14, (x12)
c.addi x14, 24
fmul.d f16, f18, f16, rtz
csrrs x18, fflags, x0
fmax.d f16, f16, f20
csrrs x14, fflags, x0
li x11, 2415919043
c.sw x15, 8(x11)
remu x20, x19, x13
li x12, 2415919064
c.sd x15, 16(x12)
fcvt.l.s x16, f19, rup
csrrs x19, fflags, x0
ctzw x17, x19
fcvt.lu.d x17, f15, rdn
csrrs x18, fflags, x0
sh1add.uw x15, x19, x14
c.xor x14, x14
sh1add.uw x14, x15, x16
flt.s x19, f14, f17
csrrs x19, fflags, x0
c.srai x14, 28
c.addw x15, x13
li x10, 2415919047
fld f15, 5(x10)
csrrs x20, fflags, x0
fence.i
li x12, 2415919032
sh x13, 14(x12)
fence w, i
c.andi x14, -31
sh2add.uw x17, x17, x14
bext x17, x18, x13
li x9, 2415919066
amomin.w.rl x19, x18, (x9)
fcvt.s.d f17, f17, rup
csrrs x18, fflags, x0
c.nop
c.nop
sll x18, x13, x15
slliw x19, x19, 4
feq.s x17, f14, f20
csrrs x19, fflags, x0
c.add x16, x14
binvi x16, x14, 53
fmsub.d f13, f20, f15, f20, rmm
csrrs x19, fflags, x0
fence.i
fdiv.d f15, f14, f15, rne
csrrs x17, fflags, x0
fmul.d f15, f14, f18, rne
csrrs x14, fflags, x0
li x12, 2415919072
amoor.w.aq x14, x18, (x12)
fltq.s x14, f18, f16
csrrs x13, fflags, x0
srli x18, x19, 52
fnmsub.s f13, f17, f17, f18, dyn
csrrs x19, fflags, x0
fmin.d f15, f18, f18
csrrs x15, fflags, x0
fcvt.s.d f16, f17, rdn
csrrs x18, fflags, x0
ctzw x13, x17
c.andi x15, 20
flt.d x14, f15, f18
csrrs x14, fflags, x0
fcvt.w.s x13, f20, rmm
csrrs x19, fflags, x0
add x18, x19, x14
fence.i
fence.i
froundnx.d f19, f19, rtz
csrrs x15, fflags, x0
li x11, 2415919040
amoswap.d.aq x19, x17, (x11)
li x10, 2415919060
amoswap.d.aqrl x20, x17, (x10)
fmv.x.w x13, f18
csrrs x18, fflags, x0
bext x19, x17, x18
srli x16, x19, 16
fcvt.d.wu f13, x14
csrrs x15, fflags, x0
fmax.d f15, f20, f18
csrrs x15, fflags, x0
mulhu x16, x15, x18
c.addiw x15, -9
fcvt.w.d x18, f16, rtz
csrrs x14, fflags, x0
c.lui x20, 0xfffe6
fence.i
maxu x16, x17, x15
c.xor x15, x13
sltiu x14, x14, -140
fmsub.d f20, f18, f15, f15, rtz
csrrs x15, fflags, x0
fsgnj.s f14, f15, f17
csrrs x16, fflags, x0
feq.d x18, f20, f15
csrrs x14, fflags, x0
c.and x13, x13
fltq.s x17, f18, f20
csrrs x14, fflags, x0
fnmadd.d f19, f13, f17, f14, rdn
csrrs x16, fflags, x0
sh3add x16, x20, x14
sraiw x17, x16, 14
mul x14, x13, x20
fminm.s f16, f15, f20
csrrs x20, fflags, x0
li x8, 2415919043
lbu x16, 0(x8)
c.srai x13, 49
fence.i
li x10, 2415919061
lb x17, 13(x10)
minu x15, x14, x16
ori x15, x15, -1455
fence.i
srli x14, x17, 37
fclass.s x13, f19
csrrs x18, fflags, x0
srlw x20, x17, x16
li x9, 2415919040
c.sw x13, 12(x9)
divuw x20, x17, x13
li x12, 2415919064
lhu x14, 13(x12)
froundnx.d f20, f18, rne
csrrs x17, fflags, x0
addiw x13, x15, 464
li x11, 2415919048
amomaxu.d.rl x14, x17, (x11)
andi x19, x16, 782
zext.h x17, x15
sh3add.uw x18, x18, x20
fmv.w.x f18, x15
csrrs x15, fflags, x0
fcvt.l.d x13, f16, rdn
csrrs x17, fflags, x0
fence.i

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