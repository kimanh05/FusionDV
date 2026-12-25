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
li x13, 0x954aabd9888d4b35
li x14, 0x682eb06f8261eb40
li x15, 0x733f7a83cefb8391
li x16, 0xc0605f6e312a632b
li x17, 0xea48ee22d7e4ce60
li x18, 0x843dbd2cf3987b40
li x19, 0x7a686671efdcf357
li x20, 0xfbf5bc3cd84992c8
li x8, 0xe4282a1b19ebb5ee
fmv.d.x f13, x8
li x8, 0x4ceb6d7e2b31d5df
fmv.d.x f14, x8
li x8, 0x586741d61cab40ef
fmv.d.x f15, x8
li x8, 0x86d76667dc3c8074
fmv.d.x f16, x8
li x8, 0x7fcb9e7113d5f959
fmv.d.x f17, x8
li x8, 0x9dda39d3ba0578c3
fmv.d.x f18, x8
li x8, 0x3c71b46ee60de03a
fmv.d.x f19, x8
li x8, 0x69e5b6d18090513f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef670f025a112af5
sd x10, 0(x9)
li x10, 0x9f35f71035dbf42f
sd x10, 8(x9)
li x10, 0x24fb7f7b6889b3cc
sd x10, 16(x9)
li x10, 0xb06420e9ffabf13a
sd x10, 24(x9)
li x10, 0x77d389c633454ab1
sd x10, 32(x9)
li x10, 0xcc5108a13bad3b6b
sd x10, 40(x9)
li x10, 0x5835d67a06b493d5
sd x10, 48(x9)
li x10, 0xe7c9a7f7a5900f04
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919068
amomin.d x14, x15, (x10)
fmadd.s f19, f16, f16, f17, rne
csrrs x16, fflags, x0
fdiv.s f14, f20, f13, dyn
csrrs x19, fflags, x0
fsub.s f16, f20, f18, rup
csrrs x13, fflags, x0
c.mv x19, x13
c.sub x15, x15
fence.i
fence.i
c.subw x13, x15
c.sub x14, x13
srli x16, x13, 14
cpopw x20, x17
fence.i
fnmsub.d f20, f17, f18, f18, dyn
csrrs x17, fflags, x0
fsgnj.s f13, f19, f16
csrrs x17, fflags, x0
fsqrt.s f14, f14, dyn
csrrs x13, fflags, x0
clz x14, x14
li x12, 2415919060
sh x18, 0(x12)
slt x20, x18, x16
fsub.d f16, f20, f19, rdn
csrrs x20, fflags, x0
flt.s x16, f18, f15
csrrs x16, fflags, x0
mulhsu x20, x19, x19
fclass.s x14, f17
csrrs x16, fflags, x0
fmsub.d f15, f18, f16, f13, dyn
csrrs x18, fflags, x0
fence.i
c.nop
fcvt.d.wu f17, x18
csrrs x13, fflags, x0
sllw x17, x17, x19
sh2add x15, x18, x15
c.srli x15, 35
fround.d f15, f18, dyn
csrrs x14, fflags, x0
fence.i
fsgnj.d f14, f15, f16
csrrs x18, fflags, x0
fmul.s f13, f15, f20, dyn
csrrs x15, fflags, x0
fsgnjx.d f15, f19, f16
csrrs x20, fflags, x0
fence iw, ir
li x8, 2415919050
c.lw x13, 0(x8)
li x12, 2415919046
amominu.w x18, x17, (x12)
bclr x19, x14, x19
fcvt.s.d f14, f20, dyn
csrrs x19, fflags, x0
li x9, 2415919048
sb x17, 15(x9)
fmax.d f15, f15, f14
csrrs x13, fflags, x0
li x9, 2415919043
amoand.w.aqrl x17, x18, (x9)
remuw x14, x14, x16
sext.b x20, x20
li x11, 2415919066
flw f13, 3(x11)
csrrs x15, fflags, x0
li x11, 2415919056
sh x20, 15(x11)
fmv.x.d x14, f13
csrrs x20, fflags, x0
c.addiw x18, -23
fsub.d f14, f16, f18, dyn
csrrs x19, fflags, x0
li x2, 2415919070
c.swsp x20, 4(sp)
or x15, x18, x17
cpopw x17, x16
sllw x18, x19, x19
c.xor x15, x15
orc.b x15, x13
and x16, x15, x15
fsgnjx.d f14, f13, f16
csrrs x15, fflags, x0
fcvt.d.l f20, x15, rup
csrrs x15, fflags, x0
li x9, 2415919059
lbu x15, 8(x9)
froundnx.s f14, f18, rup
csrrs x18, fflags, x0
remu x15, x16, x16
sh1add x15, x18, x20
fcvt.s.d f14, f18, rne
csrrs x13, fflags, x0
c.subw x15, x15
fadd.s f16, f19, f14, dyn
csrrs x19, fflags, x0
fence.i
li x12, 2415919064
c.sw x14, 12(x12)
c.add x20, x18
fcvt.s.d f18, f17, dyn
csrrs x18, fflags, x0
addi x17, x14, 1389
bext x18, x18, x16
li x12, 2415919047
amomaxu.w.aq x13, x14, (x12)
li x8, 2415919050
amoand.w.rl x18, x19, (x8)
divw x16, x13, x16
c.addw x13, x14
froundnx.s f17, f15, rdn
csrrs x20, fflags, x0
fltq.s x16, f20, f17
csrrs x13, fflags, x0
fcvt.w.d x16, f20, dyn
csrrs x19, fflags, x0
fcvt.s.wu f20, x14, rtz
csrrs x18, fflags, x0
fsgnjx.d f14, f16, f13
csrrs x18, fflags, x0
li x8, 2415919051
c.sd x15, 8(x8)
addiw x14, x13, 86
li x11, 2415919055
c.sd x14, 0(x11)
binvi x20, x14, 55
and x20, x19, x16
sh1add x18, x16, x14
ori x14, x15, 84
li x12, 2415919036
c.lw x13, 12(x12)
c.lui x20, 0x12
rem x16, x18, x18
sllw x19, x15, x18
fcvt.d.l f13, x13, rtz
csrrs x13, fflags, x0
li x9, 2415919063
sb x18, 16(x9)
feq.s x20, f19, f18
csrrs x18, fflags, x0
froundnx.d f20, f19, rdn
csrrs x18, fflags, x0
li x10, 2415919047
amominu.w.rl x13, x17, (x10)
fmax.s f18, f18, f17
csrrs x20, fflags, x0
rem x14, x17, x18
rem x18, x15, x18
li x8, 2415919068
amoand.d.aq x15, x13, (x8)
flt.s x15, f20, f16
csrrs x14, fflags, x0
fle.s x16, f15, f17
csrrs x18, fflags, x0
fcvtmod.w.d x13, f16, rtz
csrrs x17, fflags, x0
add.uw x14, x16, x13
flt.s x15, f20, f13
csrrs x16, fflags, x0
fle.d x17, f15, f16
csrrs x20, fflags, x0
fcvt.d.s f13, f14
csrrs x19, fflags, x0
slt x13, x14, x17
li x11, 2415919048
amoadd.d.rl x14, x18, (x11)
remw x20, x17, x13
c.xor x14, x15
srliw x17, x14, 11
li x8, 2415919042
c.sw x15, 12(x8)
add.uw x18, x19, x14
fence.tso
fnmadd.d f19, f17, f15, f13, rtz
csrrs x14, fflags, x0
li x9, 2415919068
amominu.d x17, x19, (x9)
subw x15, x20, x14
li x11, 2415919049
amominu.d x18, x19, (x11)
li x12, 2415919069
amomax.w.aq x17, x20, (x12)
fmsub.d f16, f18, f13, f14, dyn
csrrs x19, fflags, x0
addw x19, x19, x17
bexti x18, x18, 46
fsgnjn.s f14, f17, f17
csrrs x17, fflags, x0
li x12, 2415919037
c.ld x14, 0(x12)
fsub.s f16, f15, f19, rtz
csrrs x13, fflags, x0
andi x14, x16, -1359
fnmsub.d f16, f16, f19, f14, rup
csrrs x16, fflags, x0
add x13, x19, x17
maxu x18, x17, x14
fcvt.w.d x15, f17, rne
csrrs x13, fflags, x0
srliw x17, x19, 10
xor x14, x18, x19
fcvt.s.w f18, x16, dyn
csrrs x13, fflags, x0
sub x15, x14, x14
fcvt.s.d f18, f20, dyn
csrrs x17, fflags, x0
sra x14, x20, x14
fcvt.lu.d x18, f13, rup
csrrs x13, fflags, x0
fnmsub.s f15, f19, f19, f14, rmm
csrrs x15, fflags, x0
li x9, 2415919038
lw x19, 0(x9)
c.lui x13, 0xc
li x9, 2415919043
amoand.w.aqrl x16, x20, (x9)
fence.i
c.add x20, x16
c.mv x13, x13
li x15, 6631751899353297422
csrrw x13, time, x15
li x8, 2415919061
amoand.d.aq x20, x17, (x8)
div x19, x16, x17
maxu x17, x17, x14
divu x14, x17, x13
li x8, 2415919033
lbu x14, 6(x8)
fcvt.d.w f13, x19
csrrs x14, fflags, x0
and x15, x14, x18
li x12, 2415919066
flw f14, 14(x12)
csrrs x16, fflags, x0
sh3add.uw x17, x19, x14
feq.d x14, f16, f20
csrrs x14, fflags, x0
li x10, 2415919035
amoxor.w x19, x18, (x10)
li x8, 2415919044
amomin.d.aqrl x14, x15, (x8)
sraiw x13, x20, 16
slli x20, x17, 52
and x16, x13, x18
srli x14, x18, 55
bseti x20, x18, 25
divuw x13, x18, x13
li x10, 2415919070
amoswap.w.aq x17, x20, (x10)
sext.h x18, x15
fclass.s x14, f20
csrrs x18, fflags, x0
divw x13, x16, x20
slli x16, x15, 60
c.andi x15, -6
bset x16, x15, x13
fmin.s f18, f13, f13
csrrs x16, fflags, x0
c.nop
bset x13, x20, x15
fsgnj.d f19, f15, f15
csrrs x15, fflags, x0
minu x16, x20, x17
c.or x13, x15
fsgnj.d f19, f19, f14
csrrs x16, fflags, x0
fsub.s f17, f13, f16, rdn
csrrs x13, fflags, x0
addi x13, x20, 784
fcvt.lu.s x13, f15, rne
csrrs x13, fflags, x0
fmadd.s f13, f13, f14, f18, rne
csrrs x17, fflags, x0
li x2, 2415919067
c.lwsp x13, 16(sp)
c.or x13, x14
li x12, 2415919063
c.ld x14, 16(x12)
c.addi16sp sp, 16
li x12, 2415919069
sh x15, 3(x12)
maxu x17, x15, x17
fsqrt.d f17, f15, dyn
csrrs x17, fflags, x0
sllw x19, x15, x19
fmul.d f18, f13, f17, rmm
csrrs x15, fflags, x0
li x9, 2415919055
fsd f18, 9(x9)
csrrs x15, fflags, x0
li x9, 2415919038
lhu x13, 13(x9)
fmul.d f14, f14, f20, rtz
csrrs x19, fflags, x0
li x8, 2415919038
ld x17, 6(x8)
li x11, 2415919052
amomax.w.aq x15, x13, (x11)
fclass.s x17, f20
csrrs x15, fflags, x0
bclr x20, x15, x13
ori x17, x16, -954
fadd.s f16, f19, f17, dyn
csrrs x15, fflags, x0
fcvt.d.w f16, x19
csrrs x19, fflags, x0
slli x20, x14, 33
li x9, 2415919043
amoand.w.aqrl x17, x17, (x9)
fcvt.d.wu f17, x19
csrrs x20, fflags, x0
fle.s x17, f19, f19
csrrs x14, fflags, x0
sraiw x17, x19, 13
mulhsu x16, x17, x19
li x12, 2415919067
lbu x18, 11(x12)
fnmsub.d f18, f14, f20, f15, dyn
csrrs x13, fflags, x0
flt.s x19, f15, f20
csrrs x13, fflags, x0
sext.h x15, x14
srliw x20, x15, 6
remuw x20, x16, x20
or x13, x13, x13
fle.s x14, f13, f16
csrrs x19, fflags, x0
flt.d x19, f13, f17
csrrs x18, fflags, x0
fcvt.d.s f15, f18
csrrs x19, fflags, x0
max x16, x15, x13
fmin.s f18, f19, f14
csrrs x14, fflags, x0
froundnx.s f14, f17, rtz
csrrs x20, fflags, x0
li x8, 2415919054
lwu x13, 1(x8)
bexti x19, x19, 59
c.or x15, x14
ctz x20, x13
ctz x13, x20
c.li x20, 9
li x8, 2415919034
c.lw x13, 4(x8)
li x11, 2415919066
amoor.w.aqrl x18, x16, (x11)
divw x13, x19, x19
sext.b x19, x13
fmv.w.x f14, x15
csrrs x19, fflags, x0
maxu x14, x20, x15
li x8, 2415919033
amomin.d.aq x14, x16, (x8)
li x10, 2415919049
fsd f18, 8(x10)
csrrs x16, fflags, x0
add.uw x20, x19, x18
fmul.s f17, f17, f13, dyn
csrrs x18, fflags, x0
li x8, 2415919032
amoadd.w x20, x17, (x8)
li x11, 2415919059
amoswap.d x16, x19, (x11)
li x12, 2415919047
sw x16, 9(x12)
c.srai x15, 9
li x13, 7889310511947456192
csrrc x16, dscratch1, x13
li x9, 2415919047
amomin.d x17, x14, (x9)
li x11, 2415919065
c.ld x14, 0(x11)
remu x13, x17, x16
li x9, 2415919058
amoxor.d.rl x18, x15, (x9)
fleq.d x13, f14, f17
csrrs x13, fflags, x0
c.mv x13, x17
fence.i
li x12, 2415919067
amomax.w.rl x19, x17, (x12)
li x11, 2415919043
fsd f20, 10(x11)
csrrs x17, fflags, x0
sh2add x19, x15, x14
fsqrt.d f19, f19, rdn
csrrs x18, fflags, x0
divw x18, x16, x18
subw x13, x18, x14
li x2, 2415919069
c.sdsp x15, 0(sp)
lui x16, 331776
fdiv.s f13, f19, f19, dyn
csrrs x14, fflags, x0
li x2, 2415919047
c.ldsp x15, 0(sp)
li x9, 2415919046
sh x13, 8(x9)
ori x17, x16, 915
fence.i
fmul.d f17, f19, f15, dyn
csrrs x19, fflags, x0
li x10, 2415919049
amominu.w.rl x16, x13, (x10)
li x11, 2415919047
amomax.d.aq x14, x20, (x11)
fmsub.s f15, f19, f14, f15, rmm
csrrs x17, fflags, x0
srliw x13, x20, 8
li x8, 2415919041
flw f16, 4(x8)
csrrs x20, fflags, x0
sh1add x18, x16, x15
c.addiw x14, 1
fltq.d x14, f16, f15
csrrs x14, fflags, x0
fsub.d f19, f13, f16, rup
csrrs x19, fflags, x0
c.xor x15, x15
fnmsub.s f18, f13, f18, f19, rdn
csrrs x14, fflags, x0
srliw x19, x15, 24
mulhu x13, x16, x13
fsgnjx.s f16, f18, f19
csrrs x18, fflags, x0
cpop x15, x20
addi x19, x16, -598
fcvt.d.lu f14, x13, rne
csrrs x17, fflags, x0
srli x15, x16, 55
fminm.s f13, f20, f13
csrrs x15, fflags, x0
flt.d x17, f16, f13
csrrs x16, fflags, x0
add.uw x17, x17, x15
bclri x20, x19, 3
c.addw x13, x15
fclass.s x19, f17
csrrs x14, fflags, x0
c.ebreak
fcvt.l.s x16, f18, rmm
csrrs x19, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x14, fflags, x0
sraiw x17, x17, 28
li x9, 2415919037
fsd f16, 8(x9)
csrrs x19, fflags, x0
fcvt.w.s x13, f17, rdn
csrrs x20, fflags, x0
li x11, 2415919039
fsd f15, 14(x11)
csrrs x16, fflags, x0
li x11, 2415919061
amoxor.w.aqrl x13, x16, (x11)
li x8, 2415919040
lwu x17, 1(x8)
li x10, 2415919053
sb x14, 2(x10)
fnmsub.s f13, f17, f19, f20, rmm
csrrs x20, fflags, x0
c.addi x19, 20
fcvt.lu.s x16, f18, rmm
csrrs x14, fflags, x0
li x2, 2415919037
c.lwsp x13, 0(sp)
sext.h x16, x19
c.add x19, x20
c.add x16, x13
fmul.s f18, f19, f19, rne
csrrs x18, fflags, x0
li x11, 2415919059
amomax.d.aq x17, x17, (x11)
fmadd.s f15, f17, f14, f19, rdn
csrrs x17, fflags, x0
fsgnjn.d f16, f14, f18
csrrs x14, fflags, x0
bclri x15, x15, 36
fmin.s f20, f18, f18
csrrs x15, fflags, x0
fcvt.d.l f16, x16, rup
csrrs x18, fflags, x0
mulw x19, x19, x18
binvi x16, x16, 61
xor x13, x20, x20
sh2add x18, x14, x20
sext.b x18, x18
c.mv x19, x13
fmin.s f14, f15, f20
csrrs x13, fflags, x0
c.xor x14, x14
li x12, 2415919037
fld f17, 16(x12)
csrrs x20, fflags, x0
li x8, 2415919054
fld f14, 10(x8)
csrrs x20, fflags, x0
mul x15, x18, x13
li x11, 2415919058
lb x13, 1(x11)
fsgnjn.d f19, f15, f13
csrrs x19, fflags, x0
li x12, 2415919038
sh x17, 4(x12)
ctz x14, x17
slli x19, x15, 14
slliw x18, x14, 26
li x9, 2415919063
lhu x16, 1(x9)
fle.s x16, f16, f13
csrrs x18, fflags, x0
srl x13, x19, x20
min x16, x20, x19
fcvt.s.w f18, x17, dyn
csrrs x14, fflags, x0
add.uw x19, x13, x13
mul x17, x17, x19
xori x17, x16, 120
li x8, 2415919040
amomaxu.w.aqrl x19, x14, (x8)
fsgnjn.d f13, f17, f16
csrrs x13, fflags, x0
fdiv.s f14, f18, f17, dyn
csrrs x13, fflags, x0
sext.h x14, x15
fnmsub.d f15, f17, f18, f19, dyn
csrrs x16, fflags, x0
fmaxm.s f18, f17, f16
csrrs x14, fflags, x0
fnmadd.s f15, f17, f13, f18, rtz
csrrs x20, fflags, x0
li x8, 2415919065
sb x15, 12(x8)
divu x18, x14, x20
fadd.d f16, f13, f17, rmm
csrrs x17, fflags, x0
li x11, 2415919069
amoand.w x20, x13, (x11)
fle.d x14, f13, f20
csrrs x14, fflags, x0
c.subw x13, x14
fclass.d x15, f16
csrrs x16, fflags, x0
fsub.s f17, f15, f16, dyn
csrrs x18, fflags, x0
fmul.d f14, f13, f16, rtz
csrrs x19, fflags, x0
li x9, 2415919072
amomax.d x14, x19, (x9)
fmul.s f19, f20, f16, rdn
csrrs x15, fflags, x0
li x9, 2415919064
c.sw x15, 16(x9)
sh1add.uw x15, x16, x19
ori x18, x14, 302
ctz x18, x16
li x2, 2415919068
c.lwsp x17, 12(sp)
binv x13, x13, x13
fmax.s f20, f14, f19
csrrs x18, fflags, x0
li x9, 2415919056
amoor.d x18, x13, (x9)
c.addi16sp sp, 16
li x12, 2415919039
c.ld x13, 16(x12)
fle.d x16, f19, f19
csrrs x20, fflags, x0
sltu x13, x14, x18
fence.i
fclass.d x14, f15
csrrs x20, fflags, x0
fsub.d f15, f17, f16, rup
csrrs x18, fflags, x0
remu x18, x14, x14
fcvt.w.s x13, f15, rup
csrrs x18, fflags, x0
fcvt.lu.s x18, f13, rtz
csrrs x18, fflags, x0
csrrsi x15, mcause, 18
li x8, 2415919062
fsw f17, 15(x8)
csrrs x17, fflags, x0
li x8, 2415919039
amoor.d x18, x20, (x8)
srlw x14, x14, x16
li x8, 2415919038
sb x16, 3(x8)
sra x13, x16, x13
slti x14, x15, -769
add x17, x14, x13
li x11, 2415919066
c.sw x15, 12(x11)
li x9, 2415919039
c.sd x15, 16(x9)
orc.b x16, x14
li x12, 2415919059
flw f14, 0(x12)
csrrs x20, fflags, x0
fence orw, w
flt.d x20, f18, f18
csrrs x19, fflags, x0
flt.s x20, f19, f13
csrrs x20, fflags, x0
fence.tso
slli.uw x20, x16, 42
div x20, x14, x14
ctz x15, x20
fcvt.w.d x13, f20, rmm
csrrs x16, fflags, x0
li x8, 2415919060
flw f14, 8(x8)
csrrs x16, fflags, x0
subw x13, x20, x13
fcvt.lu.d x14, f13, rdn
csrrs x15, fflags, x0
fminm.d f18, f15, f19
csrrs x19, fflags, x0
li x10, 2415919060
lh x20, 1(x10)
fmaxm.s f14, f13, f19
csrrs x16, fflags, x0
ctz x14, x18
fmaxm.s f13, f16, f14
csrrs x13, fflags, x0
li x11, 2415919069
fld f15, 11(x11)
csrrs x17, fflags, x0
c.slli x18, 8
ctz x14, x17
addiw x16, x18, 291
fsgnj.d f16, f20, f13
csrrs x13, fflags, x0
flt.s x17, f20, f18
csrrs x13, fflags, x0
feq.d x14, f18, f13
csrrs x18, fflags, x0
add.uw x14, x13, x17
fence.i
fli.s f14, 0x1.0p-8
csrrs x13, fflags, x0
li x9, 2415919048
amomax.d.aqrl x14, x13, (x9)
sllw x13, x16, x15
li x12, 2415919048
amomin.w.aq x13, x17, (x12)
fsgnj.s f16, f18, f13
csrrs x16, fflags, x0
li x10, 2415919041
sd x15, 0(x10)
cpop x13, x16
max x14, x17, x14
fmul.s f20, f18, f19, rdn
csrrs x17, fflags, x0
li x11, 2415919065
lw x14, 7(x11)
c.add x14, x17
fli.s f14, 0x1.0p-7
csrrs x16, fflags, x0
addi x14, x15, 1284
flt.s x15, f17, f19
csrrs x14, fflags, x0
li x9, 2415919071
lb x15, 1(x9)
li x2, 2415919058
c.swsp x17, 8(sp)
ctz x18, x16
fcvt.s.d f15, f14, dyn
csrrs x17, fflags, x0
fsub.s f16, f16, f20, rup
csrrs x16, fflags, x0
li x9, 2415919032
lh x13, 15(x9)
feq.d x13, f14, f18
csrrs x14, fflags, x0
fcvt.d.lu f15, x13, dyn
csrrs x16, fflags, x0
fcvt.d.w f18, x13
csrrs x15, fflags, x0
bseti x19, x19, 10
bseti x17, x20, 23
fmv.w.x f14, x16
csrrs x14, fflags, x0
binv x15, x14, x19
addi x20, x16, -3
c.nop
remw x20, x17, x13
li x2, 2415919032
c.lwsp x15, 0(sp)
fmsub.d f13, f15, f13, f18, rtz
csrrs x15, fflags, x0
sltu x19, x16, x16
li x12, 2415919035
lh x17, 7(x12)
clz x15, x15
c.xor x15, x15
li x10, 2415919069
amomaxu.w x16, x16, (x10)
li x12, 2415919040
lb x20, 12(x12)
c.srai x13, 6
fcvt.wu.d x18, f20, rdn
csrrs x18, fflags, x0
li x12, 2415919057
amoand.d x17, x20, (x12)
fcvt.s.wu f13, x14, rdn
csrrs x17, fflags, x0
fcvt.l.s x15, f14, rmm
csrrs x19, fflags, x0
fdiv.d f18, f13, f17, rne
csrrs x20, fflags, x0
binvi x15, x18, 39
fmadd.d f18, f17, f20, f14, rne
csrrs x17, fflags, x0
bexti x17, x17, 51
sraiw x19, x20, 9
fcvtmod.w.d x19, f16, rtz
csrrs x18, fflags, x0
bclri x17, x15, 47
fmadd.d f20, f20, f17, f19, dyn
csrrs x19, fflags, x0
fcvt.d.wu f19, x14
csrrs x13, fflags, x0
ctzw x13, x20
li x11, 2415919044
amoadd.w.rl x14, x16, (x11)
fsgnj.d f13, f15, f16
csrrs x18, fflags, x0
fmv.x.d x20, f19
csrrs x16, fflags, x0
slli x13, x16, 41
sra x14, x20, x17
li x9, 2415919036
amoadd.w.rl x16, x13, (x9)
fence.i
froundnx.d f14, f15, dyn
csrrs x13, fflags, x0
fence.i
li x11, 2415919072
amomin.w x14, x15, (x11)
c.srai x14, 43
li x12, 2415919056
lh x18, 7(x12)
c.slli x19, 33
fsqrt.d f19, f13, dyn
csrrs x18, fflags, x0
li x8, 2415919041
ld x13, 7(x8)
csrrsi x19, dpc, 24
fadd.s f17, f16, f18, rup
csrrs x14, fflags, x0
froundnx.s f13, f19, dyn
csrrs x16, fflags, x0
fmin.d f15, f17, f20
csrrs x16, fflags, x0
sh2add x15, x14, x15
fsgnj.d f13, f16, f13
csrrs x20, fflags, x0
li x10, 2415919051
lwu x16, 6(x10)
li x12, 2415919064
lb x18, 12(x12)
li x8, 2415919039
amomaxu.w.rl x13, x13, (x8)
li x11, 2415919045
lb x17, 5(x11)
fsub.d f20, f14, f16, dyn
csrrs x14, fflags, x0
mul x14, x15, x17
li x12, 2415919033
amoadd.w x15, x19, (x12)
c.srli x13, 6
fmaxm.s f16, f20, f13
csrrs x17, fflags, x0
remu x14, x15, x17
fcvt.wu.s x18, f20, rdn
csrrs x15, fflags, x0
fleq.d x13, f19, f14
csrrs x16, fflags, x0
li x10, 2415919064
sw x20, 15(x10)
clzw x15, x17
fmv.x.w x16, f16
csrrs x15, fflags, x0
li x8, 2415919037
ld x20, 11(x8)
li x13, -7104376898009335200
csrrs x14, dpc, x13
li x11, 2415919042
lhu x20, 15(x11)
sra x20, x16, x13
fmaxm.d f16, f17, f18
csrrs x19, fflags, x0
c.ebreak
fmul.s f18, f19, f13, rne
csrrs x19, fflags, x0
fltq.d x19, f13, f20
csrrs x14, fflags, x0
fence.i
mul x17, x19, x18
fcvt.d.l f17, x20, dyn
csrrs x13, fflags, x0
li x11, 2415919036
c.lw x13, 0(x11)
srl x20, x17, x18
rem x20, x20, x20
fcvt.s.wu f15, x18, rne
csrrs x20, fflags, x0
fcvt.d.w f20, x18
csrrs x16, fflags, x0
srli x17, x14, 17
addiw x18, x14, -559
fcvt.l.s x19, f15, rne
csrrs x18, fflags, x0
sext.h x16, x13
addi x13, x18, 1131
c.srli x15, 19
sh3add x18, x16, x16
fence.i
sh3add x15, x13, x18
srli x18, x19, 14
fltq.s x18, f19, f18
csrrs x19, fflags, x0
addi x20, x18, -1476
c.add x20, x18
fltq.d x15, f20, f19
csrrs x20, fflags, x0
li x8, 2415919053
amoand.d.rl x18, x18, (x8)
li x8, 2415919034
amoswap.w.aqrl x19, x13, (x8)
sltu x17, x16, x14
fcvt.d.w f17, x18
csrrs x20, fflags, x0
li x12, 2415919062
amominu.d.aq x17, x16, (x12)
sra x14, x16, x14
sh3add.uw x19, x18, x19
fnmadd.s f15, f20, f17, f20, dyn
csrrs x16, fflags, x0
fround.s f14, f18, dyn
csrrs x20, fflags, x0
srl x15, x13, x19
froundnx.d f15, f15, dyn
csrrs x17, fflags, x0
fli.s f16, nan
csrrs x17, fflags, x0
li x9, 2415919037
c.lw x13, 4(x9)
sra x20, x20, x15
srlw x14, x18, x20
li x2, 2415919047
c.lwsp x14, 4(sp)
fclass.s x15, f20
csrrs x16, fflags, x0
froundnx.s f19, f19, dyn
csrrs x17, fflags, x0
fmv.x.d x14, f17
csrrs x18, fflags, x0
divu x19, x16, x16
li x11, 2415919038
c.lw x13, 16(x11)
fcvt.s.lu f17, x19, dyn
csrrs x13, fflags, x0
fence.i
fcvt.d.s f16, f20
csrrs x17, fflags, x0
li x10, 2415919042
amoand.w x15, x20, (x10)
fmsub.d f15, f15, f18, f20, dyn
csrrs x19, fflags, x0
slt x17, x14, x19
c.ebreak
li x10, 2415919043
c.sw x13, 8(x10)
rem x15, x13, x19
fence.i
li x8, 2415919057
flw f16, 15(x8)
csrrs x18, fflags, x0
c.srli x15, 1
fli.s f14, 0.375
csrrs x14, fflags, x0
binvi x15, x17, 5
c.addi x19, -30
fli.s f16, -1.0
csrrs x13, fflags, x0
li x9, 2415919048
lhu x19, 12(x9)
fence.i
fnmsub.d f17, f16, f20, f18, rne
csrrs x14, fflags, x0
li x12, 2415919044
amoadd.w.aq x17, x18, (x12)
binv x16, x16, x18
fcvt.s.d f18, f14, rne
csrrs x15, fflags, x0
fsgnjn.d f14, f16, f13
csrrs x20, fflags, x0
li x11, 2415919054
ld x18, 6(x11)
fcvt.s.l f14, x16, dyn
csrrs x17, fflags, x0
remuw x18, x13, x19
c.srai x13, 41
srliw x17, x13, 25
bclr x19, x15, x13
sh1add.uw x15, x17, x16
lui x15, 471040
fround.d f16, f18, rmm
csrrs x17, fflags, x0
lui x19, 98304
li x12, 2415919033
c.ld x13, 8(x12)
feq.d x15, f18, f13
csrrs x18, fflags, x0
divu x14, x14, x20
remu x13, x17, x18
sh2add.uw x19, x16, x14
fence.i
li x11, 2415919053
lbu x17, 12(x11)
srli x19, x14, 56
fsgnjn.s f14, f13, f18
csrrs x15, fflags, x0
li x8, 2415919069
lbu x19, 3(x8)
and x13, x15, x15
fsub.d f16, f16, f15, rne
csrrs x14, fflags, x0
fence.i
csrrwi x13, mcause, 19
fmaxm.s f14, f18, f18
csrrs x20, fflags, x0
slli.uw x15, x13, 34
addiw x13, x16, 1756
flt.s x14, f16, f17
csrrs x18, fflags, x0
mulh x19, x14, x19
fdiv.d f15, f16, f19, rmm
csrrs x17, fflags, x0
add x17, x13, x16
maxu x17, x14, x17
flt.s x19, f19, f18
csrrs x17, fflags, x0
fsgnjx.d f15, f20, f13
csrrs x17, fflags, x0
fmsub.d f19, f13, f13, f15, rmm
csrrs x14, fflags, x0
slli.uw x20, x15, 37
fmin.s f17, f14, f17
csrrs x16, fflags, x0
li x10, 2415919043
amoand.d.rl x20, x18, (x10)
fcvt.s.w f18, x15, dyn
csrrs x18, fflags, x0
c.nop
c.ebreak
fclass.d x17, f14
csrrs x17, fflags, x0
fsqrt.s f20, f19, dyn
csrrs x18, fflags, x0
fnmadd.s f16, f16, f13, f14, rdn
csrrs x17, fflags, x0
slli x15, x17, 13
li x9, 2415919055
lwu x19, 8(x9)
mulhsu x15, x19, x18
fsgnjx.s f19, f20, f20
csrrs x16, fflags, x0
srl x17, x17, x19
and x19, x13, x18
c.lui x14, 0xffff2
li x12, 2415919044
amoand.w x17, x17, (x12)
fcvt.l.s x20, f20, rtz
csrrs x15, fflags, x0
li x9, 2415919055
amominu.d.rl x20, x20, (x9)
c.andi x14, -21
c.lui x14, 0xfffe8
addiw x20, x18, 1619
ctzw x14, x20
bext x13, x19, x18
bseti x15, x18, 38
zext.h x15, x17
fcvt.lu.d x20, f19, rtz
csrrs x15, fflags, x0
fround.d f20, f20, rne
csrrs x18, fflags, x0
li x9, 2415919072
c.sw x15, 8(x9)
li x10, 2415919065
amoand.w.rl x18, x16, (x10)
c.addi x14, -12
fmv.w.x f19, x13
csrrs x13, fflags, x0
remu x14, x20, x14
froundnx.s f20, f13, rmm
csrrs x16, fflags, x0
remuw x19, x17, x18
minu x20, x19, x15
fmv.x.d x16, f15
csrrs x16, fflags, x0
li x9, 2415919032
amoswap.d.aq x18, x20, (x9)
feq.d x19, f17, f14
csrrs x20, fflags, x0
li x9, 2415919049
amoand.w.rl x18, x19, (x9)
sraiw x18, x19, 20
slt x17, x14, x17
ctz x20, x17
sext.b x20, x20
fdiv.d f18, f16, f13, rup
csrrs x14, fflags, x0
add.uw x13, x20, x16
li x2, 2415919054
c.swsp x15, 0(sp)
sext.b x14, x17
ctzw x19, x20
c.sub x14, x13
fcvt.s.w f16, x15, rup
csrrs x20, fflags, x0
fsgnjx.d f17, f16, f20
csrrs x17, fflags, x0
mul x16, x14, x20
c.mv x18, x18
fsgnjn.d f14, f16, f19
csrrs x14, fflags, x0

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