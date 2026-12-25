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
li x13, 0x982cb0124e751af0
li x14, 0x9eedd8cbac30f017
li x15, 0x43455263011addfb
li x16, 0xd84e8ece422c96d3
li x17, 0xf129daafa2bab996
li x18, 0xa00129079793e432
li x19, 0x6c003e3824928395
li x20, 0xfba04b17991ebb9c
li x8, 0xde05ec309b56f11f
fmv.d.x f13, x8
li x8, 0x1a2ca398bc3e59ac
fmv.d.x f14, x8
li x8, 0x501dbb9d5709e8
fmv.d.x f15, x8
li x8, 0x57d5fb938e7a6b77
fmv.d.x f16, x8
li x8, 0x348ed264c5ac416b
fmv.d.x f17, x8
li x8, 0xe8c1062927a43988
fmv.d.x f18, x8
li x8, 0xa2a0eddba5a77255
fmv.d.x f19, x8
li x8, 0x44ef5bd2fc114eda
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x25575512b693cc8e
sd x10, 0(x9)
li x10, 0x4384d9b049919d28
sd x10, 8(x9)
li x10, 0x23e33c2e62571532
sd x10, 16(x9)
li x10, 0x27593ec17138a333
sd x10, 24(x9)
li x10, 0x146c616c9d81556a
sd x10, 32(x9)
li x10, 0xb3b48693bca302f6
sd x10, 40(x9)
li x10, 0x6d54b9a0cc7d5caa
sd x10, 48(x9)
li x10, 0xa257258c1d8bba95
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvtmod.w.d x16, f14, rtz
csrrs x19, fflags, x0
and x14, x13, x18
ori x17, x13, -1340
fminm.d f17, f17, f14
csrrs x20, fflags, x0
li x9, 2415919039
amominu.w x15, x15, (x9)
fsqrt.d f16, f16, rtz
csrrs x20, fflags, x0
fmsub.s f16, f15, f13, f16, rmm
csrrs x14, fflags, x0
sraiw x19, x14, 20
maxu x18, x20, x14
fclass.s x18, f16
csrrs x17, fflags, x0
c.and x14, x14
fence.i
li x10, 2415919061
amoswap.d.aqrl x16, x13, (x10)
slli.uw x16, x14, 41
li x2, 2415919067
c.ldsp x16, 8(sp)
fmv.x.w x13, f15
csrrs x20, fflags, x0
fence.i
c.or x14, x15
fltq.d x13, f17, f13
csrrs x18, fflags, x0
li x8, 2415919045
amoadd.d.aqrl x17, x15, (x8)
li x8, 2415919039
c.sd x14, 0(x8)
fsgnj.d f15, f19, f16
csrrs x15, fflags, x0
fmax.d f20, f15, f17
csrrs x19, fflags, x0
li x16, -5531286287822420914
csrrw x16, time, x16
fadd.s f20, f17, f17, rne
csrrs x16, fflags, x0
li x2, 2415919061
c.swsp x19, 12(sp)
srliw x15, x20, 25
fmv.w.x f15, x20
csrrs x15, fflags, x0
li x10, 2415919061
flw f17, 14(x10)
csrrs x13, fflags, x0
binvi x20, x19, 56
li x2, 2415919057
c.ldsp x14, 16(sp)
fcvt.lu.d x16, f18, dyn
csrrs x19, fflags, x0
fcvt.s.lu f13, x16, rdn
csrrs x17, fflags, x0
li x9, 2415919070
flw f15, 10(x9)
csrrs x17, fflags, x0
fsqrt.d f16, f20, rne
csrrs x19, fflags, x0
li x2, 2415919069
c.sdsp x15, 0(sp)
froundnx.d f16, f20, dyn
csrrs x14, fflags, x0
sh1add x13, x18, x20
fmv.d.x f17, x19
csrrs x18, fflags, x0
maxu x18, x18, x19
sltiu x18, x20, -1557
fsqrt.s f13, f17, rmm
csrrs x16, fflags, x0
fcvt.d.wu f19, x17
csrrs x20, fflags, x0
fcvt.lu.d x19, f13, rmm
csrrs x18, fflags, x0
li x9, 2415919063
fsd f14, 15(x9)
csrrs x20, fflags, x0
fcvt.l.d x20, f20, dyn
csrrs x20, fflags, x0
and x13, x19, x19
li x8, 2415919038
flw f14, 2(x8)
csrrs x14, fflags, x0
fli.d f18, 0x1.0p-8
csrrs x13, fflags, x0
zext.h x16, x20
sh3add x13, x16, x14
c.xor x14, x14
fminm.s f17, f20, f18
csrrs x14, fflags, x0
xori x14, x18, 1417
fmadd.d f13, f14, f14, f13, rne
csrrs x19, fflags, x0
ori x16, x15, -1893
fcvt.w.d x16, f13, rup
csrrs x18, fflags, x0
ctzw x13, x15
sh3add.uw x20, x16, x15
sllw x19, x17, x14
feq.d x17, f20, f15
csrrs x17, fflags, x0
c.andi x14, 17
c.or x13, x14
c.lui x15, 0xfffff
li x8, 2415919055
amoxor.w x15, x13, (x8)
fcvt.s.wu f16, x15, dyn
csrrs x15, fflags, x0
slti x18, x18, 1324
srliw x15, x18, 13
li x10, 2415919064
amomin.d.rl x13, x20, (x10)
xor x17, x14, x20
fsgnjn.s f15, f19, f20
csrrs x16, fflags, x0
sltiu x14, x17, -1095
c.lui x13, 0x13
c.slli x20, 44
c.nop
li x9, 2415919032
fsw f16, 12(x9)
csrrs x15, fflags, x0
bset x13, x14, x20
fround.s f19, f15, rtz
csrrs x17, fflags, x0
min x20, x17, x14
li x9, 2415919052
amomax.d.aqrl x13, x18, (x9)
slliw x17, x14, 1
li x8, 2415919038
flw f18, 13(x8)
csrrs x17, fflags, x0
fsub.s f19, f15, f13, rmm
csrrs x18, fflags, x0
li x12, 2415919064
amominu.d x16, x15, (x12)
li x2, 2415919038
c.sdsp x19, 0(sp)
mulh x16, x18, x13
fence.i
fence or, i
mulhu x19, x17, x20
fmadd.s f13, f15, f17, f13, rne
csrrs x13, fflags, x0
slti x18, x15, -394
li x11, 2415919071
amoor.d.aqrl x17, x17, (x11)
clzw x18, x15
fsgnj.d f16, f17, f13
csrrs x14, fflags, x0
divw x20, x19, x18
min x20, x19, x20
fsgnj.d f18, f16, f16
csrrs x20, fflags, x0
fence.i
fnmadd.s f15, f15, f18, f19, dyn
csrrs x15, fflags, x0
c.lui x13, 0xa
fcvt.s.l f20, x16, rup
csrrs x17, fflags, x0
fltq.s x19, f18, f13
csrrs x20, fflags, x0
clzw x19, x14
fcvt.wu.s x17, f15, dyn
csrrs x13, fflags, x0
cpop x14, x18
addw x20, x17, x18
rem x17, x14, x20
c.li x15, 16
min x16, x17, x20
fleq.s x18, f19, f18
csrrs x20, fflags, x0
lui x16, 720896
c.addiw x17, 20
fcvt.d.w f14, x19
csrrs x14, fflags, x0
li x11, 2415919054
c.sw x15, 12(x11)
sh1add.uw x19, x17, x18
fsgnj.d f20, f20, f18
csrrs x18, fflags, x0
mulw x19, x15, x20
sraiw x18, x16, 15
li x9, 2415919037
c.sd x13, 8(x9)
ctzw x19, x16
subw x16, x15, x20
bseti x20, x17, 7
mulw x13, x19, x17
fsqrt.d f13, f17, rup
csrrs x14, fflags, x0
fmaxm.s f16, f20, f16
csrrs x16, fflags, x0
fnmsub.d f20, f16, f15, f18, rne
csrrs x20, fflags, x0
fli.s f16, 1.5
csrrs x15, fflags, x0
sltu x20, x13, x19
fcvt.lu.d x15, f18, dyn
csrrs x17, fflags, x0
li x9, 2415919072
sw x17, 7(x9)
fmin.s f13, f18, f14
csrrs x19, fflags, x0
cpopw x13, x16
lui x13, 143360
c.srai x15, 41
li x11, 2415919052
amoand.w.rl x15, x18, (x11)
fence.i
li x12, 2415919063
amominu.d x13, x17, (x12)
fcvt.d.l f19, x18, rtz
csrrs x16, fflags, x0
fle.s x17, f13, f15
csrrs x20, fflags, x0
sra x18, x17, x17
fnmadd.s f18, f13, f16, f18, rmm
csrrs x16, fflags, x0
andi x17, x20, 1250
li x12, 2415919033
amomaxu.w.aq x17, x13, (x12)
orc.b x19, x16
max x18, x17, x19
fmsub.d f16, f14, f15, f17, dyn
csrrs x14, fflags, x0
fcvt.d.w f20, x18
csrrs x20, fflags, x0
csrrci x16, cycle, 8
fleq.s x15, f19, f15
csrrs x17, fflags, x0
bclri x15, x13, 62
fmin.d f19, f16, f19
csrrs x13, fflags, x0
add x19, x20, x19
c.addw x15, x15
li x12, 2415919066
sb x19, 11(x12)
remw x17, x18, x14
slt x18, x16, x18
fnmadd.s f13, f18, f18, f20, dyn
csrrs x20, fflags, x0
cpopw x14, x15
feq.d x18, f18, f13
csrrs x20, fflags, x0
li x9, 2415919043
amoand.d.rl x13, x13, (x9)
fnmsub.d f19, f14, f15, f17, rtz
csrrs x13, fflags, x0
bseti x20, x17, 42
slt x15, x17, x17
fence.i
maxu x17, x15, x14
li x10, 2415919047
amomax.d.aq x17, x19, (x10)
c.addw x14, x15
c.or x14, x14
li x12, 2415919049
flw f17, 11(x12)
csrrs x13, fflags, x0
fle.s x14, f13, f15
csrrs x16, fflags, x0
fence.i
lui x18, 557056
fmax.d f15, f17, f18
csrrs x15, fflags, x0
fcvt.s.d f15, f18, rmm
csrrs x19, fflags, x0
fsub.d f15, f19, f19, rne
csrrs x14, fflags, x0
fcvt.l.s x17, f14, rmm
csrrs x20, fflags, x0
li x12, 2415919038
amoor.d.aqrl x18, x17, (x12)
orc.b x16, x13
sh1add x14, x18, x19
fminm.d f18, f17, f15
csrrs x13, fflags, x0
bexti x18, x16, 18
li x11, 2415919072
fsw f13, 1(x11)
csrrs x19, fflags, x0
fnmsub.s f20, f13, f17, f20, dyn
csrrs x14, fflags, x0
fcvt.wu.d x15, f14, rup
csrrs x20, fflags, x0
li x10, 2415919050
lw x19, 6(x10)
fdiv.d f15, f18, f16, rne
csrrs x18, fflags, x0
li x12, 2415919047
amoor.w x17, x15, (x12)
fmv.x.d x17, f20
csrrs x15, fflags, x0
remuw x18, x13, x17
fltq.d x14, f15, f18
csrrs x13, fflags, x0
srli x18, x18, 45
fmaxm.s f17, f18, f13
csrrs x20, fflags, x0
subw x14, x15, x13
fcvt.lu.s x18, f15, rtz
csrrs x18, fflags, x0
c.nop
fence.i
fclass.s x15, f18
csrrs x20, fflags, x0
fcvt.d.wu f19, x14
csrrs x19, fflags, x0
fence.tso
fmsub.s f14, f17, f13, f19, dyn
csrrs x20, fflags, x0
fence.i
binv x14, x14, x17
fence.i
sltiu x17, x18, 910
li x12, 2415919062
lb x19, 0(x12)
rem x17, x16, x19
li x9, 2415919071
amomax.w.aqrl x18, x14, (x9)
c.andi x14, 26
fmaxm.d f17, f20, f18
csrrs x17, fflags, x0
zext.h x20, x14
binv x13, x15, x19
c.and x14, x15
fsgnj.d f15, f16, f18
csrrs x19, fflags, x0
fence.tso
c.addw x15, x15
sh3add.uw x17, x14, x19
sh1add.uw x14, x15, x18
fmadd.s f16, f19, f19, f20, dyn
csrrs x18, fflags, x0
ctzw x16, x13
cpopw x14, x19
feq.d x19, f20, f20
csrrs x20, fflags, x0
fdiv.s f16, f18, f18, rmm
csrrs x18, fflags, x0
addw x13, x18, x20
li x10, 2415919060
amomaxu.w x15, x20, (x10)
mulh x13, x16, x17
fmv.x.d x13, f13
csrrs x18, fflags, x0
fence.i
fence.i
subw x13, x13, x20
slli.uw x20, x17, 33
slti x16, x13, 1177
li x10, 2415919066
amomin.d.aq x15, x19, (x10)
li x10, 2415919049
amoor.w.rl x18, x13, (x10)
fsqrt.d f18, f14, rtz
csrrs x20, fflags, x0
add x14, x13, x14
slli x14, x15, 23
bseti x20, x16, 18
li x9, 2415919038
amoswap.d.rl x19, x14, (x9)
li x10, 2415919070
fld f14, 14(x10)
csrrs x18, fflags, x0
li x8, 2415919036
sb x15, 3(x8)
c.and x14, x13
c.add x15, x19
remw x16, x15, x14
sh2add x16, x16, x13
divu x20, x15, x17
fli.s f13, 0.4375
csrrs x19, fflags, x0
feq.d x13, f13, f13
csrrs x14, fflags, x0
li x10, 2415919058
amomax.d.rl x17, x18, (x10)
srliw x18, x17, 19
ctz x16, x20
fcvt.d.wu f15, x19
csrrs x17, fflags, x0
sh3add x16, x20, x16
li x13, 933244352353716336
csrrw x13, cycle, x13
fmax.d f18, f16, f13
csrrs x13, fflags, x0
fmsub.d f14, f19, f18, f18, dyn
csrrs x18, fflags, x0
srai x14, x15, 63
fmsub.d f13, f19, f16, f18, rtz
csrrs x18, fflags, x0
feq.d x19, f19, f15
csrrs x18, fflags, x0
li x12, 2415919041
amoswap.w.aqrl x14, x13, (x12)
csrrwi x14, mcause, 22
fcvt.s.l f19, x19, dyn
csrrs x17, fflags, x0
li x11, 2415919045
amominu.d.rl x14, x13, (x11)
sltiu x17, x17, 189
fmv.d.x f18, x18
csrrs x16, fflags, x0
bclri x18, x14, 3
li x8, 2415919063
amomaxu.d.aq x18, x14, (x8)
c.addi16sp sp, 16
li x11, 2415919066
fsw f15, 5(x11)
csrrs x15, fflags, x0
c.ebreak
fmv.x.w x17, f16
csrrs x13, fflags, x0
remw x14, x16, x16
sh1add.uw x15, x17, x18
li x10, 2415919040
amoadd.d.rl x14, x16, (x10)
li x9, 2415919042
amomin.w x18, x13, (x9)
li x12, 2415919062
amomaxu.d x15, x15, (x12)
divw x16, x18, x15
li x8, 2415919049
amoadd.w x13, x19, (x8)
slliw x15, x17, 30
fmsub.d f19, f15, f14, f20, rmm
csrrs x17, fflags, x0
bseti x17, x17, 61
sll x17, x15, x16
slliw x20, x15, 31
or x20, x14, x19
sh2add x20, x18, x16
bexti x19, x17, 29
fcvt.wu.s x13, f16, dyn
csrrs x15, fflags, x0
sh3add.uw x13, x16, x14
srliw x14, x18, 13
fence.i
fsqrt.d f15, f17, rmm
csrrs x13, fflags, x0
slti x20, x15, 635
fcvt.s.w f15, x16, dyn
csrrs x17, fflags, x0
slt x16, x14, x18
sll x20, x18, x16
fround.d f17, f13, rne
csrrs x13, fflags, x0
c.addw x13, x15
fminm.d f17, f13, f18
csrrs x19, fflags, x0
fnmsub.s f15, f16, f13, f13, rtz
csrrs x17, fflags, x0
csrrci x16, mtval, 21
li x8, 2415919066
amoxor.d.aq x16, x16, (x8)
fadd.s f16, f18, f15, rup
csrrs x18, fflags, x0
fence.i
fmadd.d f14, f16, f18, f17, dyn
csrrs x13, fflags, x0
feq.s x15, f20, f14
csrrs x13, fflags, x0
fcvt.w.s x17, f16, dyn
csrrs x20, fflags, x0
li x12, 2415919057
lb x19, 10(x12)
fcvt.d.lu f15, x16, rtz
csrrs x18, fflags, x0
mulw x16, x16, x19
fsgnjx.s f18, f17, f13
csrrs x17, fflags, x0
li x8, 2415919061
lhu x14, 4(x8)
fmadd.d f19, f18, f18, f20, dyn
csrrs x17, fflags, x0
fsgnjn.s f18, f13, f14
csrrs x18, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x14, fflags, x0
li x2, 2415919053
c.swsp x19, 0(sp)
fcvt.d.w f19, x13
csrrs x20, fflags, x0
and x20, x18, x18
fli.s f19, 2.5
csrrs x15, fflags, x0
li x8, 2415919040
amomin.w x15, x20, (x8)
c.nop
lui x16, 876544
c.sub x14, x13
fcvt.d.lu f19, x19, rmm
csrrs x14, fflags, x0
srlw x19, x13, x20
c.mv x17, x20
andi x17, x20, -1838
fsgnjn.d f16, f19, f18
csrrs x13, fflags, x0
slli x18, x13, 38
srai x14, x17, 34
fli.s f17, 0.375
csrrs x20, fflags, x0
li x12, 2415919054
amoswap.d.aqrl x15, x16, (x12)
li x9, 2415919058
c.ld x15, 0(x9)
divuw x15, x18, x13
bseti x19, x19, 24
fround.s f17, f15, rtz
csrrs x20, fflags, x0
fli.d f19, 4.0
csrrs x20, fflags, x0
slli.uw x17, x19, 46
slli x20, x16, 32
li x10, 2415919051
amoand.d.rl x16, x18, (x10)
fli.d f15, 0x1.0p-3
csrrs x14, fflags, x0
li x8, 2415919062
amominu.w.rl x19, x20, (x8)
li x8, 2415919058
amoxor.d.rl x17, x13, (x8)
fmax.d f14, f13, f17
csrrs x15, fflags, x0
fcvt.s.lu f15, x20, rdn
csrrs x14, fflags, x0
bseti x19, x15, 0
fcvt.s.l f20, x15, rtz
csrrs x18, fflags, x0
li x9, 2415919050
ld x17, 9(x9)
fmv.d.x f13, x20
csrrs x13, fflags, x0
sext.b x18, x13
lui x20, 851968
li x12, 2415919063
lwu x20, 7(x12)
fcvt.s.lu f16, x19, rdn
csrrs x14, fflags, x0
fcvt.l.s x14, f15, rmm
csrrs x19, fflags, x0
fence iorw, w
mulw x14, x19, x19
flt.d x14, f13, f17
csrrs x16, fflags, x0
c.add x17, x17
ctz x20, x18
fmv.d.x f20, x14
csrrs x16, fflags, x0
fcvt.w.d x20, f13, rup
csrrs x20, fflags, x0
fminm.d f17, f15, f15
csrrs x15, fflags, x0
cpopw x19, x18
li x10, 2415919043
lh x16, 16(x10)
sh1add.uw x14, x13, x19
fli.d f13, 4.0
csrrs x15, fflags, x0
sext.h x17, x19
fence iw, iorw
li x2, 2415919042
c.sdsp x16, 8(sp)
divw x18, x19, x18
c.lui x14, 0x15
fcvt.lu.d x18, f17, dyn
csrrs x16, fflags, x0
li x8, 2415919034
amoand.w.rl x14, x16, (x8)
binv x17, x17, x16
fmaxm.s f20, f19, f13
csrrs x16, fflags, x0
c.or x13, x13
c.addi16sp sp, 16
c.addi x15, -4
c.xor x14, x14
bexti x18, x18, 43
xor x20, x18, x13
slli x16, x19, 9
c.addiw x18, -14
fcvt.lu.s x13, f17, dyn
csrrs x16, fflags, x0
fmadd.d f18, f13, f20, f13, rne
csrrs x14, fflags, x0
fmul.s f14, f13, f19, dyn
csrrs x16, fflags, x0
li x11, 2415919035
lwu x13, 14(x11)
li x12, 2415919042
lhu x20, 4(x12)
li x10, 2415919057
amomaxu.d x13, x14, (x10)
srliw x13, x13, 12
bseti x16, x15, 58
li x9, 2415919041
amoswap.w x16, x13, (x9)
fle.d x20, f16, f18
csrrs x19, fflags, x0
fcvt.wu.s x16, f15, rmm
csrrs x17, fflags, x0
fcvt.wu.d x17, f20, rdn
csrrs x16, fflags, x0
mulhu x14, x14, x14
c.lui x20, 0xfffeb
c.li x13, -5
fround.d f20, f15, dyn
csrrs x20, fflags, x0
slliw x17, x13, 9
fsqrt.d f13, f15, rup
csrrs x18, fflags, x0
li x8, 2415919066
sh x20, 5(x8)
c.ebreak
fcvt.s.d f15, f20, dyn
csrrs x18, fflags, x0
li x10, 2415919059
c.lw x13, 16(x10)
slt x20, x19, x16
fltq.s x17, f20, f20
csrrs x19, fflags, x0
remu x14, x13, x16
fnmadd.d f18, f20, f17, f17, rdn
csrrs x20, fflags, x0
fsqrt.s f15, f17, rdn
csrrs x16, fflags, x0
max x13, x14, x16
fmsub.d f16, f19, f19, f19, rup
csrrs x16, fflags, x0
fleq.d x15, f14, f14
csrrs x14, fflags, x0
fmaxm.d f14, f17, f14
csrrs x18, fflags, x0
c.addw x14, x13
li x10, 2415919035
fsw f16, 7(x10)
csrrs x18, fflags, x0
fltq.s x16, f18, f15
csrrs x20, fflags, x0
c.addi16sp sp, 16
slli.uw x20, x19, 18
c.li x14, -1
feq.s x16, f15, f18
csrrs x20, fflags, x0
srliw x20, x14, 29
fnmsub.s f13, f17, f18, f19, rmm
csrrs x16, fflags, x0
bseti x20, x14, 25
fcvt.wu.d x19, f13, rmm
csrrs x19, fflags, x0
fsqrt.d f13, f17, dyn
csrrs x20, fflags, x0
c.lui x14, 0xffff3
mulh x14, x15, x13
xori x19, x13, 463
fmsub.s f19, f15, f13, f15, rne
csrrs x17, fflags, x0
li x10, 2415919059
amomax.w.aq x14, x17, (x10)
remuw x13, x18, x20
fround.d f16, f16, dyn
csrrs x18, fflags, x0
rem x20, x15, x13
fence.i
fcvt.l.s x20, f14, rup
csrrs x17, fflags, x0
fcvt.d.lu f17, x18, rup
csrrs x15, fflags, x0
fcvt.d.lu f17, x14, rne
csrrs x16, fflags, x0
fround.s f17, f20, dyn
csrrs x14, fflags, x0
fmv.x.w x15, f19
csrrs x17, fflags, x0
cpopw x14, x15
add.uw x18, x15, x19
fcvt.wu.s x19, f14, rmm
csrrs x18, fflags, x0
fcvt.s.lu f17, x13, rmm
csrrs x19, fflags, x0
srlw x18, x19, x20
fmv.x.d x15, f17
csrrs x13, fflags, x0
div x18, x14, x17
sltu x17, x20, x16
fmadd.d f15, f13, f20, f17, rtz
csrrs x14, fflags, x0
subw x16, x16, x20
fclass.d x13, f17
csrrs x16, fflags, x0
li x10, 2415919062
lbu x18, 8(x10)
fround.d f18, f15, rne
csrrs x17, fflags, x0
csrrci x17, dpc, 5
ori x15, x16, -1137
li x10, 2415919058
amomax.w x19, x17, (x10)
mulhu x13, x20, x14
fence.i
li x10, 2415919036
sb x17, 0(x10)
li x9, 2415919068
sh x15, 14(x9)
fli.d f17, 1.75
csrrs x14, fflags, x0
fmsub.s f16, f19, f19, f16, rup
csrrs x16, fflags, x0
ctz x16, x20
sllw x17, x13, x19
fcvt.wu.s x13, f13, rtz
csrrs x18, fflags, x0
fdiv.d f15, f14, f14, dyn
csrrs x14, fflags, x0
rem x14, x13, x14
zext.h x20, x14
li x9, 2415919071
fsd f19, 13(x9)
csrrs x19, fflags, x0
fence ior, ow
fadd.s f15, f17, f17, rmm
csrrs x17, fflags, x0
maxu x20, x18, x20
c.addi16sp sp, 16
li x10, 2415919051
amomaxu.d.aq x17, x17, (x10)
li x11, 2415919061
amomax.d.aqrl x16, x17, (x11)
li x11, 2415919066
c.ld x14, 8(x11)
fle.s x19, f14, f17
csrrs x18, fflags, x0
c.slli x20, 58
fcvt.d.l f17, x20, dyn
csrrs x19, fflags, x0
binvi x15, x19, 27
c.addi x17, -30
sh1add.uw x14, x18, x16
fnmsub.d f15, f14, f20, f17, rmm
csrrs x13, fflags, x0
li x12, 2415919034
c.sd x13, 16(x12)
c.srli x14, 12
fcvt.d.lu f15, x19, rtz
csrrs x19, fflags, x0
slli x15, x15, 47
li x8, 2415919043
amominu.w.rl x15, x14, (x8)
li x9, 2415919043
amoor.d.rl x17, x20, (x9)
li x10, 2415919047
flw f13, 4(x10)
csrrs x17, fflags, x0
sra x15, x15, x18
c.ebreak
li x10, 2415919067
sh x17, 0(x10)
fcvt.w.d x17, f15, rdn
csrrs x16, fflags, x0
sllw x20, x20, x18
sext.h x19, x15
fsgnjx.s f20, f17, f14
csrrs x14, fflags, x0
fcvt.d.l f13, x20, rmm
csrrs x16, fflags, x0
li x10, 2415919037
lhu x15, 3(x10)
fence.i
cpop x19, x17
fle.d x18, f16, f14
csrrs x20, fflags, x0
fsub.s f18, f20, f13, rne
csrrs x20, fflags, x0
remuw x15, x20, x15
fli.d f13, 16.0
csrrs x18, fflags, x0
add.uw x13, x14, x15
minu x20, x16, x20
fcvt.s.d f20, f18, rup
csrrs x19, fflags, x0
rem x14, x20, x14
fsgnjx.d f16, f13, f19
csrrs x19, fflags, x0
li x11, 2415919061
amoswap.d.rl x20, x13, (x11)
c.srai x15, 5
li x12, 2415919033
sd x14, 15(x12)
fsgnjn.d f15, f18, f19
csrrs x20, fflags, x0
remuw x13, x15, x13
slti x15, x13, -1678
srl x17, x15, x18
remuw x16, x20, x13
fmaxm.s f18, f18, f17
csrrs x18, fflags, x0
fli.d f15, 0x1.0p-4
csrrs x17, fflags, x0
slti x15, x15, -514
cpop x14, x17
li x8, 2415919055
fsd f18, 14(x8)
csrrs x18, fflags, x0
fsgnj.s f18, f17, f20
csrrs x14, fflags, x0
binvi x18, x17, 28
li x9, 2415919067
amoxor.d.aq x16, x16, (x9)
fsgnj.s f19, f13, f14
csrrs x14, fflags, x0
c.slli x17, 22
li x2, 2415919062
c.lwsp x20, 16(sp)
cpopw x15, x20
fsgnjn.d f13, f17, f13
csrrs x13, fflags, x0
fclass.s x19, f16
csrrs x17, fflags, x0
fdiv.d f19, f18, f14, dyn
csrrs x15, fflags, x0
mulw x14, x17, x19
c.ebreak
c.srai x14, 55
c.slli x14, 35
divu x14, x16, x13
li x9, 2415919069
amomin.w.aqrl x17, x17, (x9)
fclass.s x16, f18
csrrs x17, fflags, x0
sra x19, x17, x17
add x18, x16, x19
maxu x15, x17, x15
li x2, 2415919058
c.lwsp x18, 16(sp)
divu x17, x20, x19
remu x16, x20, x20
fence.i
li x12, 2415919051
amoand.w.aq x16, x19, (x12)
fclass.s x15, f15
csrrs x15, fflags, x0
li x12, 2415919038
amomin.w.rl x18, x17, (x12)
li x12, 2415919061
sb x19, 13(x12)
li x10, 2415919044
c.sd x14, 0(x10)
fmv.w.x f16, x20
csrrs x19, fflags, x0
slli x17, x14, 56
mulw x20, x16, x15
fcvt.s.l f16, x17, dyn
csrrs x18, fflags, x0
or x18, x15, x20
mulw x15, x20, x18
sext.h x13, x15
fclass.s x19, f15
csrrs x16, fflags, x0
bext x20, x20, x15
mulh x16, x14, x16
addi x16, x13, 1199
fclass.s x15, f16
csrrs x18, fflags, x0
fli.s f16, 0x1.0p-8
csrrs x18, fflags, x0
fltq.s x16, f17, f19
csrrs x13, fflags, x0
li x9, 2415919060
c.sw x13, 12(x9)
li x2, 2415919058
c.ldsp x18, 8(sp)
li x8, 2415919059
ld x17, 7(x8)
sh2add.uw x16, x19, x14
li x8, 2415919052
amoswap.w x20, x14, (x8)
c.or x15, x13
c.ebreak
li x11, 2415919045
amoand.d x14, x14, (x11)
li x2, 2415919046
c.lwsp x15, 12(sp)
li x2, 2415919040
c.swsp x16, 0(sp)
fsgnj.d f17, f15, f16
csrrs x16, fflags, x0
fle.d x17, f20, f13
csrrs x18, fflags, x0
li x12, 2415919042
c.ld x15, 16(x12)
li x8, 2415919063
fsw f14, 13(x8)
csrrs x16, fflags, x0
fmul.d f13, f15, f13, rdn
csrrs x20, fflags, x0
xor x15, x14, x18
fadd.s f15, f17, f18, dyn
csrrs x13, fflags, x0
zext.h x15, x20
li x9, 2415919033
sb x16, 0(x9)
cpopw x13, x17
sh1add x13, x16, x18
slli.uw x14, x20, 48
fmadd.s f15, f20, f13, f13, dyn
csrrs x19, fflags, x0
addiw x18, x18, 940
fsqrt.d f17, f15, dyn
csrrs x20, fflags, x0
fsqrt.s f15, f18, rtz
csrrs x20, fflags, x0
slliw x19, x13, 20
feq.d x18, f14, f19
csrrs x14, fflags, x0
li x10, 2415919060
amoor.d x14, x19, (x10)
c.add x19, x15
ori x16, x15, 1488
feq.d x13, f17, f17
csrrs x19, fflags, x0
addiw x15, x20, 1312
fsgnjn.s f17, f19, f15
csrrs x17, fflags, x0
bclri x19, x19, 44
fmin.s f17, f17, f15
csrrs x17, fflags, x0
fsqrt.s f15, f14, dyn
csrrs x15, fflags, x0
sext.b x18, x14
fcvt.wu.s x17, f15, rne
csrrs x20, fflags, x0
cpop x16, x17
fcvt.s.lu f17, x14, rtz
csrrs x18, fflags, x0
bclri x14, x16, 23
sll x16, x18, x15
fsgnjn.s f16, f17, f20
csrrs x19, fflags, x0
fli.s f19, 0x1.0p-7
csrrs x14, fflags, x0
c.srli x14, 33
li x12, 2415919063
amoadd.w.rl x19, x16, (x12)
fnmsub.d f15, f20, f17, f15, rtz
csrrs x20, fflags, x0
fence.i
fli.s f15, 2.0
csrrs x17, fflags, x0
fltq.d x14, f20, f17
csrrs x15, fflags, x0
sh1add.uw x19, x17, x14
li x9, 2415919064
amoor.d x20, x13, (x9)
minu x14, x13, x20
bset x13, x15, x20
li x8, 2415919057
lw x18, 15(x8)
li x8, 2415919046
sb x18, 7(x8)
fcvt.d.l f18, x15, dyn
csrrs x18, fflags, x0
fmin.s f18, f20, f17
csrrs x15, fflags, x0
fcvt.wu.d x17, f17, dyn
csrrs x15, fflags, x0
ori x20, x19, -1109
c.slli x19, 51
fmax.s f16, f18, f15
csrrs x19, fflags, x0
or x13, x17, x15
li x8, 2415919049
c.sd x15, 16(x8)
remu x17, x19, x13
and x16, x14, x17
mulw x19, x18, x14
li x2, 2415919043
c.swsp x13, 0(sp)
slti x18, x20, -1380
fnmadd.s f19, f18, f14, f20, dyn
csrrs x16, fflags, x0
fmax.s f14, f16, f15
csrrs x20, fflags, x0
li x11, 2415919063
amoadd.w.rl x16, x19, (x11)
fence.i
fence.tso
lui x13, 630784
srlw x19, x16, x15
c.subw x15, x15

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