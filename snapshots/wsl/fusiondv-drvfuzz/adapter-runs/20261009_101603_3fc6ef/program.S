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
li x13, 0x6be2fa2b9eac5e3a
li x14, 0xf554b8904724e4a6
li x15, 0x9c2f5e7e42eec1c9
li x16, 0x447695f1b07e08c
li x17, 0x6c4c1264cd277416
li x18, 0x91e64e7f723aa0c4
li x19, 0x57be36837d3dfab
li x20, 0x135afda3ccd9e85a
li x8, 0x8595a7ae335e4db5
fmv.d.x f13, x8
li x8, 0x624adbcdc3489c4e
fmv.d.x f14, x8
li x8, 0x22b4004feecd5be3
fmv.d.x f15, x8
li x8, 0xd4cff12b394b4abe
fmv.d.x f16, x8
li x8, 0x1e87b6bbea5f583e
fmv.d.x f17, x8
li x8, 0x22f8930be13a4dbf
fmv.d.x f18, x8
li x8, 0x119d114c8bb7336e
fmv.d.x f19, x8
li x8, 0x19fa827872611c1b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc7a74b3de1800930
sd x10, 0(x9)
li x10, 0xe6ee8a153ee42383
sd x10, 8(x9)
li x10, 0xac58ef06084b915b
sd x10, 16(x9)
li x10, 0xfd809ffa3585a656
sd x10, 24(x9)
li x10, 0x42352e40aad53dfd
sd x10, 32(x9)
li x10, 0x6cc84953347843bc
sd x10, 40(x9)
li x10, 0x5bd4d0e4be022508
sd x10, 48(x9)
li x10, 0xaa62fea5282f357
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsgnjx.s f20, f17, f13
csrrs x16, fflags, x0
fnmsub.d f14, f14, f19, f16, rne
csrrs x19, fflags, x0
li x10, 2415919064
amoand.w x20, x20, (x10)
fcvt.d.l f16, x13, rmm
csrrs x20, fflags, x0
li x11, 2415919043
c.lw x14, 16(x11)
add x19, x13, x17
fnmsub.d f17, f16, f19, f13, rup
csrrs x20, fflags, x0
remw x19, x13, x20
minu x15, x18, x13
fmadd.s f20, f13, f13, f18, rmm
csrrs x15, fflags, x0
binv x16, x15, x19
c.ebreak
li x9, 2415919038
flw f19, 6(x9)
csrrs x17, fflags, x0
fclass.d x13, f19
csrrs x20, fflags, x0
fmul.s f15, f16, f15, rne
csrrs x17, fflags, x0
ctz x13, x19
li x12, 2415919058
lb x19, 1(x12)
li x2, 2415919061
c.ldsp x15, 8(sp)
slliw x20, x13, 25
c.addi x20, -3
mulh x18, x14, x15
sh1add.uw x15, x17, x15
slliw x20, x19, 6
fltq.s x20, f19, f15
csrrs x20, fflags, x0
c.sub x14, x13
fleq.s x18, f16, f19
csrrs x19, fflags, x0
li x2, 2415919032
c.lwsp x17, 4(sp)
c.lui x20, 0xc
fmax.s f14, f20, f20
csrrs x15, fflags, x0
fcvt.lu.d x18, f18, dyn
csrrs x19, fflags, x0
c.addiw x17, 24
fle.d x20, f13, f13
csrrs x18, fflags, x0
li x2, 2415919049
c.sdsp x18, 16(sp)
remw x18, x19, x14
li x9, 2415919044
amoadd.d.rl x19, x18, (x9)
subw x13, x15, x15
orc.b x16, x19
fltq.d x15, f16, f20
csrrs x14, fflags, x0
fence.tso
sext.b x14, x13
fence iorw, io
fsgnjx.s f17, f18, f19
csrrs x15, fflags, x0
li x12, 2415919032
c.sd x14, 16(x12)
c.andi x15, 29
ctz x20, x17
fence or, io
c.addi x15, -26
fmaxm.s f18, f16, f14
csrrs x18, fflags, x0
c.srai x15, 11
remu x20, x17, x16
li x8, 2415919044
amomaxu.d.rl x18, x16, (x8)
fcvt.s.d f19, f14, dyn
csrrs x17, fflags, x0
li x11, 2415919072
sw x19, 5(x11)
fence.i
fnmadd.s f13, f14, f17, f16, rtz
csrrs x18, fflags, x0
c.addi x19, 11
li x15, 4
csrrc x15, frm, x15
froundnx.d f14, f18, dyn
csrrs x19, fflags, x0
fnmadd.s f15, f15, f16, f20, dyn
csrrs x13, fflags, x0
sraiw x14, x18, 4
divw x20, x18, x13
sh2add.uw x19, x18, x16
rem x16, x17, x20
addi x19, x17, -1138
fence.i
sra x13, x18, x16
li x12, 2415919066
amomaxu.d.aq x15, x19, (x12)
addi x19, x20, -1740
fround.d f14, f15, rne
csrrs x16, fflags, x0
slli x16, x17, 35
c.addw x13, x13
fli.s f20, 1.75
csrrs x17, fflags, x0
li x9, 2415919055
amoand.w.aqrl x15, x15, (x9)
max x17, x19, x13
fmin.d f20, f16, f20
csrrs x16, fflags, x0
sllw x16, x15, x18
li x11, 2415919063
amoand.w x16, x18, (x11)
slt x18, x13, x18
flt.s x15, f16, f20
csrrs x18, fflags, x0
fle.s x19, f20, f17
csrrs x17, fflags, x0
sraw x17, x17, x15
min x15, x19, x19
fcvtmod.w.d x19, f20, rtz
csrrs x13, fflags, x0
and x13, x16, x15
fcvtmod.w.d x16, f15, rtz
csrrs x17, fflags, x0
c.nop
zext.h x19, x13
li x2, 2415919038
c.sdsp x14, 16(sp)
li x19, 14
csrrw x18, mcause, x19
fence.tso
fle.s x13, f19, f19
csrrs x14, fflags, x0
fence.i
div x16, x19, x18
li x10, 2415919032
sd x13, 9(x10)
c.srli x14, 50
sh1add x14, x20, x20
fdiv.d f13, f19, f17, rmm
csrrs x16, fflags, x0
c.lui x13, 0xfffef
fcvt.d.w f16, x13
csrrs x16, fflags, x0
li x10, 2415919036
amomax.d.rl x14, x16, (x10)
fle.s x15, f13, f14
csrrs x13, fflags, x0
andi x19, x14, -903
fence.i
srl x20, x15, x17
sllw x20, x17, x16
fsqrt.d f19, f13, rmm
csrrs x17, fflags, x0
remw x17, x18, x18
xori x14, x16, 372
feq.s x17, f15, f13
csrrs x20, fflags, x0
c.addiw x15, 2
fdiv.s f16, f14, f20, rdn
csrrs x18, fflags, x0
c.lui x20, 0x1f
fnmsub.s f15, f14, f14, f16, dyn
csrrs x18, fflags, x0
li x9, 2415919063
sd x20, 3(x9)
li x12, 2415919045
flw f17, 4(x12)
csrrs x13, fflags, x0
li x11, 2415919069
amoxor.w x19, x20, (x11)
fcvt.d.w f17, x14
csrrs x17, fflags, x0
srai x19, x15, 58
c.addi16sp sp, 16
fcvt.w.d x14, f19, rmm
csrrs x19, fflags, x0
fmadd.s f16, f14, f20, f19, rup
csrrs x16, fflags, x0
fmadd.s f20, f19, f17, f19, dyn
csrrs x13, fflags, x0
divu x18, x20, x20
mulhu x20, x13, x16
fminm.s f14, f19, f14
csrrs x20, fflags, x0
sh1add.uw x17, x18, x17
li x9, 2415919071
sw x14, 16(x9)
fcvt.d.s f15, f17
csrrs x20, fflags, x0
c.and x14, x15
remu x13, x20, x18
feq.d x19, f15, f20
csrrs x17, fflags, x0
li x18, 1188225175094220404
csrrc x16, cycle, x18
sub x17, x19, x15
fmin.s f17, f14, f18
csrrs x19, fflags, x0
fdiv.s f15, f15, f16, rup
csrrs x14, fflags, x0
li x9, 2415919032
lwu x17, 2(x9)
fround.s f14, f17, rne
csrrs x19, fflags, x0
sh2add x18, x19, x13
sraw x17, x18, x14
remuw x20, x18, x19
c.slli x17, 7
fmsub.s f20, f13, f13, f20, rup
csrrs x14, fflags, x0
fsgnj.d f16, f14, f20
csrrs x20, fflags, x0
fcvt.d.wu f19, x17
csrrs x20, fflags, x0
fmadd.s f15, f17, f20, f20, rtz
csrrs x20, fflags, x0
slliw x19, x15, 20
subw x17, x13, x14
fmv.x.w x18, f17
csrrs x19, fflags, x0
slt x15, x17, x13
fnmadd.d f16, f16, f17, f20, dyn
csrrs x18, fflags, x0
fcvt.d.w f18, x15
csrrs x17, fflags, x0
sraiw x15, x13, 6
c.srli x15, 16
fcvt.s.w f18, x19, rne
csrrs x18, fflags, x0
mulhu x16, x13, x14
rem x19, x19, x20
fnmsub.s f20, f14, f19, f14, rtz
csrrs x16, fflags, x0
fmin.d f17, f19, f18
csrrs x13, fflags, x0
fcvt.d.s f18, f17
csrrs x16, fflags, x0
fround.s f15, f15, dyn
csrrs x18, fflags, x0
fsgnjn.d f16, f17, f19
csrrs x15, fflags, x0
fmv.w.x f20, x15
csrrs x15, fflags, x0
froundnx.d f17, f16, rup
csrrs x17, fflags, x0
clzw x15, x20
fcvt.d.s f17, f18
csrrs x14, fflags, x0
fleq.d x16, f19, f13
csrrs x19, fflags, x0
li x10, 2415919059
amoxor.w.aq x18, x15, (x10)
li x11, 2415919058
fld f15, 7(x11)
csrrs x14, fflags, x0
li x11, 2415919045
amoswap.d.aqrl x13, x20, (x11)
fclass.s x18, f20
csrrs x17, fflags, x0
divu x15, x14, x14
cpopw x16, x15
fltq.d x18, f18, f20
csrrs x18, fflags, x0
li x9, 2415919043
amoxor.d x17, x20, (x9)
srai x13, x14, 13
subw x18, x13, x14
fcvt.wu.s x19, f17, rmm
csrrs x13, fflags, x0
fmul.s f17, f13, f20, dyn
csrrs x20, fflags, x0
bexti x14, x17, 40
flt.d x15, f20, f19
csrrs x14, fflags, x0
sllw x18, x18, x18
fltq.s x14, f13, f16
csrrs x19, fflags, x0
fltq.s x14, f20, f17
csrrs x15, fflags, x0
add.uw x13, x16, x20
fdiv.s f19, f16, f18, dyn
csrrs x16, fflags, x0
binv x14, x13, x17
fnmadd.d f20, f13, f13, f18, rtz
csrrs x16, fflags, x0
fround.d f14, f19, dyn
csrrs x18, fflags, x0
fli.d f17, 3.0
csrrs x18, fflags, x0
li x11, 2415919065
amoadd.d x15, x13, (x11)
fcvt.lu.d x14, f20, rmm
csrrs x13, fflags, x0
sh1add.uw x20, x15, x19
bext x20, x20, x13
subw x20, x18, x17
fcvt.s.l f16, x15, rup
csrrs x18, fflags, x0
fsub.s f13, f17, f18, rup
csrrs x17, fflags, x0
clz x19, x19
fclass.s x13, f14
csrrs x17, fflags, x0
fmv.x.d x14, f17
csrrs x20, fflags, x0
li x10, 2415919070
amoor.w.rl x17, x15, (x10)
mulw x16, x18, x18
c.lui x18, 0xfffea
li x10, 2415919045
amomax.d.aq x19, x19, (x10)
li x8, 2415919051
amominu.w.aq x18, x15, (x8)
li x2, 2415919032
c.lwsp x18, 12(sp)
sh3add x16, x19, x20
srli x13, x19, 44
li x2, 2415919067
c.swsp x19, 0(sp)
fmsub.d f18, f18, f13, f15, rne
csrrs x20, fflags, x0
froundnx.s f16, f16, dyn
csrrs x20, fflags, x0
c.ebreak
ctz x14, x13
fsqrt.s f15, f14, dyn
csrrs x20, fflags, x0
remw x20, x14, x13
froundnx.d f19, f17, rmm
csrrs x13, fflags, x0
fltq.d x19, f16, f14
csrrs x17, fflags, x0
binv x16, x20, x14
li x11, 2415919046
amoor.d.rl x20, x16, (x11)
li x8, 2415919072
c.ld x15, 16(x8)
fcvt.d.w f16, x14
csrrs x19, fflags, x0
sub x19, x17, x19
fnmadd.s f13, f18, f19, f15, dyn
csrrs x13, fflags, x0
fcvt.lu.s x17, f13, rmm
csrrs x15, fflags, x0
csrrwi x16, instret, 21
fcvt.s.lu f14, x15, dyn
csrrs x13, fflags, x0
fcvt.d.lu f14, x18, rup
csrrs x16, fflags, x0
sh2add x15, x19, x20
csrrwi x13, mtval, 7
li x10, 2415919057
amomin.w.aqrl x14, x16, (x10)
mulhsu x14, x13, x13
divuw x14, x17, x16
fsgnj.s f14, f13, f14
csrrs x16, fflags, x0
c.and x15, x14
sltiu x13, x13, 1340
csrrwi x15, dcsr, 2
srlw x20, x19, x19
li x9, 2415919044
sw x20, 10(x9)
li x11, 2415919033
sw x20, 12(x11)
li x8, 2415919041
lhu x15, 4(x8)
li x9, 2415919032
amominu.w.aqrl x14, x16, (x9)
li x2, 2415919060
c.swsp x20, 16(sp)
fmv.d.x f15, x15
csrrs x17, fflags, x0
xor x20, x17, x14
ori x19, x18, -1004
c.addiw x17, 9
sllw x16, x16, x16
li x12, 2415919059
amoswap.w.aq x13, x14, (x12)
cpop x13, x17
flt.s x15, f15, f15
csrrs x15, fflags, x0
li x10, 2415919032
lbu x14, 7(x10)
fcvt.s.l f18, x14, rup
csrrs x16, fflags, x0
fminm.d f17, f20, f13
csrrs x16, fflags, x0
fmaxm.d f19, f13, f18
csrrs x19, fflags, x0
froundnx.d f16, f20, rne
csrrs x17, fflags, x0
fcvt.wu.s x14, f18, rne
csrrs x15, fflags, x0
sll x19, x18, x20
li x10, 2415919056
ld x14, 9(x10)
li x12, 2415919069
amoor.w.aq x20, x14, (x12)
c.srai x15, 7
li x10, 2415919036
flw f16, 10(x10)
csrrs x14, fflags, x0
fnmadd.d f15, f17, f19, f16, dyn
csrrs x18, fflags, x0
c.sub x14, x13
add.uw x15, x15, x14
fmv.w.x f17, x16
csrrs x16, fflags, x0
fle.d x17, f15, f19
csrrs x19, fflags, x0
fence.i
li x11, 2415919044
amomaxu.d x20, x15, (x11)
ori x17, x14, -1426
fence.i
sh3add x13, x15, x18
sub x19, x13, x18
fnmadd.s f15, f17, f18, f13, rmm
csrrs x15, fflags, x0
orc.b x16, x16
xori x13, x15, -1502
addi x20, x17, 668
zext.h x14, x18
fle.d x13, f13, f20
csrrs x17, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x19, fflags, x0
bexti x19, x20, 35
li x12, 2415919046
lb x14, 13(x12)
li x10, 2415919060
amoadd.d x15, x17, (x10)
fcvt.l.s x13, f17, dyn
csrrs x17, fflags, x0
fclass.s x16, f20
csrrs x15, fflags, x0
cpop x16, x17
fsgnjn.d f17, f18, f13
csrrs x20, fflags, x0
bseti x16, x18, 54
fnmadd.s f15, f17, f14, f19, dyn
csrrs x13, fflags, x0
feq.d x13, f19, f20
csrrs x18, fflags, x0
fsgnjx.d f18, f17, f13
csrrs x16, fflags, x0
fsqrt.s f19, f15, rup
csrrs x16, fflags, x0
sll x20, x13, x15
c.ebreak
li x10, 2415919071
c.sd x13, 16(x10)
zext.h x14, x14
fcvt.l.d x15, f15, dyn
csrrs x13, fflags, x0
fsgnjn.d f18, f14, f16
csrrs x18, fflags, x0
fcvt.s.lu f14, x20, rup
csrrs x19, fflags, x0
li x12, 2415919066
amomin.w.aqrl x15, x15, (x12)
fcvt.s.lu f14, x16, rup
csrrs x15, fflags, x0
and x17, x20, x15
slli x17, x15, 8
mulh x13, x18, x15
sltu x17, x16, x18
sext.b x18, x13
sllw x13, x14, x17
minu x16, x17, x18
fsgnj.s f18, f13, f20
csrrs x13, fflags, x0
fmv.x.d x18, f15
csrrs x15, fflags, x0
fcvt.s.d f13, f20, rmm
csrrs x19, fflags, x0
c.srai x15, 19
zext.h x19, x17
li x9, 2415919052
amoxor.d x13, x13, (x9)
flt.d x16, f16, f16
csrrs x13, fflags, x0
fcvtmod.w.d x15, f20, rtz
csrrs x15, fflags, x0
li x12, 2415919059
lbu x14, 5(x12)
addw x16, x15, x18
li x10, 2415919053
fsw f18, 0(x10)
csrrs x17, fflags, x0
sub x14, x19, x13
divu x17, x20, x13
fdiv.s f14, f17, f17, dyn
csrrs x18, fflags, x0
remw x14, x16, x19
fmaxm.d f16, f20, f18
csrrs x20, fflags, x0
zext.h x16, x14
sh3add.uw x16, x16, x15
c.addi x19, 25
rem x20, x15, x16
sub x17, x19, x20
li x11, 2415919050
fld f13, 2(x11)
csrrs x14, fflags, x0
subw x16, x19, x20
c.andi x13, -4
fcvt.l.d x14, f19, dyn
csrrs x13, fflags, x0
fdiv.s f15, f18, f18, dyn
csrrs x18, fflags, x0
fnmsub.s f20, f13, f18, f15, dyn
csrrs x16, fflags, x0
feq.s x16, f17, f18
csrrs x13, fflags, x0
fnmsub.d f18, f19, f16, f15, rup
csrrs x13, fflags, x0
ori x18, x17, -135
fcvt.l.s x20, f14, dyn
csrrs x13, fflags, x0
bexti x13, x17, 40
sllw x16, x19, x16
flt.s x14, f15, f15
csrrs x16, fflags, x0
fround.s f19, f13, dyn
csrrs x14, fflags, x0
fle.s x17, f19, f17
csrrs x18, fflags, x0
fcvt.lu.d x16, f16, rdn
csrrs x14, fflags, x0
fdiv.d f19, f18, f20, dyn
csrrs x13, fflags, x0
fnmsub.d f15, f18, f20, f20, dyn
csrrs x16, fflags, x0
fmv.x.w x14, f19
csrrs x17, fflags, x0
flt.d x13, f19, f20
csrrs x13, fflags, x0
srliw x19, x19, 23
zext.h x15, x18
bclr x13, x14, x14
lui x18, 520192
fcvt.d.w f13, x18
csrrs x14, fflags, x0
cpopw x18, x16
binvi x18, x13, 36
fdiv.d f15, f17, f16, rmm
csrrs x17, fflags, x0
orc.b x14, x13
li x9, 2415919066
lw x18, 14(x9)
c.or x13, x13
slti x15, x19, -359
xori x20, x17, -683
fcvt.lu.d x17, f14, rup
csrrs x17, fflags, x0
ctz x13, x16
mul x14, x20, x20
fsgnjx.d f18, f18, f13
csrrs x17, fflags, x0
li x8, 2415919045
amomin.w.aqrl x19, x19, (x8)
and x17, x13, x16
fmadd.d f13, f14, f18, f16, rtz
csrrs x20, fflags, x0
c.addw x15, x14
binv x15, x20, x18
mulhsu x19, x14, x17
li x9, 2415919055
lw x13, 2(x9)
li x10, 2415919037
c.sd x13, 16(x10)
clzw x14, x17
li x9, 2415919064
fsd f13, 4(x9)
csrrs x19, fflags, x0
sll x15, x16, x17
c.li x16, 3
fnmsub.d f13, f17, f16, f17, dyn
csrrs x15, fflags, x0
li x2, 2415919051
c.sdsp x14, 16(sp)
fence.i
li x11, 2415919065
lbu x19, 6(x11)
c.subw x13, x15
fmin.d f17, f17, f13
csrrs x14, fflags, x0
li x2, 2415919064
c.swsp x15, 8(sp)
fmin.s f16, f18, f16
csrrs x18, fflags, x0
csrrwi x18, mtval2, 8
li x9, 2415919039
sd x13, 16(x9)
c.nop
feq.s x19, f14, f17
csrrs x13, fflags, x0
fmin.s f13, f15, f15
csrrs x15, fflags, x0
c.lui x14, 0x2
fnmsub.s f18, f20, f20, f13, dyn
csrrs x14, fflags, x0
addw x17, x17, x20
li x2, 2415919038
c.swsp x18, 4(sp)
fsgnjn.s f17, f18, f20
csrrs x13, fflags, x0
c.and x13, x14
li x11, 2415919066
amomax.w.rl x20, x17, (x11)
c.slli x19, 48
li x11, 2415919063
sw x13, 4(x11)
slli x17, x19, 4
c.subw x13, x15
li x11, 2415919063
amomin.w x15, x15, (x11)
fcvt.wu.d x13, f17, rdn
csrrs x18, fflags, x0
fsub.s f17, f14, f17, dyn
csrrs x17, fflags, x0
cpopw x14, x15
srli x19, x18, 39
fltq.s x19, f13, f17
csrrs x20, fflags, x0
fnmsub.s f19, f17, f13, f19, rtz
csrrs x20, fflags, x0
fminm.d f17, f19, f17
csrrs x20, fflags, x0
subw x15, x16, x13
bexti x14, x16, 23
fcvt.l.d x13, f20, dyn
csrrs x16, fflags, x0
fsgnj.d f14, f15, f16
csrrs x20, fflags, x0
li x11, 2415919051
sw x19, 4(x11)
fence.tso
mulw x20, x19, x20
bclr x18, x15, x20
fnmsub.d f18, f15, f19, f17, rne
csrrs x13, fflags, x0
c.nop
fence.i
fmv.x.d x15, f13
csrrs x15, fflags, x0
c.sub x13, x14
fclass.d x15, f20
csrrs x18, fflags, x0
li x12, 2415919043
sd x13, 4(x12)
li x8, 2415919071
c.ld x13, 16(x8)
li x2, 2415919061
c.lwsp x20, 0(sp)
fence.i
fence.i
fcvt.w.s x17, f19, rtz
csrrs x15, fflags, x0
c.srli x15, 33
xori x20, x16, -1482
fsgnjx.s f19, f20, f16
csrrs x20, fflags, x0
fcvt.s.d f14, f13, dyn
csrrs x13, fflags, x0
c.srai x13, 26
srlw x13, x20, x13
fadd.s f13, f14, f15, rdn
csrrs x15, fflags, x0
mulhu x19, x15, x17
fmaxm.d f13, f17, f19
csrrs x20, fflags, x0
li x9, 2415919068
lb x15, 15(x9)
fle.s x20, f13, f18
csrrs x15, fflags, x0
fence.i
minu x15, x19, x20
fcvt.d.l f16, x20, rmm
csrrs x19, fflags, x0
li x12, 2415919054
sd x20, 5(x12)
li x9, 2415919044
lb x15, 8(x9)
fence.i
slliw x18, x19, 5
c.srli x15, 12
fcvt.s.w f15, x18, dyn
csrrs x14, fflags, x0
fmax.s f19, f15, f14
csrrs x14, fflags, x0
clzw x14, x19
li x12, 2415919067
amoxor.d.aq x15, x13, (x12)
li x11, 2415919066
sd x18, 11(x11)
remuw x14, x19, x15
srl x14, x14, x16
li x8, 2415919062
lbu x20, 1(x8)
c.xor x15, x13
li x17, -3147487898959670316
csrrs x18, dpc, x17
li x12, 2415919033
amomaxu.w x15, x19, (x12)
li x11, 2415919032
amominu.w.rl x18, x16, (x11)
li x2, 2415919036
c.sdsp x16, 16(sp)
fsub.d f14, f13, f17, rne
csrrs x15, fflags, x0
remuw x18, x20, x19
fcvt.w.s x20, f20, rdn
csrrs x16, fflags, x0
flt.d x17, f17, f18
csrrs x20, fflags, x0
min x17, x13, x20
fcvt.s.lu f14, x19, dyn
csrrs x18, fflags, x0
li x12, 2415919066
amoxor.d.aq x16, x16, (x12)
bext x19, x18, x17
li x12, 2415919056
amoadd.d.aqrl x14, x16, (x12)
clz x13, x19
fnmsub.d f13, f20, f16, f20, rup
csrrs x15, fflags, x0
feq.d x18, f20, f17
csrrs x13, fflags, x0
li x8, 2415919049
amomaxu.w.aq x20, x19, (x8)
li x11, 2415919056
amoxor.d.rl x18, x14, (x11)
li x8, 2415919034
amoadd.w.rl x19, x15, (x8)
li x11, 2415919050
sw x19, 0(x11)
fsub.d f18, f20, f13, dyn
csrrs x13, fflags, x0
addw x18, x20, x13
fcvt.l.d x13, f16, rmm
csrrs x16, fflags, x0
divu x17, x14, x20
li x9, 2415919052
amomax.d.aqrl x13, x14, (x9)
fcvt.l.s x20, f19, rmm
csrrs x14, fflags, x0
c.and x15, x15
srai x20, x15, 54
fcvt.d.wu f14, x16
csrrs x18, fflags, x0
fcvt.d.s f15, f14
csrrs x16, fflags, x0
bclr x18, x18, x20
fadd.s f20, f20, f15, rdn
csrrs x19, fflags, x0
fmaxm.d f15, f16, f14
csrrs x17, fflags, x0
sltiu x16, x18, 1107
fcvt.d.lu f17, x18, rmm
csrrs x13, fflags, x0
fsgnjx.s f20, f14, f18
csrrs x13, fflags, x0
sltiu x14, x16, 645
li x11, 2415919050
amoswap.d.aqrl x15, x14, (x11)
orc.b x14, x13
add.uw x13, x16, x15
add.uw x15, x20, x20
fmv.w.x f15, x15
csrrs x15, fflags, x0
fence.i
c.xor x14, x15
li x11, 2415919046
amoor.w.aqrl x16, x19, (x11)
c.xor x13, x13
fcvt.l.s x18, f18, rup
csrrs x15, fflags, x0
sh1add.uw x14, x18, x16
li x9, 2415919046
amomin.d x14, x19, (x9)
li x8, 2415919060
amoswap.w.aqrl x16, x17, (x8)
fence irw, orw
li x10, 2415919067
sd x20, 1(x10)
and x16, x20, x16
sltiu x18, x18, 761
bclr x18, x17, x19
maxu x17, x20, x15
cpopw x13, x17
fcvt.wu.s x20, f19, rdn
csrrs x16, fflags, x0
li x11, 2415919043
c.lw x15, 4(x11)
fclass.s x14, f16
csrrs x15, fflags, x0
li x10, 2415919070
amoxor.w x14, x15, (x10)
c.add x16, x15
fcvt.l.d x16, f17, dyn
csrrs x15, fflags, x0
c.srai x15, 26
feq.s x17, f13, f17
csrrs x15, fflags, x0
fdiv.d f16, f13, f18, rmm
csrrs x16, fflags, x0
or x17, x18, x18
fnmsub.d f13, f17, f14, f15, rup
csrrs x15, fflags, x0
feq.s x16, f14, f17
csrrs x17, fflags, x0
li x12, 2415919057
lwu x18, 9(x12)
srai x20, x17, 60
divu x17, x20, x19
subw x19, x19, x20
sllw x19, x20, x17
fence.i
li x9, 2415919046
amomin.w.aqrl x20, x13, (x9)
rem x18, x17, x15
fence.i
fleq.s x14, f18, f18
csrrs x17, fflags, x0
fcvt.d.w f18, x18
csrrs x13, fflags, x0
sraiw x18, x14, 5
csrrsi x14, frm, 3
li x10, 2415919044
amominu.w.aqrl x17, x15, (x10)
c.mv x16, x18
sh3add x13, x17, x16
sh2add.uw x19, x16, x13
binvi x19, x15, 47
xor x18, x20, x19
min x15, x13, x17
zext.h x17, x15
bclr x20, x17, x19
li x11, 2415919071
amoor.d x16, x13, (x11)
bext x14, x18, x19
fcvt.s.l f18, x18, rmm
csrrs x20, fflags, x0
remuw x20, x14, x19
bexti x16, x18, 7
fnmsub.d f14, f16, f17, f17, dyn
csrrs x19, fflags, x0
fleq.s x13, f19, f20
csrrs x19, fflags, x0
fmv.d.x f14, x14
csrrs x20, fflags, x0
bseti x16, x14, 61
li x10, 2415919042
sb x14, 9(x10)
fcvt.lu.s x17, f18, dyn
csrrs x19, fflags, x0
srli x17, x13, 47
addw x18, x19, x13
li x11, 2415919058
lw x13, 5(x11)
fnmadd.d f17, f14, f17, f20, dyn
csrrs x18, fflags, x0
clz x17, x14
li x10, 2415919066
amominu.w.aqrl x14, x14, (x10)
binvi x17, x13, 1
li x12, 2415919036
amoxor.d.rl x19, x15, (x12)
clzw x19, x17
add.uw x20, x18, x15
li x2, 2415919040
c.lwsp x19, 4(sp)
li x12, 2415919061
fld f20, 1(x12)
csrrs x15, fflags, x0
minu x20, x20, x16
srliw x16, x14, 21
addi x15, x14, 1332
fround.d f20, f17, dyn
csrrs x17, fflags, x0
mulh x17, x19, x19
xor x15, x20, x20
orc.b x16, x17
fleq.s x16, f13, f18
csrrs x19, fflags, x0
srai x13, x18, 8
li x8, 2415919037
amoand.w.rl x14, x17, (x8)
sh1add.uw x14, x14, x17
fmadd.d f18, f15, f17, f14, rdn
csrrs x19, fflags, x0
fadd.d f14, f17, f20, rdn
csrrs x19, fflags, x0
fle.d x13, f17, f18
csrrs x17, fflags, x0
slli x14, x18, 17
binv x18, x13, x17
fence.i
addiw x19, x17, 1661
slli.uw x20, x16, 38
fmin.d f14, f19, f18
csrrs x15, fflags, x0
fcvt.lu.d x13, f15, dyn
csrrs x16, fflags, x0
slt x16, x20, x16
flt.s x18, f17, f18
csrrs x19, fflags, x0
fcvt.lu.d x18, f14, rmm
csrrs x20, fflags, x0
sh2add.uw x18, x19, x20
bclri x16, x20, 4
fence irw, iow
li x9, 2415919036
amomax.w x17, x17, (x9)
addi x14, x14, -1548
remw x18, x20, x13
c.addiw x17, 2
fmv.x.d x15, f13
csrrs x15, fflags, x0
li x10, 2415919066
amoswap.d.rl x16, x13, (x10)
fsqrt.s f16, f18, dyn
csrrs x15, fflags, x0
froundnx.s f13, f15, dyn
csrrs x15, fflags, x0
li x8, 2415919071
amoand.d.aqrl x13, x19, (x8)
divuw x17, x16, x14
li x10, 2415919056
amominu.d.aqrl x16, x14, (x10)
subw x18, x16, x17
andi x14, x15, -1172
fcvt.d.w f14, x15
csrrs x20, fflags, x0
c.subw x13, x15
fround.d f13, f13, dyn
csrrs x15, fflags, x0
remw x13, x13, x15
remw x13, x18, x14
c.addiw x15, 24
fsqrt.d f15, f18, rmm
csrrs x17, fflags, x0
sh1add.uw x16, x20, x18
fmsub.d f16, f19, f20, f15, dyn
csrrs x18, fflags, x0
fcvt.w.s x13, f13, rmm
csrrs x13, fflags, x0
slt x16, x16, x17
li x10, 2415919035
amoadd.d.aq x19, x18, (x10)
fmadd.s f14, f13, f17, f14, dyn
csrrs x15, fflags, x0
sh3add.uw x15, x18, x19
divuw x18, x16, x17
fle.s x14, f13, f20
csrrs x13, fflags, x0
fmv.w.x f14, x17
csrrs x15, fflags, x0
srl x14, x20, x17
fcvt.l.d x16, f13, rtz
csrrs x14, fflags, x0
fence.i
fcvt.l.d x20, f13, rup
csrrs x17, fflags, x0
fence.i
sh3add x13, x20, x16
srli x18, x17, 17
li x11, 2415919064
lwu x16, 15(x11)
fleq.s x17, f18, f18
csrrs x17, fflags, x0
c.sub x15, x15
fsgnjx.s f16, f16, f18
csrrs x17, fflags, x0
li x11, 2415919050
amomaxu.w.aq x16, x19, (x11)
slli x18, x15, 35
xor x20, x13, x13
li x8, 2415919054
amominu.w x20, x19, (x8)
fmaxm.d f16, f13, f20
csrrs x18, fflags, x0
ctz x19, x19
c.addi x14, -26
ctz x19, x14
fence.i
fence.i
li x11, 2415919047
c.lw x14, 4(x11)
li x8, 2415919046
sh x17, 7(x8)
fmax.s f16, f13, f17
csrrs x13, fflags, x0
c.addi16sp sp, 16
and x16, x13, x20
fltq.d x19, f15, f18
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