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
li x13, 0x1958bafd36c4eee6
li x14, 0xea6f68f66b4eb234
li x15, 0x5156b71a813dc17e
li x16, 0x76633595ce8ff5d4
li x17, 0xa6772759c4d3ae18
li x18, 0xc2066c02c02330d
li x19, 0x7f4e7c151e39f09f
li x20, 0x300c86fef927ac51
li x8, 0x4fead37690115315
fmv.d.x f13, x8
li x8, 0xa7279e8aae872671
fmv.d.x f14, x8
li x8, 0x529e239965c68ab9
fmv.d.x f15, x8
li x8, 0xeedf1fc501e6f78d
fmv.d.x f16, x8
li x8, 0xa47ce11a362e8efd
fmv.d.x f17, x8
li x8, 0x5dd6a4d2551bbb48
fmv.d.x f18, x8
li x8, 0x16642bd1002213a4
fmv.d.x f19, x8
li x8, 0x7d1b3833152efebc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa2a9872cc14011e3
sd x10, 0(x9)
li x10, 0x2e69473678e48d98
sd x10, 8(x9)
li x10, 0x47422918d6b4d26b
sd x10, 16(x9)
li x10, 0x11912d6393c938c6
sd x10, 24(x9)
li x10, 0x3c53c8ccc9d04380
sd x10, 32(x9)
li x10, 0x8fcfea06a25a04e6
sd x10, 40(x9)
li x10, 0x9fa30fc7af46a0d9
sd x10, 48(x9)
li x10, 0x6ccc3d341af14ae9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
bset x17, x15, x20
div x13, x15, x18
remuw x18, x20, x16
fmv.x.d x19, f13
csrrs x20, fflags, x0
fsgnj.s f18, f18, f16
csrrs x18, fflags, x0
li x10, 2415919032
sd x14, 3(x10)
fmadd.s f15, f16, f20, f13, rtz
csrrs x15, fflags, x0
li x8, 2415919064
lw x18, 8(x8)
li x8, 2415919061
amomaxu.d x16, x20, (x8)
sh2add x15, x17, x15
sh2add.uw x18, x15, x20
sh2add x18, x18, x20
fmaxm.d f17, f15, f20
csrrs x19, fflags, x0
fleq.d x14, f15, f18
csrrs x13, fflags, x0
divu x18, x16, x16
fsgnjn.s f18, f17, f15
csrrs x19, fflags, x0
fltq.s x19, f18, f18
csrrs x13, fflags, x0
sh3add x14, x14, x20
fround.s f13, f19, dyn
csrrs x14, fflags, x0
li x10, 2415919049
amoadd.d.aqrl x15, x14, (x10)
c.li x19, -30
fnmadd.s f15, f17, f13, f18, rdn
csrrs x14, fflags, x0
xori x16, x16, 693
bclr x17, x19, x18
c.addiw x18, 13
fmsub.d f18, f13, f20, f16, rtz
csrrs x17, fflags, x0
fleq.d x19, f17, f13
csrrs x16, fflags, x0
li x9, 2415919072
c.sw x14, 4(x9)
fsgnjn.s f19, f20, f17
csrrs x17, fflags, x0
fadd.d f15, f15, f20, rne
csrrs x16, fflags, x0
remuw x17, x18, x16
fcvtmod.w.d x14, f17, rtz
csrrs x14, fflags, x0
li x10, 2415919046
lb x18, 15(x10)
xori x20, x18, -1148
addiw x18, x19, 294
xori x17, x17, 1667
c.subw x13, x14
fcvt.l.d x20, f16, rne
csrrs x13, fflags, x0
fence io, ir
fcvt.d.lu f15, x17, rtz
csrrs x16, fflags, x0
remw x14, x19, x17
fence.i
max x18, x18, x15
mulhsu x17, x17, x14
fence.i
csrrwi x15, frm, 14
fmv.x.d x20, f20
csrrs x14, fflags, x0
fence.i
min x15, x16, x14
c.nop
c.add x20, x13
and x13, x17, x16
li x9, 2415919044
sb x19, 0(x9)
li x12, 2415919044
amoswap.d.aqrl x18, x16, (x12)
fence ow, io
fcvt.s.lu f15, x13, rtz
csrrs x18, fflags, x0
fence.i
sub x20, x17, x20
sh3add.uw x19, x18, x19
fnmsub.d f16, f19, f14, f13, dyn
csrrs x15, fflags, x0
fminm.s f20, f13, f19
csrrs x17, fflags, x0
c.lui x13, 0xffff0
fcvt.d.s f16, f13
csrrs x20, fflags, x0
slli x18, x18, 27
fdiv.d f16, f13, f13, rtz
csrrs x17, fflags, x0
c.add x13, x18
c.srli x15, 40
fmul.s f13, f18, f18, rdn
csrrs x17, fflags, x0
fclass.s x16, f15
csrrs x13, fflags, x0
fmaxm.s f13, f13, f13
csrrs x20, fflags, x0
subw x17, x14, x13
fmv.x.d x19, f18
csrrs x20, fflags, x0
fsqrt.s f19, f15, dyn
csrrs x18, fflags, x0
li x10, 2415919034
lb x20, 14(x10)
fdiv.s f17, f20, f19, rmm
csrrs x14, fflags, x0
li x9, 2415919050
amoand.w.rl x16, x19, (x9)
c.slli x14, 53
c.addi x18, 11
fcvt.l.d x16, f19, dyn
csrrs x20, fflags, x0
mulh x18, x20, x18
li x12, 2415919052
lh x16, 0(x12)
sltu x14, x15, x17
fmadd.s f18, f18, f16, f13, dyn
csrrs x18, fflags, x0
add x19, x19, x13
sra x17, x15, x14
fcvt.d.l f16, x13, dyn
csrrs x20, fflags, x0
fmaxm.d f17, f15, f16
csrrs x16, fflags, x0
fsqrt.d f15, f13, dyn
csrrs x19, fflags, x0
fmsub.d f13, f19, f14, f20, rup
csrrs x14, fflags, x0
xori x18, x20, -782
fmv.d.x f17, x18
csrrs x14, fflags, x0
fsgnjx.d f16, f17, f13
csrrs x20, fflags, x0
c.and x13, x13
fltq.d x18, f16, f16
csrrs x20, fflags, x0
li x11, 2415919062
amominu.d.rl x15, x19, (x11)
c.ebreak
fdiv.s f19, f16, f16, dyn
csrrs x20, fflags, x0
ctz x15, x13
fcvt.l.d x20, f20, dyn
csrrs x18, fflags, x0
fnmsub.s f17, f18, f15, f13, dyn
csrrs x20, fflags, x0
flt.s x19, f16, f20
csrrs x14, fflags, x0
fcvt.lu.d x18, f13, rtz
csrrs x16, fflags, x0
sext.b x15, x20
fcvt.wu.d x18, f17, dyn
csrrs x16, fflags, x0
fmax.s f14, f18, f20
csrrs x20, fflags, x0
slliw x14, x20, 7
li x11, 2415919035
amomin.w x19, x17, (x11)
sraiw x19, x14, 12
li x11, 2415919044
flw f14, 1(x11)
csrrs x16, fflags, x0
li x2, 2415919055
c.sdsp x14, 0(sp)
fdiv.s f19, f14, f16, dyn
csrrs x18, fflags, x0
maxu x17, x14, x18
sh3add.uw x16, x13, x17
fmsub.d f17, f20, f18, f17, dyn
csrrs x17, fflags, x0
fence ir, o
fsgnj.d f13, f17, f15
csrrs x13, fflags, x0
mulhu x20, x20, x17
or x20, x15, x14
li x8, 2415919039
c.lw x15, 8(x8)
cpopw x13, x16
subw x17, x18, x20
fnmsub.s f13, f13, f20, f18, rdn
csrrs x20, fflags, x0
fsgnjx.s f14, f16, f19
csrrs x15, fflags, x0
li x10, 2415919070
fsw f20, 11(x10)
csrrs x18, fflags, x0
fcvt.l.d x16, f18, rtz
csrrs x18, fflags, x0
clzw x16, x19
li x2, 2415919060
c.ldsp x17, 16(sp)
divu x18, x17, x18
c.or x15, x13
li x11, 2415919054
amomaxu.d x14, x14, (x11)
sh3add.uw x13, x18, x20
add.uw x19, x20, x13
min x19, x15, x17
bseti x14, x19, 54
c.addi16sp sp, 16
c.li x15, 24
fnmadd.s f19, f15, f18, f18, rne
csrrs x13, fflags, x0
feq.d x14, f16, f17
csrrs x14, fflags, x0
maxu x13, x13, x15
fmsub.d f13, f14, f18, f14, dyn
csrrs x13, fflags, x0
li x10, 2415919056
fld f15, 11(x10)
csrrs x18, fflags, x0
li x11, 2415919059
amomaxu.d.aq x15, x19, (x11)
sext.h x15, x19
bset x14, x15, x16
bext x14, x20, x16
srliw x19, x16, 28
fsub.s f14, f15, f13, rdn
csrrs x18, fflags, x0
fli.s f17, nan
csrrs x17, fflags, x0
maxu x19, x18, x20
srliw x18, x19, 31
xor x17, x15, x16
fmin.d f14, f14, f15
csrrs x20, fflags, x0
ori x19, x17, 1051
addi x15, x14, 1172
lui x15, 983040
fsqrt.d f20, f14, rtz
csrrs x16, fflags, x0
fsgnj.s f16, f17, f15
csrrs x19, fflags, x0
fle.d x18, f17, f18
csrrs x13, fflags, x0
c.li x15, -5
fadd.d f15, f13, f14, rmm
csrrs x15, fflags, x0
fmv.x.w x16, f15
csrrs x16, fflags, x0
fence iow, iorw
li x2, 2415919057
c.swsp x19, 16(sp)
fsqrt.d f17, f15, rtz
csrrs x19, fflags, x0
feq.d x15, f13, f17
csrrs x15, fflags, x0
add x18, x15, x19
li x11, 2415919048
amoand.d x18, x16, (x11)
ctz x20, x17
li x12, 2415919039
amoand.w.aqrl x13, x20, (x12)
fcvt.wu.s x19, f20, rup
csrrs x16, fflags, x0
fli.d f15, 4.0
csrrs x16, fflags, x0
c.ebreak
slti x13, x18, -1898
csrrci x14, dcsr, 14
or x16, x13, x18
li x12, 2415919052
ld x16, 16(x12)
li x2, 2415919050
c.swsp x19, 12(sp)
sh2add x19, x17, x16
li x8, 2415919037
amomax.d x16, x14, (x8)
li x9, 2415919048
sh x20, 7(x9)
fclass.s x20, f19
csrrs x13, fflags, x0
fence rw, ior
divu x14, x14, x13
fence.tso
c.nop
c.li x13, -28
fnmadd.s f15, f19, f20, f17, rne
csrrs x18, fflags, x0
fsgnjn.s f20, f17, f20
csrrs x19, fflags, x0
c.subw x15, x14
sra x13, x18, x13
li x12, 2415919055
amomin.d.aq x15, x20, (x12)
li x2, 2415919035
c.lwsp x18, 16(sp)
addiw x15, x14, -720
bext x14, x16, x18
slliw x15, x19, 5
sltiu x14, x16, -841
csrrci x18, dpc, 29
sub x14, x20, x20
binvi x20, x20, 13
fcvt.d.lu f18, x18, rdn
csrrs x18, fflags, x0
mulhsu x16, x16, x20
c.li x16, 31
li x11, 2415919042
amoand.d.aq x13, x17, (x11)
li x12, 2415919068
amoand.d.aq x17, x13, (x12)
fsqrt.s f16, f14, rne
csrrs x16, fflags, x0
fround.d f15, f18, rdn
csrrs x13, fflags, x0
fmsub.d f15, f18, f18, f17, rup
csrrs x18, fflags, x0
fadd.s f16, f13, f13, dyn
csrrs x17, fflags, x0
divw x17, x13, x14
li x2, 2415919049
c.swsp x17, 0(sp)
fsqrt.s f18, f13, rup
csrrs x20, fflags, x0
li x12, 2415919036
sw x14, 1(x12)
fminm.d f18, f20, f15
csrrs x14, fflags, x0
fnmsub.s f19, f16, f18, f16, rdn
csrrs x13, fflags, x0
fcvt.s.w f20, x14, rdn
csrrs x14, fflags, x0
fnmsub.s f14, f14, f18, f19, rdn
csrrs x16, fflags, x0
fcvt.lu.d x17, f14, rtz
csrrs x17, fflags, x0
li x12, 2415919059
amoadd.w.rl x17, x19, (x12)
fcvt.d.wu f18, x16
csrrs x14, fflags, x0
fcvt.lu.s x18, f18, dyn
csrrs x14, fflags, x0
li x10, 2415919069
sd x15, 6(x10)
binvi x20, x15, 62
li x10, 2415919042
sb x19, 14(x10)
clzw x20, x16
fnmsub.s f19, f15, f17, f16, rmm
csrrs x18, fflags, x0
mul x17, x18, x20
rem x15, x17, x14
sltu x18, x17, x20
fence.i
ctzw x13, x14
fsgnjx.s f20, f20, f18
csrrs x14, fflags, x0
addiw x14, x14, -419
c.addw x13, x15
fsgnj.d f18, f13, f14
csrrs x13, fflags, x0
fcvt.wu.s x13, f17, dyn
csrrs x19, fflags, x0
sh2add.uw x15, x14, x17
fcvt.wu.s x13, f18, rdn
csrrs x18, fflags, x0
divw x14, x20, x20
fence.i
or x20, x19, x20
fcvt.w.s x19, f18, rne
csrrs x17, fflags, x0
bseti x18, x20, 53
binvi x19, x16, 4
fcvt.d.wu f20, x14
csrrs x13, fflags, x0
fsgnj.d f13, f18, f15
csrrs x20, fflags, x0
cpopw x15, x16
fmaxm.s f15, f15, f19
csrrs x20, fflags, x0
slli x14, x20, 14
li x12, 2415919062
amoxor.w.rl x17, x18, (x12)
fmin.d f13, f19, f14
csrrs x18, fflags, x0
fclass.s x15, f19
csrrs x17, fflags, x0
rem x20, x17, x15
c.srli x14, 30
fmv.x.w x19, f16
csrrs x18, fflags, x0
sext.b x18, x16
li x10, 2415919058
fsd f20, 11(x10)
csrrs x20, fflags, x0
c.lui x15, 0xffff7
li x11, 2415919064
c.ld x14, 8(x11)
li x10, 2415919034
amoand.d.rl x13, x18, (x10)
min x18, x18, x17
fminm.d f18, f15, f16
csrrs x13, fflags, x0
li x10, 2415919032
flw f13, 4(x10)
csrrs x19, fflags, x0
c.addiw x14, -8
fmax.d f14, f14, f15
csrrs x16, fflags, x0
li x9, 2415919064
amoor.w.aqrl x18, x18, (x9)
c.ebreak
fmadd.d f13, f20, f15, f13, dyn
csrrs x20, fflags, x0
minu x15, x15, x16
fcvt.s.d f16, f14, rmm
csrrs x14, fflags, x0
fminm.d f20, f14, f15
csrrs x16, fflags, x0
c.slli x15, 8
fsgnjn.s f16, f13, f14
csrrs x13, fflags, x0
fcvt.l.d x13, f13, rmm
csrrs x14, fflags, x0
c.srli x15, 27
feq.d x13, f16, f13
csrrs x17, fflags, x0
li x12, 2415919070
sb x20, 6(x12)
li x10, 2415919058
lw x19, 3(x10)
li x2, 2415919043
c.ldsp x15, 16(sp)
fsqrt.d f15, f13, rmm
csrrs x20, fflags, x0
fsub.s f15, f14, f20, dyn
csrrs x14, fflags, x0
fcvt.w.s x14, f14, dyn
csrrs x19, fflags, x0
fence.i
fence.i
remuw x20, x15, x17
orc.b x17, x16
fmv.x.d x19, f13
csrrs x15, fflags, x0
li x12, 2415919054
amomaxu.d.rl x18, x17, (x12)
fnmadd.d f14, f19, f17, f14, dyn
csrrs x20, fflags, x0
fcvt.d.wu f18, x17
csrrs x18, fflags, x0
sub x19, x16, x20
c.xor x14, x15
or x14, x14, x18
li x16, 3329463749614412153
csrrs x16, mtval2, x16
fsgnj.d f14, f19, f15
csrrs x20, fflags, x0
li x10, 2415919060
amoand.d.aq x16, x15, (x10)
li x11, 2415919044
amomin.w.aq x17, x14, (x11)
fcvt.s.d f15, f16, rmm
csrrs x15, fflags, x0
fnmadd.s f16, f13, f13, f14, rmm
csrrs x18, fflags, x0
slti x15, x13, 1778
fround.d f14, f14, rmm
csrrs x15, fflags, x0
srai x19, x15, 7
fmul.s f14, f17, f18, rdn
csrrs x14, fflags, x0
c.srai x14, 32
c.slli x17, 28
c.add x13, x17
li x9, 2415919043
c.sd x15, 0(x9)
fsub.s f20, f13, f18, dyn
csrrs x14, fflags, x0
mulh x19, x15, x17
divuw x19, x15, x18
xori x16, x16, 1086
sltu x18, x16, x15
fminm.s f15, f17, f14
csrrs x19, fflags, x0
fcvt.d.s f15, f18
csrrs x18, fflags, x0
li x11, 2415919032
sw x16, 3(x11)
fli.d f15, 0.75
csrrs x17, fflags, x0
fence.i
li x8, 2415919055
amoand.d x20, x18, (x8)
li x10, 2415919046
amoand.d.aq x16, x16, (x10)
feq.d x16, f14, f13
csrrs x17, fflags, x0
fleq.s x19, f17, f20
csrrs x20, fflags, x0
li x9, 2415919051
c.lw x13, 8(x9)
feq.d x16, f16, f14
csrrs x18, fflags, x0
fcvt.wu.s x18, f13, dyn
csrrs x16, fflags, x0
li x11, 2415919069
lhu x13, 4(x11)
sh3add x16, x19, x13
li x12, 2415919068
c.sw x15, 8(x12)
li x11, 2415919035
amoxor.w.aq x15, x17, (x11)
li x12, 2415919044
lb x13, 3(x12)
fcvt.d.l f13, x15, rup
csrrs x19, fflags, x0
bext x15, x17, x15
li x9, 2415919045
amoswap.d.rl x20, x20, (x9)
c.srli x15, 53
ctz x16, x19
fcvt.lu.d x18, f15, rdn
csrrs x13, fflags, x0
and x13, x18, x17
li x11, 2415919049
amoadd.w.rl x15, x13, (x11)
subw x13, x17, x19
bexti x17, x14, 50
zext.h x13, x13
fsgnj.d f16, f15, f13
csrrs x20, fflags, x0
fmv.d.x f17, x20
csrrs x19, fflags, x0
fround.s f20, f20, rne
csrrs x14, fflags, x0
cpopw x14, x15
c.addi x13, -27
fcvt.w.d x19, f14, rmm
csrrs x20, fflags, x0
fence.tso
zext.h x16, x13
mulh x18, x18, x15
fminm.s f15, f18, f14
csrrs x16, fflags, x0
slt x19, x13, x20
fcvt.d.wu f15, x20
csrrs x20, fflags, x0
xori x14, x18, 497
fcvt.d.s f19, f14
csrrs x15, fflags, x0
slli x20, x15, 40
clz x15, x16
li x12, 2415919054
amomaxu.w x19, x20, (x12)
fmsub.d f15, f19, f13, f20, rup
csrrs x14, fflags, x0
li x11, 2415919064
sw x17, 16(x11)
feq.d x14, f19, f16
csrrs x15, fflags, x0
li x9, 2415919032
amomin.d.aqrl x13, x20, (x9)
li x11, 2415919063
amomin.w.aqrl x13, x13, (x11)
li x12, 2415919050
lh x19, 1(x12)
fence.i
fcvt.d.w f19, x19
csrrs x20, fflags, x0
li x11, 2415919042
amoswap.d.aq x16, x15, (x11)
divu x19, x20, x18
ctz x19, x15
andi x18, x19, 1295
li x8, 2415919038
amominu.d.aq x15, x13, (x8)
sh1add.uw x19, x19, x19
fsub.s f16, f13, f20, rmm
csrrs x14, fflags, x0
slti x20, x17, 330
li x8, 2415919036
sw x15, 16(x8)
c.ebreak
froundnx.d f19, f13, dyn
csrrs x18, fflags, x0
li x10, 2415919072
amomax.w.aq x18, x14, (x10)
fcvt.l.s x17, f15, dyn
csrrs x16, fflags, x0
fence.i
li x11, 2415919055
flw f14, 10(x11)
csrrs x17, fflags, x0
li x11, 2415919059
fsd f16, 6(x11)
csrrs x19, fflags, x0
fence.i
c.andi x14, 2
srai x18, x16, 31
fcvt.wu.d x14, f20, dyn
csrrs x16, fflags, x0
rem x14, x15, x14
li x11, 2415919037
amomaxu.w.rl x18, x19, (x11)
sltiu x13, x16, -1469
li x8, 2415919032
sw x14, 5(x8)
sext.b x13, x19
li x11, 2415919048
sb x20, 8(x11)
mul x15, x17, x13
c.ebreak
lui x15, 782336
li x8, 2415919049
fsw f16, 15(x8)
csrrs x13, fflags, x0
li x10, 2415919046
c.ld x13, 0(x10)
divw x15, x13, x13
c.slli x15, 59
li x8, 2415919072
amoadd.w.aq x17, x14, (x8)
sllw x16, x13, x14
flt.d x14, f19, f20
csrrs x13, fflags, x0
slt x20, x19, x19
feq.d x20, f19, f16
csrrs x19, fflags, x0
li x9, 2415919061
flw f13, 14(x9)
csrrs x17, fflags, x0
li x8, 2415919063
flw f19, 10(x8)
csrrs x14, fflags, x0
slli x18, x16, 28
bset x17, x16, x16
c.subw x15, x14
fence.i
fmadd.s f14, f16, f13, f13, rup
csrrs x20, fflags, x0
mul x18, x17, x13
fsgnj.s f16, f15, f16
csrrs x20, fflags, x0
fnmadd.d f14, f19, f13, f19, dyn
csrrs x13, fflags, x0
srli x14, x19, 35
li x11, 2415919033
amoand.w.aqrl x14, x17, (x11)
fsqrt.s f16, f13, rup
csrrs x18, fflags, x0
binv x14, x19, x17
li x8, 2415919069
c.lw x15, 4(x8)
mulh x20, x17, x14
srli x15, x13, 27
fmv.x.w x20, f20
csrrs x16, fflags, x0
li x11, 2415919062
sd x15, 13(x11)
minu x18, x18, x16
fround.s f16, f20, rne
csrrs x18, fflags, x0
fmin.s f19, f17, f18
csrrs x18, fflags, x0
sltiu x13, x15, -1942
li x2, 2415919063
c.sdsp x13, 0(sp)
fnmsub.s f20, f15, f15, f19, dyn
csrrs x17, fflags, x0
li x2, 2415919070
c.lwsp x18, 4(sp)
fltq.d x18, f19, f16
csrrs x18, fflags, x0
fminm.s f19, f18, f17
csrrs x13, fflags, x0
c.srai x15, 58
fnmsub.d f17, f13, f20, f16, rup
csrrs x13, fflags, x0
sh3add x17, x19, x17
sext.h x19, x20
slt x18, x19, x14
c.or x14, x15
sext.h x13, x16
fmaxm.d f19, f17, f17
csrrs x20, fflags, x0
li x9, 2415919052
c.ld x14, 16(x9)
c.sub x13, x15
srl x13, x14, x16
li x8, 2415919041
amoxor.w x14, x15, (x8)
div x16, x15, x20
li x2, 2415919043
c.lwsp x17, 4(sp)
fdiv.s f20, f15, f19, dyn
csrrs x20, fflags, x0
fli.d f17, 0.875
csrrs x16, fflags, x0
c.andi x13, 4
div x20, x18, x18
sra x17, x19, x20
fmsub.d f20, f19, f16, f18, dyn
csrrs x16, fflags, x0
srl x15, x19, x20
li x2, 2415919046
c.lwsp x14, 16(sp)
csrrwi x13, mtval, 26
c.andi x14, 5
fmv.d.x f17, x18
csrrs x13, fflags, x0
fmaxm.d f20, f15, f16
csrrs x19, fflags, x0
li x8, 2415919066
ld x13, 12(x8)
c.srai x13, 10
li x11, 2415919064
amomaxu.w.rl x15, x13, (x11)
fcvt.d.w f16, x16
csrrs x13, fflags, x0
srli x15, x13, 26
bset x17, x15, x16
li x12, 2415919063
amoxor.d.aq x15, x20, (x12)
fcvt.lu.d x14, f20, rne
csrrs x17, fflags, x0
flt.s x20, f13, f17
csrrs x20, fflags, x0
c.andi x13, 0
li x9, 2415919043
lbu x19, 8(x9)
clzw x14, x16
fadd.s f17, f15, f16, dyn
csrrs x14, fflags, x0
add.uw x19, x18, x20
li x12, 2415919046
amomax.w x19, x18, (x12)
fsgnjx.s f16, f20, f20
csrrs x18, fflags, x0
remu x16, x19, x15
li x9, 2415919050
amoxor.d x13, x15, (x9)
froundnx.d f17, f16, rmm
csrrs x19, fflags, x0
cpopw x19, x20
sh3add.uw x17, x13, x14
li x10, 2415919035
amominu.d x17, x17, (x10)
fnmadd.s f14, f15, f19, f15, dyn
csrrs x13, fflags, x0
fle.s x19, f20, f15
csrrs x18, fflags, x0
remw x19, x14, x20
fence.i
fsgnjn.d f13, f15, f15
csrrs x13, fflags, x0
fmul.s f17, f13, f14, rmm
csrrs x13, fflags, x0
feq.d x17, f17, f20
csrrs x15, fflags, x0
cpopw x13, x13
fcvt.d.s f15, f15
csrrs x19, fflags, x0
li x10, 2415919052
amomaxu.d.rl x17, x20, (x10)
fsgnjn.s f18, f19, f15
csrrs x16, fflags, x0
slti x16, x20, 749
feq.d x16, f20, f19
csrrs x17, fflags, x0
li x11, 2415919071
amoswap.d.aqrl x13, x17, (x11)
c.nop
fcvt.l.d x18, f14, rne
csrrs x20, fflags, x0
c.nop
li x12, 2415919045
ld x17, 9(x12)
maxu x15, x15, x17
fmul.s f15, f15, f18, rne
csrrs x15, fflags, x0
li x12, 2415919037
amoswap.w.rl x16, x14, (x12)
ori x13, x13, -712
li x11, 2415919049
amomax.w x17, x16, (x11)
divuw x20, x20, x16
li x11, 2415919062
fld f18, 2(x11)
csrrs x19, fflags, x0
li x10, 2415919061
fld f15, 13(x10)
csrrs x18, fflags, x0
slliw x14, x14, 18
sh3add.uw x16, x16, x13
sh2add x15, x19, x13
fround.d f14, f20, dyn
csrrs x15, fflags, x0
c.xor x13, x13
fleq.d x16, f15, f15
csrrs x13, fflags, x0
fcvt.d.w f16, x20
csrrs x14, fflags, x0
flt.d x16, f15, f15
csrrs x18, fflags, x0
fmin.d f13, f15, f14
csrrs x14, fflags, x0
sltu x14, x14, x18
fence.i
cpopw x19, x17
xori x13, x13, -664
fle.s x17, f18, f13
csrrs x16, fflags, x0
fmadd.s f19, f15, f15, f17, rup
csrrs x17, fflags, x0
sllw x20, x17, x13
li x10, 2415919046
amomax.d x14, x16, (x10)
c.slli x14, 60
srli x13, x20, 24
sltu x14, x14, x14
li x2, 2415919071
c.ldsp x14, 0(sp)
sltiu x14, x19, -1502
fcvt.d.lu f15, x16, rdn
csrrs x13, fflags, x0
cpopw x13, x14
binvi x19, x15, 15
srlw x20, x15, x19
c.addiw x14, -19
fcvt.s.wu f15, x18, dyn
csrrs x16, fflags, x0
fence.i
fmax.d f17, f16, f16
csrrs x15, fflags, x0
mulhu x15, x20, x16
sh2add.uw x16, x17, x17
remuw x19, x15, x16
c.sub x14, x15
divuw x15, x14, x19
bclr x19, x19, x14
slli.uw x16, x20, 52
flt.s x15, f16, f14
csrrs x19, fflags, x0
xori x14, x16, 625
c.addw x13, x13
li x19, 21
csrrs x15, mcause, x19
csrrci x16, fflags, 9
andi x15, x17, 1869
xori x14, x15, -898
li x11, 2415919071
amomax.d.aqrl x14, x20, (x11)
fcvt.l.d x14, f19, rtz
csrrs x17, fflags, x0
li x11, 2415919042
lbu x19, 8(x11)
li x12, 2415919056
c.ld x15, 16(x12)
fnmadd.s f14, f13, f16, f13, rne
csrrs x17, fflags, x0
srliw x17, x14, 7
li x9, 2415919062
amoswap.w x16, x18, (x9)
fminm.s f18, f19, f14
csrrs x16, fflags, x0
slt x18, x16, x15
fcvt.s.d f18, f16, rup
csrrs x17, fflags, x0
c.addiw x17, 4
divu x17, x16, x20
sh1add x13, x13, x18
fli.d f20, 3.0
csrrs x16, fflags, x0
clz x20, x19
li x9, 2415919032
amoor.d.aqrl x15, x16, (x9)
li x9, 2415919046
sb x13, 4(x9)
fsqrt.d f18, f16, dyn
csrrs x17, fflags, x0
fli.s f15, 0.875
csrrs x17, fflags, x0
bseti x17, x18, 50
li x11, 2415919047
amoadd.d.rl x17, x15, (x11)
flt.d x13, f19, f13
csrrs x13, fflags, x0
sraw x20, x20, x20
add x18, x20, x17
sext.h x13, x15
li x18, -2953075574636004287
csrrw x16, dscratch0, x18
fadd.s f20, f16, f13, dyn
csrrs x16, fflags, x0
fmin.s f15, f13, f18
csrrs x17, fflags, x0
minu x18, x13, x17
fsqrt.s f15, f13, rmm
csrrs x14, fflags, x0
fle.s x20, f13, f15
csrrs x17, fflags, x0
ctz x16, x18
c.mv x14, x19
mulhsu x18, x19, x15
sh2add x17, x20, x17
add x14, x18, x17
li x12, 2415919056
amoadd.d.rl x17, x13, (x12)
fmax.s f13, f17, f19
csrrs x16, fflags, x0
bext x15, x19, x20
fsgnj.d f17, f17, f15
csrrs x16, fflags, x0
feq.s x19, f18, f17
csrrs x18, fflags, x0
li x11, 2415919045
lw x14, 16(x11)
li x11, 2415919037
amoswap.d.rl x19, x15, (x11)
fmv.x.d x14, f16
csrrs x20, fflags, x0
fcvt.d.s f13, f14
csrrs x16, fflags, x0
fmadd.d f19, f19, f15, f14, rup
csrrs x15, fflags, x0
fmax.s f16, f13, f20
csrrs x20, fflags, x0
fsub.s f20, f20, f14, rdn
csrrs x14, fflags, x0
bseti x16, x18, 50
sext.h x17, x20
fmul.d f18, f13, f14, rtz
csrrs x17, fflags, x0
add.uw x16, x18, x19
fence.i
fcvt.w.s x20, f13, rmm
csrrs x19, fflags, x0
sll x16, x13, x18
sltiu x18, x16, -1577
li x8, 2415919065
c.sd x14, 8(x8)
srl x13, x18, x18
fdiv.d f17, f20, f13, dyn
csrrs x15, fflags, x0
li x9, 2415919047
c.sw x13, 12(x9)
fence.i
fsgnjx.s f16, f13, f16
csrrs x14, fflags, x0
li x12, 2415919068
lbu x19, 15(x12)
sh1add.uw x18, x16, x16
li x10, 2415919069
fsw f18, 2(x10)
csrrs x15, fflags, x0
divw x20, x13, x16
fcvt.s.wu f18, x17, rdn
csrrs x19, fflags, x0
slli.uw x15, x16, 23
cpopw x18, x15
li x8, 2415919049
c.sd x14, 16(x8)
fmin.s f18, f18, f19
csrrs x16, fflags, x0
sra x17, x20, x13
li x8, 2415919041
amomax.w.aq x15, x13, (x8)
li x11, 2415919069
amominu.d.aq x17, x17, (x11)
fminm.s f14, f16, f15
csrrs x13, fflags, x0
mulhu x19, x15, x19
fmsub.s f19, f15, f13, f19, rne
csrrs x16, fflags, x0
feq.s x18, f20, f15
csrrs x16, fflags, x0
fminm.s f19, f13, f17
csrrs x16, fflags, x0
andi x18, x19, 767
fence.i
froundnx.d f16, f17, rup
csrrs x15, fflags, x0
binvi x16, x18, 48
fmadd.s f16, f16, f14, f20, rne
csrrs x16, fflags, x0
zext.h x13, x14
fcvt.s.d f15, f19, dyn
csrrs x16, fflags, x0
fclass.s x20, f13
csrrs x14, fflags, x0
li x12, 2415919072
c.ld x15, 16(x12)
fence.i
mul x15, x17, x17
li x10, 2415919037
lh x17, 8(x10)
c.mv x15, x17
bclr x16, x14, x20
fence.tso
sraiw x19, x18, 10
fsub.s f20, f16, f17, dyn
csrrs x15, fflags, x0
add x13, x20, x13
c.add x16, x19
slti x16, x17, -1005
li x8, 2415919032
c.sw x13, 4(x8)
bseti x14, x13, 48
bseti x16, x13, 25
fnmsub.s f20, f14, f13, f16, rmm
csrrs x18, fflags, x0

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