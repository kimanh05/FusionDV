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
li x13, 0xe9edc91b1b8fbe2d
li x14, 0x9599ff5146604b60
li x15, 0xbf238b0d32c7fbdf
li x16, 0x7fece835774ca9a4
li x17, 0x245cc9fcb9802997
li x18, 0x89ec148333a21794
li x19, 0x8059f4b49a1284b8
li x20, 0x354015a5f0dcad0a
li x8, 0x535f64f3b5f7601f
fmv.d.x f13, x8
li x8, 0xecfc35bdb26c707a
fmv.d.x f14, x8
li x8, 0x53a5decc83b96ce
fmv.d.x f15, x8
li x8, 0x9949b07462e9a059
fmv.d.x f16, x8
li x8, 0xb3e9a51d24164f5b
fmv.d.x f17, x8
li x8, 0x5ef3dae87ac9942c
fmv.d.x f18, x8
li x8, 0x52e8fa6e4b5565bb
fmv.d.x f19, x8
li x8, 0x8c0431822967513
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x38a1786317ce9788
sd x10, 0(x9)
li x10, 0xb65b998022616ab6
sd x10, 8(x9)
li x10, 0xe361aae4ac01520e
sd x10, 16(x9)
li x10, 0x46c56770e4092f2c
sd x10, 24(x9)
li x10, 0x3d37c40457d6a531
sd x10, 32(x9)
li x10, 0xc8cc1e4ec206d255
sd x10, 40(x9)
li x10, 0xf6e960764d23a65b
sd x10, 48(x9)
li x10, 0x683d96af82a98c3c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919053
sw x16, 8(x8)
li x9, 2415919043
lhu x15, 0(x9)
li x8, 2415919061
sb x13, 5(x8)
li x10, 2415919043
lwu x18, 6(x10)
fmv.x.w x15, f13
csrrs x18, fflags, x0
sext.b x20, x20
fence.i
li x9, 2415919065
ld x16, 11(x9)
clzw x17, x15
fsub.d f16, f14, f20, dyn
csrrs x19, fflags, x0
csrrci x17, time, 20
sra x18, x17, x18
fmaxm.d f18, f14, f13
csrrs x19, fflags, x0
fmax.d f13, f14, f17
csrrs x17, fflags, x0
mulhsu x18, x20, x15
fcvt.l.s x16, f14, dyn
csrrs x20, fflags, x0
fcvt.d.w f15, x17
csrrs x18, fflags, x0
li x11, 2415919057
sb x15, 5(x11)
c.addw x15, x13
fmax.d f19, f20, f17
csrrs x15, fflags, x0
c.sub x15, x13
fcvt.l.d x15, f15, rtz
csrrs x14, fflags, x0
fmul.s f16, f19, f15, dyn
csrrs x20, fflags, x0
li x10, 2415919035
lwu x13, 1(x10)
fmv.w.x f17, x15
csrrs x17, fflags, x0
fcvt.lu.s x15, f16, dyn
csrrs x15, fflags, x0
subw x19, x18, x17
fcvt.s.wu f16, x20, dyn
csrrs x13, fflags, x0
sllw x15, x16, x16
c.ebreak
lui x15, 446464
c.srli x15, 11
fence.i
fmv.w.x f16, x15
csrrs x15, fflags, x0
slliw x13, x14, 26
li x11, 2415919041
sw x16, 3(x11)
fround.d f13, f20, dyn
csrrs x17, fflags, x0
fadd.d f13, f15, f13, dyn
csrrs x14, fflags, x0
fcvt.s.l f20, x19, dyn
csrrs x19, fflags, x0
sll x15, x18, x18
addi x18, x20, 776
c.subw x14, x14
sll x20, x14, x16
li x9, 2415919036
flw f15, 11(x9)
csrrs x13, fflags, x0
fsgnjn.s f19, f15, f20
csrrs x20, fflags, x0
cpopw x15, x19
addw x19, x20, x19
li x12, 2415919054
lwu x20, 9(x12)
fmaxm.s f19, f19, f20
csrrs x18, fflags, x0
li x9, 2415919048
fld f18, 13(x9)
csrrs x20, fflags, x0
c.mv x18, x19
c.subw x13, x13
fmv.d.x f20, x20
csrrs x14, fflags, x0
add.uw x13, x15, x14
li x10, 2415919044
amoadd.d.aq x14, x16, (x10)
li x8, 2415919050
amominu.d.rl x19, x17, (x8)
fminm.d f20, f15, f18
csrrs x20, fflags, x0
li x11, 2415919047
amomaxu.d.aq x15, x15, (x11)
and x14, x19, x15
fcvt.l.d x17, f13, rtz
csrrs x17, fflags, x0
fclass.s x20, f15
csrrs x13, fflags, x0
subw x15, x17, x20
bset x18, x20, x17
fmv.x.w x15, f17
csrrs x16, fflags, x0
c.slli x18, 7
feq.d x18, f16, f13
csrrs x16, fflags, x0
fdiv.s f13, f14, f16, rdn
csrrs x15, fflags, x0
li x9, 2415919061
sh x17, 11(x9)
li x12, 2415919042
amoor.w.aq x16, x16, (x12)
csrrci x16, dcsr, 19
sh1add.uw x18, x20, x13
fltq.s x16, f15, f18
csrrs x15, fflags, x0
li x12, 2415919068
amoxor.w.rl x16, x18, (x12)
fleq.s x16, f15, f19
csrrs x17, fflags, x0
binvi x19, x19, 9
fsgnjx.d f18, f14, f14
csrrs x13, fflags, x0
fcvt.wu.d x15, f14, rdn
csrrs x19, fflags, x0
fclass.d x17, f17
csrrs x13, fflags, x0
li x8, 2415919039
fld f18, 3(x8)
csrrs x18, fflags, x0
minu x13, x20, x16
fmaxm.s f20, f15, f14
csrrs x16, fflags, x0
c.mv x20, x15
c.subw x15, x15
fminm.d f20, f19, f17
csrrs x13, fflags, x0
li x12, 2415919047
lw x19, 11(x12)
fmv.w.x f16, x19
csrrs x18, fflags, x0
li x8, 2415919036
lhu x15, 9(x8)
fence.i
cpop x17, x15
ctzw x13, x20
li x9, 2415919051
lwu x18, 8(x9)
bext x18, x18, x17
li x11, 2415919069
c.ld x14, 0(x11)
add.uw x14, x15, x19
fcvt.d.s f16, f17
csrrs x15, fflags, x0
subw x17, x19, x19
fltq.s x15, f16, f13
csrrs x18, fflags, x0
fence.i
fence.i
fmul.d f16, f13, f20, rmm
csrrs x19, fflags, x0
fence.i
sh1add x15, x14, x16
li x10, 2415919037
lbu x20, 6(x10)
or x15, x17, x15
fnmsub.d f13, f14, f15, f17, dyn
csrrs x18, fflags, x0
fcvtmod.w.d x20, f19, rtz
csrrs x17, fflags, x0
div x16, x19, x14
sh1add.uw x18, x17, x20
li x12, 2415919048
amoxor.d x13, x17, (x12)
ctzw x18, x19
li x9, 2415919033
fld f20, 4(x9)
csrrs x20, fflags, x0
andi x13, x13, -1814
clz x14, x16
xor x17, x14, x16
li x9, 2415919045
c.lw x13, 0(x9)
addiw x14, x16, -377
csrrwi x20, mtval2, 11
fle.d x17, f13, f17
csrrs x18, fflags, x0
c.lui x19, 0xffffd
fminm.s f19, f18, f18
csrrs x18, fflags, x0
sraw x17, x18, x13
fmax.d f19, f13, f18
csrrs x14, fflags, x0
c.nop
sh3add.uw x14, x19, x16
fmul.s f18, f17, f16, dyn
csrrs x20, fflags, x0
srlw x19, x18, x14
bset x20, x19, x14
fence w, w
fcvt.s.l f13, x16, rtz
csrrs x20, fflags, x0
rem x18, x19, x14
li x12, 2415919032
lbu x16, 0(x12)
li x11, 2415919071
sd x16, 8(x11)
div x16, x14, x17
fcvt.d.wu f17, x18
csrrs x14, fflags, x0
li x9, 2415919059
amoand.d.rl x14, x13, (x9)
c.srli x13, 35
sh3add x14, x13, x15
li x9, 2415919054
amominu.d.rl x17, x17, (x9)
froundnx.d f20, f19, rup
csrrs x20, fflags, x0
orc.b x20, x16
li x10, 2415919049
amomax.d.aqrl x14, x19, (x10)
li x10, 2415919062
amoor.w x18, x16, (x10)
sltiu x18, x13, 1257
li x8, 2415919039
amomaxu.w x18, x18, (x8)
clzw x16, x17
slli.uw x19, x17, 19
fadd.d f14, f14, f15, rup
csrrs x15, fflags, x0
srai x15, x13, 25
and x19, x15, x15
fltq.d x18, f14, f14
csrrs x14, fflags, x0
div x20, x18, x15
li x9, 2415919071
c.ld x13, 8(x9)
fcvt.lu.d x18, f20, rmm
csrrs x18, fflags, x0
li x8, 2415919065
lbu x18, 4(x8)
li x2, 2415919050
c.lwsp x17, 16(sp)
fence.i
zext.h x16, x17
li x11, 2415919046
lw x14, 2(x11)
c.xor x14, x13
li x9, 2415919037
sb x19, 11(x9)
fsgnjn.s f15, f15, f15
csrrs x14, fflags, x0
fsub.s f14, f16, f15, rtz
csrrs x20, fflags, x0
li x2, 2415919065
c.swsp x19, 0(sp)
fcvt.s.lu f14, x17, rdn
csrrs x14, fflags, x0
bext x13, x19, x17
flt.d x15, f16, f16
csrrs x19, fflags, x0
bclr x14, x14, x18
fcvt.s.w f13, x16, rmm
csrrs x17, fflags, x0
mul x20, x14, x18
fcvt.wu.d x18, f17, rtz
csrrs x14, fflags, x0
fcvt.w.s x17, f15, dyn
csrrs x17, fflags, x0
bext x18, x13, x19
fence.i
fdiv.s f14, f13, f17, dyn
csrrs x15, fflags, x0
srai x18, x13, 9
divw x14, x17, x18
slli.uw x18, x18, 30
c.ebreak
fcvtmod.w.d x14, f20, rtz
csrrs x20, fflags, x0
fsgnjn.d f20, f14, f18
csrrs x14, fflags, x0
li x12, 2415919056
lw x18, 8(x12)
fmul.s f19, f19, f16, rup
csrrs x16, fflags, x0
and x14, x20, x13
sh2add x19, x18, x16
andi x16, x14, -1830
froundnx.s f13, f15, dyn
csrrs x13, fflags, x0
cpop x17, x15
fmadd.s f15, f19, f13, f20, rtz
csrrs x17, fflags, x0
fltq.s x14, f19, f20
csrrs x20, fflags, x0
fnmadd.d f19, f14, f14, f20, rdn
csrrs x16, fflags, x0
zext.h x17, x20
andi x18, x19, -291
fsgnjx.d f16, f13, f17
csrrs x13, fflags, x0
c.mv x14, x17
fmsub.s f17, f15, f19, f17, dyn
csrrs x13, fflags, x0
fcvt.s.d f14, f17, dyn
csrrs x17, fflags, x0
sh1add.uw x16, x20, x13
sh3add x19, x14, x18
fcvt.lu.d x19, f16, rne
csrrs x16, fflags, x0
fsgnjx.s f14, f20, f14
csrrs x19, fflags, x0
li x9, 2415919070
amomax.w.aq x19, x19, (x9)
or x19, x13, x18
fence.i
fround.s f18, f18, dyn
csrrs x13, fflags, x0
c.mv x19, x16
fmv.x.w x16, f15
csrrs x20, fflags, x0
fmin.s f13, f14, f15
csrrs x14, fflags, x0
rem x15, x15, x16
sh2add x18, x14, x13
fcvt.l.d x14, f16, rdn
csrrs x16, fflags, x0
li x9, 2415919037
lbu x16, 11(x9)
bext x16, x13, x13
froundnx.d f14, f18, rne
csrrs x13, fflags, x0
cpopw x14, x18
li x8, 2415919044
amoadd.d.aq x20, x14, (x8)
fli.d f17, 1.25
csrrs x18, fflags, x0
fcvt.s.lu f17, x13, rup
csrrs x18, fflags, x0
c.xor x13, x13
addi x13, x14, -1791
li x8, 2415919068
fsd f13, 10(x8)
csrrs x17, fflags, x0
li x8, 2415919032
amoand.d.aq x14, x16, (x8)
c.nop
fsgnj.d f16, f13, f15
csrrs x15, fflags, x0
fence.i
fmul.d f15, f15, f20, dyn
csrrs x19, fflags, x0
srliw x16, x20, 0
srliw x18, x17, 20
bclri x20, x14, 47
sra x15, x15, x15
li x11, 2415919044
amomaxu.w x17, x14, (x11)
li x2, 2415919038
c.sdsp x20, 16(sp)
sub x18, x13, x14
c.nop
c.andi x15, -19
sllw x19, x18, x14
sh1add x13, x19, x18
li x10, 2415919060
amoor.w.aqrl x14, x15, (x10)
fltq.d x15, f18, f19
csrrs x16, fflags, x0
maxu x19, x19, x17
li x10, 2415919072
fsd f18, 15(x10)
csrrs x13, fflags, x0
fminm.d f16, f16, f13
csrrs x16, fflags, x0
fcvt.d.l f15, x15, rtz
csrrs x17, fflags, x0
mulhu x19, x19, x14
c.subw x14, x15
slti x14, x17, 1295
feq.d x13, f16, f18
csrrs x15, fflags, x0
fclass.s x18, f19
csrrs x19, fflags, x0
fcvt.d.s f13, f14
csrrs x14, fflags, x0
addi x18, x19, -1053
li x10, 2415919052
amoxor.d.aq x16, x20, (x10)
bclr x16, x15, x14
feq.s x14, f18, f19
csrrs x17, fflags, x0
slti x20, x18, 1277
fcvt.lu.s x18, f15, dyn
csrrs x15, fflags, x0
fmv.d.x f18, x13
csrrs x14, fflags, x0
li x9, 2415919049
lh x16, 8(x9)
li x2, 2415919068
c.swsp x14, 4(sp)
fsgnj.d f18, f19, f19
csrrs x16, fflags, x0
fcvt.d.l f17, x19, rmm
csrrs x19, fflags, x0
sltu x19, x15, x14
fsgnjx.d f13, f19, f18
csrrs x14, fflags, x0
fnmsub.d f15, f14, f16, f18, rtz
csrrs x15, fflags, x0
li x12, 2415919071
lhu x18, 4(x12)
li x8, 2415919066
sw x13, 4(x8)
li x11, 2415919039
sh x19, 9(x11)
fmin.s f14, f20, f17
csrrs x19, fflags, x0
fmadd.s f20, f20, f17, f20, rtz
csrrs x16, fflags, x0
li x12, 2415919051
lh x18, 8(x12)
fltq.s x13, f15, f18
csrrs x15, fflags, x0
binv x20, x18, x19
sll x18, x19, x14
binv x20, x15, x18
fsgnj.s f15, f17, f13
csrrs x13, fflags, x0
xori x14, x19, 260
binv x17, x15, x13
fround.d f13, f19, dyn
csrrs x17, fflags, x0
li x10, 2415919059
fsd f18, 13(x10)
csrrs x17, fflags, x0
fcvtmod.w.d x19, f17, rtz
csrrs x19, fflags, x0
fmadd.s f20, f13, f17, f13, dyn
csrrs x15, fflags, x0
fcvt.s.lu f19, x16, rmm
csrrs x16, fflags, x0
fclass.s x16, f17
csrrs x14, fflags, x0
li x12, 2415919065
amomax.w x19, x19, (x12)
fmv.x.w x18, f18
csrrs x17, fflags, x0
fmadd.d f17, f19, f13, f18, dyn
csrrs x13, fflags, x0
li x10, 2415919054
amomax.d.aq x18, x19, (x10)
li x12, 2415919055
amoand.w.aqrl x13, x19, (x12)
ctz x17, x18
bclri x17, x20, 52
fmv.x.w x13, f15
csrrs x16, fflags, x0
fence ior, io
c.andi x14, 13
fmv.d.x f16, x17
csrrs x16, fflags, x0
flt.s x13, f15, f20
csrrs x16, fflags, x0
fle.d x19, f17, f13
csrrs x16, fflags, x0
li x12, 2415919064
amoor.w x16, x13, (x12)
fdiv.s f17, f17, f18, dyn
csrrs x13, fflags, x0
ctzw x14, x14
remu x16, x19, x19
sra x13, x14, x19
li x9, 2415919042
amominu.d.aqrl x20, x13, (x9)
sext.b x15, x19
fmsub.s f15, f13, f15, f13, rmm
csrrs x13, fflags, x0
fcvt.w.s x15, f18, rup
csrrs x18, fflags, x0
fmsub.d f16, f20, f13, f16, rdn
csrrs x15, fflags, x0
fadd.s f18, f20, f16, dyn
csrrs x18, fflags, x0
fltq.s x19, f15, f17
csrrs x19, fflags, x0
fsgnj.d f19, f16, f14
csrrs x14, fflags, x0
li x8, 2415919066
amoswap.d.aqrl x19, x14, (x8)
fclass.s x19, f19
csrrs x14, fflags, x0
li x12, 2415919045
sd x14, 0(x12)
li x8, 2415919053
fsw f15, 4(x8)
csrrs x14, fflags, x0
li x10, 2415919069
amoswap.d.rl x13, x15, (x10)
div x15, x19, x15
sltu x16, x15, x17
fleq.s x17, f13, f15
csrrs x16, fflags, x0
li x12, 2415919051
lb x14, 0(x12)
ctz x15, x19
fence.tso
li x12, 2415919041
amoxor.w x18, x18, (x12)
fsgnjn.s f18, f15, f20
csrrs x15, fflags, x0
fli.s f13, 0x1.0p-15
csrrs x17, fflags, x0
li x11, 2415919041
sb x14, 4(x11)
addw x13, x15, x20
li x11, 2415919034
amomin.d.rl x17, x19, (x11)
divuw x16, x19, x15
fmv.x.d x18, f13
csrrs x15, fflags, x0
c.ebreak
c.subw x15, x15
fmul.s f16, f16, f18, rup
csrrs x17, fflags, x0
bseti x14, x13, 38
add x14, x15, x16
cpop x13, x14
fle.s x18, f19, f16
csrrs x18, fflags, x0
fmadd.d f14, f17, f20, f13, rtz
csrrs x13, fflags, x0
slt x18, x13, x15
fclass.d x18, f18
csrrs x15, fflags, x0
c.xor x13, x13
fmsub.s f16, f14, f14, f16, rmm
csrrs x15, fflags, x0
li x10, 2415919033
lw x20, 7(x10)
fcvt.d.s f16, f19
csrrs x13, fflags, x0
fence.i
fsub.s f16, f16, f20, dyn
csrrs x18, fflags, x0
li x10, 2415919045
c.sw x15, 0(x10)
ctzw x20, x15
fcvt.wu.d x20, f20, dyn
csrrs x17, fflags, x0
fmadd.s f17, f16, f13, f17, dyn
csrrs x14, fflags, x0
feq.d x13, f18, f16
csrrs x18, fflags, x0
fence.i
fltq.d x15, f19, f17
csrrs x18, fflags, x0
slli x15, x14, 12
slti x16, x16, 1125
li x11, 2415919037
ld x19, 11(x11)
sraw x20, x18, x17
flt.d x20, f18, f15
csrrs x17, fflags, x0
li x11, 2415919063
c.sd x14, 8(x11)
fence.i
li x8, 2415919071
lhu x16, 3(x8)
fmaxm.s f13, f14, f15
csrrs x14, fflags, x0
li x18, 2966279286539214016
csrrw x17, dpc, x18
cpop x17, x15
fsgnj.s f14, f16, f19
csrrs x14, fflags, x0
c.sub x15, x15
li x10, 2415919048
amomax.d.rl x14, x13, (x10)
fcvt.s.d f13, f19, rup
csrrs x16, fflags, x0
fmaxm.d f17, f17, f13
csrrs x18, fflags, x0
li x8, 2415919048
amoswap.w.rl x17, x15, (x8)
li x12, 2415919039
amomin.w.aq x14, x16, (x12)
li x11, 2415919040
fld f17, 13(x11)
csrrs x15, fflags, x0
fltq.s x19, f18, f14
csrrs x15, fflags, x0
fminm.s f13, f17, f17
csrrs x13, fflags, x0
remw x17, x18, x17
li x12, 2415919062
amoand.d.aq x15, x16, (x12)
rem x13, x18, x17
fsqrt.s f19, f17, rne
csrrs x14, fflags, x0
li x8, 2415919065
amoor.d.aqrl x15, x17, (x8)
fsub.s f20, f15, f15, dyn
csrrs x18, fflags, x0
fli.d f20, 0.25
csrrs x16, fflags, x0
fltq.s x13, f18, f20
csrrs x20, fflags, x0
c.ebreak
fcvt.wu.d x16, f14, dyn
csrrs x20, fflags, x0
fclass.s x13, f14
csrrs x17, fflags, x0
fsub.d f18, f13, f16, rmm
csrrs x13, fflags, x0
fmv.x.w x13, f15
csrrs x19, fflags, x0
fnmsub.d f15, f19, f19, f14, rne
csrrs x14, fflags, x0
fmv.w.x f20, x14
csrrs x16, fflags, x0
sra x17, x17, x20
li x12, 2415919035
flw f16, 2(x12)
csrrs x20, fflags, x0
sh3add.uw x13, x13, x18
li x2, 2415919038
c.lwsp x16, 12(sp)
li x11, 2415919039
c.sd x13, 8(x11)
maxu x14, x14, x20
divuw x13, x17, x20
li x10, 2415919058
amoor.d x18, x15, (x10)
fence.i
li x2, 2415919068
c.lwsp x14, 12(sp)
fle.d x14, f16, f17
csrrs x17, fflags, x0
c.addi x14, 24
fcvt.w.s x13, f19, rne
csrrs x18, fflags, x0
divw x15, x15, x14
addiw x18, x13, 341
div x14, x20, x19
fround.d f16, f18, rne
csrrs x17, fflags, x0
add x18, x18, x20
fcvt.lu.s x20, f20, rup
csrrs x20, fflags, x0
c.addi x15, 13
li x9, 2415919042
amoxor.w x17, x18, (x9)
ori x19, x15, 260
fminm.s f19, f17, f16
csrrs x16, fflags, x0
fmaxm.d f19, f14, f13
csrrs x19, fflags, x0
fcvt.w.d x18, f15, rne
csrrs x20, fflags, x0
fdiv.d f16, f13, f20, dyn
csrrs x16, fflags, x0
fsgnj.s f20, f16, f14
csrrs x16, fflags, x0
c.nop
addi x20, x18, 120
li x11, 2415919045
amoand.w.aq x17, x13, (x11)
divu x15, x20, x15
srliw x16, x16, 1
bext x14, x20, x14
fminm.d f20, f14, f18
csrrs x13, fflags, x0
li x12, 2415919059
flw f17, 15(x12)
csrrs x20, fflags, x0
mulhsu x16, x15, x20
c.li x16, -21
fmsub.d f18, f15, f18, f16, dyn
csrrs x13, fflags, x0
fcvt.s.w f20, x15, dyn
csrrs x15, fflags, x0
li x9, 2415919051
fsd f16, 9(x9)
csrrs x16, fflags, x0
sext.h x20, x13
fence ir, irw
fcvt.lu.d x17, f18, rmm
csrrs x16, fflags, x0
sraw x15, x16, x13
fence.i
add x20, x15, x16
fadd.s f19, f17, f16, rne
csrrs x20, fflags, x0
fmadd.d f17, f15, f13, f15, dyn
csrrs x17, fflags, x0
li x9, 2415919069
amoxor.w.rl x18, x16, (x9)
fdiv.d f15, f17, f13, dyn
csrrs x20, fflags, x0
maxu x19, x17, x13
csrrci x17, fflags, 14
addi x18, x17, 460
c.subw x13, x14
add.uw x13, x14, x18
bclr x15, x16, x18
feq.s x13, f13, f19
csrrs x18, fflags, x0
orc.b x14, x15
c.addi x18, -4
rem x16, x13, x13
fence.tso
c.srli x14, 61
li x10, 2415919056
lhu x15, 10(x10)
lui x18, 65536
binvi x17, x14, 45
li x8, 2415919032
amoadd.d.rl x20, x19, (x8)
li x11, 2415919064
c.sd x15, 16(x11)
srli x20, x15, 35
c.sub x15, x15
c.srai x15, 18
feq.s x20, f18, f14
csrrs x17, fflags, x0
remuw x17, x15, x19
fcvt.wu.s x16, f14, rne
csrrs x20, fflags, x0
fsqrt.s f15, f13, rmm
csrrs x20, fflags, x0
fence.i
fsgnjn.d f15, f18, f20
csrrs x16, fflags, x0
li x10, 2415919038
amomax.d.rl x18, x18, (x10)
li x2, 2415919066
c.swsp x15, 0(sp)
add x17, x16, x15
slti x19, x17, -1159
li x12, 2415919049
c.sw x14, 12(x12)
fclass.d x18, f13
csrrs x20, fflags, x0
fcvt.wu.s x17, f14, dyn
csrrs x18, fflags, x0
slliw x15, x17, 16
li x8, 2415919041
amomin.d x18, x16, (x8)
maxu x19, x15, x16
sext.h x16, x15
flt.d x18, f19, f14
csrrs x16, fflags, x0
remw x17, x19, x17
li x11, 2415919062
lw x16, 14(x11)
mulhsu x18, x18, x14
maxu x13, x17, x15
mulhsu x20, x16, x18
c.lui x18, 0xfffe3
li x10, 2415919071
amoor.w.aqrl x18, x17, (x10)
sllw x15, x16, x18
c.srli x13, 10
rem x20, x19, x19
c.xor x14, x14
froundnx.d f19, f14, rdn
csrrs x18, fflags, x0
fle.d x18, f19, f16
csrrs x19, fflags, x0
cpopw x18, x15
li x10, 2415919036
amominu.w.rl x16, x13, (x10)
flt.s x20, f15, f14
csrrs x15, fflags, x0
fli.d f20, min
csrrs x14, fflags, x0
fcvt.d.wu f16, x14
csrrs x15, fflags, x0
li x12, 2415919044
c.lw x13, 0(x12)
li x11, 2415919068
amoxor.d.aq x14, x13, (x11)
fround.s f13, f13, rdn
csrrs x16, fflags, x0
fmax.d f17, f18, f20
csrrs x17, fflags, x0
remuw x16, x14, x13
rem x19, x19, x20
fmsub.d f19, f16, f18, f20, rtz
csrrs x16, fflags, x0
sh1add.uw x19, x18, x17
li x11, 2415919062
amomax.d.rl x14, x19, (x11)
c.lui x16, 0xffffd
fle.d x13, f20, f15
csrrs x13, fflags, x0
fence.i
sh3add.uw x15, x18, x19
fmaxm.s f19, f19, f20
csrrs x19, fflags, x0
sraw x15, x13, x14
min x18, x16, x14
fli.s f14, 0x1.0p-4
csrrs x15, fflags, x0
froundnx.d f13, f15, rdn
csrrs x17, fflags, x0
sh1add x19, x15, x18
c.srli x13, 16
li x8, 2415919053
lbu x17, 10(x8)
fence.i
srli x17, x16, 4
maxu x18, x20, x16
fminm.d f19, f19, f20
csrrs x14, fflags, x0
fmsub.s f19, f20, f15, f20, rtz
csrrs x20, fflags, x0
maxu x20, x19, x18
fle.s x14, f20, f16
csrrs x18, fflags, x0
fcvt.d.s f18, f15
csrrs x13, fflags, x0
fsgnjn.s f18, f14, f18
csrrs x18, fflags, x0
li x2, 2415919050
c.lwsp x15, 4(sp)
li x11, 2415919062
amomin.d.rl x17, x17, (x11)
minu x14, x18, x19
binv x19, x18, x18
fli.s f13, 0.625
csrrs x13, fflags, x0
bseti x19, x14, 9
fsub.d f13, f17, f15, dyn
csrrs x20, fflags, x0
li x9, 2415919056
flw f17, 16(x9)
csrrs x13, fflags, x0
li x10, 2415919067
c.sd x14, 8(x10)
fcvt.l.d x15, f15, dyn
csrrs x13, fflags, x0
max x20, x19, x16
fli.d f17, 16.0
csrrs x20, fflags, x0
fcvt.w.d x16, f18, rmm
csrrs x18, fflags, x0
mulhsu x20, x17, x14
li x10, 2415919032
c.sd x14, 0(x10)
li x9, 2415919066
sw x15, 13(x9)
fcvt.d.w f20, x15
csrrs x19, fflags, x0
bset x18, x18, x13
fclass.d x16, f15
csrrs x20, fflags, x0
c.li x17, 11
li x11, 2415919063
amoadd.d.aq x15, x19, (x11)
xor x14, x19, x13
mulw x17, x20, x17
li x10, 2415919043
amomax.w.aq x19, x17, (x10)
mulhsu x15, x18, x16
c.nop
li x10, 2415919040
amomaxu.w.rl x18, x13, (x10)
li x2, 2415919039
c.swsp x20, 4(sp)
sltu x16, x16, x15
sh1add.uw x17, x15, x19
li x8, 2415919055
amoor.d.aqrl x16, x15, (x8)
fli.s f16, 0.625
csrrs x17, fflags, x0
sraw x17, x18, x13
li x2, 2415919059
c.ldsp x14, 16(sp)
li x9, 2415919033
ld x16, 5(x9)
divw x19, x14, x17
remw x20, x19, x16
mulw x16, x14, x19
fclass.d x18, f17
csrrs x20, fflags, x0
sraiw x15, x20, 28
mul x19, x14, x17
fli.d f17, 128.0
csrrs x17, fflags, x0
fsgnjx.d f13, f14, f13
csrrs x14, fflags, x0
clzw x15, x20
li x11, 2415919057
lbu x20, 11(x11)
orc.b x19, x19
li x10, 2415919057
lwu x16, 5(x10)
fminm.s f20, f16, f19
csrrs x19, fflags, x0
c.add x15, x20
fmax.s f19, f20, f16
csrrs x20, fflags, x0
fence.i
fnmsub.d f17, f16, f17, f14, dyn
csrrs x13, fflags, x0
c.mv x17, x16
c.srai x13, 59
fmsub.d f14, f18, f14, f15, rne
csrrs x17, fflags, x0
or x18, x20, x14
fcvt.w.s x18, f19, rmm
csrrs x19, fflags, x0
fmadd.s f13, f20, f14, f16, dyn
csrrs x14, fflags, x0
remu x13, x14, x15
li x9, 2415919060
amoxor.d.rl x16, x14, (x9)
fcvt.s.w f17, x14, rtz
csrrs x14, fflags, x0
fmin.d f14, f16, f17
csrrs x16, fflags, x0
c.nop
li x9, 2415919049
amomin.d.rl x15, x17, (x9)
bclr x19, x18, x14
srliw x20, x20, 4
fcvt.lu.s x20, f13, dyn
csrrs x18, fflags, x0
srl x19, x14, x20
li x11, 2415919038
fld f14, 8(x11)
csrrs x19, fflags, x0
fcvt.s.lu f17, x20, dyn
csrrs x15, fflags, x0
li x11, 2415919065
amomax.d.rl x19, x15, (x11)
c.mv x17, x18
remuw x17, x17, x20
max x18, x15, x16
fsub.d f15, f20, f19, dyn
csrrs x20, fflags, x0
li x11, 2415919059
amoadd.w.rl x13, x20, (x11)
c.srli x13, 52
rem x18, x19, x15
sh1add x13, x15, x20
sh2add.uw x14, x18, x19
li x2, 2415919046
c.lwsp x18, 8(sp)
slli.uw x15, x19, 43
binv x19, x19, x17
fcvt.l.d x15, f13, dyn
csrrs x18, fflags, x0
c.xor x15, x14
li x12, 2415919037
amomax.d.aq x16, x15, (x12)
orc.b x13, x20
ori x20, x13, -433
slti x14, x13, 1083
ctz x18, x15
fnmsub.s f18, f15, f19, f19, rne
csrrs x20, fflags, x0
fsub.s f20, f17, f17, dyn
csrrs x16, fflags, x0
sraw x18, x20, x17
mulhu x17, x16, x13
sltu x18, x19, x13
slli x18, x13, 3
fcvt.d.s f16, f18
csrrs x17, fflags, x0
fence.i
addiw x13, x18, -112
li x9, 2415919047
sb x14, 11(x9)
fence iorw, orw
mulhu x13, x20, x19
li x11, 2415919071
sb x15, 8(x11)
li x9, 2415919051
amominu.d.aqrl x14, x16, (x9)
li x10, 2415919049
amoor.w.aq x17, x20, (x10)
cpop x18, x17
add.uw x17, x18, x13
fsub.s f13, f14, f19, dyn
csrrs x19, fflags, x0
bseti x19, x14, 53
or x17, x13, x14
fltq.d x19, f14, f15
csrrs x17, fflags, x0
li x9, 2415919066
flw f17, 1(x9)
csrrs x17, fflags, x0
fmadd.d f19, f15, f19, f14, dyn
csrrs x17, fflags, x0
sltu x13, x17, x20
c.mv x13, x19
zext.h x16, x17
li x10, 2415919050
c.lw x15, 8(x10)
fmsub.s f19, f17, f17, f14, dyn
csrrs x17, fflags, x0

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