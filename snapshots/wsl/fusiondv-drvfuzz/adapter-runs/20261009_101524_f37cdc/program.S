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
li x13, 0xae966b67e1474caf
li x14, 0x7faf77e4587cab5d
li x15, 0xbb20ef10332261c3
li x16, 0x8f0fa41c342ef445
li x17, 0x585220d293ee91bd
li x18, 0x7837bb569d785bc8
li x19, 0x6cdb1ecbf653d915
li x20, 0x3aa5b97054fab8a2
li x8, 0x4648ea4121ab141d
fmv.d.x f13, x8
li x8, 0x2ccfe5cc35979cfb
fmv.d.x f14, x8
li x8, 0x1d571f7d64334ef3
fmv.d.x f15, x8
li x8, 0xdf02caa11644c879
fmv.d.x f16, x8
li x8, 0xbcada45b7fda2080
fmv.d.x f17, x8
li x8, 0x2da1b4050777ddf8
fmv.d.x f18, x8
li x8, 0x1252063f37b4496c
fmv.d.x f19, x8
li x8, 0x9d6f5ca738188cf1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeb70d9f540fd9033
sd x10, 0(x9)
li x10, 0x9f39438f680f2a1b
sd x10, 8(x9)
li x10, 0x3210f9d4296b556b
sd x10, 16(x9)
li x10, 0x8613eae73c15136e
sd x10, 24(x9)
li x10, 0xd90ce1d3e8734382
sd x10, 32(x9)
li x10, 0x47efd8ec7ce24b12
sd x10, 40(x9)
li x10, 0x42128cf0365ca298
sd x10, 48(x9)
li x10, 0x95fac218da86b48a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919070
c.ld x14, 8(x8)
fleq.s x20, f16, f18
csrrs x20, fflags, x0
li x10, 2415919072
sh x13, 14(x10)
fmin.s f18, f15, f19
csrrs x13, fflags, x0
fsqrt.s f16, f19, dyn
csrrs x18, fflags, x0
fsgnjx.d f14, f15, f18
csrrs x16, fflags, x0
fmaxm.d f18, f19, f17
csrrs x17, fflags, x0
fleq.s x13, f15, f16
csrrs x17, fflags, x0
fence.i
or x16, x14, x14
fcvt.w.d x17, f19, rmm
csrrs x13, fflags, x0
fcvt.d.l f13, x16, rdn
csrrs x19, fflags, x0
c.addi16sp sp, 16
sltiu x16, x18, 1452
fmv.x.w x14, f13
csrrs x18, fflags, x0
li x10, 2415919032
fsw f14, 9(x10)
csrrs x19, fflags, x0
fadd.s f19, f13, f19, rdn
csrrs x19, fflags, x0
divw x17, x13, x19
fmv.d.x f18, x19
csrrs x19, fflags, x0
fmul.s f18, f18, f13, dyn
csrrs x17, fflags, x0
fminm.d f19, f14, f14
csrrs x17, fflags, x0
bclri x19, x14, 21
fence.i
mulhsu x19, x20, x13
li x10, 2415919032
lhu x15, 7(x10)
srlw x13, x20, x14
minu x15, x17, x19
maxu x13, x16, x15
fsqrt.s f17, f17, rne
csrrs x13, fflags, x0
fsqrt.s f14, f20, rmm
csrrs x20, fflags, x0
sh2add x19, x19, x15
add x18, x20, x14
fence.i
li x8, 2415919051
amoand.w.aq x17, x13, (x8)
cpop x16, x13
fcvt.d.s f16, f17
csrrs x13, fflags, x0
fle.d x13, f19, f17
csrrs x19, fflags, x0
bexti x16, x14, 42
flt.s x20, f15, f14
csrrs x13, fflags, x0
clz x20, x20
add.uw x14, x18, x15
divuw x14, x13, x16
li x9, 2415919033
amoor.w.rl x17, x15, (x9)
fcvt.s.l f18, x13, rdn
csrrs x14, fflags, x0
csrrsi x16, cycle, 12
fmax.d f13, f19, f20
csrrs x16, fflags, x0
sltiu x17, x19, -1136
slt x13, x16, x19
sraw x19, x19, x13
addw x18, x14, x15
mulhsu x20, x20, x13
srai x14, x17, 51
sh1add.uw x16, x18, x19
li x11, 2415919044
amomaxu.w.rl x13, x14, (x11)
froundnx.s f17, f13, dyn
csrrs x14, fflags, x0
ctz x20, x16
fmadd.d f20, f13, f15, f15, rne
csrrs x15, fflags, x0
max x20, x18, x13
csrrci x16, mtval2, 24
feq.s x19, f14, f16
csrrs x15, fflags, x0
fence.i
c.addi x13, -13
li x9, 2415919067
amoor.w.aqrl x14, x16, (x9)
fle.s x13, f19, f15
csrrs x17, fflags, x0
bseti x15, x20, 60
c.mv x16, x18
slti x13, x18, -1423
fround.s f16, f18, rne
csrrs x17, fflags, x0
fcvtmod.w.d x20, f15, rtz
csrrs x16, fflags, x0
fcvt.l.d x20, f14, rdn
csrrs x18, fflags, x0
subw x18, x16, x20
c.mv x15, x19
binvi x16, x14, 61
fminm.s f18, f18, f18
csrrs x16, fflags, x0
froundnx.d f18, f16, rmm
csrrs x17, fflags, x0
li x9, 2415919042
amomax.w x16, x16, (x9)
fsub.s f20, f17, f13, rne
csrrs x18, fflags, x0
csrrsi x20, cycle, 23
min x15, x19, x18
feq.s x20, f15, f20
csrrs x13, fflags, x0
fmadd.s f16, f15, f19, f17, rdn
csrrs x15, fflags, x0
li x12, 2415919066
lhu x15, 9(x12)
fleq.d x15, f19, f15
csrrs x17, fflags, x0
mulhsu x20, x18, x16
bset x14, x16, x19
fminm.s f19, f20, f20
csrrs x20, fflags, x0
c.li x14, -25
fsgnj.d f18, f20, f14
csrrs x14, fflags, x0
addiw x16, x13, -1806
slli.uw x20, x13, 37
xori x20, x16, 1880
sh2add.uw x19, x17, x19
fsgnjn.s f14, f17, f15
csrrs x19, fflags, x0
sh1add.uw x14, x18, x14
orc.b x16, x15
bset x15, x19, x13
c.lui x13, 0xfffff
flt.d x14, f19, f17
csrrs x15, fflags, x0
fcvt.lu.d x16, f15, dyn
csrrs x15, fflags, x0
feq.d x18, f17, f17
csrrs x16, fflags, x0
c.addi x18, -18
fcvt.s.l f20, x13, rne
csrrs x13, fflags, x0
fli.s f19, 1.25
csrrs x20, fflags, x0
sraw x18, x18, x16
bseti x15, x19, 15
li x9, 2415919057
fsd f20, 13(x9)
csrrs x18, fflags, x0
fnmsub.s f16, f16, f19, f15, rtz
csrrs x13, fflags, x0
zext.h x19, x18
cpopw x18, x14
fence irw, iow
fmin.s f18, f18, f19
csrrs x17, fflags, x0
andi x13, x13, 1214
rem x18, x20, x19
fmul.s f19, f16, f16, dyn
csrrs x15, fflags, x0
fmaxm.s f17, f19, f16
csrrs x20, fflags, x0
li x11, 2415919061
amoswap.w.aq x17, x19, (x11)
c.li x17, 4
fmv.w.x f18, x14
csrrs x20, fflags, x0
li x8, 2415919052
fld f19, 14(x8)
csrrs x19, fflags, x0
xori x14, x17, -760
c.lui x18, 0xffffa
xori x16, x20, -893
slli.uw x20, x16, 44
c.mv x14, x15
fleq.s x15, f16, f13
csrrs x14, fflags, x0
fdiv.s f15, f18, f14, rne
csrrs x20, fflags, x0
fsgnjn.s f13, f17, f13
csrrs x17, fflags, x0
feq.d x19, f17, f20
csrrs x18, fflags, x0
fmax.s f18, f19, f13
csrrs x19, fflags, x0
fmin.d f15, f13, f15
csrrs x18, fflags, x0
li x12, 2415919049
amomaxu.w.rl x17, x17, (x12)
fmsub.s f17, f18, f20, f15, rmm
csrrs x19, fflags, x0
fli.d f16, 0x1.0p-4
csrrs x14, fflags, x0
fmsub.d f16, f13, f15, f15, dyn
csrrs x19, fflags, x0
fmul.d f17, f16, f16, rne
csrrs x20, fflags, x0
fcvt.d.s f13, f14
csrrs x16, fflags, x0
fdiv.d f14, f18, f18, rmm
csrrs x17, fflags, x0
fence.i
fclass.s x13, f15
csrrs x20, fflags, x0
c.nop
fmin.d f17, f15, f13
csrrs x13, fflags, x0
remu x18, x14, x17
fcvt.lu.s x18, f18, dyn
csrrs x20, fflags, x0
feq.d x18, f15, f17
csrrs x14, fflags, x0
srliw x14, x16, 12
li x11, 2415919061
amoadd.d.aq x17, x20, (x11)
slt x14, x20, x17
cpop x20, x18
fcvt.s.w f19, x16, dyn
csrrs x16, fflags, x0
max x17, x14, x13
srliw x19, x18, 22
slti x19, x13, -1293
max x13, x19, x19
fence.i
li x12, 2415919065
sb x20, 13(x12)
fence.tso
srai x17, x14, 19
fcvt.d.wu f18, x15
csrrs x18, fflags, x0
orc.b x15, x14
fnmadd.d f17, f18, f13, f19, dyn
csrrs x14, fflags, x0
fsub.s f13, f18, f13, dyn
csrrs x19, fflags, x0
maxu x14, x18, x16
divu x17, x16, x16
sh3add x16, x18, x17
fmul.s f15, f19, f19, dyn
csrrs x19, fflags, x0
fnmsub.s f14, f17, f16, f14, dyn
csrrs x14, fflags, x0
li x10, 2415919037
amomaxu.w x19, x14, (x10)
slli.uw x15, x17, 29
fcvt.d.wu f17, x17
csrrs x16, fflags, x0
fround.d f16, f14, rmm
csrrs x16, fflags, x0
sltu x17, x19, x18
mulw x17, x16, x15
li x9, 2415919033
amomin.w x13, x19, (x9)
csrrwi x17, cycle, 7
fcvt.d.lu f19, x20, dyn
csrrs x13, fflags, x0
fcvt.s.lu f17, x18, rmm
csrrs x16, fflags, x0
fmin.d f16, f17, f13
csrrs x20, fflags, x0
bext x19, x16, x19
fence.i
li x8, 2415919070
sd x20, 16(x8)
fence ow, ior
c.andi x14, 5
li x10, 2415919045
c.lw x14, 16(x10)
zext.h x13, x16
mulw x14, x13, x14
li x11, 2415919052
amominu.w x19, x18, (x11)
li x9, 2415919069
c.lw x13, 0(x9)
li x11, 2415919043
sw x19, 2(x11)
fmul.d f13, f20, f16, dyn
csrrs x15, fflags, x0
mulw x17, x17, x17
sh3add.uw x20, x20, x19
sraw x20, x14, x17
fmaxm.s f19, f15, f17
csrrs x17, fflags, x0
fence.tso
addw x17, x19, x15
zext.h x15, x14
and x14, x17, x20
fdiv.s f19, f20, f15, dyn
csrrs x13, fflags, x0
fclass.s x16, f13
csrrs x19, fflags, x0
fence.i
li x12, 2415919032
amoadd.d.aq x13, x18, (x12)
sltiu x18, x19, -1545
sllw x15, x13, x14
mul x14, x20, x14
srli x13, x13, 3
fsqrt.d f13, f17, rtz
csrrs x20, fflags, x0
c.srai x14, 8
sext.h x16, x18
li x12, 2415919049
amomaxu.w.aq x19, x19, (x12)
fcvt.d.wu f20, x15
csrrs x13, fflags, x0
lui x13, 860160
fcvt.d.w f20, x13
csrrs x16, fflags, x0
ctzw x17, x17
fmul.d f14, f18, f20, dyn
csrrs x18, fflags, x0
fmaxm.s f16, f20, f20
csrrs x20, fflags, x0
sltiu x13, x16, 948
li x11, 2415919041
lh x19, 14(x11)
li x11, 2415919065
c.lw x13, 4(x11)
sll x20, x16, x20
clz x19, x16
slti x13, x18, -1255
fcvt.s.lu f19, x20, dyn
csrrs x17, fflags, x0
slli x13, x18, 37
lui x15, 106496
c.srli x14, 38
fnmsub.s f13, f18, f15, f16, dyn
csrrs x13, fflags, x0
sh3add x18, x15, x19
fnmsub.d f13, f20, f16, f16, rdn
csrrs x14, fflags, x0
li x2, 2415919072
c.swsp x17, 8(sp)
fdiv.d f19, f13, f16, dyn
csrrs x20, fflags, x0
srai x18, x15, 39
fsqrt.s f15, f13, rtz
csrrs x20, fflags, x0
fsgnjn.s f20, f14, f13
csrrs x19, fflags, x0
c.slli x19, 23
fnmadd.s f16, f19, f19, f17, rtz
csrrs x17, fflags, x0
li x8, 2415919043
c.lw x15, 12(x8)
addw x17, x15, x14
c.li x18, -5
li x16, -5274482893821110443
csrrc x20, instret, x16
fnmsub.d f15, f13, f16, f15, rtz
csrrs x20, fflags, x0
orc.b x15, x18
c.ebreak
sltu x16, x13, x19
c.xor x13, x13
fence o, i
mulw x15, x20, x20
fle.s x13, f14, f18
csrrs x14, fflags, x0
li x8, 2415919061
amoand.w x20, x17, (x8)
fcvt.lu.d x20, f17, dyn
csrrs x16, fflags, x0
fence.tso
add x17, x17, x17
c.li x19, -16
ori x13, x19, -859
xor x16, x20, x13
bclri x16, x17, 54
c.sub x14, x14
li x10, 2415919052
amoand.w.aqrl x16, x20, (x10)
fsgnjx.d f14, f17, f17
csrrs x20, fflags, x0
fsgnjn.s f16, f16, f15
csrrs x17, fflags, x0
slli.uw x19, x16, 50
clz x18, x13
c.xor x15, x13
fence.i
fsgnjx.d f13, f18, f20
csrrs x19, fflags, x0
and x18, x19, x19
fmul.d f15, f15, f19, dyn
csrrs x14, fflags, x0
csrrwi x19, mscratch, 29
li x10, 2415919050
sw x15, 8(x10)
li x9, 2415919057
flw f13, 3(x9)
csrrs x19, fflags, x0
li x9, 2415919046
sw x15, 11(x9)
srl x17, x16, x18
xori x16, x17, -1037
sraiw x20, x17, 19
clz x13, x20
li x9, 2415919072
flw f20, 6(x9)
csrrs x13, fflags, x0
fround.d f13, f18, rdn
csrrs x17, fflags, x0
divuw x16, x15, x18
fence.i
fnmadd.d f18, f14, f19, f20, rne
csrrs x14, fflags, x0
fence.i
add x19, x17, x16
zext.h x19, x19
li x10, 2415919060
sh x13, 3(x10)
bclr x17, x17, x20
fence.i
fnmadd.d f18, f19, f14, f15, dyn
csrrs x19, fflags, x0
li x10, 2415919034
amomax.w.aqrl x14, x20, (x10)
li x8, 2415919051
amominu.d.rl x14, x19, (x8)
fltq.d x17, f13, f13
csrrs x14, fflags, x0
fence.i
li x12, 2415919035
amominu.d.rl x20, x13, (x12)
or x16, x20, x19
mul x18, x17, x14
fround.s f20, f16, dyn
csrrs x20, fflags, x0
ori x14, x14, 126
bset x18, x17, x13
sh1add x19, x20, x16
c.srli x13, 61
sh1add x15, x14, x20
max x19, x14, x14
fleq.s x18, f19, f14
csrrs x18, fflags, x0
li x9, 2415919054
c.lw x14, 16(x9)
li x2, 2415919071
c.lwsp x20, 8(sp)
subw x19, x17, x14
fminm.s f19, f17, f13
csrrs x18, fflags, x0
fsgnjn.s f16, f18, f16
csrrs x20, fflags, x0
li x11, 2415919052
amoadd.w.aqrl x17, x17, (x11)
fcvt.lu.d x19, f16, dyn
csrrs x17, fflags, x0
li x10, 2415919050
amoor.d.aqrl x13, x18, (x10)
sh2add.uw x16, x19, x17
li x2, 2415919065
c.ldsp x18, 0(sp)
c.ebreak
li x10, 2415919035
lw x15, 16(x10)
xor x15, x17, x19
li x11, 2415919066
amominu.w x20, x17, (x11)
fcvt.s.wu f18, x14, rdn
csrrs x19, fflags, x0
li x2, 2415919059
c.swsp x20, 12(sp)
fcvt.lu.d x15, f16, rup
csrrs x17, fflags, x0
andi x17, x20, -59
c.addi x17, 21
li x10, 2415919064
lbu x15, 2(x10)
fcvt.d.l f17, x20, rne
csrrs x13, fflags, x0
li x10, 2415919048
amoor.d.rl x13, x13, (x10)
fcvt.lu.s x16, f13, dyn
csrrs x17, fflags, x0
li x2, 2415919044
c.swsp x20, 4(sp)
sllw x13, x15, x18
li x11, 2415919066
lh x19, 7(x11)
divw x17, x13, x19
divu x14, x19, x19
fclass.s x20, f17
csrrs x17, fflags, x0
slli.uw x17, x13, 35
li x11, 2415919060
lbu x19, 0(x11)
fmsub.d f15, f17, f14, f20, rmm
csrrs x20, fflags, x0
andi x19, x16, -782
xori x14, x18, -1882
fmin.s f18, f16, f19
csrrs x17, fflags, x0
li x2, 2415919060
c.ldsp x16, 16(sp)
fmax.s f14, f15, f15
csrrs x19, fflags, x0
fdiv.s f19, f14, f19, rup
csrrs x13, fflags, x0
c.srai x13, 21
fcvt.d.l f20, x16, dyn
csrrs x14, fflags, x0
li x8, 2415919051
amomin.w.aq x15, x15, (x8)
li x9, 2415919057
amoswap.w.aqrl x14, x16, (x9)
fltq.d x18, f18, f13
csrrs x13, fflags, x0
div x13, x16, x15
li x12, 2415919047
sb x19, 16(x12)
fcvt.lu.d x13, f18, rup
csrrs x15, fflags, x0
max x19, x20, x14
andi x16, x20, 798
srai x17, x15, 4
fcvt.lu.s x15, f15, rmm
csrrs x18, fflags, x0
fence.i
fence.i
c.addi x17, -11
fnmadd.s f20, f13, f13, f14, dyn
csrrs x18, fflags, x0
fcvt.d.s f18, f14
csrrs x20, fflags, x0
fcvt.lu.s x20, f19, rne
csrrs x15, fflags, x0
sh3add.uw x17, x15, x15
fdiv.s f16, f19, f16, rne
csrrs x18, fflags, x0
fcvt.lu.d x15, f17, rtz
csrrs x19, fflags, x0
feq.s x15, f19, f16
csrrs x19, fflags, x0
sra x14, x16, x14
fmadd.d f17, f20, f16, f20, rne
csrrs x18, fflags, x0
fcvt.d.wu f20, x13
csrrs x13, fflags, x0
sltu x14, x17, x15
fminm.d f19, f14, f13
csrrs x20, fflags, x0
li x8, 2415919039
amoxor.w.rl x15, x19, (x8)
li x12, 2415919069
lbu x13, 0(x12)
c.mv x19, x14
li x9, 2415919052
amomax.d.aq x18, x20, (x9)
li x11, 2415919068
lb x13, 6(x11)
addw x15, x20, x13
fsgnj.s f16, f20, f18
csrrs x17, fflags, x0
fcvt.w.d x16, f20, dyn
csrrs x14, fflags, x0
add.uw x20, x15, x20
fmax.s f19, f15, f15
csrrs x18, fflags, x0
li x12, 2415919041
fld f20, 1(x12)
csrrs x18, fflags, x0
fcvtmod.w.d x16, f18, rtz
csrrs x14, fflags, x0
c.or x14, x15
c.xor x14, x15
fsgnj.s f18, f14, f16
csrrs x14, fflags, x0
c.lui x14, 0x16
remu x14, x16, x13
li x12, 2415919054
amomin.w x20, x13, (x12)
li x2, 2415919072
c.swsp x17, 16(sp)
fcvt.d.wu f20, x14
csrrs x17, fflags, x0
li x2, 2415919072
c.sdsp x20, 16(sp)
fdiv.s f19, f17, f16, dyn
csrrs x14, fflags, x0
fence ow, iorw
sraiw x14, x13, 19
fmin.s f19, f17, f17
csrrs x18, fflags, x0
froundnx.d f17, f17, dyn
csrrs x18, fflags, x0
c.or x15, x14
fltq.d x13, f20, f18
csrrs x14, fflags, x0
fsub.d f15, f14, f13, rtz
csrrs x14, fflags, x0
fmaxm.d f17, f19, f16
csrrs x17, fflags, x0
binv x18, x20, x16
li x9, 2415919041
amoswap.w.rl x16, x13, (x9)
max x15, x19, x14
mulhsu x17, x18, x15
fcvt.wu.d x17, f13, dyn
csrrs x15, fflags, x0
fmv.d.x f18, x13
csrrs x13, fflags, x0
fnmadd.d f19, f17, f15, f17, rtz
csrrs x20, fflags, x0
c.addi16sp sp, 16
bclr x15, x19, x20
maxu x13, x16, x17
bclr x17, x19, x19
bset x19, x13, x16
li x12, 2415919034
c.ld x15, 0(x12)
ctz x20, x17
li x8, 2415919037
amoor.w.rl x14, x15, (x8)
fcvt.d.s f15, f15
csrrs x17, fflags, x0
fmsub.d f20, f18, f14, f13, rdn
csrrs x15, fflags, x0
fnmsub.s f15, f16, f20, f15, dyn
csrrs x13, fflags, x0
li x2, 2415919057
c.ldsp x19, 8(sp)
slli.uw x15, x15, 49
slt x17, x15, x13
mulhsu x15, x20, x17
li x8, 2415919038
amominu.d.rl x14, x14, (x8)
fmv.d.x f16, x14
csrrs x17, fflags, x0
c.slli x14, 22
binv x14, x19, x19
srliw x19, x14, 8
fence.i
fmax.s f18, f19, f17
csrrs x13, fflags, x0
sra x15, x19, x16
fltq.s x15, f13, f16
csrrs x15, fflags, x0
li x8, 2415919065
amomax.d x16, x14, (x8)
li x10, 2415919032
fld f13, 14(x10)
csrrs x17, fflags, x0
fcvt.l.d x17, f14, dyn
csrrs x14, fflags, x0
lui x18, 126976
sh1add x17, x17, x16
li x10, 2415919067
fld f17, 12(x10)
csrrs x18, fflags, x0
fsgnjx.d f18, f17, f14
csrrs x14, fflags, x0
fence orw, i
fence.i
fmsub.s f14, f13, f15, f13, rup
csrrs x13, fflags, x0
remuw x19, x20, x15
fmadd.d f20, f14, f15, f14, rne
csrrs x17, fflags, x0
li x11, 2415919070
fsw f19, 5(x11)
csrrs x13, fflags, x0
srai x13, x15, 29
remu x13, x14, x20
lui x19, 946176
fminm.d f19, f18, f15
csrrs x20, fflags, x0
fnmsub.s f16, f15, f19, f19, rtz
csrrs x16, fflags, x0
fmin.d f18, f19, f13
csrrs x15, fflags, x0
li x20, -3554024765790567976
csrrw x17, dpc, x20
c.or x15, x15
fsgnjn.d f14, f17, f15
csrrs x15, fflags, x0
fcvt.w.d x20, f13, dyn
csrrs x20, fflags, x0
fleq.s x14, f19, f19
csrrs x15, fflags, x0
fcvt.s.l f20, x16, dyn
csrrs x18, fflags, x0
addiw x15, x20, 1151
c.xor x14, x14
maxu x17, x14, x16
subw x13, x18, x14
li x9, 2415919059
amomax.d.aq x13, x19, (x9)
fnmadd.d f14, f19, f15, f14, dyn
csrrs x14, fflags, x0
fmin.d f19, f20, f15
csrrs x19, fflags, x0
li x12, 2415919045
amoadd.w.aqrl x19, x14, (x12)
binv x20, x14, x15
fminm.d f20, f18, f13
csrrs x13, fflags, x0
fence.i
mulhu x15, x14, x13
cpopw x18, x17
sh3add x14, x18, x20
or x14, x14, x15
srli x18, x19, 23
mulh x13, x16, x14
c.subw x14, x14
div x13, x19, x15
fmul.s f14, f18, f18, dyn
csrrs x17, fflags, x0
li x10, 2415919072
flw f14, 12(x10)
csrrs x15, fflags, x0
li x8, 2415919059
amoand.w x20, x17, (x8)
fsqrt.d f13, f20, rmm
csrrs x13, fflags, x0
fli.d f16, 65536.0
csrrs x15, fflags, x0
remuw x14, x15, x17
li x9, 2415919056
amomin.d.aq x14, x15, (x9)
add.uw x17, x20, x17
max x17, x13, x17
sra x20, x18, x16
bclr x14, x16, x20
slti x17, x19, -365
fence.i
li x9, 2415919033
amomaxu.w.rl x16, x14, (x9)
fcvt.d.wu f14, x15
csrrs x14, fflags, x0
li x9, 2415919051
sb x16, 1(x9)
slliw x15, x20, 12
li x12, 2415919069
amoor.w.aq x15, x14, (x12)
fnmsub.s f20, f17, f13, f16, dyn
csrrs x15, fflags, x0
fmv.w.x f14, x19
csrrs x18, fflags, x0
fmv.x.w x17, f18
csrrs x14, fflags, x0
li x11, 2415919069
fld f15, 10(x11)
csrrs x19, fflags, x0
fmv.d.x f20, x15
csrrs x16, fflags, x0
sltiu x19, x20, -2034
li x11, 2415919036
fld f15, 0(x11)
csrrs x15, fflags, x0
li x2, 2415919063
c.lwsp x19, 12(sp)
fltq.s x18, f13, f20
csrrs x20, fflags, x0
fadd.s f18, f19, f20, rup
csrrs x17, fflags, x0
srli x15, x20, 23
slliw x15, x17, 10
c.srai x15, 15
cpopw x13, x16
fmsub.d f14, f14, f16, f16, rne
csrrs x13, fflags, x0
c.lui x20, 0xffff8
c.ebreak
fmadd.d f20, f17, f18, f20, dyn
csrrs x19, fflags, x0
fnmsub.d f19, f15, f14, f15, rmm
csrrs x16, fflags, x0
li x11, 2415919041
amoadd.w.aq x19, x19, (x11)
li x2, 2415919039
c.ldsp x15, 0(sp)
li x12, 2415919054
amoand.w.rl x13, x14, (x12)
c.lui x14, 0xc
minu x16, x15, x20
fence.tso
li x10, 2415919060
c.sd x15, 8(x10)
li x9, 2415919047
amomaxu.d.aqrl x20, x20, (x9)
bset x20, x15, x15
fmul.d f13, f17, f13, dyn
csrrs x19, fflags, x0
li x12, 2415919068
lb x18, 1(x12)
fsub.d f16, f15, f18, dyn
csrrs x16, fflags, x0
li x10, 2415919070
c.sw x15, 4(x10)
mulhsu x18, x17, x13
li x11, 2415919039
sh x17, 11(x11)
li x10, 2415919042
amoswap.d x13, x17, (x10)
orc.b x19, x15
fsgnj.d f14, f16, f19
csrrs x20, fflags, x0
li x9, 2415919071
amoadd.d.aq x13, x18, (x9)
fcvt.w.s x16, f13, rne
csrrs x14, fflags, x0
li x9, 2415919064
amomaxu.d.aqrl x15, x14, (x9)
sltiu x15, x14, 540
fnmadd.s f15, f14, f17, f13, rdn
csrrs x17, fflags, x0
divuw x20, x16, x16
zext.h x19, x16
c.andi x15, -27
fminm.d f14, f13, f20
csrrs x14, fflags, x0
slli x20, x18, 40
c.addw x15, x13
sraiw x15, x15, 13
li x12, 2415919038
c.sw x15, 12(x12)
fmaxm.s f20, f18, f19
csrrs x19, fflags, x0
csrrci x14, dpc, 11
remw x14, x15, x13
c.li x20, 1
fence.i
fnmadd.d f16, f16, f17, f18, rdn
csrrs x13, fflags, x0
li x2, 2415919043
c.ldsp x13, 8(sp)
li x8, 2415919037
c.sd x13, 16(x8)
sext.h x14, x15
li x8, 2415919070
amomax.w.rl x14, x14, (x8)
li x2, 2415919059
c.lwsp x13, 0(sp)
li x12, 2415919059
amominu.d x17, x15, (x12)
addi x18, x19, 851
li x9, 2415919041
lbu x19, 8(x9)
fdiv.s f16, f13, f20, dyn
csrrs x17, fflags, x0
mulw x20, x20, x14
fsub.d f19, f19, f20, rne
csrrs x13, fflags, x0
fcvt.d.w f13, x15
csrrs x17, fflags, x0
li x9, 2415919049
amomax.d.rl x19, x13, (x9)
andi x16, x15, -1915
divuw x16, x18, x14
li x14, 4
csrrc x18, frm, x14
bexti x18, x19, 1
li x8, 2415919054
lhu x13, 0(x8)
fmul.s f17, f15, f19, rup
csrrs x20, fflags, x0
fnmadd.s f15, f16, f19, f18, dyn
csrrs x13, fflags, x0
li x12, 2415919058
amoor.w.aq x20, x14, (x12)
fcvt.w.s x19, f16, dyn
csrrs x15, fflags, x0
minu x13, x13, x19
fcvt.d.l f16, x15, rtz
csrrs x17, fflags, x0
fcvt.s.w f17, x18, dyn
csrrs x20, fflags, x0
bclri x17, x20, 59
fcvt.d.l f18, x14, rdn
csrrs x16, fflags, x0
li x2, 2415919044
c.sdsp x19, 8(sp)
ori x13, x15, -1743
li x12, 2415919046
amoand.w x16, x20, (x12)
c.slli x14, 23
fmin.d f16, f15, f14
csrrs x20, fflags, x0
li x11, 2415919049
amomax.w x18, x16, (x11)
fcvt.l.s x17, f17, dyn
csrrs x17, fflags, x0
fcvt.wu.s x18, f16, rne
csrrs x17, fflags, x0
c.xor x14, x14
fmin.s f19, f13, f17
csrrs x14, fflags, x0
li x10, 2415919050
sw x20, 3(x10)
fmv.x.w x14, f20
csrrs x18, fflags, x0
bexti x13, x19, 7
fltq.d x15, f14, f16
csrrs x19, fflags, x0
rem x18, x18, x14
add.uw x17, x18, x14
fcvt.d.l f14, x13, dyn
csrrs x18, fflags, x0
addw x17, x20, x14
fsqrt.d f17, f20, dyn
csrrs x13, fflags, x0
orc.b x13, x14
c.andi x13, -8
sltu x20, x18, x16
slli.uw x14, x18, 24
csrrsi x16, fflags, 4
fsgnjn.d f13, f16, f19
csrrs x18, fflags, x0
bseti x19, x17, 57
c.addiw x16, -1
li x12, 2415919055
sw x18, 11(x12)
xori x14, x15, -1487
li x11, 2415919070
amomax.d x20, x19, (x11)
remu x18, x16, x14
fnmsub.d f15, f18, f20, f18, dyn
csrrs x16, fflags, x0
fround.s f16, f14, rmm
csrrs x16, fflags, x0
addw x18, x14, x16
ctzw x13, x19
fsqrt.d f14, f18, rdn
csrrs x18, fflags, x0
li x10, 2415919035
amoand.w x17, x20, (x10)
fadd.s f18, f14, f16, dyn
csrrs x16, fflags, x0
fcvt.s.lu f16, x18, rmm
csrrs x18, fflags, x0
li x12, 2415919034
amoadd.d.rl x18, x20, (x12)
li x12, 2415919033
lhu x19, 13(x12)
c.sub x14, x15
fcvt.d.w f15, x15
csrrs x15, fflags, x0
fnmsub.s f13, f17, f20, f17, rne
csrrs x15, fflags, x0
fle.s x20, f15, f16
csrrs x16, fflags, x0
fcvt.d.w f14, x20
csrrs x20, fflags, x0
fadd.d f20, f13, f19, dyn
csrrs x18, fflags, x0
maxu x13, x16, x13
fsqrt.s f14, f20, dyn
csrrs x16, fflags, x0
fmaxm.d f15, f19, f18
csrrs x13, fflags, x0
bclri x14, x20, 31
fmv.w.x f17, x13
csrrs x20, fflags, x0
mulhsu x18, x18, x20
ori x20, x16, 440
li x10, 2415919055
amoor.d.rl x15, x20, (x10)
remu x13, x15, x20
li x9, 2415919048
flw f16, 5(x9)
csrrs x15, fflags, x0
fcvt.d.wu f14, x17
csrrs x14, fflags, x0
remuw x14, x17, x19
feq.s x19, f15, f17
csrrs x19, fflags, x0
li x8, 2415919042
c.ld x15, 0(x8)
fcvt.s.w f14, x13, rdn
csrrs x18, fflags, x0
div x20, x20, x20
sext.b x19, x14
fmsub.d f17, f16, f13, f17, rne
csrrs x15, fflags, x0
srlw x15, x15, x16
mul x17, x17, x18
li x10, 2415919070
amomax.d.rl x14, x14, (x10)
li x12, 2415919049
lwu x13, 13(x12)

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