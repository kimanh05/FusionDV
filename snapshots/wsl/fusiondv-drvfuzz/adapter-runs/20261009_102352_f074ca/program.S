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
li x13, 0x2aee9e93e67d1ad6
li x14, 0x5f2199a46d927005
li x15, 0xe799747fe7b924eb
li x16, 0xfa355f49405aa048
li x17, 0x3996a29a142c4c90
li x18, 0x49e0be591a47b561
li x19, 0xfaad2b9446fdda61
li x20, 0xc818939794f8a062
li x8, 0xbbdc726147e5db14
fmv.d.x f13, x8
li x8, 0x6b9f00eec004b01b
fmv.d.x f14, x8
li x8, 0x7f200d865e89aa8d
fmv.d.x f15, x8
li x8, 0x49336cf4eae55ac7
fmv.d.x f16, x8
li x8, 0x13aa296514cd8ff7
fmv.d.x f17, x8
li x8, 0x290f7fc0d70ac10c
fmv.d.x f18, x8
li x8, 0x807ae6c00e55c492
fmv.d.x f19, x8
li x8, 0x3c6fea8d954930a8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x56c52931e96bbfa8
sd x10, 0(x9)
li x10, 0x8dd7b6cd501f05aa
sd x10, 8(x9)
li x10, 0xbfe1344a3b76f413
sd x10, 16(x9)
li x10, 0x29b86b1bfb9d1cf2
sd x10, 24(x9)
li x10, 0x1cf75d1b5c6a0141
sd x10, 32(x9)
li x10, 0x99acd7fd0dde9db3
sd x10, 40(x9)
li x10, 0x87d9e25f60687f07
sd x10, 48(x9)
li x10, 0x6a4bc1e155c48c8c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
andi x15, x15, 1334
binvi x13, x14, 5
srliw x19, x20, 4
li x11, 2415919037
c.lw x15, 4(x11)
li x10, 2415919045
c.sd x13, 0(x10)
c.and x14, x15
c.add x14, x13
li x9, 2415919044
sb x14, 8(x9)
sext.b x17, x19
rem x15, x20, x17
fround.s f13, f17, dyn
csrrs x20, fflags, x0
c.mv x20, x16
fsgnj.d f15, f18, f15
csrrs x19, fflags, x0
li x10, 2415919061
amoor.d.aqrl x17, x14, (x10)
fcvt.w.d x15, f14, rtz
csrrs x18, fflags, x0
li x12, 2415919036
amomax.w.aq x16, x20, (x12)
ctzw x19, x20
c.slli x16, 18
fadd.s f16, f16, f18, rup
csrrs x19, fflags, x0
c.add x18, x19
fcvt.w.d x15, f14, dyn
csrrs x17, fflags, x0
subw x19, x17, x20
fence.i
li x10, 2415919040
amomax.d.rl x14, x17, (x10)
fcvt.wu.d x18, f19, rmm
csrrs x20, fflags, x0
remw x13, x15, x20
fle.s x16, f14, f17
csrrs x17, fflags, x0
li x2, 2415919055
c.lwsp x16, 12(sp)
li x10, 2415919070
lhu x16, 13(x10)
srliw x13, x20, 31
divu x20, x16, x15
fsqrt.d f18, f16, rup
csrrs x14, fflags, x0
feq.s x16, f18, f14
csrrs x16, fflags, x0
fcvt.s.l f17, x14, dyn
csrrs x16, fflags, x0
fminm.s f14, f18, f18
csrrs x14, fflags, x0
mul x18, x16, x19
fltq.s x18, f17, f17
csrrs x17, fflags, x0
flt.s x15, f14, f13
csrrs x18, fflags, x0
fence.i
fcvt.w.s x18, f14, dyn
csrrs x14, fflags, x0
fli.d f18, 0x1.0p-3
csrrs x19, fflags, x0
li x9, 2415919042
amoand.d.rl x18, x18, (x9)
slliw x19, x16, 9
sh1add.uw x17, x17, x13
fence.i
li x9, 2415919042
sb x14, 2(x9)
addi x15, x15, -1843
sh3add.uw x14, x14, x20
fcvt.w.d x14, f13, rup
csrrs x18, fflags, x0
fmul.d f13, f15, f17, dyn
csrrs x16, fflags, x0
fmaxm.d f17, f13, f17
csrrs x15, fflags, x0
li x2, 2415919050
c.swsp x14, 16(sp)
fmsub.d f14, f14, f14, f17, rne
csrrs x20, fflags, x0
fcvt.s.l f14, x14, dyn
csrrs x17, fflags, x0
li x8, 2415919053
amoxor.w.aq x14, x16, (x8)
fle.s x15, f15, f20
csrrs x14, fflags, x0
fence.i
li x9, 2415919036
lb x18, 4(x9)
orc.b x16, x16
minu x16, x16, x17
fcvt.s.d f14, f20, rmm
csrrs x17, fflags, x0
lui x18, 16384
fmv.x.w x20, f19
csrrs x19, fflags, x0
subw x18, x13, x17
c.addiw x15, 15
fround.d f14, f17, dyn
csrrs x14, fflags, x0
li x9, 2415919060
amoxor.d x13, x17, (x9)
bexti x19, x17, 59
fltq.s x13, f15, f13
csrrs x16, fflags, x0
fsgnjx.s f15, f16, f20
csrrs x17, fflags, x0
remu x14, x18, x16
li x8, 2415919035
amomin.d.aq x14, x18, (x8)
li x9, 2415919063
fsd f20, 15(x9)
csrrs x13, fflags, x0
fcvt.d.wu f18, x13
csrrs x16, fflags, x0
srliw x19, x18, 2
li x12, 2415919037
lh x19, 6(x12)
li x2, 2415919067
c.lwsp x19, 12(sp)
fcvt.l.d x14, f16, rtz
csrrs x19, fflags, x0
c.andi x15, -11
sh2add x13, x19, x17
fleq.s x13, f16, f17
csrrs x18, fflags, x0
fcvt.l.d x13, f16, rne
csrrs x14, fflags, x0
li x12, 2415919036
ld x13, 7(x12)
fcvt.wu.s x17, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919059
c.swsp x17, 16(sp)
sll x16, x13, x14
fmaxm.d f15, f19, f14
csrrs x17, fflags, x0
fcvt.s.w f20, x20, rdn
csrrs x18, fflags, x0
sra x16, x20, x19
fmin.s f17, f17, f17
csrrs x14, fflags, x0
li x12, 2415919065
fld f20, 8(x12)
csrrs x18, fflags, x0
fcvt.d.wu f14, x15
csrrs x17, fflags, x0
and x16, x16, x18
ctz x14, x19
cpopw x16, x15
fcvt.d.wu f13, x16
csrrs x17, fflags, x0
c.slli x15, 2
li x12, 2415919045
amomin.w.aq x15, x14, (x12)
fclass.s x16, f16
csrrs x14, fflags, x0
fmul.s f19, f17, f13, dyn
csrrs x20, fflags, x0
sub x18, x15, x14
sltiu x19, x19, 1636
remu x18, x17, x15
c.addiw x16, 9
subw x17, x16, x17
fence.i
c.addi16sp sp, 16
remuw x14, x13, x19
fnmadd.s f13, f13, f20, f15, rdn
csrrs x18, fflags, x0
sraw x15, x17, x13
ori x20, x17, -1862
sraiw x16, x17, 4
li x2, 2415919071
c.sdsp x20, 8(sp)
fsqrt.s f16, f16, rne
csrrs x13, fflags, x0
fcvt.s.l f15, x16, rmm
csrrs x16, fflags, x0
sltiu x13, x17, -1907
c.srai x14, 48
fsgnjx.s f14, f16, f14
csrrs x15, fflags, x0
li x12, 2415919057
amomin.d.aq x14, x17, (x12)
fmin.d f17, f19, f15
csrrs x19, fflags, x0
slli.uw x20, x14, 35
li x9, 2415919062
sw x15, 13(x9)
li x12, 2415919033
sd x16, 7(x12)
bexti x13, x18, 24
li x10, 2415919061
amoor.w.aq x19, x18, (x10)
xori x16, x15, 271
fleq.s x13, f20, f20
csrrs x17, fflags, x0
li x10, 2415919035
c.lw x14, 8(x10)
slt x19, x19, x20
li x13, 29
csrrc x19, fflags, x13
add.uw x13, x15, x16
sraiw x17, x18, 2
li x10, 2415919055
fld f19, 2(x10)
csrrs x19, fflags, x0
slli.uw x18, x13, 22
feq.s x17, f16, f20
csrrs x20, fflags, x0
li x12, 2415919060
lbu x20, 4(x12)
li x10, 2415919050
amoxor.w.rl x17, x13, (x10)
fli.s f19, 1.5
csrrs x19, fflags, x0
li x2, 2415919038
c.swsp x14, 12(sp)
li x12, 2415919063
amomin.w.aq x16, x16, (x12)
fle.s x19, f16, f18
csrrs x16, fflags, x0
andi x17, x20, -1284
fmv.w.x f13, x16
csrrs x15, fflags, x0
sub x20, x18, x13
fnmadd.s f16, f16, f20, f20, dyn
csrrs x15, fflags, x0
c.addw x14, x13
fltq.s x20, f17, f13
csrrs x20, fflags, x0
add.uw x17, x13, x18
li x11, 2415919055
fsw f17, 12(x11)
csrrs x14, fflags, x0
li x12, 2415919054
fsw f13, 10(x12)
csrrs x17, fflags, x0
andi x18, x20, 285
c.addi16sp sp, 16
fsgnjn.d f15, f17, f13
csrrs x14, fflags, x0
fence.i
xor x16, x15, x18
cpopw x20, x15
li x12, 2415919039
c.sw x14, 4(x12)
slli.uw x13, x13, 3
bclri x13, x17, 32
fmaxm.s f15, f19, f20
csrrs x16, fflags, x0
remuw x15, x19, x16
zext.h x18, x20
remuw x19, x14, x13
mulh x20, x18, x20
fcvt.d.l f14, x18, rtz
csrrs x16, fflags, x0
c.addi x17, 25
sub x13, x18, x16
xor x18, x13, x17
fadd.d f16, f15, f19, rtz
csrrs x17, fflags, x0
li x9, 2415919061
amomin.w x13, x16, (x9)
fminm.d f15, f13, f17
csrrs x19, fflags, x0
li x2, 2415919071
c.ldsp x13, 8(sp)
fleq.d x19, f19, f20
csrrs x17, fflags, x0
mulh x17, x19, x14
c.mv x20, x16
fdiv.s f16, f20, f20, rtz
csrrs x19, fflags, x0
fcvt.lu.d x16, f18, rmm
csrrs x14, fflags, x0
li x12, 2415919057
amomax.w x15, x20, (x12)
fmax.d f19, f15, f19
csrrs x16, fflags, x0
sltiu x14, x18, 1053
slt x16, x14, x14
fdiv.d f19, f18, f16, rup
csrrs x16, fflags, x0
fcvt.d.lu f18, x18, dyn
csrrs x19, fflags, x0
li x11, 2415919051
flw f19, 14(x11)
csrrs x13, fflags, x0
li x8, 2415919046
sb x15, 11(x8)
fmsub.d f19, f17, f17, f20, rmm
csrrs x20, fflags, x0
li x12, 2415919065
sb x19, 0(x12)
add x13, x13, x18
zext.h x13, x13
li x12, 2415919033
amomin.d.aqrl x16, x18, (x12)
fcvt.wu.s x15, f17, rup
csrrs x13, fflags, x0
fcvt.w.d x17, f16, rne
csrrs x16, fflags, x0
addi x19, x17, 1127
fmv.d.x f14, x16
csrrs x15, fflags, x0
fence.i
fround.d f19, f13, dyn
csrrs x20, fflags, x0
fcvt.s.w f15, x16, rne
csrrs x17, fflags, x0
fsgnjn.s f14, f16, f14
csrrs x16, fflags, x0
li x8, 2415919035
amoor.w.aq x19, x15, (x8)
rem x16, x18, x16
c.andi x13, -17
ctz x17, x20
fmin.d f19, f18, f13
csrrs x13, fflags, x0
fmsub.s f17, f16, f14, f13, rne
csrrs x17, fflags, x0
c.andi x15, -18
c.srai x14, 62
xor x19, x18, x20
fnmsub.s f14, f13, f18, f14, rdn
csrrs x15, fflags, x0
fdiv.d f18, f16, f15, rne
csrrs x17, fflags, x0
c.addi16sp sp, 16
ctzw x19, x19
fence.i
froundnx.d f14, f14, rdn
csrrs x18, fflags, x0
fmv.x.d x16, f17
csrrs x15, fflags, x0
li x9, 2415919064
amoadd.d.rl x18, x13, (x9)
fmul.s f14, f19, f13, dyn
csrrs x17, fflags, x0
div x19, x19, x17
add.uw x16, x15, x17
sext.h x17, x14
fence.i
li x9, 2415919037
amoand.d x15, x19, (x9)
fcvtmod.w.d x14, f20, rtz
csrrs x17, fflags, x0
add.uw x15, x16, x20
mulw x18, x13, x14
li x10, 2415919048
amoxor.w.aq x19, x15, (x10)
c.subw x13, x14
fcvt.w.d x19, f20, dyn
csrrs x17, fflags, x0
li x11, 2415919044
amomax.w x13, x15, (x11)
fcvt.s.wu f16, x13, rmm
csrrs x18, fflags, x0
sll x14, x20, x13
binvi x16, x18, 10
fcvt.d.wu f14, x17
csrrs x16, fflags, x0
cpopw x19, x13
li x12, 2415919042
amoswap.d.aqrl x20, x20, (x12)
fdiv.s f14, f16, f20, dyn
csrrs x16, fflags, x0
li x9, 2415919032
sw x16, 6(x9)
fleq.s x14, f20, f17
csrrs x15, fflags, x0
c.addi16sp sp, 16
sh3add.uw x17, x15, x15
li x12, 2415919063
amoor.d.aqrl x14, x16, (x12)
fnmadd.d f17, f18, f16, f17, dyn
csrrs x15, fflags, x0
c.srli x13, 27
fence.i
froundnx.d f14, f20, dyn
csrrs x18, fflags, x0
andi x18, x18, -1240
fsgnj.d f17, f13, f19
csrrs x18, fflags, x0
fcvt.l.s x18, f13, rne
csrrs x16, fflags, x0
bexti x20, x17, 40
li x15, 3
csrrw x19, frm, x15
fround.d f16, f13, dyn
csrrs x18, fflags, x0
c.subw x15, x13
sext.h x16, x17
zext.h x17, x15
binv x15, x17, x19
li x9, 2415919046
lwu x13, 11(x9)
fmin.d f13, f16, f19
csrrs x17, fflags, x0
li x2, 2415919053
c.swsp x20, 16(sp)
slli x14, x20, 11
slliw x17, x15, 30
sext.h x16, x14
srl x15, x14, x16
li x8, 2415919062
amoswap.w.rl x19, x14, (x8)
fmsub.s f20, f14, f14, f16, dyn
csrrs x16, fflags, x0
fence.i
addw x19, x20, x13
fmv.d.x f20, x14
csrrs x20, fflags, x0
slti x18, x14, 1096
sub x13, x16, x16
fsgnjn.d f13, f14, f16
csrrs x20, fflags, x0
li x10, 2415919055
amoswap.w x16, x14, (x10)
li x12, 2415919071
c.ld x15, 8(x12)
fcvt.s.d f19, f13, rup
csrrs x13, fflags, x0
slti x14, x20, -693
li x2, 2415919034
c.lwsp x18, 8(sp)
or x20, x20, x17
fcvtmod.w.d x19, f13, rtz
csrrs x20, fflags, x0
c.addiw x13, -1
fround.s f19, f19, dyn
csrrs x13, fflags, x0
c.addi16sp sp, 16
clzw x17, x13
slt x13, x19, x20
c.sub x13, x13
or x14, x18, x17
li x2, 2415919039
c.ldsp x15, 8(sp)
c.srai x13, 32
li x11, 2415919038
sh x15, 11(x11)
cpopw x18, x15
fminm.s f13, f19, f16
csrrs x17, fflags, x0
li x9, 2415919057
amoor.d.aq x17, x17, (x9)
li x8, 2415919068
lbu x18, 4(x8)
mulhsu x13, x13, x17
binvi x15, x15, 60
zext.h x20, x18
lui x15, 28672
c.or x15, x14
fli.d f17, 0x1.0p-15
csrrs x14, fflags, x0
fsub.s f19, f13, f20, rdn
csrrs x14, fflags, x0
fclass.s x17, f17
csrrs x13, fflags, x0
fadd.s f13, f14, f13, rtz
csrrs x18, fflags, x0
fcvt.wu.s x15, f20, dyn
csrrs x13, fflags, x0
fsgnj.d f18, f17, f13
csrrs x20, fflags, x0
subw x17, x14, x13
fcvt.s.w f16, x20, rtz
csrrs x17, fflags, x0
srliw x18, x14, 12
bclr x15, x19, x18
bclr x15, x13, x14
fcvt.d.lu f19, x18, dyn
csrrs x19, fflags, x0
li x8, 2415919069
amoswap.d.aqrl x14, x19, (x8)
fcvt.l.s x18, f18, rup
csrrs x18, fflags, x0
srli x15, x18, 50
fclass.d x19, f20
csrrs x15, fflags, x0
fmadd.d f20, f17, f18, f20, rup
csrrs x18, fflags, x0
li x8, 2415919035
amoxor.d.rl x16, x15, (x8)
li x12, 2415919070
sb x16, 10(x12)
fmul.s f17, f16, f18, dyn
csrrs x14, fflags, x0
slti x17, x13, -1172
sraw x18, x18, x15
fsub.d f15, f14, f19, dyn
csrrs x18, fflags, x0
fcvt.wu.s x13, f14, rne
csrrs x19, fflags, x0
maxu x19, x15, x20
li x2, 2415919069
c.ldsp x16, 0(sp)
clz x17, x15
c.li x14, 26
addiw x13, x14, -1493
fmv.w.x f14, x20
csrrs x17, fflags, x0
fence.i
fli.s f18, 0x1.0p-4
csrrs x16, fflags, x0
sraiw x18, x18, 12
li x16, -9223372036854775784
csrrc x18, mcause, x16
c.slli x20, 13
bexti x20, x19, 30
fli.d f20, inf
csrrs x18, fflags, x0
remuw x14, x16, x20
mul x16, x15, x13
li x10, 2415919038
fld f16, 7(x10)
csrrs x20, fflags, x0
bclri x13, x15, 18
mulw x20, x13, x17
li x12, 2415919053
amomaxu.d x13, x18, (x12)
addi x18, x17, 1976
fadd.s f15, f20, f18, rne
csrrs x18, fflags, x0
slli x15, x14, 27
li x8, 2415919067
sb x18, 11(x8)
sltiu x20, x19, 1693
c.addi x20, -15
lui x14, 364544
li x9, 2415919055
amoor.w x15, x17, (x9)
slli.uw x20, x20, 16
lui x18, 172032
mulh x19, x19, x16
mulw x14, x16, x17
zext.h x15, x17
sext.h x15, x20
fcvt.lu.d x16, f15, dyn
csrrs x19, fflags, x0
li x8, 2415919049
lhu x19, 9(x8)
clzw x16, x13
fmadd.s f13, f13, f13, f18, dyn
csrrs x18, fflags, x0
li x8, 2415919071
lhu x15, 15(x8)
fence.tso
fle.s x13, f15, f14
csrrs x18, fflags, x0
fmv.d.x f17, x14
csrrs x13, fflags, x0
rem x16, x16, x20
fnmsub.d f14, f13, f16, f15, rmm
csrrs x18, fflags, x0
fmin.d f16, f18, f18
csrrs x19, fflags, x0
c.addi x13, -6
fnmadd.d f17, f18, f17, f18, dyn
csrrs x13, fflags, x0
fsgnjx.s f13, f13, f18
csrrs x16, fflags, x0
slli.uw x16, x13, 30
fmin.d f17, f19, f17
csrrs x15, fflags, x0
fli.d f19, 0x1.0p-7
csrrs x15, fflags, x0
li x12, 2415919071
amominu.d.rl x14, x18, (x12)
mulh x17, x16, x19
fcvt.d.s f18, f18
csrrs x17, fflags, x0
bclri x13, x20, 32
mulh x20, x20, x15
fmin.d f16, f16, f15
csrrs x19, fflags, x0
feq.d x18, f19, f19
csrrs x15, fflags, x0
sra x16, x17, x17
ori x16, x19, -1202
sh1add.uw x13, x16, x18
sllw x14, x19, x19
sub x16, x17, x18
andi x15, x15, 1228
fdiv.s f16, f19, f15, rup
csrrs x20, fflags, x0
maxu x16, x16, x20
li x12, 2415919047
lhu x13, 12(x12)
fadd.d f13, f19, f18, rdn
csrrs x20, fflags, x0
fence or, i
fminm.d f16, f16, f14
csrrs x20, fflags, x0
fmv.w.x f14, x18
csrrs x16, fflags, x0
fence.i
fsgnj.s f14, f15, f13
csrrs x13, fflags, x0
bclri x19, x15, 16
fleq.s x18, f19, f14
csrrs x13, fflags, x0
li x9, 2415919059
amominu.d.aq x18, x19, (x9)
orc.b x18, x16
fli.d f14, 0.3125
csrrs x19, fflags, x0
fcvt.s.lu f17, x19, dyn
csrrs x13, fflags, x0
li x9, 2415919061
c.lw x15, 8(x9)
fence.i
fcvt.w.d x20, f18, rdn
csrrs x15, fflags, x0
flt.s x18, f15, f17
csrrs x17, fflags, x0
fdiv.s f15, f14, f20, rne
csrrs x14, fflags, x0
mulh x14, x15, x16
lui x13, 950272
fmin.s f15, f14, f16
csrrs x13, fflags, x0
fcvt.wu.s x16, f16, dyn
csrrs x19, fflags, x0
fmv.x.d x15, f15
csrrs x19, fflags, x0
mulw x14, x18, x17
li x12, 2415919049
lhu x13, 8(x12)
li x8, 2415919062
c.lw x14, 4(x8)
li x8, 2415919068
sd x18, 11(x8)
add x16, x14, x19
c.lui x16, 0x7
bext x19, x19, x14
ori x14, x20, -1334
mulhsu x17, x19, x16
fmul.d f15, f17, f17, dyn
csrrs x17, fflags, x0
fmax.d f16, f15, f14
csrrs x14, fflags, x0
maxu x14, x17, x20
srl x13, x15, x13
feq.s x19, f16, f13
csrrs x17, fflags, x0
c.srli x14, 17
li x12, 2415919070
amoadd.d.aqrl x17, x19, (x12)
li x9, 2415919045
fld f19, 4(x9)
csrrs x20, fflags, x0
fminm.s f14, f18, f18
csrrs x15, fflags, x0
slli.uw x19, x17, 4
bclr x19, x18, x20
fmsub.s f14, f20, f17, f18, rup
csrrs x14, fflags, x0
fcvt.w.s x14, f19, dyn
csrrs x18, fflags, x0
fdiv.d f18, f17, f19, dyn
csrrs x14, fflags, x0
slti x16, x19, 1054
fcvt.s.w f15, x15, rup
csrrs x20, fflags, x0
froundnx.d f16, f14, rne
csrrs x19, fflags, x0
max x20, x19, x13
divuw x20, x19, x18
fsgnj.s f15, f13, f14
csrrs x13, fflags, x0
c.nop
bclri x19, x20, 34
li x10, 2415919038
amoswap.w x15, x14, (x10)
c.mv x14, x13
fmul.d f14, f18, f19, rne
csrrs x20, fflags, x0
addi x16, x14, 1422
maxu x18, x18, x18
fcvtmod.w.d x17, f18, rtz
csrrs x20, fflags, x0
c.addiw x19, -31
c.slli x17, 52
li x8, 2415919063
amoxor.w.aq x16, x15, (x8)
clz x19, x13
bext x20, x20, x19
li x9, 2415919067
amomax.w.rl x15, x13, (x9)
li x2, 2415919043
c.ldsp x16, 0(sp)
li x8, 2415919042
lh x15, 11(x8)
fminm.s f15, f20, f16
csrrs x14, fflags, x0
fsgnjn.d f18, f20, f13
csrrs x15, fflags, x0
divu x18, x19, x16
c.srli x13, 22
fsgnjx.d f13, f16, f19
csrrs x18, fflags, x0
slti x18, x17, 1716
c.li x20, -13
c.add x20, x15
add x20, x18, x17
fence.i
ctz x19, x17
c.nop
fleq.d x19, f15, f15
csrrs x19, fflags, x0
li x8, 2415919042
amoxor.w.aq x20, x17, (x8)
fmin.s f14, f18, f20
csrrs x18, fflags, x0
min x19, x13, x19
slli x19, x17, 60
fcvt.d.w f13, x16
csrrs x19, fflags, x0
fcvt.d.l f15, x20, dyn
csrrs x13, fflags, x0
fcvt.w.d x20, f16, rne
csrrs x16, fflags, x0
rem x13, x14, x17
fdiv.d f13, f15, f14, rup
csrrs x14, fflags, x0
fclass.d x13, f18
csrrs x18, fflags, x0
sltu x18, x13, x14
li x2, 2415919050
c.swsp x19, 0(sp)
fmaxm.d f18, f20, f19
csrrs x13, fflags, x0
lui x18, 299008
fli.d f17, 0.25
csrrs x13, fflags, x0
fle.s x17, f13, f15
csrrs x20, fflags, x0
fltq.d x14, f19, f15
csrrs x19, fflags, x0
fmv.x.d x17, f20
csrrs x16, fflags, x0
li x9, 2415919072
amomaxu.d x15, x14, (x9)
li x12, 2415919059
amoadd.d.aqrl x14, x13, (x12)
divw x13, x16, x17
rem x18, x14, x20
fclass.s x18, f18
csrrs x14, fflags, x0
fcvt.d.wu f16, x18
csrrs x19, fflags, x0
fmax.d f20, f20, f15
csrrs x15, fflags, x0
ctz x14, x17
c.li x16, 28
fmax.s f18, f16, f16
csrrs x20, fflags, x0
divw x18, x16, x14
fsgnjn.d f17, f20, f15
csrrs x14, fflags, x0
fmv.d.x f16, x15
csrrs x17, fflags, x0
fclass.s x20, f16
csrrs x14, fflags, x0
li x12, 2415919035
amomaxu.d.rl x20, x16, (x12)
c.lui x20, 0x1e
fnmsub.s f15, f13, f20, f16, dyn
csrrs x18, fflags, x0
li x12, 2415919036
amomin.d x20, x19, (x12)
li x8, 2415919052
ld x17, 13(x8)
li x9, 2415919068
amoand.w.aq x19, x16, (x9)
feq.s x15, f19, f15
csrrs x20, fflags, x0
fcvt.s.w f17, x18, dyn
csrrs x13, fflags, x0
fmv.w.x f15, x14
csrrs x16, fflags, x0
and x16, x14, x17
fadd.d f13, f18, f20, rup
csrrs x17, fflags, x0
fsub.d f15, f17, f15, rtz
csrrs x13, fflags, x0
ctzw x15, x16
slt x13, x18, x18
fmv.d.x f15, x14
csrrs x13, fflags, x0
sext.b x16, x15
fsgnjn.s f13, f18, f19
csrrs x19, fflags, x0
fadd.d f14, f17, f20, dyn
csrrs x19, fflags, x0
fsqrt.s f18, f18, rmm
csrrs x20, fflags, x0
fmv.x.w x14, f19
csrrs x20, fflags, x0
binv x15, x20, x14
fmv.x.w x20, f19
csrrs x17, fflags, x0
li x8, 2415919055
amominu.d.rl x15, x16, (x8)
fence.tso
add.uw x18, x16, x18
fltq.s x16, f17, f16
csrrs x14, fflags, x0
li x9, 2415919033
fsd f18, 6(x9)
csrrs x20, fflags, x0
fltq.d x18, f18, f13
csrrs x17, fflags, x0
sh2add.uw x15, x16, x14
sh1add.uw x19, x15, x13
mulh x18, x14, x17
c.srai x15, 22
c.slli x16, 63
li x10, 2415919056
c.lw x13, 0(x10)
fsub.s f17, f18, f13, rtz
csrrs x20, fflags, x0
fmin.s f18, f15, f19
csrrs x19, fflags, x0
c.addi x18, -2
fmv.x.d x13, f19
csrrs x13, fflags, x0
li x8, 2415919056
amomax.d x16, x20, (x8)
srlw x17, x16, x13
c.addi16sp sp, 16
fmadd.d f17, f19, f15, f15, dyn
csrrs x20, fflags, x0
c.add x13, x15
fcvtmod.w.d x15, f18, rtz
csrrs x14, fflags, x0
sraiw x18, x14, 2
fnmsub.s f16, f19, f17, f14, rne
csrrs x14, fflags, x0
feq.s x20, f18, f19
csrrs x17, fflags, x0
fleq.s x13, f20, f20
csrrs x18, fflags, x0
add.uw x13, x14, x14
c.andi x15, -31
divuw x20, x14, x17
fence.i
li x9, 2415919034
amomax.d.aqrl x19, x15, (x9)
zext.h x18, x14
li x12, 2415919044
c.lw x13, 0(x12)
xor x15, x18, x18
fmadd.d f18, f17, f17, f19, rtz
csrrs x18, fflags, x0
fence.i
li x12, 2415919062
lbu x20, 14(x12)
cpop x16, x16
li x12, 2415919042
lwu x14, 5(x12)
fli.d f20, 16.0
csrrs x20, fflags, x0
rem x14, x20, x15
fle.d x15, f18, f20
csrrs x16, fflags, x0
fsub.s f16, f15, f13, rne
csrrs x20, fflags, x0
li x12, 2415919060
lw x16, 7(x12)
fcvt.wu.d x17, f20, dyn
csrrs x17, fflags, x0
c.addi16sp sp, 16
andi x20, x14, 137
li x9, 2415919036
sb x19, 0(x9)
or x13, x18, x19
fence.i
fence.tso
c.addiw x18, -6
fcvt.s.lu f18, x20, rup
csrrs x19, fflags, x0
fcvt.d.w f18, x20
csrrs x17, fflags, x0
li x12, 2415919035
amomin.d x16, x19, (x12)
sh1add x20, x20, x15
mulhu x14, x13, x13
li x11, 2415919051
lw x17, 2(x11)
li x2, 2415919060
c.swsp x19, 8(sp)
sh2add.uw x20, x13, x17
fmv.x.d x14, f18
csrrs x20, fflags, x0
fmul.s f20, f15, f16, rdn
csrrs x13, fflags, x0
fdiv.s f16, f13, f20, dyn
csrrs x14, fflags, x0
fclass.s x20, f19
csrrs x18, fflags, x0
rem x16, x16, x18
li x9, 2415919046
amomax.d.aqrl x18, x18, (x9)
srliw x19, x18, 26
c.andi x13, 4
li x9, 2415919063
sh x17, 1(x9)
fli.d f18, 256.0
csrrs x15, fflags, x0
flt.d x20, f16, f13
csrrs x19, fflags, x0
li x9, 2415919065
amominu.w.aqrl x19, x14, (x9)
addi x20, x16, 1493
fcvt.s.d f17, f20, rup
csrrs x19, fflags, x0
xori x20, x16, -1882
feq.d x13, f13, f14
csrrs x20, fflags, x0
xori x13, x17, -1936
c.add x19, x18
fence.tso
li x2, 2415919070
c.lwsp x20, 12(sp)
fcvt.w.s x20, f20, rmm
csrrs x13, fflags, x0
li x11, 2415919041
amominu.w.aqrl x14, x17, (x11)
flt.s x13, f18, f15
csrrs x16, fflags, x0
sraw x18, x20, x18
flt.s x14, f14, f14
csrrs x16, fflags, x0
li x11, 2415919044
amomax.w.rl x14, x19, (x11)
binvi x15, x13, 13
maxu x15, x19, x18
or x13, x20, x13
fltq.d x18, f19, f20
csrrs x18, fflags, x0
li x11, 2415919071
sd x13, 4(x11)
c.xor x14, x13
fli.s f16, 0.25
csrrs x15, fflags, x0
fence.i
li x10, 2415919066
c.sw x14, 16(x10)
sltu x15, x15, x20
slti x18, x20, 1031
fmul.s f19, f20, f20, rtz
csrrs x14, fflags, x0
li x11, 2415919041
amoor.w x13, x18, (x11)
remuw x20, x14, x17
li x11, 2415919037
amomin.w.aq x20, x17, (x11)
srliw x20, x14, 19
c.mv x16, x14
li x9, 2415919060
amomaxu.w.aqrl x15, x20, (x9)
li x9, 2415919043
amomaxu.w.aqrl x18, x15, (x9)
slliw x19, x13, 31
srl x15, x13, x14
minu x14, x16, x16
ctzw x14, x14
li x9, 2415919042
amoxor.d.rl x20, x18, (x9)
fsgnjn.s f19, f20, f18
csrrs x15, fflags, x0
binv x20, x15, x17
fround.d f16, f13, dyn
csrrs x18, fflags, x0
bclr x19, x19, x16
sra x18, x14, x17
sext.h x19, x17
froundnx.d f14, f18, dyn
csrrs x17, fflags, x0
li x11, 2415919070
sb x19, 0(x11)
fsgnjx.s f17, f20, f17
csrrs x19, fflags, x0
csrrci x19, mcause, 2
add.uw x14, x20, x19
sh3add x13, x17, x18
fminm.s f19, f16, f20
csrrs x18, fflags, x0
fence.i
zext.h x19, x16
li x18, 5139227415850689116
csrrs x20, instret, x18
addi x17, x15, 980
c.addiw x20, -5
sh1add x13, x15, x16
remw x20, x16, x15
bset x14, x15, x18
srl x20, x20, x17
c.addw x15, x14
fcvt.d.l f15, x14, rtz
csrrs x15, fflags, x0
bseti x17, x16, 28
lui x20, 462848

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