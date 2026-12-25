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
li x13, 0x58261cbdeac3c853
li x14, 0x58adbe9da87d5e14
li x15, 0xe4fd7f1f9e819a1
li x16, 0x4bd6e792f7e97f42
li x17, 0xb7e02e126faca8b8
li x18, 0x3e94a51a7e723a90
li x19, 0x62754f4b69092558
li x20, 0x5e27db81700989b0
li x8, 0xd741c1b934cad542
fmv.d.x f13, x8
li x8, 0x13f02af945973deb
fmv.d.x f14, x8
li x8, 0xc502cc6391ce25cf
fmv.d.x f15, x8
li x8, 0x9ac13a5bf37ff975
fmv.d.x f16, x8
li x8, 0xf828f65e3b846918
fmv.d.x f17, x8
li x8, 0x5ba588d0c633ec11
fmv.d.x f18, x8
li x8, 0xbaf3bf69f763785e
fmv.d.x f19, x8
li x8, 0x48999362d640388b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x98ed87ee9b1fef57
sd x10, 0(x9)
li x10, 0x99a8a7027192813e
sd x10, 8(x9)
li x10, 0xe75c944daec163c5
sd x10, 16(x9)
li x10, 0x15bd32e1484caa87
sd x10, 24(x9)
li x10, 0x920bf38098d9211d
sd x10, 32(x9)
li x10, 0xb59119fa73b3eaf1
sd x10, 40(x9)
li x10, 0xbea65d9f3ef43286
sd x10, 48(x9)
li x10, 0x3facc4f54624aab
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
sltiu x17, x20, -730
c.lui x16, 0xffff0
fcvt.d.l f14, x13, dyn
csrrs x17, fflags, x0
fminm.d f20, f19, f19
csrrs x19, fflags, x0
srli x13, x16, 30
li x2, 2415919043
c.ldsp x20, 8(sp)
fadd.s f17, f19, f13, dyn
csrrs x18, fflags, x0
max x13, x13, x16
fdiv.d f19, f20, f13, rtz
csrrs x14, fflags, x0
li x11, 2415919061
amomaxu.d.aq x20, x19, (x11)
bclr x20, x18, x19
c.subw x14, x13
mulw x19, x18, x14
rem x16, x18, x18
c.sub x13, x15
fsgnjx.d f20, f20, f17
csrrs x16, fflags, x0
fcvt.d.l f20, x20, rne
csrrs x20, fflags, x0
slli.uw x17, x17, 61
srl x18, x14, x18
div x19, x14, x17
fcvt.s.d f16, f20, rtz
csrrs x18, fflags, x0
li x9, 2415919035
amoand.d.aqrl x13, x16, (x9)
c.nop
xori x20, x18, 15
cpopw x16, x13
fcvt.d.l f14, x19, rne
csrrs x17, fflags, x0
feq.d x13, f16, f14
csrrs x14, fflags, x0
fmin.d f20, f15, f14
csrrs x14, fflags, x0
fsgnjn.d f19, f16, f15
csrrs x20, fflags, x0
fadd.d f15, f15, f20, dyn
csrrs x20, fflags, x0
mulhsu x13, x20, x20
fmin.d f16, f18, f17
csrrs x13, fflags, x0
ori x14, x14, -1984
li x9, 2415919071
lh x14, 2(x9)
fclass.s x20, f16
csrrs x15, fflags, x0
srai x19, x14, 61
fence.i
flt.d x13, f19, f19
csrrs x14, fflags, x0
fcvt.lu.d x19, f17, dyn
csrrs x14, fflags, x0
li x12, 2415919069
sd x16, 15(x12)
fsgnjx.s f13, f14, f20
csrrs x15, fflags, x0
li x8, 2415919034
sd x13, 12(x8)
fence.i
fence.i
fcvt.l.s x13, f14, rtz
csrrs x20, fflags, x0
c.and x15, x14
fclass.s x19, f20
csrrs x16, fflags, x0
li x12, 2415919040
amoadd.w x18, x13, (x12)
fnmsub.s f16, f17, f16, f17, rmm
csrrs x20, fflags, x0
fcvt.w.s x20, f17, dyn
csrrs x15, fflags, x0
remuw x14, x19, x20
min x18, x16, x15
li x11, 2415919057
amoor.d x16, x15, (x11)
csrrsi x15, mtval2, 13
sh2add x16, x16, x15
addi x16, x13, 1094
fmsub.s f16, f17, f20, f14, dyn
csrrs x14, fflags, x0
li x10, 2415919038
amomaxu.w.aqrl x13, x16, (x10)
fmsub.s f16, f16, f15, f14, dyn
csrrs x14, fflags, x0
add x14, x15, x16
fminm.d f20, f18, f16
csrrs x13, fflags, x0
li x12, 2415919058
amoxor.w.aq x16, x15, (x12)
froundnx.s f13, f20, dyn
csrrs x15, fflags, x0
li x8, 2415919064
ld x20, 8(x8)
fltq.d x17, f13, f18
csrrs x13, fflags, x0
binvi x15, x18, 10
slli x17, x17, 4
fmul.s f16, f17, f18, dyn
csrrs x17, fflags, x0
froundnx.d f19, f15, rne
csrrs x19, fflags, x0
fcvt.w.s x15, f18, rmm
csrrs x14, fflags, x0
li x2, 2415919069
c.sdsp x15, 8(sp)
remu x19, x17, x18
fsgnjx.s f16, f13, f16
csrrs x14, fflags, x0
fcvt.lu.d x17, f15, dyn
csrrs x14, fflags, x0
c.andi x14, 3
or x15, x20, x19
sh1add x20, x20, x17
c.or x14, x14
li x10, 2415919063
c.lw x13, 12(x10)
fsqrt.s f18, f18, rne
csrrs x13, fflags, x0
sh2add.uw x13, x20, x19
fence.i
fence.i
li x2, 2415919049
c.sdsp x16, 0(sp)
bclr x17, x17, x18
li x2, 2415919064
c.ldsp x14, 8(sp)
clz x17, x13
fence.i
fence.i
fdiv.s f14, f16, f18, rup
csrrs x16, fflags, x0
fsqrt.d f18, f14, dyn
csrrs x18, fflags, x0
li x10, 2415919068
amomax.w.aq x14, x17, (x10)
fmv.x.d x14, f14
csrrs x17, fflags, x0
li x8, 2415919066
flw f14, 10(x8)
csrrs x13, fflags, x0
c.addi16sp sp, 16
bseti x20, x16, 8
or x14, x18, x20
li x8, 2415919035
amominu.w x17, x18, (x8)
li x10, 2415919043
amoand.w x18, x14, (x10)
fmsub.s f18, f19, f17, f17, dyn
csrrs x17, fflags, x0
slli x14, x14, 39
fli.d f14, 1.5
csrrs x14, fflags, x0
slli.uw x18, x14, 29
srai x14, x15, 47
fcvt.d.lu f14, x17, dyn
csrrs x14, fflags, x0
fcvt.lu.s x15, f15, rdn
csrrs x16, fflags, x0
fminm.s f19, f15, f18
csrrs x19, fflags, x0
fcvt.w.d x16, f13, dyn
csrrs x14, fflags, x0
fli.s f20, 2.5
csrrs x18, fflags, x0
fcvt.d.lu f13, x19, dyn
csrrs x16, fflags, x0
ctzw x14, x18
mulw x15, x13, x13
divw x13, x13, x17
li x8, 2415919050
amoand.d.aq x15, x13, (x8)
slli.uw x17, x18, 50
froundnx.s f19, f20, dyn
csrrs x20, fflags, x0
fcvt.w.s x18, f13, rmm
csrrs x13, fflags, x0
sll x18, x18, x13
sll x16, x14, x17
li x12, 2415919071
amoor.w.aq x15, x13, (x12)
subw x16, x14, x19
or x13, x19, x13
li x8, 2415919051
c.lw x13, 8(x8)
li x8, 2415919063
lb x15, 16(x8)
fleq.d x16, f15, f20
csrrs x17, fflags, x0
bclri x20, x14, 43
subw x16, x16, x19
fcvt.wu.s x14, f13, rup
csrrs x14, fflags, x0
li x10, 2415919049
fsd f20, 16(x10)
csrrs x18, fflags, x0
sra x16, x13, x14
flt.d x14, f15, f17
csrrs x15, fflags, x0
li x10, 2415919051
lbu x19, 11(x10)
fmul.s f16, f19, f20, rup
csrrs x13, fflags, x0
li x9, 2415919055
amoadd.w.aqrl x14, x13, (x9)
fcvt.s.lu f20, x14, rup
csrrs x13, fflags, x0
li x10, 2415919071
flw f20, 16(x10)
csrrs x16, fflags, x0
c.lui x13, 0xfffeb
fmv.d.x f14, x20
csrrs x16, fflags, x0
fdiv.s f15, f17, f16, rne
csrrs x19, fflags, x0
li x10, 2415919057
amoswap.w.aqrl x17, x13, (x10)
fle.d x18, f16, f20
csrrs x13, fflags, x0
bclr x15, x19, x13
li x9, 2415919036
ld x13, 7(x9)
fence.i
li x8, 2415919067
amomax.w x18, x20, (x8)
sh1add.uw x18, x17, x20
fcvt.d.wu f14, x18
csrrs x16, fflags, x0
srliw x15, x16, 29
fsgnjx.s f15, f19, f19
csrrs x17, fflags, x0
fnmsub.s f15, f16, f19, f16, rdn
csrrs x18, fflags, x0
fnmsub.d f16, f15, f13, f20, rne
csrrs x13, fflags, x0
c.xor x15, x15
li x11, 2415919067
lwu x20, 6(x11)
fence.tso
li x10, 2415919057
amominu.d.aqrl x16, x20, (x10)
li x10, 2415919037
sb x18, 3(x10)
ori x18, x18, -1671
xor x16, x19, x16
div x14, x20, x13
maxu x16, x20, x13
xor x17, x17, x19
mulhu x19, x13, x18
c.add x17, x14
fle.s x16, f18, f19
csrrs x14, fflags, x0
li x11, 2415919055
amomax.d x14, x16, (x11)
addiw x20, x14, 96
sh2add.uw x16, x19, x16
li x9, 2415919032
c.sd x14, 0(x9)
slt x14, x15, x20
bclr x19, x14, x16
c.li x15, 18
c.addi x20, -20
li x10, 2415919071
amomax.w x20, x15, (x10)
fround.d f20, f19, rtz
csrrs x14, fflags, x0
remu x14, x18, x16
c.addw x15, x15
fmadd.d f16, f14, f15, f16, dyn
csrrs x17, fflags, x0
fcvt.wu.s x15, f19, rup
csrrs x16, fflags, x0
xori x18, x17, -708
cpopw x16, x20
li x8, 2415919043
lwu x20, 12(x8)
fadd.d f19, f14, f18, rdn
csrrs x20, fflags, x0
fadd.s f19, f17, f13, rmm
csrrs x16, fflags, x0
bexti x20, x17, 47
fcvt.d.wu f16, x19
csrrs x15, fflags, x0
binv x16, x16, x14
feq.d x18, f15, f18
csrrs x20, fflags, x0
fcvt.s.d f18, f19, rne
csrrs x13, fflags, x0
fcvt.s.w f14, x17, rdn
csrrs x17, fflags, x0
fence.i
c.nop
fmin.d f20, f17, f16
csrrs x13, fflags, x0
slli x20, x16, 44
c.ebreak
sh3add x13, x20, x19
flt.s x16, f16, f13
csrrs x17, fflags, x0
sh3add x20, x13, x15
xor x14, x17, x13
flt.d x19, f16, f16
csrrs x17, fflags, x0
li x10, 2415919056
amoadd.d.aqrl x18, x16, (x10)
fnmsub.d f16, f16, f19, f15, rup
csrrs x14, fflags, x0
fltq.d x17, f20, f13
csrrs x20, fflags, x0
fnmadd.s f14, f13, f18, f20, rmm
csrrs x19, fflags, x0
cpop x18, x19
sh1add.uw x19, x20, x14
csrrci x20, time, 27
fsgnj.s f18, f16, f19
csrrs x16, fflags, x0
mul x14, x16, x15
fleq.s x16, f18, f17
csrrs x13, fflags, x0
li x11, 2415919066
c.sw x13, 12(x11)
feq.d x20, f14, f16
csrrs x14, fflags, x0
rem x16, x13, x20
lui x20, 20480
ori x17, x17, -391
fcvt.lu.d x20, f17, dyn
csrrs x18, fflags, x0
li x12, 2415919037
amoadd.d.rl x18, x16, (x12)
li x12, 2415919041
amomax.d.aqrl x18, x14, (x12)
flt.s x19, f14, f18
csrrs x17, fflags, x0
fcvt.w.s x20, f16, dyn
csrrs x16, fflags, x0
fsgnjn.s f18, f16, f16
csrrs x15, fflags, x0
li x11, 2415919043
amoor.d.rl x14, x13, (x11)
c.andi x14, -18
fcvt.lu.s x16, f19, dyn
csrrs x19, fflags, x0
remu x18, x15, x16
li x10, 2415919051
lb x15, 16(x10)
divuw x15, x18, x20
xor x13, x16, x17
fcvt.w.d x17, f19, dyn
csrrs x13, fflags, x0
li x11, 2415919071
lb x16, 7(x11)
li x2, 2415919054
c.sdsp x14, 0(sp)
fclass.s x16, f20
csrrs x17, fflags, x0
fmul.d f17, f19, f20, rtz
csrrs x15, fflags, x0
csrrci x19, frm, 19
sub x17, x13, x17
add.uw x15, x17, x15
fli.d f14, 0.5
csrrs x15, fflags, x0
fle.d x13, f14, f19
csrrs x19, fflags, x0
fmsub.s f17, f19, f19, f13, dyn
csrrs x14, fflags, x0
fmax.d f18, f15, f14
csrrs x16, fflags, x0
divw x19, x14, x15
sll x19, x13, x16
sraiw x19, x17, 9
c.addiw x18, -18
fnmadd.d f19, f16, f18, f16, dyn
csrrs x20, fflags, x0
fcvt.d.s f17, f14
csrrs x16, fflags, x0
fli.s f16, 2.0
csrrs x19, fflags, x0
xori x13, x18, -1735
li x10, 2415919056
amoor.w.aq x17, x13, (x10)
minu x15, x14, x20
fsgnjn.d f18, f13, f20
csrrs x15, fflags, x0
c.addi x17, 27
bclr x20, x13, x16
andi x19, x19, 1562
li x2, 2415919063
c.ldsp x19, 8(sp)
fmv.d.x f13, x15
csrrs x17, fflags, x0
srliw x16, x17, 25
fadd.s f20, f18, f15, rtz
csrrs x15, fflags, x0
fsgnjx.d f14, f17, f15
csrrs x18, fflags, x0
c.subw x13, x13
li x8, 2415919032
amoswap.w.aq x20, x19, (x8)
fcvt.d.wu f13, x16
csrrs x13, fflags, x0
li x12, 2415919047
amoand.d x17, x20, (x12)
bset x13, x15, x13
li x11, 2415919052
ld x14, 0(x11)
li x11, 2415919043
amomax.w.aq x18, x15, (x11)
fcvtmod.w.d x15, f20, rtz
csrrs x18, fflags, x0
addi x13, x13, -568
li x11, 2415919042
amoadd.w x19, x20, (x11)
minu x14, x14, x13
binv x14, x17, x19
fmul.s f19, f17, f20, dyn
csrrs x17, fflags, x0
c.xor x13, x13
srlw x18, x14, x18
fence orw, rw
fcvt.lu.s x18, f16, rup
csrrs x15, fflags, x0
and x18, x17, x20
sh3add.uw x14, x18, x15
li x12, 2415919043
amoadd.w.aq x13, x18, (x12)
fsgnjn.d f13, f19, f19
csrrs x20, fflags, x0
fmadd.s f16, f19, f18, f20, rdn
csrrs x16, fflags, x0
sh3add x14, x14, x15
fdiv.s f14, f14, f19, dyn
csrrs x14, fflags, x0
fcvt.l.d x14, f20, dyn
csrrs x14, fflags, x0
srlw x16, x19, x13
flt.d x18, f14, f16
csrrs x17, fflags, x0
li x11, 2415919047
amoxor.w.aqrl x14, x17, (x11)
li x9, 2415919072
amomin.w.aq x19, x17, (x9)
li x10, 2415919054
amominu.w.aqrl x19, x18, (x10)
li x12, 2415919035
amominu.w.aq x17, x14, (x12)
c.addw x15, x14
fcvt.s.lu f17, x13, rdn
csrrs x13, fflags, x0
remuw x17, x19, x16
binvi x18, x17, 25
li x11, 2415919057
amoadd.d.aq x19, x14, (x11)
bexti x14, x20, 13
srli x16, x20, 24
li x11, 2415919045
amoxor.d.rl x19, x20, (x11)
addiw x14, x19, 1673
sub x16, x15, x20
andi x19, x17, 1404
fcvt.s.l f16, x13, rmm
csrrs x14, fflags, x0
fmaxm.s f14, f20, f13
csrrs x14, fflags, x0
fmul.d f19, f17, f13, dyn
csrrs x15, fflags, x0
clzw x14, x18
clz x13, x15
fence i, io
c.addw x13, x13
li x10, 2415919050
lh x13, 7(x10)
sllw x14, x19, x16
feq.d x16, f18, f16
csrrs x16, fflags, x0
sraiw x16, x15, 30
fence.i
subw x18, x15, x16
fsqrt.s f20, f14, dyn
csrrs x18, fflags, x0
add.uw x14, x13, x16
mulhu x15, x18, x13
fence.tso
fmax.s f17, f15, f18
csrrs x13, fflags, x0
addiw x19, x18, 130
c.addi16sp sp, 16
fmadd.s f14, f13, f20, f14, rtz
csrrs x16, fflags, x0
li x12, 2415919057
amoor.d x13, x16, (x12)
fadd.s f19, f13, f18, dyn
csrrs x14, fflags, x0
fmv.w.x f14, x18
csrrs x19, fflags, x0
sext.h x20, x18
fdiv.d f13, f18, f15, dyn
csrrs x13, fflags, x0
froundnx.d f19, f13, dyn
csrrs x15, fflags, x0
li x11, 2415919061
ld x18, 12(x11)
li x9, 2415919067
fld f18, 3(x9)
csrrs x17, fflags, x0
c.add x13, x18
bseti x15, x13, 24
fnmsub.d f16, f18, f16, f17, dyn
csrrs x18, fflags, x0
add.uw x17, x15, x13
ctzw x14, x18
c.addw x15, x14
bclr x13, x16, x14
li x9, 2415919048
c.sd x15, 0(x9)
slti x16, x13, -1132
li x11, 2415919041
amoswap.d.aqrl x17, x20, (x11)
ctz x13, x15
orc.b x19, x17
li x8, 2415919066
c.lw x14, 8(x8)
fcvt.s.d f19, f17, rdn
csrrs x13, fflags, x0
c.and x15, x13
fcvt.w.s x13, f19, rtz
csrrs x15, fflags, x0
ori x20, x14, -1659
bseti x17, x13, 32
li x11, 2415919069
sb x17, 6(x11)
fnmadd.d f18, f18, f15, f13, rmm
csrrs x19, fflags, x0
slti x20, x18, 1881
fadd.s f17, f15, f18, rne
csrrs x17, fflags, x0
c.lui x19, 0xfffe8
bexti x13, x19, 11
remu x13, x19, x13
li x9, 2415919062
lhu x17, 9(x9)
zext.h x19, x15
fsqrt.s f18, f20, rdn
csrrs x15, fflags, x0
xori x16, x15, 612
li x12, 2415919071
amoswap.w x19, x19, (x12)
li x11, 2415919047
sb x20, 5(x11)
li x12, 2415919043
fsw f15, 4(x12)
csrrs x19, fflags, x0
fltq.s x13, f13, f15
csrrs x17, fflags, x0
maxu x14, x15, x17
fnmadd.s f13, f18, f15, f20, rtz
csrrs x16, fflags, x0
li x11, 2415919070
sw x14, 13(x11)
fsgnjx.d f13, f16, f14
csrrs x13, fflags, x0
mul x20, x14, x13
fence.i
fnmadd.d f18, f18, f17, f20, rtz
csrrs x20, fflags, x0
c.subw x13, x15
sext.h x14, x14
c.addw x15, x14
c.addw x14, x13
min x13, x16, x19
c.sub x15, x14
div x15, x16, x18
add.uw x18, x18, x15
fcvt.d.w f14, x14
csrrs x19, fflags, x0
fence ow, irw
li x11, 2415919050
lwu x20, 0(x11)
fmax.s f13, f13, f16
csrrs x19, fflags, x0
divu x15, x16, x20
minu x19, x20, x16
slli x15, x15, 57
li x8, 2415919034
amoadd.d.aq x13, x18, (x8)
sra x14, x18, x14
remuw x17, x19, x13
li x11, 2415919054
flw f20, 3(x11)
csrrs x16, fflags, x0
li x10, 2415919043
c.ld x15, 16(x10)
srai x14, x18, 31
fdiv.d f13, f20, f14, dyn
csrrs x17, fflags, x0
li x12, 2415919041
amomax.d.rl x19, x20, (x12)
c.li x20, 18
maxu x15, x19, x17
fmaxm.d f15, f18, f14
csrrs x14, fflags, x0
bseti x19, x17, 29
fmul.s f17, f13, f14, dyn
csrrs x16, fflags, x0
divu x14, x17, x14
li x12, 2415919052
amomaxu.w x14, x17, (x12)
c.nop
sraw x20, x16, x20
cpop x18, x15
divu x18, x16, x16
max x20, x14, x13
max x13, x17, x14
orc.b x16, x16
li x11, 2415919065
amoor.d.aqrl x13, x19, (x11)
fcvt.l.d x20, f20, dyn
csrrs x18, fflags, x0
c.sub x14, x14
froundnx.s f13, f18, dyn
csrrs x18, fflags, x0
fnmsub.d f19, f13, f18, f13, rdn
csrrs x17, fflags, x0
fcvt.s.lu f15, x18, dyn
csrrs x20, fflags, x0
cpop x16, x19
fdiv.s f16, f14, f18, rmm
csrrs x13, fflags, x0
sltu x20, x17, x16
fli.d f16, nan
csrrs x14, fflags, x0
fmax.s f17, f20, f16
csrrs x18, fflags, x0
fcvt.wu.s x20, f14, rne
csrrs x16, fflags, x0
srliw x14, x15, 29
fltq.d x15, f14, f15
csrrs x15, fflags, x0
fcvt.l.s x18, f14, dyn
csrrs x14, fflags, x0
fcvt.d.s f20, f16
csrrs x19, fflags, x0
c.addi x20, 11
fdiv.d f17, f19, f19, rtz
csrrs x17, fflags, x0
li x10, 2415919070
amoadd.d x20, x18, (x10)
sll x17, x17, x18
fsqrt.d f14, f15, rne
csrrs x16, fflags, x0
fmaxm.s f18, f20, f16
csrrs x17, fflags, x0
fsgnj.d f18, f18, f19
csrrs x15, fflags, x0
c.subw x15, x13
addw x17, x20, x18
fmin.d f13, f13, f17
csrrs x17, fflags, x0
c.subw x13, x13
flt.d x14, f16, f13
csrrs x19, fflags, x0
fleq.s x17, f16, f14
csrrs x16, fflags, x0
sext.h x17, x13
li x15, -3023824492315691537
csrrc x16, time, x15
fmv.w.x f20, x16
csrrs x20, fflags, x0
fle.s x17, f20, f16
csrrs x18, fflags, x0
fcvt.d.l f20, x19, rdn
csrrs x14, fflags, x0
fcvt.lu.d x20, f14, dyn
csrrs x17, fflags, x0
li x10, 2415919060
amoswap.d.aqrl x14, x17, (x10)
fsgnjn.d f16, f15, f17
csrrs x15, fflags, x0
srliw x19, x17, 26
fsgnjn.s f19, f17, f15
csrrs x18, fflags, x0
fclass.s x13, f13
csrrs x17, fflags, x0
sh2add.uw x20, x14, x13
slt x14, x18, x20
c.addw x15, x13
sh3add.uw x19, x17, x14
fltq.s x15, f13, f15
csrrs x13, fflags, x0
fcvtmod.w.d x18, f13, rtz
csrrs x13, fflags, x0
fcvt.wu.d x20, f15, rup
csrrs x17, fflags, x0
fcvt.w.d x14, f19, dyn
csrrs x19, fflags, x0
fsgnj.s f17, f14, f19
csrrs x19, fflags, x0
c.nop
ctzw x15, x14
addiw x20, x13, 955
sraiw x16, x14, 5
slt x18, x14, x20
fsub.d f16, f16, f15, rdn
csrrs x13, fflags, x0
fcvt.s.l f14, x18, dyn
csrrs x13, fflags, x0
fmadd.s f19, f13, f15, f20, rup
csrrs x17, fflags, x0
li x11, 2415919065
sd x20, 9(x11)
fence.i
fcvt.d.s f17, f14
csrrs x14, fflags, x0
fmv.x.d x19, f19
csrrs x15, fflags, x0
mulhu x19, x17, x15
li x12, 2415919058
sw x16, 15(x12)
sext.b x18, x14
binvi x16, x20, 24
mulw x18, x15, x19
c.slli x13, 52
c.addw x13, x15
fcvt.w.s x16, f13, dyn
csrrs x13, fflags, x0
li x8, 2415919058
amoand.d.aqrl x17, x18, (x8)
slli x16, x14, 54
c.srli x13, 7
fmadd.d f20, f18, f16, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919042
amomaxu.w.aqrl x13, x14, (x8)
fle.d x19, f20, f20
csrrs x15, fflags, x0
remw x15, x14, x15
clz x14, x15
srliw x19, x15, 31
c.addiw x18, -1
li x2, 2415919044
c.sdsp x20, 16(sp)
orc.b x16, x20
sll x17, x13, x18
slti x15, x13, 1940
fence ior, r
fcvt.w.s x14, f13, rtz
csrrs x20, fflags, x0
fsgnjx.d f19, f14, f16
csrrs x20, fflags, x0
sh2add x16, x14, x16
li x9, 2415919048
ld x19, 3(x9)
orc.b x13, x19
c.mv x16, x14
li x12, 2415919036
flw f19, 2(x12)
csrrs x19, fflags, x0
fmax.s f18, f15, f13
csrrs x13, fflags, x0
li x8, 2415919042
lb x14, 9(x8)
li x12, 2415919056
amominu.d.rl x17, x16, (x12)
subw x19, x14, x20
remuw x20, x15, x20
feq.d x20, f20, f15
csrrs x20, fflags, x0
c.mv x18, x15
fence.i
fleq.s x20, f14, f20
csrrs x18, fflags, x0
mulw x17, x15, x18
fcvt.l.d x18, f13, rup
csrrs x14, fflags, x0
srai x18, x20, 47
sh3add.uw x18, x15, x17
sext.b x15, x20
li x8, 2415919051
lh x18, 7(x8)
c.srai x14, 46
fnmadd.s f20, f19, f17, f13, rup
csrrs x13, fflags, x0
srai x18, x17, 48
fence.i
li x12, 2415919059
c.lw x13, 16(x12)
c.sub x15, x13
remuw x18, x17, x19
clz x14, x18
li x9, 2415919070
flw f15, 15(x9)
csrrs x20, fflags, x0
maxu x13, x18, x17
mulw x13, x15, x18
sext.h x19, x17
fmv.x.w x19, f19
csrrs x20, fflags, x0
fsqrt.d f15, f13, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2415919069
amomaxu.d.aq x17, x17, (x8)
xori x15, x15, -1907
c.srai x13, 27
sh1add x14, x20, x15
fence.i
li x11, 2415919055
c.lw x15, 8(x11)
fcvt.w.d x16, f13, rtz
csrrs x17, fflags, x0
fcvt.d.wu f14, x14
csrrs x14, fflags, x0
fdiv.d f19, f17, f14, dyn
csrrs x18, fflags, x0
srli x13, x15, 7
li x10, 2415919042
flw f17, 1(x10)
csrrs x16, fflags, x0
fmadd.d f19, f16, f16, f17, rne
csrrs x14, fflags, x0
slliw x18, x16, 6
c.slli x19, 15
fence.i
fcvt.w.d x16, f18, rup
csrrs x20, fflags, x0
fmax.s f20, f13, f16
csrrs x17, fflags, x0
fround.s f18, f17, rtz
csrrs x13, fflags, x0
fsgnjn.s f17, f19, f14
csrrs x19, fflags, x0
fmadd.s f19, f18, f20, f14, rmm
csrrs x17, fflags, x0
fround.s f16, f15, dyn
csrrs x20, fflags, x0
sh2add.uw x13, x17, x19
remw x17, x15, x15
ori x16, x16, 995
sh2add.uw x15, x15, x17
cpopw x18, x20
fleq.s x17, f15, f18
csrrs x14, fflags, x0
c.lui x17, 0xfffee
li x8, 2415919037
amoor.w x13, x13, (x8)
c.srli x14, 25
li x13, 3130644300125923103
csrrw x14, mtval, x13
binv x18, x15, x15
li x10, 2415919034
c.lw x13, 4(x10)
fence.i
fsub.s f14, f15, f13, rne
csrrs x20, fflags, x0
li x12, 2415919045
c.lw x14, 8(x12)
li x11, 2415919037
amomin.d.aq x15, x16, (x11)
flt.s x20, f18, f16
csrrs x16, fflags, x0
li x11, 2415919050
fsd f18, 10(x11)
csrrs x18, fflags, x0
slli x16, x17, 46
fmul.s f15, f20, f19, dyn
csrrs x13, fflags, x0
ori x16, x20, 392
fminm.d f20, f18, f20
csrrs x15, fflags, x0
fence.i
fcvt.w.d x17, f19, dyn
csrrs x16, fflags, x0
mulh x18, x17, x15
bclri x15, x13, 16
fcvt.w.d x17, f19, rne
csrrs x20, fflags, x0
fsub.d f16, f20, f13, rdn
csrrs x13, fflags, x0
li x17, 6916868897791706001
csrrs x20, cycle, x17
orc.b x19, x19
xor x15, x13, x20
fnmsub.d f15, f15, f16, f14, rup
csrrs x15, fflags, x0
li x10, 2415919067
c.ld x14, 0(x10)
flt.d x14, f18, f15
csrrs x20, fflags, x0
bset x14, x20, x17
fmv.x.w x14, f18
csrrs x15, fflags, x0
fcvt.wu.s x16, f19, rtz
csrrs x19, fflags, x0
li x2, 2415919039
c.swsp x16, 0(sp)
li x12, 2415919034
sd x19, 14(x12)
andi x19, x17, 687
fmaxm.s f17, f16, f18
csrrs x20, fflags, x0
li x9, 2415919034
amomin.d.aqrl x20, x19, (x9)
mulhu x19, x20, x14
fmadd.s f13, f16, f13, f14, dyn
csrrs x16, fflags, x0
fmax.d f19, f20, f15
csrrs x20, fflags, x0
fcvt.d.w f19, x18
csrrs x15, fflags, x0
li x11, 2415919058
amominu.d.rl x18, x15, (x11)
andi x17, x14, -1701
c.mv x16, x20
fcvt.d.s f13, f16
csrrs x16, fflags, x0
feq.s x13, f18, f20
csrrs x15, fflags, x0
li x11, 2415919068
amominu.d.aq x14, x20, (x11)
li x11, 2415919054
amominu.w.rl x15, x19, (x11)
fmaxm.d f14, f16, f17
csrrs x18, fflags, x0
cpop x16, x15
fsub.d f15, f14, f15, rtz
csrrs x16, fflags, x0
mulhsu x14, x18, x13
fltq.d x16, f14, f15
csrrs x14, fflags, x0
fmv.x.d x14, f14
csrrs x19, fflags, x0
sext.b x17, x13
fsgnj.s f13, f14, f13
csrrs x16, fflags, x0
li x10, 2415919072
fld f13, 2(x10)
csrrs x14, fflags, x0
li x12, 2415919057
amominu.w.aqrl x15, x13, (x12)
fsub.s f16, f17, f15, rdn
csrrs x15, fflags, x0
fence.tso
fcvt.w.d x19, f17, dyn
csrrs x20, fflags, x0
fcvt.wu.s x14, f20, rmm
csrrs x19, fflags, x0
c.andi x13, -1
lui x17, 770048
divw x15, x17, x18
lui x15, 360448
li x10, 2415919055
sw x13, 15(x10)
fminm.d f19, f19, f18
csrrs x19, fflags, x0
fcvt.w.s x14, f18, dyn
csrrs x14, fflags, x0
fence ir, ir
li x9, 2415919059
amoadd.w.rl x18, x20, (x9)
fcvt.l.d x19, f17, dyn
csrrs x16, fflags, x0
bclr x17, x13, x20
li x12, 2415919045
lw x18, 12(x12)
div x13, x20, x13
fcvt.d.wu f19, x19
csrrs x15, fflags, x0
ctzw x18, x20
remw x13, x17, x19
or x19, x20, x18
fdiv.s f17, f19, f16, dyn
csrrs x14, fflags, x0
fence.i
fsgnj.s f18, f17, f15
csrrs x20, fflags, x0
slti x14, x15, -1041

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