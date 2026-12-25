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
li x13, 0xea4cdea01a0891c6
li x14, 0xa8b9c3f65cb2dc21
li x15, 0x63cee0e0dcdc871f
li x16, 0xef8a1231a028b986
li x17, 0xfa91f56da0da05a2
li x18, 0x4bdaf000e78587df
li x19, 0xc5624d8eabb7d89b
li x20, 0xd3f70dd582d212a9
li x8, 0x92ea0a743336d6de
fmv.d.x f13, x8
li x8, 0x46e51c7c796d45c3
fmv.d.x f14, x8
li x8, 0x49ffadaff58c1913
fmv.d.x f15, x8
li x8, 0xfbc190a603828ebe
fmv.d.x f16, x8
li x8, 0x7ddfd54ffbcd896f
fmv.d.x f17, x8
li x8, 0xa7aeac3dd2a06b36
fmv.d.x f18, x8
li x8, 0xfc5a4b9f0a9c8960
fmv.d.x f19, x8
li x8, 0x8a8d3d7f1d8c959b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa81ece0f541697f
sd x10, 0(x9)
li x10, 0x1233231adf018e42
sd x10, 8(x9)
li x10, 0xddfb509f63460d8f
sd x10, 16(x9)
li x10, 0x28b02632c1dc4c9a
sd x10, 24(x9)
li x10, 0x60bb4ba31fbaab27
sd x10, 32(x9)
li x10, 0xc9d9507d7e04176c
sd x10, 40(x9)
li x10, 0xe4a047e95b9f3a6a
sd x10, 48(x9)
li x10, 0x692667023a421814
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmsub.s f16, f15, f16, f16, dyn
csrrs x15, fflags, x0
fcvt.d.s f19, f16
csrrs x20, fflags, x0
fcvt.s.l f20, x14, dyn
csrrs x15, fflags, x0
li x12, 2415919056
amomax.d x14, x13, (x12)
li x8, 2415919033
amoswap.d.rl x19, x14, (x8)
li x11, 2415919062
amomin.w.aqrl x20, x17, (x11)
fmv.x.d x16, f13
csrrs x17, fflags, x0
feq.d x20, f16, f19
csrrs x17, fflags, x0
fence.i
li x2, 2415919043
c.lwsp x19, 4(sp)
fmv.d.x f20, x16
csrrs x18, fflags, x0
maxu x13, x14, x20
c.subw x15, x13
fmv.x.d x17, f14
csrrs x14, fflags, x0
li x9, 2415919043
fld f15, 8(x9)
csrrs x19, fflags, x0
ctzw x20, x13
c.addiw x17, 30
fround.d f20, f16, dyn
csrrs x14, fflags, x0
li x9, 2415919060
amomin.d.rl x13, x13, (x9)
fcvt.d.w f20, x16
csrrs x15, fflags, x0
binvi x18, x13, 34
fltq.d x18, f17, f20
csrrs x16, fflags, x0
fcvt.l.s x15, f18, rup
csrrs x18, fflags, x0
fcvt.wu.s x18, f16, rdn
csrrs x13, fflags, x0
li x9, 2415919053
lh x15, 0(x9)
mulw x13, x15, x19
rem x13, x13, x18
fminm.d f19, f19, f19
csrrs x14, fflags, x0
fence.i
fcvt.s.wu f17, x13, rdn
csrrs x19, fflags, x0
fmsub.d f18, f13, f17, f17, rmm
csrrs x19, fflags, x0
fence.i
c.addiw x17, -19
fleq.s x20, f17, f16
csrrs x18, fflags, x0
li x11, 2415919068
ld x13, 8(x11)
sh3add.uw x18, x15, x20
sh1add x15, x16, x13
xori x20, x20, 637
sraiw x20, x14, 21
c.and x15, x13
li x9, 2415919066
amoand.w.aqrl x20, x18, (x9)
li x8, 2415919061
c.sd x14, 0(x8)
slli.uw x17, x13, 59
fminm.d f14, f20, f16
csrrs x18, fflags, x0
c.subw x14, x15
fleq.s x15, f13, f16
csrrs x20, fflags, x0
li x9, 2415919069
fld f16, 9(x9)
csrrs x17, fflags, x0
lui x16, 114688
li x11, 2415919036
lh x15, 5(x11)
c.ebreak
fcvt.d.s f18, f14
csrrs x19, fflags, x0
mulw x15, x14, x18
fcvt.lu.s x17, f19, rup
csrrs x17, fflags, x0
fdiv.s f19, f15, f13, rmm
csrrs x20, fflags, x0
c.addiw x15, 17
fminm.s f17, f19, f14
csrrs x19, fflags, x0
flt.s x15, f18, f18
csrrs x18, fflags, x0
fnmadd.d f14, f17, f16, f20, dyn
csrrs x14, fflags, x0
fround.s f16, f14, rne
csrrs x17, fflags, x0
binvi x20, x14, 33
fcvt.w.d x20, f20, rtz
csrrs x16, fflags, x0
li x8, 2415919067
amoadd.w.aqrl x17, x15, (x8)
fmul.d f16, f19, f20, dyn
csrrs x19, fflags, x0
fcvt.s.w f13, x17, rne
csrrs x18, fflags, x0
and x20, x15, x14
fleq.d x17, f20, f18
csrrs x18, fflags, x0
sraw x20, x17, x13
fnmadd.d f13, f15, f18, f18, rne
csrrs x14, fflags, x0
remw x19, x20, x15
sh2add.uw x13, x15, x13
ori x15, x15, -1461
fnmsub.d f18, f18, f14, f19, rne
csrrs x20, fflags, x0
sltu x14, x16, x13
remw x16, x14, x16
li x10, 2415919047
amoor.w.aqrl x20, x16, (x10)
maxu x13, x18, x17
c.mv x15, x19
li x11, 2415919056
amomaxu.d.aq x19, x19, (x11)
mul x20, x19, x17
sh1add.uw x19, x19, x13
li x8, 2415919059
c.sd x13, 8(x8)
fminm.s f15, f18, f14
csrrs x15, fflags, x0
li x11, 2415919040
lh x20, 8(x11)
fmin.d f14, f15, f17
csrrs x17, fflags, x0
li x9, 2415919064
flw f14, 5(x9)
csrrs x15, fflags, x0
bexti x18, x15, 42
flt.d x13, f15, f15
csrrs x15, fflags, x0
fcvtmod.w.d x16, f13, rtz
csrrs x20, fflags, x0
fli.s f14, 0.4375
csrrs x19, fflags, x0
fcvt.w.s x13, f19, dyn
csrrs x19, fflags, x0
mulhu x18, x13, x17
li x2, 2415919064
c.ldsp x20, 0(sp)
li x10, 2415919062
lhu x15, 6(x10)
li x11, 2415919045
sw x13, 11(x11)
li x11, 2415919064
amomaxu.w.rl x19, x20, (x11)
fmin.s f17, f17, f20
csrrs x20, fflags, x0
froundnx.s f15, f14, rtz
csrrs x13, fflags, x0
sext.h x18, x14
li x8, 2415919036
c.sd x13, 8(x8)
fcvt.l.d x20, f20, rdn
csrrs x15, fflags, x0
li x9, 2415919051
amoor.w x14, x15, (x9)
binv x14, x13, x13
c.srai x15, 62
c.xor x13, x13
mulhu x18, x16, x13
fli.s f15, 1.0
csrrs x19, fflags, x0
li x10, 2415919054
amoand.d x14, x15, (x10)
sh1add x15, x19, x20
li x8, 2415919049
amoadd.d x19, x16, (x8)
fnmadd.s f14, f13, f15, f20, dyn
csrrs x17, fflags, x0
fadd.d f20, f16, f19, rne
csrrs x14, fflags, x0
li x11, 2415919072
amoswap.w.rl x15, x19, (x11)
sraw x16, x18, x20
li x11, 2415919037
lb x18, 9(x11)
c.srli x15, 18
li x11, 2415919061
amoor.w.rl x13, x18, (x11)
fsgnj.s f14, f20, f18
csrrs x14, fflags, x0
c.add x16, x18
sh1add.uw x16, x20, x19
li x11, 2415919072
c.sw x13, 4(x11)
fcvt.s.w f20, x14, dyn
csrrs x15, fflags, x0
fence.i
fminm.s f15, f15, f18
csrrs x17, fflags, x0
c.or x13, x13
remu x14, x13, x14
fclass.s x19, f15
csrrs x18, fflags, x0
c.addi x17, -18
rem x20, x20, x18
li x11, 2415919065
fld f19, 0(x11)
csrrs x18, fflags, x0
li x8, 2415919050
c.sd x14, 0(x8)
fli.s f20, 0x1.0p-3
csrrs x15, fflags, x0
feq.s x13, f16, f19
csrrs x17, fflags, x0
fmadd.d f16, f19, f20, f13, rdn
csrrs x17, fflags, x0
max x16, x13, x14
li x11, 2415919068
amoor.w.aq x17, x17, (x11)
mulw x16, x13, x16
li x9, 2415919067
lb x20, 2(x9)
li x12, 2415919054
amoxor.w.rl x16, x20, (x12)
c.addw x14, x13
c.nop
srlw x13, x19, x14
slli.uw x13, x15, 6
fence.i
fsqrt.d f20, f15, rup
csrrs x15, fflags, x0
c.andi x15, -8
clz x15, x19
fminm.s f17, f20, f20
csrrs x20, fflags, x0
andi x14, x20, 1021
sext.b x20, x19
li x8, 2415919051
amoor.w.aqrl x14, x14, (x8)
fltq.s x17, f14, f15
csrrs x13, fflags, x0
remw x15, x20, x17
flt.d x17, f18, f13
csrrs x19, fflags, x0
mulh x15, x15, x16
li x12, 2415919035
amoand.w.aqrl x13, x20, (x12)
fnmadd.d f16, f17, f18, f18, rdn
csrrs x19, fflags, x0
sext.h x17, x18
fmax.s f14, f16, f14
csrrs x20, fflags, x0
fmax.s f19, f20, f19
csrrs x15, fflags, x0
slli.uw x19, x14, 13
fmv.x.w x18, f19
csrrs x13, fflags, x0
flt.d x18, f13, f15
csrrs x17, fflags, x0
srl x18, x13, x15
fadd.d f17, f20, f18, rne
csrrs x20, fflags, x0
slli x18, x16, 58
xor x17, x15, x20
sllw x16, x13, x15
min x17, x16, x15
li x12, 2415919066
amomax.w.rl x16, x14, (x12)
sub x20, x15, x16
srlw x15, x16, x14
xor x20, x18, x19
srai x15, x16, 19
fence.i
li x8, 2415919066
fld f14, 1(x8)
csrrs x20, fflags, x0
fence.i
and x13, x15, x16
div x15, x14, x17
fmsub.s f17, f19, f17, f20, rdn
csrrs x16, fflags, x0
li x12, 2415919062
amoxor.w.aq x13, x14, (x12)
fmul.d f17, f13, f19, rne
csrrs x16, fflags, x0
sllw x20, x20, x13
cpopw x15, x13
li x9, 2415919055
sb x17, 2(x9)
li x9, 2415919046
lw x17, 4(x9)
feq.d x19, f19, f14
csrrs x13, fflags, x0
remw x18, x20, x15
divu x17, x20, x14
sraw x16, x17, x18
fence.i
c.addiw x19, -28
bseti x20, x16, 30
c.addi x15, -27
c.mv x19, x20
slt x15, x13, x16
fmaxm.s f17, f19, f16
csrrs x16, fflags, x0
fcvt.s.lu f20, x20, dyn
csrrs x20, fflags, x0
fcvt.l.s x15, f20, rup
csrrs x17, fflags, x0
c.nop
c.srli x15, 42
li x12, 2415919045
fsw f18, 4(x12)
csrrs x19, fflags, x0
fence.i
fround.d f17, f18, rne
csrrs x16, fflags, x0
srli x13, x16, 3
sub x14, x13, x13
div x20, x19, x20
sh3add.uw x16, x20, x17
c.addi x15, -21
fmsub.s f16, f16, f18, f18, dyn
csrrs x13, fflags, x0
li x12, 2415919052
lhu x19, 8(x12)
mulhu x18, x13, x13
li x11, 2415919061
sh x18, 16(x11)
fcvt.d.s f19, f13
csrrs x15, fflags, x0
fmv.d.x f19, x20
csrrs x17, fflags, x0
minu x16, x19, x16
fence.i
slli x17, x18, 43
bclr x18, x15, x14
fmv.x.w x14, f19
csrrs x20, fflags, x0
fsgnjn.d f19, f19, f15
csrrs x16, fflags, x0
c.and x14, x15
slt x20, x13, x15
li x9, 2415919032
amoadd.d x19, x14, (x9)
fence.tso
xor x14, x17, x18
fence or, or
li x11, 2415919069
amoxor.d.aqrl x13, x18, (x11)
li x2, 2415919044
c.lwsp x15, 16(sp)
li x2, 2415919040
c.ldsp x13, 8(sp)
fence.i
fmv.x.d x14, f19
csrrs x15, fflags, x0
fltq.s x16, f18, f18
csrrs x16, fflags, x0
li x2, 2415919069
c.ldsp x19, 16(sp)
c.andi x14, -19
fclass.s x14, f19
csrrs x19, fflags, x0
fence.i
sllw x13, x20, x15
remu x13, x14, x18
fsgnj.d f19, f19, f16
csrrs x14, fflags, x0
li x12, 2415919071
amomin.w.aqrl x20, x16, (x12)
mulw x17, x18, x13
max x13, x17, x15
fli.d f19, 0x1.0p-7
csrrs x15, fflags, x0
li x10, 2415919064
amomin.w.aq x17, x20, (x10)
li x10, 2415919065
amoor.d.rl x16, x19, (x10)
c.srai x15, 33
sh3add x19, x20, x15
li x2, 2415919033
c.swsp x16, 0(sp)
c.mv x20, x15
li x12, 2415919033
ld x18, 10(x12)
sh3add.uw x16, x13, x18
fleq.s x17, f14, f16
csrrs x18, fflags, x0
rem x15, x18, x16
li x11, 2415919053
amomax.w.aqrl x15, x16, (x11)
fmaxm.s f20, f15, f13
csrrs x19, fflags, x0
max x19, x19, x18
fsqrt.d f19, f13, rne
csrrs x18, fflags, x0
clzw x15, x17
fcvt.d.l f14, x19, dyn
csrrs x18, fflags, x0
li x11, 2415919044
ld x19, 8(x11)
or x19, x15, x16
li x14, 7641261556612261824
csrrw x17, mtval2, x14
froundnx.s f16, f13, rmm
csrrs x17, fflags, x0
fcvt.l.d x18, f17, rdn
csrrs x17, fflags, x0
li x12, 2415919065
amoand.d.rl x17, x17, (x12)
li x9, 2415919042
amoadd.w.aqrl x18, x13, (x9)
ori x19, x13, 1192
bseti x19, x14, 59
ctzw x14, x17
fcvt.d.w f20, x13
csrrs x13, fflags, x0
andi x20, x17, 1579
li x12, 2415919041
amominu.d.aq x20, x19, (x12)
and x15, x16, x13
srlw x17, x15, x19
c.ebreak
mulw x18, x17, x13
fcvt.l.s x19, f20, rtz
csrrs x16, fflags, x0
addiw x18, x20, 224
ctzw x19, x13
c.ebreak
fmadd.s f13, f13, f14, f15, dyn
csrrs x16, fflags, x0
add x15, x17, x18
fcvt.l.d x18, f20, dyn
csrrs x15, fflags, x0
add x13, x14, x13
binv x18, x20, x17
fltq.d x19, f16, f17
csrrs x18, fflags, x0
clzw x13, x17
fle.d x16, f15, f15
csrrs x16, fflags, x0
sext.b x13, x13
srliw x17, x19, 11
li x10, 2415919047
sw x19, 12(x10)
fli.s f20, 0x1.0p-15
csrrs x15, fflags, x0
c.addi x13, -17
fcvt.l.s x19, f17, rup
csrrs x19, fflags, x0
fence.tso
sll x17, x14, x17
fmsub.d f14, f15, f20, f17, dyn
csrrs x13, fflags, x0
fmsub.s f16, f15, f15, f14, rdn
csrrs x19, fflags, x0
li x2, 2415919058
c.ldsp x18, 16(sp)
remu x16, x15, x19
add.uw x19, x14, x19
fcvt.l.d x18, f13, rmm
csrrs x13, fflags, x0
sraw x19, x18, x17
c.addiw x16, 15
li x12, 2415919070
ld x19, 5(x12)
sext.b x16, x17
sext.h x15, x20
sltu x14, x14, x13
c.xor x13, x15
c.nop
c.mv x18, x18
fmaxm.s f15, f14, f17
csrrs x18, fflags, x0
fence.i
fmaxm.d f16, f17, f19
csrrs x16, fflags, x0
li x8, 2415919070
c.ld x13, 0(x8)
max x13, x13, x20
fmaxm.s f17, f16, f20
csrrs x20, fflags, x0
fmadd.d f18, f20, f19, f19, rdn
csrrs x20, fflags, x0
binv x20, x13, x16
fadd.s f17, f19, f15, rne
csrrs x13, fflags, x0
fence.i
fminm.s f17, f15, f14
csrrs x16, fflags, x0
fcvt.w.d x20, f16, rtz
csrrs x13, fflags, x0
mulw x19, x18, x19
ctzw x13, x19
mulh x15, x16, x18
fleq.s x14, f17, f17
csrrs x13, fflags, x0
add.uw x17, x19, x20
add x17, x20, x18
bset x17, x15, x19
li x17, 4
csrrw x17, frm, x17
fle.s x18, f17, f14
csrrs x18, fflags, x0
fleq.s x18, f19, f18
csrrs x20, fflags, x0
fmaxm.d f14, f19, f17
csrrs x17, fflags, x0
li x10, 2415919039
amoor.w x14, x20, (x10)
fcvt.d.lu f15, x17, rtz
csrrs x14, fflags, x0
sub x16, x20, x18
fcvt.d.s f17, f17
csrrs x16, fflags, x0
li x10, 2415919054
lbu x17, 15(x10)
fcvt.s.wu f13, x13, dyn
csrrs x13, fflags, x0
clzw x18, x17
c.addiw x20, -18
min x17, x18, x15
fcvt.lu.d x16, f15, dyn
csrrs x15, fflags, x0
fmv.d.x f17, x17
csrrs x18, fflags, x0
fcvt.d.lu f16, x16, rne
csrrs x19, fflags, x0
addw x14, x19, x20
remuw x20, x14, x20
fcvt.l.s x13, f18, dyn
csrrs x18, fflags, x0
fmv.x.d x17, f16
csrrs x14, fflags, x0
fcvt.s.w f15, x14, dyn
csrrs x16, fflags, x0
slli.uw x13, x14, 6
flt.s x18, f18, f20
csrrs x18, fflags, x0
fmv.x.d x16, f15
csrrs x16, fflags, x0
li x9, 2415919051
sw x17, 15(x9)
li x8, 2415919033
amoor.w.rl x15, x14, (x8)
or x13, x18, x14
slli x17, x20, 49
fsub.s f19, f16, f15, dyn
csrrs x15, fflags, x0
max x18, x14, x15
andi x13, x13, -283
li x11, 2415919063
amoswap.w.aq x14, x15, (x11)
slli x13, x19, 28
c.subw x13, x14
c.sub x15, x14
fsub.d f18, f20, f20, rmm
csrrs x13, fflags, x0
sext.b x13, x15
li x11, 2415919035
fsw f18, 10(x11)
csrrs x17, fflags, x0
fadd.s f16, f19, f18, dyn
csrrs x17, fflags, x0
li x8, 2415919052
sd x15, 3(x8)
li x12, 2415919063
c.lw x14, 4(x12)
mulh x13, x19, x14
li x8, 2415919057
amomaxu.d x18, x20, (x8)
li x9, 2415919071
amoswap.d.rl x20, x15, (x9)
fleq.s x15, f16, f16
csrrs x13, fflags, x0
slli x20, x17, 58
fnmsub.s f16, f18, f16, f14, rmm
csrrs x20, fflags, x0
slliw x17, x15, 29
li x9, 2415919034
lw x19, 9(x9)
fminm.s f13, f19, f17
csrrs x14, fflags, x0
fminm.s f15, f20, f18
csrrs x14, fflags, x0
fsub.d f18, f14, f18, dyn
csrrs x20, fflags, x0
fsgnjx.s f13, f15, f14
csrrs x19, fflags, x0
froundnx.d f15, f17, rne
csrrs x20, fflags, x0
li x12, 2415919059
amomax.d.aqrl x17, x14, (x12)
li x11, 2415919048
lhu x18, 13(x11)
addi x20, x19, 1911
c.nop
c.ebreak
c.addiw x15, -15
bseti x19, x13, 11
fmadd.d f20, f18, f16, f20, rup
csrrs x19, fflags, x0
li x9, 2415919057
amoswap.w x14, x14, (x9)
sra x20, x18, x14
fround.d f13, f16, rup
csrrs x18, fflags, x0
li x8, 2415919070
ld x14, 11(x8)
li x11, 2415919070
amoand.w x18, x13, (x11)
zext.h x19, x20
fmin.d f17, f14, f13
csrrs x18, fflags, x0
sh2add.uw x15, x17, x20
c.or x14, x13
c.subw x15, x15
fsgnjn.s f19, f18, f13
csrrs x18, fflags, x0
li x19, 2669944082124458169
csrrs x18, dscratch0, x19
binvi x19, x15, 25
fsqrt.d f15, f19, rdn
csrrs x13, fflags, x0
addiw x15, x18, -1606
fleq.d x17, f14, f19
csrrs x18, fflags, x0
mulhsu x20, x13, x20
binv x13, x16, x20
subw x13, x17, x16
fsgnjx.s f16, f16, f13
csrrs x14, fflags, x0
fli.d f15, 0x1.0p-4
csrrs x17, fflags, x0
li x9, 2415919032
fsd f17, 2(x9)
csrrs x16, fflags, x0
li x9, 2415919059
amoor.w.aqrl x14, x15, (x9)
li x9, 2415919071
c.lw x14, 16(x9)
li x12, 2415919063
c.ld x13, 16(x12)
divuw x13, x20, x18
sltu x14, x17, x19
sh1add x13, x20, x19
li x11, 2415919060
ld x16, 15(x11)
c.srli x13, 23
c.or x15, x14
slt x17, x15, x18
fcvt.s.l f17, x14, rup
csrrs x19, fflags, x0
fclass.s x14, f18
csrrs x17, fflags, x0
li x9, 2415919062
amomaxu.d.aq x19, x20, (x9)
srl x15, x20, x14
fsqrt.s f13, f15, rdn
csrrs x19, fflags, x0
li x8, 2415919040
sb x19, 1(x8)
fmax.d f16, f17, f13
csrrs x18, fflags, x0
ori x14, x17, 35
li x9, 2415919042
sb x14, 15(x9)
or x20, x16, x15
fcvt.w.d x19, f13, rtz
csrrs x13, fflags, x0
c.mv x20, x16
fmv.x.w x19, f18
csrrs x15, fflags, x0
li x10, 2415919050
lh x19, 13(x10)
c.ebreak
fcvt.d.wu f13, x16
csrrs x17, fflags, x0
fltq.s x14, f16, f20
csrrs x19, fflags, x0
bexti x15, x18, 46
fmadd.d f15, f20, f14, f17, rup
csrrs x16, fflags, x0
li x9, 2415919056
lbu x20, 8(x9)
li x10, 2415919047
sw x13, 15(x10)
fcvt.s.w f20, x18, rmm
csrrs x19, fflags, x0
fmaxm.s f13, f13, f15
csrrs x15, fflags, x0
fcvt.s.w f18, x19, rtz
csrrs x14, fflags, x0
fadd.d f15, f13, f20, rtz
csrrs x14, fflags, x0
fcvt.l.d x15, f16, rmm
csrrs x16, fflags, x0
li x12, 2415919045
lhu x15, 13(x12)
fcvt.s.lu f13, x14, rmm
csrrs x13, fflags, x0
minu x16, x15, x15
fsub.s f18, f14, f15, dyn
csrrs x15, fflags, x0
li x2, 2415919044
c.lwsp x18, 16(sp)
cpopw x17, x13
slli.uw x15, x17, 9
fle.d x20, f18, f19
csrrs x16, fflags, x0
fcvt.l.d x17, f15, rup
csrrs x20, fflags, x0
orc.b x19, x15
slli x16, x16, 23
li x9, 2415919040
lh x20, 15(x9)
fcvt.d.wu f15, x20
csrrs x15, fflags, x0
li x10, 2415919039
amoxor.d x17, x15, (x10)
li x10, 2415919041
amomax.w x19, x18, (x10)
sraiw x16, x18, 11
fle.s x15, f13, f15
csrrs x14, fflags, x0
ctzw x19, x14
c.lui x13, 0x1e
clz x19, x19
fmax.d f16, f14, f14
csrrs x16, fflags, x0
csrrsi x19, dscratch1, 22
srliw x13, x19, 10
fclass.s x16, f16
csrrs x17, fflags, x0
sh3add x16, x20, x18
divuw x19, x19, x17
fcvt.s.lu f15, x16, rne
csrrs x13, fflags, x0
li x11, 2415919063
lwu x17, 15(x11)
fsgnjn.s f14, f18, f20
csrrs x19, fflags, x0
c.nop
slt x20, x20, x15
sh1add.uw x15, x16, x17
bseti x13, x19, 17
fence.tso
li x12, 2415919061
c.ld x13, 0(x12)
fcvt.d.l f17, x16, dyn
csrrs x18, fflags, x0
fmadd.s f19, f16, f19, f14, rne
csrrs x13, fflags, x0
li x16, -3828135680425550044
csrrc x19, dpc, x16
div x13, x19, x15
fadd.d f20, f13, f19, dyn
csrrs x19, fflags, x0
froundnx.s f13, f15, rdn
csrrs x16, fflags, x0
fence.i
li x11, 2415919047
amomin.d.aq x17, x15, (x11)
fmv.x.w x17, f19
csrrs x19, fflags, x0
bclri x15, x20, 58
fcvt.d.s f20, f13
csrrs x13, fflags, x0
srliw x13, x18, 9
li x2, 2415919042
c.ldsp x19, 8(sp)
c.addiw x13, 24
fsub.d f19, f17, f18, dyn
csrrs x16, fflags, x0
add.uw x15, x16, x19
flt.d x20, f20, f19
csrrs x14, fflags, x0
fli.d f20, 128.0
csrrs x16, fflags, x0
fcvt.s.w f19, x18, rne
csrrs x16, fflags, x0
fence.i
fround.s f20, f13, rtz
csrrs x18, fflags, x0
li x11, 2415919042
amomin.w.aqrl x18, x19, (x11)
c.and x13, x13
froundnx.d f15, f13, rdn
csrrs x17, fflags, x0
sll x13, x18, x16
or x19, x13, x14
srliw x17, x19, 15
li x20, 4576792950704639834
csrrw x19, dscratch0, x20
fmsub.d f14, f18, f19, f17, rup
csrrs x16, fflags, x0
fsgnjn.s f20, f15, f15
csrrs x16, fflags, x0
fmv.x.d x15, f15
csrrs x15, fflags, x0
c.or x13, x15
maxu x13, x13, x19
fcvt.w.d x15, f13, rmm
csrrs x18, fflags, x0
li x12, 2415919047
lhu x19, 15(x12)
li x11, 2415919036
fsd f16, 13(x11)
csrrs x18, fflags, x0
li x9, 2415919065
fsd f18, 9(x9)
csrrs x17, fflags, x0
ctzw x19, x18
li x9, 2415919042
sh x18, 7(x9)
fcvt.lu.d x19, f19, rup
csrrs x19, fflags, x0
bext x20, x14, x15
fltq.d x16, f19, f14
csrrs x17, fflags, x0
li x12, 2415919035
sh x15, 0(x12)
fcvt.lu.d x14, f20, dyn
csrrs x16, fflags, x0
li x10, 2415919043
amoxor.d.aq x19, x15, (x10)
c.or x15, x13
fmax.s f15, f14, f14
csrrs x14, fflags, x0
fence.i
fli.s f17, 4.0
csrrs x18, fflags, x0
bclri x19, x14, 35
c.srli x13, 42
li x2, 2415919048
c.swsp x14, 16(sp)
li x9, 2415919052
c.sw x14, 8(x9)
bseti x17, x14, 56
fsqrt.s f17, f20, rup
csrrs x14, fflags, x0
fle.d x13, f16, f15
csrrs x18, fflags, x0
fcvt.d.lu f19, x18, rdn
csrrs x20, fflags, x0
fcvt.d.lu f17, x20, rmm
csrrs x19, fflags, x0
c.li x18, 19
fadd.s f19, f14, f20, rup
csrrs x14, fflags, x0
minu x14, x19, x14
sh2add.uw x13, x13, x13
mulw x20, x17, x19
fmin.s f20, f18, f18
csrrs x16, fflags, x0
orc.b x16, x19
li x11, 2415919036
ld x13, 13(x11)
li x8, 2415919035
amoxor.w.aq x14, x18, (x8)
min x18, x19, x17
remu x17, x14, x14
bset x20, x19, x16
c.addw x15, x14
li x9, 2415919059
amoswap.w.aq x17, x14, (x9)
rem x16, x14, x20
fcvt.d.wu f13, x17
csrrs x14, fflags, x0
subw x18, x17, x15
fcvt.s.d f13, f16, rne
csrrs x16, fflags, x0
min x17, x17, x18
fcvt.d.wu f18, x14
csrrs x14, fflags, x0
fmin.d f19, f18, f15
csrrs x13, fflags, x0
fence.i
li x10, 2415919068
ld x14, 3(x10)
sltu x18, x14, x13
li x10, 2415919068
amoswap.d x14, x20, (x10)
c.or x15, x15
feq.s x19, f15, f19
csrrs x13, fflags, x0
feq.s x19, f19, f13
csrrs x18, fflags, x0
fltq.d x16, f14, f17
csrrs x20, fflags, x0
c.nop
or x15, x18, x13
div x13, x19, x15
li x11, 2415919072
sb x16, 5(x11)
c.andi x15, 22
bclri x16, x13, 26
add x18, x20, x13
bext x19, x17, x15
li x12, 2415919039
amominu.d.aqrl x17, x20, (x12)
fcvt.l.d x16, f17, dyn
csrrs x17, fflags, x0
fcvt.l.s x15, f16, rup
csrrs x17, fflags, x0
fcvt.w.d x13, f20, rup
csrrs x17, fflags, x0
flt.s x14, f20, f14
csrrs x14, fflags, x0
li x15, 3295807637180387918
csrrs x20, mtval, x15
li x12, 2415919051
lw x14, 4(x12)
li x12, 2415919040
amoadd.w x19, x14, (x12)
fcvt.s.l f13, x20, rdn
csrrs x19, fflags, x0
fence.i
li x10, 2415919048
amomaxu.w.aqrl x14, x19, (x10)
fmv.x.w x17, f16
csrrs x19, fflags, x0
bseti x17, x16, 50
fadd.d f19, f13, f17, dyn
csrrs x15, fflags, x0
fmaxm.s f20, f18, f18
csrrs x13, fflags, x0
fnmadd.d f16, f20, f20, f14, rmm
csrrs x17, fflags, x0
fence orw, iow
fmadd.d f20, f18, f15, f14, dyn
csrrs x15, fflags, x0
fmadd.d f16, f20, f15, f16, rdn
csrrs x14, fflags, x0
fmadd.d f17, f14, f14, f16, dyn
csrrs x20, fflags, x0
li x11, 2415919060
amoadd.w x18, x13, (x11)
flt.s x17, f20, f20
csrrs x19, fflags, x0
subw x16, x14, x16
srl x18, x16, x13
fsqrt.s f14, f19, dyn
csrrs x14, fflags, x0
feq.d x17, f14, f17
csrrs x16, fflags, x0
li x10, 2415919070
lhu x17, 1(x10)
fsgnj.d f16, f14, f17
csrrs x17, fflags, x0
c.addi16sp sp, 16
sh1add.uw x19, x14, x18
fleq.d x19, f15, f17
csrrs x19, fflags, x0
li x11, 2415919065
lb x20, 1(x11)
fsub.d f16, f17, f18, rmm
csrrs x17, fflags, x0
li x9, 2415919049
sw x20, 8(x9)
fdiv.d f13, f14, f18, rdn
csrrs x15, fflags, x0
csrrsi x19, dcsr, 2
sub x20, x20, x19
fleq.d x20, f13, f14
csrrs x19, fflags, x0
csrrwi x13, cycle, 15
cpop x14, x20
li x11, 2415919067
amomaxu.w x20, x13, (x11)
fence.i
sraiw x17, x14, 19
fcvt.l.s x15, f13, rmm
csrrs x18, fflags, x0
csrrwi x16, time, 16
remuw x17, x14, x15
fcvt.l.s x17, f17, dyn
csrrs x13, fflags, x0
slli.uw x19, x19, 18
li x11, 2415919048
amoor.w.aqrl x19, x20, (x11)
c.addw x15, x13
c.li x15, -14
fcvt.s.l f20, x19, rtz
csrrs x13, fflags, x0
sra x18, x16, x18
sext.b x14, x15
cpopw x17, x14
mulw x18, x20, x17
li x11, 2415919068
amoxor.w x20, x16, (x11)
addiw x17, x18, -1024
xor x15, x17, x18
c.srai x14, 21
li x9, 2415919056
lbu x18, 7(x9)
c.addi16sp sp, 16
fle.s x20, f18, f20
csrrs x20, fflags, x0
addiw x14, x14, 885
fcvt.w.s x17, f18, rdn
csrrs x15, fflags, x0
fminm.d f19, f14, f16
csrrs x18, fflags, x0
fmv.d.x f15, x16
csrrs x20, fflags, x0
ctz x18, x16
mulh x20, x16, x19
remuw x19, x16, x16
sll x15, x15, x17
bext x13, x14, x18
fsqrt.s f16, f18, dyn
csrrs x13, fflags, x0
fcvt.s.wu f17, x13, rne
csrrs x13, fflags, x0
lui x14, 880640
li x10, 2415919046
c.sd x14, 0(x10)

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