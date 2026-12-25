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
li x13, 0x167b02d3f54e260a
li x14, 0x2563869c071694b7
li x15, 0x51382f416aa215a7
li x16, 0xfc44eef84c388fa
li x17, 0x6dec88e9bc185ac9
li x18, 0x554b5ca6353aba30
li x19, 0xa367734db48de3d9
li x20, 0x44852ef6136e01d5
li x8, 0x8a4f37eb967ce6c0
fmv.d.x f13, x8
li x8, 0x743dd6c0faf53d8d
fmv.d.x f14, x8
li x8, 0x66bf83534a6ba893
fmv.d.x f15, x8
li x8, 0x92df8989f907bd94
fmv.d.x f16, x8
li x8, 0x23ae536f290ea396
fmv.d.x f17, x8
li x8, 0x358eae933cf16b06
fmv.d.x f18, x8
li x8, 0xcb53e0666f3d9ada
fmv.d.x f19, x8
li x8, 0x60ec9d86f835bc44
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xba00d5741bd8a723
sd x10, 0(x9)
li x10, 0xbc2b37d649180b36
sd x10, 8(x9)
li x10, 0xce3a8c89fb3e280f
sd x10, 16(x9)
li x10, 0x17fc831f3949eca8
sd x10, 24(x9)
li x10, 0x1de0a47077cc2f34
sd x10, 32(x9)
li x10, 0xa242fff6a5986089
sd x10, 40(x9)
li x10, 0xf2392a5edd7ab324
sd x10, 48(x9)
li x10, 0xc5bfcf44cc12c39f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.d.w f17, x16
csrrs x20, fflags, x0
c.srai x14, 22
fmsub.s f13, f15, f17, f17, dyn
csrrs x20, fflags, x0
fmax.d f19, f14, f17
csrrs x13, fflags, x0
xor x18, x19, x16
add x14, x13, x16
fcvt.l.s x17, f14, rtz
csrrs x16, fflags, x0
fmv.d.x f18, x17
csrrs x19, fflags, x0
subw x19, x19, x17
c.addi x15, -25
bset x13, x16, x18
fcvt.w.s x15, f13, rup
csrrs x19, fflags, x0
c.srli x15, 7
bexti x14, x20, 39
li x15, 8357104878694346093
csrrw x14, dscratch0, x15
fence.i
feq.s x20, f20, f13
csrrs x18, fflags, x0
srli x16, x18, 57
fnmsub.s f20, f14, f17, f13, dyn
csrrs x14, fflags, x0
divu x20, x20, x16
li x12, 2415919035
amoor.w.rl x17, x19, (x12)
sltiu x20, x16, -345
li x9, 2415919040
fld f18, 9(x9)
csrrs x16, fflags, x0
li x10, 2415919069
fld f14, 15(x10)
csrrs x19, fflags, x0
addiw x14, x16, -168
fcvt.l.s x18, f14, rmm
csrrs x20, fflags, x0
fence.i
fdiv.s f20, f13, f16, rtz
csrrs x15, fflags, x0
li x13, 0
csrrc x20, frm, x13
clzw x14, x14
froundnx.s f16, f18, dyn
csrrs x17, fflags, x0
remu x17, x15, x14
binv x14, x18, x13
div x20, x18, x17
or x19, x18, x17
fmax.d f14, f17, f20
csrrs x18, fflags, x0
c.srli x13, 16
fcvt.s.d f20, f20, rne
csrrs x18, fflags, x0
ctz x16, x18
mulh x16, x18, x13
sext.b x17, x15
and x14, x15, x13
fclass.d x15, f15
csrrs x20, fflags, x0
fsgnjn.d f19, f18, f17
csrrs x13, fflags, x0
fence.i
li x12, 2415919065
amomin.w x17, x17, (x12)
sext.b x13, x18
c.mv x19, x14
li x11, 2415919050
fld f13, 0(x11)
csrrs x14, fflags, x0
remuw x19, x20, x16
fsgnjx.d f18, f18, f17
csrrs x17, fflags, x0
li x9, 2415919063
amoxor.w.aqrl x19, x18, (x9)
li x10, 2415919038
amominu.d.aq x13, x18, (x10)
slli x16, x15, 60
flt.s x17, f14, f18
csrrs x14, fflags, x0
fence.i
cpop x16, x13
li x11, 2415919057
c.sw x13, 4(x11)
sh1add.uw x20, x15, x18
fcvt.lu.s x20, f15, dyn
csrrs x20, fflags, x0
li x12, 2415919070
lhu x17, 12(x12)
sltu x15, x19, x16
fcvt.s.d f20, f15, rne
csrrs x13, fflags, x0
li x10, 2415919056
amoand.w.rl x16, x15, (x10)
fmul.s f14, f15, f19, rdn
csrrs x13, fflags, x0
li x8, 2415919032
ld x18, 13(x8)
fround.d f18, f17, dyn
csrrs x20, fflags, x0
fnmsub.d f16, f18, f16, f13, dyn
csrrs x18, fflags, x0
li x9, 2415919063
lwu x13, 1(x9)
li x9, 2415919062
amoand.w.rl x20, x16, (x9)
li x11, 2415919062
amomin.d x18, x15, (x11)
xori x20, x20, 668
fmsub.d f20, f17, f17, f19, dyn
csrrs x19, fflags, x0
mulhu x18, x17, x17
c.sub x13, x13
fnmsub.d f17, f20, f19, f19, rtz
csrrs x17, fflags, x0
li x11, 2415919066
amoxor.d x16, x19, (x11)
li x9, 2415919064
amoor.d.aq x19, x20, (x9)
feq.s x18, f14, f18
csrrs x15, fflags, x0
fence.i
sraiw x18, x16, 4
fmadd.s f14, f15, f14, f18, dyn
csrrs x19, fflags, x0
fcvt.w.s x15, f19, rmm
csrrs x17, fflags, x0
sh1add.uw x13, x18, x20
fcvt.l.s x20, f18, rtz
csrrs x14, fflags, x0
li x10, 2415919055
lwu x14, 3(x10)
xor x13, x15, x13
fli.d f19, 0.75
csrrs x18, fflags, x0
c.srai x13, 46
clzw x16, x18
li x11, 2415919041
amomax.w x19, x19, (x11)
sh1add.uw x14, x19, x20
fence.i
mul x20, x15, x19
fcvt.s.wu f13, x14, rtz
csrrs x17, fflags, x0
srlw x15, x17, x14
li x9, 2415919041
c.ld x14, 0(x9)
c.li x20, 16
li x11, 2415919038
lhu x15, 3(x11)
c.addiw x14, -18
fli.d f20, 3.0
csrrs x20, fflags, x0
mulh x19, x19, x14
minu x13, x13, x16
min x19, x13, x17
li x12, 2415919068
c.ld x15, 8(x12)
div x15, x17, x19
or x15, x19, x15
max x18, x20, x17
fcvt.d.l f19, x14, rup
csrrs x16, fflags, x0
li x12, 2415919040
amominu.d x17, x13, (x12)
fcvt.l.d x20, f18, rdn
csrrs x20, fflags, x0
slt x20, x20, x20
div x15, x18, x18
addw x18, x20, x17
fsgnjx.s f20, f15, f16
csrrs x15, fflags, x0
binvi x17, x14, 21
fcvt.lu.s x19, f19, rup
csrrs x16, fflags, x0
c.ebreak
c.addi x19, 16
fsgnj.s f18, f14, f18
csrrs x19, fflags, x0
clz x16, x18
li x12, 2415919072
fld f15, 8(x12)
csrrs x15, fflags, x0
fmin.d f13, f13, f13
csrrs x18, fflags, x0
li x10, 2415919042
amoswap.w x18, x19, (x10)
srli x17, x17, 40
c.nop
li x12, 2415919047
sw x17, 7(x12)
li x8, 2415919049
amomin.w.aq x15, x14, (x8)
fmsub.d f15, f18, f15, f16, rne
csrrs x18, fflags, x0
fsub.s f18, f19, f20, rmm
csrrs x14, fflags, x0
li x15, -9099207024916844326
csrrw x20, mscratch, x15
c.andi x15, -31
li x8, 2415919037
flw f20, 7(x8)
csrrs x17, fflags, x0
min x17, x18, x18
add x14, x19, x13
li x11, 2415919032
flw f20, 8(x11)
csrrs x17, fflags, x0
cpop x20, x16
xori x16, x17, 929
slliw x20, x19, 18
addiw x13, x15, -1813
li x10, 2415919054
lwu x13, 9(x10)
c.subw x13, x13
fdiv.s f13, f13, f19, rne
csrrs x16, fflags, x0
or x15, x17, x20
li x12, 2415919042
amoor.w.rl x19, x15, (x12)
li x12, 2415919058
amomin.d.rl x19, x18, (x12)
c.li x15, -30
froundnx.s f16, f16, rtz
csrrs x14, fflags, x0
fsgnjn.s f17, f17, f13
csrrs x19, fflags, x0
c.mv x13, x19
bclr x16, x14, x20
sraiw x17, x16, 5
or x17, x13, x18
srli x15, x16, 41
bexti x15, x15, 53
li x11, 2415919035
flw f16, 12(x11)
csrrs x15, fflags, x0
srliw x20, x18, 30
li x11, 2415919057
amoadd.d.aq x13, x17, (x11)
ctzw x20, x20
li x13, -5632730190091043382
csrrw x18, dscratch0, x13
fcvt.l.s x19, f17, rup
csrrs x15, fflags, x0
fcvt.s.wu f15, x17, rup
csrrs x13, fflags, x0
c.and x13, x13
li x9, 2415919047
sd x18, 10(x9)
ctz x15, x14
ori x16, x17, 166
bset x20, x15, x18
c.add x17, x16
fltq.d x19, f18, f17
csrrs x14, fflags, x0
li x9, 2415919041
amomin.w.rl x18, x14, (x9)
fmax.s f16, f20, f14
csrrs x14, fflags, x0
fcvt.s.lu f13, x20, rmm
csrrs x18, fflags, x0
bclri x13, x18, 3
fclass.s x13, f19
csrrs x15, fflags, x0
fli.d f13, 32768.0
csrrs x16, fflags, x0
fcvt.d.wu f20, x16
csrrs x16, fflags, x0
c.addi16sp sp, 16
fsgnjx.s f16, f16, f18
csrrs x15, fflags, x0
fsgnjn.s f17, f13, f14
csrrs x20, fflags, x0
fnmsub.d f15, f13, f17, f17, rne
csrrs x15, fflags, x0
bseti x16, x16, 15
fnmadd.s f13, f17, f19, f19, dyn
csrrs x20, fflags, x0
c.addiw x16, -24
sh1add.uw x15, x14, x18
fence rw, iw
div x15, x18, x17
maxu x19, x16, x20
div x15, x15, x13
li x12, 2415919037
sw x17, 6(x12)
fltq.d x20, f19, f20
csrrs x17, fflags, x0
fsgnjx.s f15, f19, f15
csrrs x20, fflags, x0
remuw x17, x15, x17
fence.tso
fence.i
li x11, 2415919035
amoxor.d.rl x18, x14, (x11)
li x12, 2415919040
amomin.w.rl x13, x15, (x12)
li x10, 2415919060
flw f15, 8(x10)
csrrs x18, fflags, x0
fcvt.s.wu f20, x16, dyn
csrrs x20, fflags, x0
fcvt.s.wu f20, x14, rdn
csrrs x16, fflags, x0
addiw x20, x13, 1368
fcvt.s.d f20, f19, rdn
csrrs x16, fflags, x0
divu x14, x14, x18
fsgnjx.s f18, f18, f18
csrrs x18, fflags, x0
csrrwi x13, mcause, 19
li x12, 2415919057
amoadd.w.aq x20, x15, (x12)
rem x18, x14, x20
ori x16, x19, 1138
fence.tso
fleq.s x14, f17, f14
csrrs x16, fflags, x0
fle.d x16, f20, f17
csrrs x17, fflags, x0
li x12, 2415919067
c.ld x15, 0(x12)
c.srai x15, 28
fmsub.s f15, f17, f20, f16, rtz
csrrs x15, fflags, x0
c.addiw x14, 16
sll x16, x13, x20
c.sub x15, x15
fcvt.lu.d x15, f15, rmm
csrrs x19, fflags, x0
fclass.s x15, f16
csrrs x17, fflags, x0
fminm.d f14, f14, f13
csrrs x17, fflags, x0
fcvt.d.s f18, f16
csrrs x17, fflags, x0
fleq.s x17, f13, f20
csrrs x20, fflags, x0
fround.s f16, f15, rtz
csrrs x20, fflags, x0
ctzw x14, x18
c.srai x14, 53
froundnx.s f14, f14, rne
csrrs x14, fflags, x0
and x13, x18, x16
c.addi16sp sp, 16
fsgnj.s f19, f20, f14
csrrs x14, fflags, x0
li x10, 2415919040
amominu.w.rl x16, x18, (x10)
li x8, 2415919034
amoand.d.aqrl x16, x14, (x8)
srli x17, x17, 34
sltu x15, x14, x16
fmin.s f19, f19, f19
csrrs x13, fflags, x0
fli.d f15, 8.0
csrrs x20, fflags, x0
ctzw x18, x20
fence io, irw
divuw x18, x20, x16
sllw x15, x20, x20
mulh x15, x18, x16
c.li x14, -1
fmadd.s f16, f14, f17, f13, rtz
csrrs x18, fflags, x0
sh3add x16, x20, x13
fminm.s f14, f16, f17
csrrs x16, fflags, x0
divw x20, x19, x13
fmsub.d f18, f16, f17, f17, dyn
csrrs x17, fflags, x0
addi x13, x14, 1261
binvi x15, x19, 38
fcvt.lu.s x15, f20, rdn
csrrs x13, fflags, x0
sra x14, x19, x17
fence.i
li x8, 2415919036
amoadd.w.rl x20, x18, (x8)
remu x14, x15, x13
fmv.w.x f17, x13
csrrs x17, fflags, x0
fcvt.w.s x14, f14, rmm
csrrs x16, fflags, x0
c.li x16, -5
fence.i
addi x15, x14, -1275
li x11, 2415919044
amoxor.w.aqrl x14, x15, (x11)
binvi x16, x20, 55
fcvt.s.lu f15, x15, dyn
csrrs x14, fflags, x0
c.nop
li x10, 2415919069
amomin.w.aq x14, x18, (x10)
sext.b x18, x14
c.andi x14, 4
c.addi16sp sp, 16
fli.d f20, 3.0
csrrs x15, fflags, x0
fminm.s f14, f19, f13
csrrs x19, fflags, x0
fcvt.s.l f16, x16, rdn
csrrs x14, fflags, x0
fcvt.s.l f16, x16, dyn
csrrs x14, fflags, x0
li x10, 2415919062
sh x16, 3(x10)
fle.s x14, f15, f20
csrrs x15, fflags, x0
sh2add.uw x13, x20, x17
fmsub.d f18, f19, f19, f19, rdn
csrrs x19, fflags, x0
fminm.d f14, f14, f20
csrrs x14, fflags, x0
sext.b x20, x19
fcvt.wu.d x13, f13, rup
csrrs x13, fflags, x0
fence.i
li x2, 2415919056
c.ldsp x13, 8(sp)
rem x19, x20, x16
fcvtmod.w.d x17, f15, rtz
csrrs x17, fflags, x0
fminm.d f13, f20, f18
csrrs x17, fflags, x0
bseti x19, x14, 12
fadd.d f13, f18, f19, rne
csrrs x15, fflags, x0
li x12, 2415919052
lw x16, 7(x12)
c.lui x15, 0x1f
li x9, 2415919050
amomin.d.aq x18, x18, (x9)
sll x16, x15, x18
fcvt.s.l f17, x16, dyn
csrrs x19, fflags, x0
li x11, 2415919068
amoor.d x15, x16, (x11)
xori x16, x16, -1685
fcvt.lu.d x16, f18, rup
csrrs x19, fflags, x0
addi x18, x16, 645
li x12, 2415919052
amomax.w.rl x18, x14, (x12)
li x9, 2415919063
lw x13, 16(x9)
andi x15, x18, -1847
mulhu x18, x13, x18
sh2add x13, x15, x13
fmv.w.x f14, x16
csrrs x19, fflags, x0
li x10, 2415919040
amomin.d.aqrl x14, x17, (x10)
fdiv.d f17, f17, f14, rtz
csrrs x19, fflags, x0
fcvt.s.d f14, f17, rmm
csrrs x20, fflags, x0
fround.d f18, f20, rmm
csrrs x15, fflags, x0
binv x15, x20, x15
lui x14, 794624
li x10, 2415919047
c.lw x14, 8(x10)
bext x14, x14, x16
li x11, 2415919042
lw x18, 4(x11)
minu x19, x18, x13
fsgnjx.s f18, f14, f16
csrrs x14, fflags, x0
c.ebreak
fmin.s f19, f14, f14
csrrs x20, fflags, x0
fcvt.s.d f19, f18, rdn
csrrs x17, fflags, x0
fmul.s f13, f19, f17, rdn
csrrs x15, fflags, x0
fsqrt.d f17, f16, dyn
csrrs x15, fflags, x0
fence.i
fcvt.l.s x18, f17, rup
csrrs x19, fflags, x0
fcvt.s.wu f17, x16, rdn
csrrs x14, fflags, x0
divu x16, x18, x17
sh2add.uw x18, x13, x18
li x10, 2415919054
amomax.d.aqrl x15, x20, (x10)
sub x14, x19, x19
flt.d x20, f18, f18
csrrs x13, fflags, x0
fcvtmod.w.d x18, f14, rtz
csrrs x14, fflags, x0
c.srai x13, 6
c.or x14, x14
addiw x15, x19, -767
fsub.d f13, f18, f20, dyn
csrrs x13, fflags, x0
flt.d x16, f20, f13
csrrs x16, fflags, x0
fleq.d x19, f18, f13
csrrs x20, fflags, x0
fsub.d f13, f16, f15, rtz
csrrs x15, fflags, x0
feq.s x19, f16, f17
csrrs x15, fflags, x0
srli x18, x20, 52
fsgnjn.d f16, f15, f20
csrrs x13, fflags, x0
li x12, 2415919036
fld f18, 5(x12)
csrrs x17, fflags, x0
fnmsub.s f15, f20, f14, f19, rdn
csrrs x17, fflags, x0
fcvt.s.wu f19, x15, rup
csrrs x20, fflags, x0
srl x19, x19, x14
minu x16, x13, x18
c.add x14, x13
add.uw x16, x20, x17
remuw x16, x13, x13
c.addi16sp sp, 16
c.addi16sp sp, 16
fmin.d f16, f17, f19
csrrs x14, fflags, x0
fcvt.l.d x14, f16, dyn
csrrs x20, fflags, x0
fcvt.s.d f15, f16, rdn
csrrs x19, fflags, x0
c.lui x14, 0x7
fnmadd.d f16, f14, f13, f19, dyn
csrrs x17, fflags, x0
c.and x13, x14
li x8, 2415919066
sb x18, 14(x8)
fclass.d x19, f15
csrrs x16, fflags, x0
fmin.s f15, f20, f20
csrrs x20, fflags, x0
rem x15, x15, x17
addi x15, x15, 1596
c.subw x14, x13
ctz x17, x17
clz x14, x18
fence.i
fsgnjx.d f15, f17, f17
csrrs x13, fflags, x0
fcvtmod.w.d x16, f19, rtz
csrrs x19, fflags, x0
fcvt.s.l f19, x14, rne
csrrs x14, fflags, x0
zext.h x17, x18
bclr x20, x15, x20
addiw x13, x17, 1551
li x8, 2415919036
amomaxu.d.rl x15, x14, (x8)
add x16, x14, x18
fcvt.d.l f14, x15, rup
csrrs x20, fflags, x0
fsub.d f15, f13, f20, rmm
csrrs x15, fflags, x0
fnmsub.d f14, f15, f13, f14, rmm
csrrs x20, fflags, x0
sltu x20, x13, x14
li x9, 2415919047
amomaxu.d.aq x13, x18, (x9)
fround.d f16, f14, rne
csrrs x15, fflags, x0
mul x19, x16, x20
fcvt.lu.s x17, f13, rtz
csrrs x20, fflags, x0
froundnx.d f16, f18, dyn
csrrs x19, fflags, x0
fminm.s f18, f14, f16
csrrs x19, fflags, x0
mul x16, x18, x17
li x17, 501931569318221489
csrrs x18, mtval, x17
xori x20, x19, 1323
andi x14, x13, 690
sh1add x16, x16, x19
fleq.s x13, f20, f19
csrrs x18, fflags, x0
binvi x14, x16, 11
c.mv x17, x19
li x11, 2415919032
amoswap.w.rl x16, x20, (x11)
c.add x20, x20
sh3add x18, x14, x18
li x9, 2415919042
amomin.d.rl x13, x17, (x9)
rem x19, x20, x20
fclass.s x14, f19
csrrs x18, fflags, x0
sext.b x20, x16
fle.s x17, f17, f19
csrrs x17, fflags, x0
c.subw x14, x13
li x10, 2415919064
fld f16, 5(x10)
csrrs x14, fflags, x0
c.srli x15, 49
slt x18, x20, x19
li x8, 2415919033
fld f13, 6(x8)
csrrs x14, fflags, x0
fdiv.s f18, f14, f13, rne
csrrs x19, fflags, x0
sra x19, x20, x16
sext.h x18, x18
fmv.x.w x20, f13
csrrs x13, fflags, x0
fadd.s f16, f19, f17, rtz
csrrs x19, fflags, x0
bexti x20, x15, 32
fsgnjx.s f14, f15, f20
csrrs x15, fflags, x0
fmin.s f14, f13, f19
csrrs x16, fflags, x0
slti x18, x15, 1338
fcvt.s.wu f15, x14, rtz
csrrs x13, fflags, x0
fadd.d f19, f19, f13, rdn
csrrs x17, fflags, x0
fround.d f14, f18, rdn
csrrs x14, fflags, x0
fli.d f18, 2.0
csrrs x17, fflags, x0
fsqrt.d f19, f18, dyn
csrrs x17, fflags, x0
fmv.w.x f14, x14
csrrs x15, fflags, x0
fence.i
sraw x13, x14, x18
rem x17, x17, x14
fmul.d f16, f20, f20, rdn
csrrs x19, fflags, x0
fsgnjx.s f16, f14, f18
csrrs x13, fflags, x0
li x8, 2415919052
amoadd.w x16, x14, (x8)
fsub.s f19, f14, f20, dyn
csrrs x18, fflags, x0
add.uw x13, x17, x15
bexti x19, x15, 58
max x18, x20, x16
fminm.d f20, f18, f16
csrrs x16, fflags, x0
sh1add x16, x17, x18
sltiu x14, x20, 318
li x10, 2415919062
sd x19, 7(x10)
fmul.s f20, f20, f18, rdn
csrrs x14, fflags, x0
fsgnjn.d f16, f16, f16
csrrs x18, fflags, x0
divuw x14, x17, x19
li x8, 2415919040
amomin.d.aq x20, x19, (x8)
li x12, 2415919067
c.sd x14, 0(x12)
clz x18, x13
li x9, 2415919047
lhu x14, 4(x9)
li x10, 2415919038
amomax.d.rl x13, x18, (x10)
li x12, 2415919036
c.sw x14, 0(x12)
add.uw x17, x13, x15
fence.i
fmaxm.s f19, f17, f17
csrrs x15, fflags, x0
remuw x18, x16, x14
sh1add.uw x15, x17, x15
fdiv.d f17, f20, f13, rdn
csrrs x16, fflags, x0
fsgnjx.s f16, f18, f13
csrrs x13, fflags, x0
fcvt.l.d x15, f19, dyn
csrrs x15, fflags, x0
c.srai x13, 46
fround.s f13, f15, rtz
csrrs x13, fflags, x0
li x12, 2415919070
amoswap.d x13, x15, (x12)
li x11, 2415919038
amoswap.w x18, x15, (x11)
slt x17, x19, x13
flt.s x14, f16, f19
csrrs x15, fflags, x0
c.addw x15, x15
divw x18, x15, x20
fence.i
fnmadd.s f19, f19, f13, f15, rdn
csrrs x16, fflags, x0
fclass.d x16, f18
csrrs x14, fflags, x0
slti x13, x19, 1401
fminm.d f15, f17, f19
csrrs x17, fflags, x0
maxu x16, x14, x20
mulh x14, x14, x17
binvi x13, x14, 31
or x13, x18, x19
fmv.d.x f17, x18
csrrs x16, fflags, x0
li x10, 2415919042
amoadd.w.aqrl x16, x16, (x10)
fmul.d f14, f15, f13, rne
csrrs x16, fflags, x0
c.subw x13, x15
sllw x19, x13, x19
csrrwi x17, fcsr, 21
fcvt.s.wu f17, x15, rup
csrrs x13, fflags, x0
or x19, x20, x19
divu x14, x15, x16
clz x18, x15
fmadd.d f19, f13, f19, f15, rne
csrrs x14, fflags, x0
li x8, 2415919034
amoxor.d.rl x17, x17, (x8)
li x9, 2415919047
flw f15, 0(x9)
csrrs x17, fflags, x0
sll x20, x15, x17
li x8, 2415919060
amoadd.w.aqrl x13, x20, (x8)
li x12, 2415919039
c.lw x14, 4(x12)
c.ebreak
mulw x17, x15, x14
and x14, x14, x19
fsub.d f16, f20, f17, rtz
csrrs x13, fflags, x0
c.li x15, -2
fsqrt.d f14, f14, rdn
csrrs x13, fflags, x0
fence.tso
sll x14, x16, x20
li x2, 2415919058
c.swsp x16, 12(sp)
fence.i
li x12, 2415919038
amomaxu.d x15, x13, (x12)
fmsub.d f16, f15, f19, f19, rtz
csrrs x17, fflags, x0
li x9, 2415919054
lb x19, 12(x9)
fence.i
sh1add.uw x19, x16, x16
fclass.d x15, f15
csrrs x13, fflags, x0
li x8, 2415919034
amoand.d.rl x19, x17, (x8)
fltq.d x14, f13, f16
csrrs x17, fflags, x0
flt.d x17, f18, f18
csrrs x18, fflags, x0
fli.d f14, 0.75
csrrs x15, fflags, x0
fence.i
clz x13, x18
csrrwi x13, cycle, 30
sltiu x20, x13, -33
fclass.s x20, f17
csrrs x14, fflags, x0
fmul.d f15, f19, f14, rmm
csrrs x16, fflags, x0
li x2, 2415919060
c.ldsp x16, 8(sp)
fmsub.d f15, f14, f18, f19, dyn
csrrs x16, fflags, x0
li x9, 2415919065
amoadd.d.rl x14, x16, (x9)
li x2, 2415919048
c.sdsp x18, 8(sp)
c.mv x15, x17
ctz x16, x17
fnmadd.d f20, f13, f20, f18, dyn
csrrs x19, fflags, x0
bexti x15, x14, 37
c.xor x13, x13
c.and x14, x14
li x11, 2415919032
amominu.d.aq x18, x17, (x11)
li x12, 2415919037
sh x14, 0(x12)
slli.uw x15, x19, 43
subw x16, x13, x17
clzw x18, x20
binvi x13, x14, 33
li x12, 2415919042
c.ld x14, 0(x12)
srai x17, x15, 9
add.uw x15, x20, x18
c.lui x15, 0x5
c.nop
li x8, 2415919058
sd x16, 7(x8)
addi x13, x20, 1510
fcvt.s.wu f16, x15, rmm
csrrs x18, fflags, x0
fmv.w.x f17, x20
csrrs x19, fflags, x0
sllw x17, x16, x15
li x10, 2415919068
amoor.d x14, x13, (x10)
flt.s x20, f16, f17
csrrs x13, fflags, x0
c.andi x13, 2
li x11, 2415919072
sh x14, 3(x11)
fltq.d x15, f14, f17
csrrs x15, fflags, x0
srai x13, x20, 12
fmax.d f16, f19, f17
csrrs x18, fflags, x0
ctzw x17, x14
slti x17, x20, 448
fnmsub.s f18, f13, f20, f16, rmm
csrrs x14, fflags, x0
c.mv x16, x17
c.slli x14, 3
c.subw x15, x13
mulw x14, x15, x14
div x18, x19, x17
li x9, 2415919047
c.sw x15, 8(x9)
divu x18, x17, x18
bset x14, x17, x14
c.add x20, x20
fltq.s x16, f13, f13
csrrs x20, fflags, x0
cpopw x17, x15
fcvt.wu.d x15, f16, dyn
csrrs x13, fflags, x0
fltq.d x14, f13, f15
csrrs x14, fflags, x0
li x10, 2415919055
lb x15, 6(x10)
li x10, 2415919042
lw x16, 16(x10)
fmin.d f15, f16, f20
csrrs x18, fflags, x0
flt.d x20, f15, f20
csrrs x13, fflags, x0
fnmsub.d f14, f18, f13, f17, rmm
csrrs x17, fflags, x0
sltiu x13, x19, -1841
li x12, 2415919034
c.lw x13, 4(x12)
fcvt.lu.d x16, f13, rne
csrrs x18, fflags, x0
fmin.s f16, f16, f20
csrrs x18, fflags, x0
bseti x17, x19, 63
andi x14, x20, -209
fround.s f18, f20, dyn
csrrs x14, fflags, x0
fsgnj.s f19, f17, f19
csrrs x18, fflags, x0
sltu x19, x19, x14
fcvt.l.d x17, f20, rmm
csrrs x16, fflags, x0
sh2add x13, x18, x15
add.uw x13, x15, x18
li x2, 2415919037
c.swsp x14, 8(sp)
c.addi16sp sp, 16
c.ebreak
fadd.d f13, f16, f16, dyn
csrrs x19, fflags, x0
clzw x13, x14
fcvt.w.s x18, f15, rne
csrrs x15, fflags, x0
csrrsi x17, mscratch, 14
li x11, 2415919059
sd x18, 8(x11)
fcvt.s.d f15, f19, dyn
csrrs x18, fflags, x0
fmv.x.d x13, f20
csrrs x20, fflags, x0
remu x17, x16, x20
fleq.d x14, f18, f20
csrrs x16, fflags, x0
li x12, 2415919039
lhu x20, 4(x12)
add.uw x18, x13, x19
sext.h x20, x18
fcvt.s.d f15, f14, rmm
csrrs x13, fflags, x0
fnmadd.s f14, f15, f17, f18, rtz
csrrs x15, fflags, x0
add.uw x14, x15, x20
slli x14, x17, 7
fli.d f16, -1.0
csrrs x20, fflags, x0
bexti x16, x19, 3
fmadd.s f16, f14, f19, f16, rmm
csrrs x18, fflags, x0
fleq.d x14, f13, f20
csrrs x19, fflags, x0
sext.b x16, x18
slt x16, x19, x14
li x8, 2415919058
amoand.w x14, x17, (x8)
slti x20, x18, 832
fli.s f13, 8.0
csrrs x13, fflags, x0
c.addw x15, x13
fcvt.lu.d x19, f15, rmm
csrrs x14, fflags, x0
sh1add x14, x17, x13
srl x19, x17, x13
and x15, x13, x14
li x9, 2415919047
lbu x15, 1(x9)
orc.b x14, x15
subw x16, x19, x14
li x9, 2415919049
amoand.w.aq x14, x20, (x9)
fnmadd.d f13, f15, f19, f20, rne
csrrs x15, fflags, x0
fadd.s f17, f16, f16, rtz
csrrs x14, fflags, x0
fround.d f17, f17, rmm
csrrs x18, fflags, x0
addi x15, x14, -1025
fence.i
fmin.d f18, f16, f15
csrrs x15, fflags, x0
fence.tso
fclass.d x14, f16
csrrs x15, fflags, x0
froundnx.d f15, f19, rup
csrrs x14, fflags, x0
clz x13, x15
li x8, 2415919043
lh x16, 14(x8)
fround.d f14, f13, rne
csrrs x16, fflags, x0
csrrsi x13, time, 16
li x9, 2415919066
amomin.d.aq x17, x13, (x9)
fcvt.d.wu f18, x20
csrrs x14, fflags, x0
fsgnj.s f13, f14, f16
csrrs x17, fflags, x0
srlw x15, x18, x15
li x9, 2415919032
amoxor.d.aqrl x13, x14, (x9)
li x9, 2415919068
sh x20, 12(x9)
li x12, 2415919038
amoswap.d x14, x20, (x12)
fsgnjx.s f15, f18, f17
csrrs x17, fflags, x0
c.or x15, x15
orc.b x17, x19
fmin.s f16, f18, f15
csrrs x18, fflags, x0
minu x19, x16, x17
li x2, 2415919059
c.lwsp x13, 12(sp)
li x9, 2415919050
amominu.d.aq x19, x13, (x9)
li x8, 2415919032
amoadd.d.aqrl x13, x16, (x8)
fadd.s f16, f13, f14, dyn
csrrs x18, fflags, x0
sh3add.uw x13, x20, x20
li x2, 2415919048
c.lwsp x16, 8(sp)
fltq.d x17, f16, f19
csrrs x13, fflags, x0
fle.s x20, f15, f14
csrrs x13, fflags, x0
fsgnjx.d f18, f15, f14
csrrs x18, fflags, x0
sraw x17, x13, x14
fmadd.s f18, f16, f14, f14, dyn
csrrs x14, fflags, x0
remu x16, x16, x14
fence.i
sraiw x17, x17, 20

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