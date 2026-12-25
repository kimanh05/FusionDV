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
li x13, 0xc17a4e845950c26b
li x14, 0x89bcd51203aefbf1
li x15, 0xb88d1eb678fd427f
li x16, 0x6428a86fe7a88eae
li x17, 0xd0c073d9610f098b
li x18, 0x6bd6052c14e21d5e
li x19, 0xf88cf00538dc5b97
li x20, 0xe72af32afd89b0e4
li x8, 0x411b57813c52b09b
fmv.d.x f13, x8
li x8, 0x98ba813b2aa207db
fmv.d.x f14, x8
li x8, 0x3da4cad66923c3e6
fmv.d.x f15, x8
li x8, 0xab7502285c4e82f5
fmv.d.x f16, x8
li x8, 0xe1591b974f5955ed
fmv.d.x f17, x8
li x8, 0x78a0dff4cbec7ff8
fmv.d.x f18, x8
li x8, 0x4f87afb4fdab79bf
fmv.d.x f19, x8
li x8, 0xb907eb5bd9c1d304
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x18b2153111d66b97
sd x10, 0(x9)
li x10, 0x3d43a4674cfd9dab
sd x10, 8(x9)
li x10, 0xa9f689bbf16d1298
sd x10, 16(x9)
li x10, 0x3c9085a590903495
sd x10, 24(x9)
li x10, 0xa16912b7bd9b8d41
sd x10, 32(x9)
li x10, 0xa196ed522d962662
sd x10, 40(x9)
li x10, 0x436b1eb0e7121940
sd x10, 48(x9)
li x10, 0xf53d77868fb67070
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fminm.d f19, f15, f20
csrrs x20, fflags, x0
fsgnj.d f19, f16, f20
csrrs x20, fflags, x0
feq.s x15, f13, f18
csrrs x20, fflags, x0
sltiu x20, x13, -925
li x9, 2415919065
lh x17, 10(x9)
xor x20, x20, x18
c.sub x13, x15
fence iw, r
xor x15, x20, x14
and x15, x14, x18
c.xor x15, x13
c.nop
div x13, x19, x13
li x10, 2415919067
sd x14, 12(x10)
fsqrt.d f15, f14, dyn
csrrs x19, fflags, x0
fadd.s f14, f19, f13, dyn
csrrs x19, fflags, x0
fcvt.d.l f20, x18, dyn
csrrs x20, fflags, x0
fle.d x13, f14, f20
csrrs x15, fflags, x0
fclass.d x20, f13
csrrs x13, fflags, x0
c.lui x16, 0x17
fround.d f14, f13, rtz
csrrs x16, fflags, x0
li x10, 2415919057
amominu.w.aq x18, x20, (x10)
li x2, 2415919069
c.swsp x15, 4(sp)
froundnx.d f18, f17, rdn
csrrs x14, fflags, x0
c.srli x14, 3
fround.d f15, f18, rdn
csrrs x16, fflags, x0
c.andi x15, -9
li x11, 2415919034
flw f17, 13(x11)
csrrs x18, fflags, x0
maxu x19, x18, x16
c.mv x19, x16
c.addi16sp sp, 16
fmaxm.s f15, f13, f14
csrrs x18, fflags, x0
fnmadd.d f13, f18, f19, f20, dyn
csrrs x15, fflags, x0
sll x14, x18, x18
c.andi x15, -22
bext x17, x15, x13
add.uw x17, x13, x17
maxu x18, x14, x13
fcvt.wu.s x14, f13, dyn
csrrs x18, fflags, x0
fcvt.l.s x16, f15, dyn
csrrs x19, fflags, x0
slliw x14, x15, 23
remu x14, x13, x19
fminm.d f13, f17, f18
csrrs x18, fflags, x0
li x12, 2415919051
amominu.d.aqrl x17, x18, (x12)
fmsub.s f18, f19, f17, f19, dyn
csrrs x17, fflags, x0
fence ow, r
li x8, 2415919042
amominu.w.rl x19, x19, (x8)
li x11, 2415919069
fld f17, 15(x11)
csrrs x13, fflags, x0
fence.i
li x2, 2415919055
c.ldsp x18, 0(sp)
c.lui x13, 0x14
sh1add.uw x14, x17, x13
sltiu x13, x14, 443
bseti x14, x16, 13
c.subw x13, x13
fli.s f15, 1.0
csrrs x15, fflags, x0
froundnx.s f16, f20, dyn
csrrs x19, fflags, x0
fence.i
bseti x19, x17, 10
li x12, 2415919043
c.lw x14, 0(x12)
fltq.d x17, f13, f15
csrrs x14, fflags, x0
sh1add.uw x19, x16, x14
li x10, 2415919070
ld x15, 15(x10)
andi x13, x20, -1629
li x13, -3887260140643370091
csrrw x18, cycle, x13
add x16, x18, x18
bclr x13, x19, x18
flt.d x19, f16, f19
csrrs x14, fflags, x0
addiw x19, x18, 1162
fcvt.s.d f13, f20, dyn
csrrs x13, fflags, x0
xor x19, x19, x13
divu x18, x16, x13
fmul.s f13, f14, f15, rdn
csrrs x13, fflags, x0
binv x20, x19, x18
fmadd.s f17, f16, f17, f17, dyn
csrrs x15, fflags, x0
cpopw x13, x15
li x8, 2415919036
lw x18, 12(x8)
fli.s f19, 0x1.0p-7
csrrs x14, fflags, x0
fdiv.s f18, f16, f16, dyn
csrrs x13, fflags, x0
li x8, 2415919048
c.ld x15, 0(x8)
sh3add.uw x13, x17, x14
fcvt.wu.s x17, f18, rne
csrrs x17, fflags, x0
li x9, 2415919065
lhu x15, 12(x9)
fcvt.lu.s x19, f20, rne
csrrs x17, fflags, x0
li x8, 2415919035
fsw f16, 15(x8)
csrrs x14, fflags, x0
fcvtmod.w.d x16, f17, rtz
csrrs x14, fflags, x0
feq.d x17, f14, f17
csrrs x18, fflags, x0
c.sub x14, x14
fcvt.l.s x13, f20, rmm
csrrs x18, fflags, x0
li x8, 2415919032
c.lw x13, 12(x8)
ctz x15, x20
binv x19, x17, x19
fadd.d f16, f19, f17, dyn
csrrs x20, fflags, x0
fmul.s f14, f20, f13, rtz
csrrs x20, fflags, x0
sh3add x17, x18, x20
sext.h x14, x13
c.lui x17, 0xffff6
fcvt.d.s f17, f20
csrrs x14, fflags, x0
sub x19, x15, x16
fence.i
li x9, 2415919061
amominu.w.aqrl x20, x14, (x9)
c.addiw x17, -29
sext.b x19, x13
fcvt.s.w f17, x20, dyn
csrrs x19, fflags, x0
fmax.d f17, f19, f14
csrrs x19, fflags, x0
sh3add x20, x20, x17
slt x15, x19, x18
rem x17, x13, x20
mulw x13, x19, x15
li x10, 2415919069
amoxor.w x18, x15, (x10)
orc.b x16, x19
li x12, 2415919054
lb x18, 5(x12)
div x15, x13, x19
xor x15, x17, x15
srliw x20, x13, 15
li x12, 2415919059
c.sd x15, 16(x12)
fsgnjn.s f13, f20, f16
csrrs x13, fflags, x0
li x8, 2415919038
lw x18, 14(x8)
fclass.d x18, f16
csrrs x17, fflags, x0
li x11, 2415919067
amomaxu.w x14, x16, (x11)
c.addi x20, -5
bset x16, x14, x13
divuw x18, x16, x19
xori x20, x16, 272
fence.i
sub x14, x13, x16
fence.i
li x8, 2415919050
amoxor.d x20, x14, (x8)
li x2, 2415919063
c.swsp x19, 0(sp)
li x8, 2415919047
amomax.w.rl x17, x17, (x8)
zext.h x17, x20
fcvt.d.l f13, x20, dyn
csrrs x19, fflags, x0
li x8, 2415919042
amoxor.w.rl x19, x18, (x8)
addi x16, x15, -381
fclass.s x14, f13
csrrs x16, fflags, x0
c.addi x19, -24
mulhu x19, x14, x20
fminm.s f20, f19, f20
csrrs x16, fflags, x0
fence.i
zext.h x13, x14
fsqrt.s f14, f20, dyn
csrrs x16, fflags, x0
fclass.s x14, f14
csrrs x18, fflags, x0
fclass.s x15, f17
csrrs x15, fflags, x0
fence.i
li x12, 2415919050
amomin.d x20, x15, (x12)
li x12, 2415919055
lhu x20, 10(x12)
fence.i
fcvt.d.s f19, f13
csrrs x19, fflags, x0
fcvt.s.w f14, x19, rtz
csrrs x20, fflags, x0
li x2, 2415919038
c.sdsp x20, 0(sp)
sltu x18, x14, x20
fmin.d f15, f13, f16
csrrs x13, fflags, x0
minu x20, x17, x13
li x11, 2415919039
amoswap.d.rl x15, x15, (x11)
c.srli x15, 39
min x16, x15, x18
fcvt.wu.d x16, f15, rup
csrrs x15, fflags, x0
li x9, 2415919037
amoadd.w x15, x20, (x9)
sh1add.uw x13, x14, x19
fence rw, or
fli.d f20, 0x1.0p-3
csrrs x18, fflags, x0
li x11, 2415919041
lw x19, 13(x11)
sh2add x19, x16, x17
fmin.d f19, f20, f15
csrrs x18, fflags, x0
li x2, 2415919069
c.swsp x14, 16(sp)
sllw x17, x17, x13
li x9, 2415919057
fsd f13, 10(x9)
csrrs x18, fflags, x0
sra x19, x17, x18
bset x15, x19, x19
li x12, 2415919052
lh x20, 5(x12)
addiw x18, x16, -21
c.srli x14, 30
remu x19, x18, x13
li x9, 2415919035
amoswap.d.aq x17, x16, (x9)
c.sub x15, x15
addi x15, x16, -869
c.addi x18, 16
li x10, 2415919056
fsw f13, 0(x10)
csrrs x18, fflags, x0
c.lui x17, 0xfffe5
fmadd.d f17, f13, f20, f19, rdn
csrrs x19, fflags, x0
fle.d x20, f17, f16
csrrs x20, fflags, x0
flt.s x17, f19, f14
csrrs x20, fflags, x0
fcvt.d.l f20, x15, rtz
csrrs x18, fflags, x0
c.addi16sp sp, 16
fcvt.d.wu f18, x19
csrrs x15, fflags, x0
fmadd.s f18, f14, f13, f15, rtz
csrrs x14, fflags, x0
mul x16, x14, x17
c.addw x13, x14
fsgnj.s f20, f16, f17
csrrs x15, fflags, x0
c.mv x17, x19
fmaxm.s f13, f14, f19
csrrs x13, fflags, x0
fmaxm.s f14, f18, f15
csrrs x20, fflags, x0
mul x14, x20, x20
maxu x14, x20, x14
clz x17, x14
srl x20, x16, x16
fsqrt.d f17, f17, dyn
csrrs x13, fflags, x0
bexti x20, x16, 38
fmsub.s f20, f19, f18, f20, rup
csrrs x17, fflags, x0
fmaxm.d f19, f15, f20
csrrs x15, fflags, x0
fmin.d f15, f18, f17
csrrs x18, fflags, x0
maxu x20, x18, x18
li x12, 2415919055
lwu x13, 16(x12)
fli.d f18, 0x1.0p-8
csrrs x15, fflags, x0
li x8, 2415919055
sd x19, 2(x8)
li x12, 2415919062
lhu x15, 12(x12)
subw x17, x17, x16
c.mv x17, x14
fsgnj.d f20, f19, f13
csrrs x15, fflags, x0
fmv.w.x f13, x16
csrrs x15, fflags, x0
sh2add.uw x14, x13, x14
fence irw, r
li x11, 2415919056
amoadd.w.aq x18, x17, (x11)
c.slli x16, 5
li x9, 2415919071
lhu x18, 15(x9)
sh3add x20, x15, x16
fround.d f15, f20, rtz
csrrs x17, fflags, x0
max x15, x19, x20
fsub.s f15, f15, f18, dyn
csrrs x15, fflags, x0
li x12, 2415919036
amomaxu.w x15, x13, (x12)
mulhsu x17, x19, x19
srlw x18, x19, x19
li x10, 2415919048
amoxor.w x20, x14, (x10)
fmaxm.d f17, f19, f18
csrrs x14, fflags, x0
mulw x16, x13, x14
sra x18, x14, x18
fence.i
c.andi x13, 10
fmin.d f16, f16, f14
csrrs x17, fflags, x0
fmadd.d f13, f19, f14, f20, dyn
csrrs x18, fflags, x0
slli.uw x19, x16, 29
slli x20, x17, 13
minu x20, x20, x14
feq.s x16, f13, f15
csrrs x18, fflags, x0
flt.d x17, f14, f20
csrrs x18, fflags, x0
min x16, x19, x17
divw x17, x14, x17
fleq.s x15, f17, f18
csrrs x19, fflags, x0
fcvt.s.d f18, f20, rdn
csrrs x20, fflags, x0
addiw x16, x15, 163
sh1add.uw x15, x19, x13
fmin.d f20, f16, f19
csrrs x16, fflags, x0
li x8, 2415919033
lhu x16, 9(x8)
fmv.x.d x16, f20
csrrs x18, fflags, x0
addw x20, x16, x18
fround.d f13, f19, dyn
csrrs x16, fflags, x0
fsgnjn.s f17, f17, f16
csrrs x15, fflags, x0
cpopw x17, x19
add x20, x18, x20
fminm.d f14, f16, f14
csrrs x13, fflags, x0
sltu x15, x18, x19
li x2, 2415919069
c.ldsp x15, 8(sp)
fmaxm.d f17, f13, f20
csrrs x20, fflags, x0
li x19, -4471257088511410984
csrrs x16, dpc, x19
li x2, 2415919050
c.ldsp x19, 0(sp)
fence iorw, iow
fcvt.s.l f14, x19, rne
csrrs x20, fflags, x0
rem x14, x17, x17
slti x16, x20, -1358
sh2add x16, x14, x18
div x17, x15, x16
fnmadd.d f17, f19, f14, f16, dyn
csrrs x18, fflags, x0
fmul.d f17, f14, f20, rtz
csrrs x15, fflags, x0
fmul.s f20, f15, f16, dyn
csrrs x13, fflags, x0
bset x15, x16, x19
fcvt.s.lu f17, x15, rne
csrrs x17, fflags, x0
feq.s x18, f17, f18
csrrs x18, fflags, x0
maxu x19, x16, x16
fcvt.d.s f20, f16
csrrs x19, fflags, x0
orc.b x17, x14
srl x20, x20, x18
li x9, 2415919038
flw f17, 16(x9)
csrrs x20, fflags, x0
sh2add.uw x16, x14, x16
fence.i
li x12, 2415919050
flw f14, 6(x12)
csrrs x16, fflags, x0
c.ebreak
li x12, 2415919050
sw x20, 9(x12)
clz x19, x19
addiw x20, x13, 888
fcvt.d.w f17, x15
csrrs x16, fflags, x0
li x8, 2415919052
amoadd.d x16, x13, (x8)
sllw x17, x19, x15
li x12, 2415919037
fld f18, 4(x12)
csrrs x20, fflags, x0
c.slli x17, 47
li x10, 2415919066
sd x15, 10(x10)
c.li x14, 29
li x12, 2415919059
fsd f17, 5(x12)
csrrs x17, fflags, x0
li x10, 2415919061
lb x19, 14(x10)
li x10, 2415919053
fld f16, 16(x10)
csrrs x20, fflags, x0
fli.s f15, 0.4375
csrrs x17, fflags, x0
srai x18, x19, 38
li x11, 2415919065
amoand.d.rl x16, x19, (x11)
li x9, 2415919056
amoxor.d.rl x13, x15, (x9)
li x11, 2415919064
sh x15, 11(x11)
li x9, 2415919041
fsw f13, 12(x9)
csrrs x19, fflags, x0
fsgnjx.d f15, f16, f16
csrrs x15, fflags, x0
li x8, 2415919035
amoswap.w.rl x17, x19, (x8)
fence.i
fmin.d f17, f15, f18
csrrs x16, fflags, x0
bclr x19, x19, x15
bexti x20, x13, 44
li x12, 2415919036
amominu.w x15, x18, (x12)
sext.b x15, x17
sub x14, x19, x15
sh2add.uw x15, x14, x14
li x11, 2415919040
amomax.w.aq x13, x18, (x11)
ctzw x16, x16
li x9, 2415919060
amoadd.w.rl x20, x20, (x9)
flt.s x20, f17, f17
csrrs x16, fflags, x0
c.nop
maxu x17, x18, x14
clzw x13, x15
fcvt.d.s f16, f15
csrrs x17, fflags, x0
bset x16, x16, x20
froundnx.d f14, f18, rup
csrrs x20, fflags, x0
bext x16, x19, x20
fsgnjx.s f15, f20, f16
csrrs x19, fflags, x0
fleq.s x14, f19, f20
csrrs x15, fflags, x0
c.nop
li x10, 2415919067
amoadd.w.aqrl x13, x20, (x10)
subw x16, x14, x20
fsgnjn.d f16, f19, f16
csrrs x15, fflags, x0
fcvt.wu.s x14, f15, rne
csrrs x20, fflags, x0
fcvt.l.s x20, f13, dyn
csrrs x20, fflags, x0
li x8, 2415919068
amominu.d.rl x16, x15, (x8)
fclass.s x16, f16
csrrs x19, fflags, x0
fnmsub.s f17, f13, f15, f15, rne
csrrs x18, fflags, x0
fcvt.l.d x14, f14, dyn
csrrs x16, fflags, x0
sh2add x17, x20, x16
fence.i
clzw x18, x14
fcvt.d.lu f13, x14, dyn
csrrs x16, fflags, x0
li x11, 2415919060
lbu x16, 7(x11)
slli.uw x14, x14, 42
mulhsu x18, x13, x19
li x10, 2415919049
flw f15, 3(x10)
csrrs x19, fflags, x0
flt.d x15, f13, f17
csrrs x20, fflags, x0
fnmadd.s f19, f17, f19, f17, rdn
csrrs x20, fflags, x0
li x10, 2415919068
amoadd.w x17, x13, (x10)
fcvt.s.wu f16, x20, rmm
csrrs x14, fflags, x0
fround.d f17, f20, rup
csrrs x14, fflags, x0
bset x19, x20, x17
fence.i
or x19, x14, x20
sh1add.uw x15, x14, x14
fleq.d x16, f17, f16
csrrs x20, fflags, x0
li x2, 2415919047
c.sdsp x19, 8(sp)
fsub.d f15, f16, f19, dyn
csrrs x17, fflags, x0
mulw x15, x20, x17
remu x19, x13, x14
fcvt.d.s f19, f19
csrrs x18, fflags, x0
div x14, x14, x14
mul x16, x18, x20
c.andi x13, -3
li x8, 2415919034
amoor.d.aqrl x15, x15, (x8)
li x11, 2415919072
amoswap.d.rl x20, x13, (x11)
li x8, 2415919049
amominu.w.rl x13, x20, (x8)
li x8, 2415919048
c.sw x13, 12(x8)
fmul.s f17, f14, f13, dyn
csrrs x17, fflags, x0
fsgnjn.s f15, f16, f15
csrrs x15, fflags, x0
fmax.d f19, f20, f14
csrrs x14, fflags, x0
sll x16, x18, x19
li x11, 2415919072
fsd f14, 7(x11)
csrrs x20, fflags, x0
cpopw x17, x16
fmadd.d f16, f16, f17, f20, rtz
csrrs x18, fflags, x0
clz x17, x14
fadd.s f17, f20, f13, rne
csrrs x14, fflags, x0
c.add x14, x15
c.xor x14, x13
li x10, 2415919044
amoand.d.rl x18, x13, (x10)
froundnx.d f15, f19, rdn
csrrs x16, fflags, x0
max x19, x13, x19
fle.d x14, f19, f13
csrrs x15, fflags, x0
c.srli x15, 44
fcvt.s.w f18, x17, dyn
csrrs x18, fflags, x0
fcvt.lu.d x14, f20, rtz
csrrs x20, fflags, x0
c.addw x15, x15
mulhsu x17, x18, x19
c.andi x15, 10
max x18, x13, x13
fmv.w.x f16, x15
csrrs x19, fflags, x0
fmax.d f15, f15, f19
csrrs x18, fflags, x0
flt.d x14, f17, f13
csrrs x19, fflags, x0
fcvt.s.d f19, f13, rdn
csrrs x15, fflags, x0
div x14, x16, x16
fence.i
rem x18, x19, x18
sra x14, x13, x18
li x12, 2415919044
amoswap.d.aq x16, x16, (x12)
slt x13, x20, x19
c.subw x14, x14
bclr x19, x13, x18
fleq.d x14, f14, f18
csrrs x16, fflags, x0
min x19, x19, x20
fence iw, ir
c.sub x13, x13
li x9, 2415919068
lhu x19, 13(x9)
lui x19, 385024
li x8, 2415919048
amoadd.w x13, x16, (x8)
srli x20, x19, 44
li x10, 2415919068
amoor.d.aqrl x18, x20, (x10)
fsqrt.s f18, f16, rne
csrrs x14, fflags, x0
fli.s f20, 0.75
csrrs x19, fflags, x0
fround.d f20, f14, rtz
csrrs x19, fflags, x0
fmadd.d f14, f13, f17, f19, rmm
csrrs x20, fflags, x0
sh2add x14, x13, x17
fcvt.wu.s x16, f20, rne
csrrs x20, fflags, x0
sh2add x15, x19, x19
remuw x14, x15, x18
add x20, x16, x17
orc.b x15, x15
fsqrt.s f15, f14, dyn
csrrs x20, fflags, x0
li x12, 2415919051
amoxor.w.aqrl x17, x17, (x12)
srlw x16, x17, x17
li x11, 2415919065
lh x19, 5(x11)
fadd.s f16, f17, f13, rne
csrrs x20, fflags, x0
fmax.s f20, f15, f19
csrrs x20, fflags, x0
c.add x16, x15
divuw x20, x14, x16
li x8, 2415919039
lbu x19, 2(x8)
li x8, 2415919037
amoxor.w.rl x14, x18, (x8)
fence orw, ow
fmv.x.d x14, f16
csrrs x15, fflags, x0
c.and x14, x15
fcvt.s.wu f13, x14, rmm
csrrs x18, fflags, x0
divu x14, x16, x16
feq.s x19, f15, f17
csrrs x16, fflags, x0
fle.s x19, f17, f14
csrrs x18, fflags, x0
ori x20, x14, 1820
li x12, 2415919041
c.sw x13, 16(x12)
c.nop
fsgnjn.s f19, f14, f18
csrrs x15, fflags, x0
sltiu x19, x17, -1849
li x9, 2415919046
lb x15, 11(x9)
fence.i
fcvt.lu.d x18, f17, rtz
csrrs x15, fflags, x0
sltiu x20, x15, -244
fsqrt.s f19, f13, rup
csrrs x16, fflags, x0
sltu x20, x14, x19
fli.s f20, 0.625
csrrs x13, fflags, x0
min x17, x18, x18
fcvt.d.lu f16, x13, rdn
csrrs x16, fflags, x0
feq.d x15, f17, f15
csrrs x18, fflags, x0
slti x18, x13, 1259
c.addi16sp sp, 16
c.li x18, 20
li x8, 2415919060
c.sd x13, 8(x8)
sltu x16, x15, x16
fcvt.l.s x15, f18, rtz
csrrs x15, fflags, x0
feq.s x19, f17, f18
csrrs x15, fflags, x0
c.srai x14, 62
li x9, 2415919043
c.lw x15, 16(x9)
sltiu x16, x14, 1525
csrrci x18, dpc, 16
srl x13, x14, x19
sra x16, x16, x16
fcvt.l.s x18, f17, dyn
csrrs x17, fflags, x0
slli x14, x13, 11
divw x13, x20, x15
fcvt.s.d f16, f15, dyn
csrrs x13, fflags, x0
fadd.s f14, f19, f16, rup
csrrs x16, fflags, x0
andi x18, x20, -49
fnmadd.s f20, f14, f16, f20, rne
csrrs x19, fflags, x0
li x9, 2415919049
amoand.w x14, x13, (x9)
li x8, 2415919056
amoxor.d.aq x14, x19, (x8)
div x17, x14, x16
froundnx.d f14, f18, rmm
csrrs x18, fflags, x0
li x9, 2415919060
amominu.d x16, x13, (x9)
slliw x20, x14, 5
fli.d f15, 2.5
csrrs x20, fflags, x0
slliw x18, x18, 21
fcvt.w.s x16, f14, dyn
csrrs x17, fflags, x0
fmul.s f15, f13, f13, rmm
csrrs x16, fflags, x0
addiw x19, x13, -1598
li x11, 2415919052
amoxor.d.aqrl x20, x17, (x11)
li x11, 2415919055
lh x15, 7(x11)
slti x17, x18, -1872
li x10, 2415919040
amomax.w.aqrl x17, x17, (x10)
fence.tso
sllw x17, x19, x20
fmsub.d f13, f16, f14, f13, rmm
csrrs x20, fflags, x0
slli x14, x17, 14
froundnx.d f20, f19, rne
csrrs x19, fflags, x0
fsqrt.s f17, f20, dyn
csrrs x20, fflags, x0
li x8, 2415919044
amoxor.w.aq x13, x17, (x8)
fcvt.w.s x16, f15, rup
csrrs x16, fflags, x0
remuw x13, x15, x14
flt.s x16, f16, f20
csrrs x15, fflags, x0
remw x15, x13, x15
li x11, 2415919035
amomaxu.w x20, x18, (x11)
fmin.d f20, f13, f14
csrrs x14, fflags, x0
sltiu x14, x15, 387
fence.i
sraw x19, x16, x19
sraw x20, x19, x20
sh2add x14, x19, x13
orc.b x20, x15
ctz x16, x13
fence iorw, iw
c.srli x13, 33
slliw x18, x18, 0
li x10, 2415919051
amoadd.w x16, x18, (x10)
xor x20, x17, x17
ctz x16, x17
binv x20, x20, x16
fmax.s f18, f13, f13
csrrs x13, fflags, x0
fdiv.s f15, f14, f15, rup
csrrs x15, fflags, x0
fence.i
fcvt.d.w f16, x14
csrrs x16, fflags, x0
li x9, 2415919055
c.lw x15, 8(x9)
li x8, 2415919050
amomax.w.aqrl x13, x14, (x8)
sh2add x14, x17, x16
slli x14, x14, 8
fmul.s f13, f15, f14, dyn
csrrs x17, fflags, x0
c.or x13, x14
c.li x16, -17
sraiw x16, x19, 11
li x17, 6985119591488853328
csrrw x19, dpc, x17
sraiw x18, x17, 20
li x2, 2415919060
c.ldsp x13, 8(sp)
flt.s x18, f18, f18
csrrs x15, fflags, x0
fence.i
fmin.s f17, f16, f16
csrrs x16, fflags, x0
cpop x14, x18
fcvtmod.w.d x16, f17, rtz
csrrs x20, fflags, x0
addw x14, x14, x13
andi x14, x13, 940
li x12, 2415919065
sd x15, 1(x12)
fltq.s x13, f18, f15
csrrs x15, fflags, x0
fcvt.d.lu f16, x19, dyn
csrrs x14, fflags, x0
fcvt.w.s x19, f20, rne
csrrs x15, fflags, x0
mulhsu x15, x16, x17
fcvt.d.l f15, x14, rmm
csrrs x13, fflags, x0
fli.s f17, 1.0
csrrs x13, fflags, x0
fmin.d f16, f13, f16
csrrs x13, fflags, x0
srai x16, x17, 14
fmadd.s f20, f20, f13, f20, rne
csrrs x16, fflags, x0
c.srai x15, 41
divuw x15, x14, x15
froundnx.d f13, f18, rdn
csrrs x17, fflags, x0
li x11, 2415919051
amoxor.d.aqrl x20, x19, (x11)
li x12, 2415919065
amoswap.w x19, x18, (x12)
flt.s x16, f13, f15
csrrs x14, fflags, x0
fcvt.w.d x18, f18, dyn
csrrs x13, fflags, x0
fence.i
fence.i
bext x13, x18, x18
fsgnjn.d f19, f19, f15
csrrs x15, fflags, x0
fcvt.lu.d x14, f18, rmm
csrrs x19, fflags, x0
fli.s f15, 1.25
csrrs x14, fflags, x0
xor x18, x20, x18
c.or x13, x15
sraiw x14, x15, 28
csrrsi x17, dscratch0, 25
fence.tso
divu x20, x17, x14
c.addiw x15, 0
c.or x14, x13
li x11, 2415919033
lw x20, 13(x11)
sh3add.uw x17, x19, x18
fcvtmod.w.d x15, f18, rtz
csrrs x16, fflags, x0
li x12, 2415919058
fsd f19, 7(x12)
csrrs x13, fflags, x0
fmv.w.x f17, x16
csrrs x17, fflags, x0
fmaxm.d f19, f20, f20
csrrs x18, fflags, x0
c.or x15, x13
div x16, x16, x15
li x8, 2415919039
amominu.d.aq x13, x14, (x8)
cpop x19, x19
sext.h x17, x16
fminm.d f14, f15, f16
csrrs x13, fflags, x0
fminm.d f13, f13, f13
csrrs x15, fflags, x0
c.addi x20, -31
li x15, 6110219196471854308
csrrc x14, dpc, x15
ctzw x13, x14
fltq.d x14, f13, f16
csrrs x16, fflags, x0
divuw x14, x14, x20
fcvt.s.w f14, x20, rmm
csrrs x18, fflags, x0
c.addw x14, x15
fsqrt.s f18, f20, dyn
csrrs x14, fflags, x0
li x11, 2415919034
amoxor.d.aqrl x16, x19, (x11)
fnmadd.s f20, f18, f20, f19, rmm
csrrs x15, fflags, x0
bclri x14, x19, 60
c.srai x13, 39
sltiu x19, x19, 593
li x12, 2415919054
amoand.d x16, x17, (x12)
bclri x17, x20, 39
ori x20, x15, 298
li x10, 2415919071
lb x15, 9(x10)
li x8, 2415919032
amomin.w.aqrl x14, x13, (x8)
fcvt.s.lu f20, x20, dyn
csrrs x19, fflags, x0
srli x16, x20, 44
mulhu x15, x15, x14
ctzw x15, x18
div x16, x13, x18
fcvt.d.lu f18, x20, rne
csrrs x14, fflags, x0
sh2add.uw x17, x14, x17
fltq.s x14, f17, f16
csrrs x19, fflags, x0
c.subw x14, x13
fsgnjn.s f14, f17, f20
csrrs x20, fflags, x0
li x9, 2415919037
lbu x19, 2(x9)
c.srli x15, 29
bext x16, x14, x17
fleq.d x13, f16, f14
csrrs x20, fflags, x0
rem x13, x13, x13
bclri x17, x18, 9
fcvt.wu.d x18, f17, dyn
csrrs x19, fflags, x0
fclass.d x19, f17
csrrs x20, fflags, x0
fsgnjx.d f17, f16, f17
csrrs x20, fflags, x0
fcvt.d.lu f16, x20, rdn
csrrs x13, fflags, x0
fcvt.d.s f14, f18
csrrs x17, fflags, x0
c.addi x13, -8
bseti x13, x15, 56
fround.d f13, f17, rmm
csrrs x20, fflags, x0
fdiv.s f18, f19, f19, dyn
csrrs x18, fflags, x0
fnmadd.s f16, f17, f18, f16, dyn
csrrs x14, fflags, x0
fcvt.d.l f19, x15, rne
csrrs x19, fflags, x0
srliw x13, x14, 29
li x9, 2415919055
amoswap.d.aqrl x15, x13, (x9)
c.lui x13, 0x8
fmax.s f18, f15, f14
csrrs x14, fflags, x0
li x11, 2415919040
ld x17, 5(x11)
fadd.s f15, f14, f14, dyn
csrrs x16, fflags, x0
fcvt.wu.d x15, f14, dyn
csrrs x15, fflags, x0
fmadd.d f16, f20, f14, f15, rdn
csrrs x13, fflags, x0
c.or x15, x15
li x10, 2415919041
lw x20, 13(x10)
sltu x14, x15, x20
fmsub.s f13, f20, f18, f16, dyn
csrrs x18, fflags, x0
li x8, 2415919048
amomaxu.w x18, x14, (x8)
li x11, 2415919045
amoswap.w.aqrl x13, x18, (x11)
max x20, x18, x14
li x19, -8860709294623292017
csrrc x17, instret, x19
fclass.d x13, f16
csrrs x17, fflags, x0
li x10, 2415919044
amoxor.d x15, x19, (x10)
fnmsub.d f18, f16, f16, f20, dyn
csrrs x15, fflags, x0
fsqrt.s f17, f18, rne
csrrs x19, fflags, x0
li x10, 2415919049
c.sd x15, 16(x10)
slt x19, x15, x14
sll x16, x13, x15
andi x17, x14, -480
c.slli x20, 51
c.srai x14, 40
fcvt.wu.s x19, f18, rtz
csrrs x20, fflags, x0
srlw x18, x15, x18
bexti x17, x20, 3
or x13, x17, x14
lui x14, 675840
fleq.s x20, f20, f18
csrrs x19, fflags, x0
fcvt.l.d x20, f14, rup
csrrs x19, fflags, x0
fclass.d x17, f18
csrrs x18, fflags, x0
fcvt.s.w f14, x14, rne
csrrs x15, fflags, x0
li x2, 2415919039
c.ldsp x20, 16(sp)
fcvt.l.d x18, f19, rmm
csrrs x16, fflags, x0
fadd.s f16, f17, f13, rmm
csrrs x13, fflags, x0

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