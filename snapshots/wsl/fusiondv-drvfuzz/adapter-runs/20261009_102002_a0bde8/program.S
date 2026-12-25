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
li x13, 0x63b38c272c3ffc20
li x14, 0x5dfcbe2cfc20cb4f
li x15, 0x2d2f08adb6d4757f
li x16, 0xb1b3d131549cae27
li x17, 0x8690080beced4217
li x18, 0xd0b6dbdc15693359
li x19, 0x7ce3acf58ee1a8a5
li x20, 0x4eab6748f7b14893
li x8, 0x82d138363f331c97
fmv.d.x f13, x8
li x8, 0x9646a7f850fdd728
fmv.d.x f14, x8
li x8, 0x4d1e942b4e522ea3
fmv.d.x f15, x8
li x8, 0x6d378ed6053730f3
fmv.d.x f16, x8
li x8, 0x3aa5b0edee00ef36
fmv.d.x f17, x8
li x8, 0x344a16a18fdb1ce2
fmv.d.x f18, x8
li x8, 0x3ea6b4a17654970
fmv.d.x f19, x8
li x8, 0x5bd29dbe83121687
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7c094a2dc55bc0db
sd x10, 0(x9)
li x10, 0xa08746a9ba94abdd
sd x10, 8(x9)
li x10, 0xb86fd0690291cbad
sd x10, 16(x9)
li x10, 0xd2cf46776d174a13
sd x10, 24(x9)
li x10, 0x6a5f95bcf66f3544
sd x10, 32(x9)
li x10, 0xb9b7ea562e5b2afa
sd x10, 40(x9)
li x10, 0x9f81ebd56937712
sd x10, 48(x9)
li x10, 0xacb0dda1571a201c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.s.d f20, f15, dyn
csrrs x13, fflags, x0
divw x16, x19, x15
fsub.d f13, f14, f20, rtz
csrrs x20, fflags, x0
orc.b x13, x17
fsgnjx.s f16, f13, f20
csrrs x13, fflags, x0
fence.i
li x11, 2415919034
amoand.w x18, x17, (x11)
min x13, x18, x19
fround.d f17, f15, dyn
csrrs x14, fflags, x0
fsqrt.s f18, f18, dyn
csrrs x20, fflags, x0
li x11, 2415919069
amoswap.w.aqrl x16, x15, (x11)
srai x18, x15, 59
froundnx.d f14, f20, rdn
csrrs x16, fflags, x0
fcvt.lu.s x19, f19, dyn
csrrs x14, fflags, x0
fcvt.wu.s x14, f16, dyn
csrrs x18, fflags, x0
ctzw x14, x19
fltq.d x18, f13, f16
csrrs x20, fflags, x0
fsqrt.s f18, f18, dyn
csrrs x14, fflags, x0
fnmsub.d f20, f20, f14, f14, dyn
csrrs x18, fflags, x0
li x11, 2415919052
c.sd x15, 16(x11)
fmv.w.x f20, x13
csrrs x15, fflags, x0
c.mv x16, x18
li x2, 2415919067
c.ldsp x13, 8(sp)
maxu x14, x20, x18
fcvt.s.w f14, x18, dyn
csrrs x19, fflags, x0
li x9, 2415919054
amoor.d.aqrl x16, x19, (x9)
srl x20, x16, x20
fcvt.wu.d x16, f16, rtz
csrrs x15, fflags, x0
xor x16, x13, x19
sh2add.uw x15, x20, x13
fcvt.s.wu f19, x14, dyn
csrrs x19, fflags, x0
divuw x17, x16, x16
fcvt.d.w f20, x15
csrrs x17, fflags, x0
clz x17, x17
c.addi16sp sp, 16
fcvt.s.w f16, x19, rmm
csrrs x16, fflags, x0
fsgnjx.d f17, f13, f13
csrrs x13, fflags, x0
fsqrt.d f16, f13, rtz
csrrs x19, fflags, x0
li x11, 2415919039
amomax.w x15, x18, (x11)
fnmadd.d f13, f17, f17, f19, rmm
csrrs x16, fflags, x0
fence.tso
c.li x15, 23
sh1add.uw x18, x14, x20
mulw x15, x19, x20
fcvt.l.d x13, f14, dyn
csrrs x17, fflags, x0
sh2add x20, x13, x15
sext.b x20, x20
zext.h x20, x16
li x12, 2415919048
amoor.w.aq x20, x17, (x12)
sext.b x15, x15
fence.i
li x12, 2415919047
amoxor.w.aq x18, x13, (x12)
mulhu x20, x14, x17
fcvt.d.lu f14, x19, rne
csrrs x13, fflags, x0
divw x14, x14, x18
c.xor x14, x15
c.add x19, x17
fadd.s f20, f17, f16, rne
csrrs x19, fflags, x0
fence.i
fmin.s f16, f13, f14
csrrs x13, fflags, x0
fsgnj.s f18, f16, f20
csrrs x17, fflags, x0
fcvt.d.l f18, x16, rne
csrrs x14, fflags, x0
fcvt.wu.d x14, f15, rtz
csrrs x20, fflags, x0
zext.h x15, x20
li x8, 2415919064
sd x13, 16(x8)
sraiw x18, x14, 21
fsub.s f20, f14, f20, rup
csrrs x16, fflags, x0
fle.d x20, f18, f17
csrrs x15, fflags, x0
sh2add.uw x19, x14, x14
div x15, x16, x15
fsqrt.d f20, f18, dyn
csrrs x14, fflags, x0
fmv.d.x f14, x14
csrrs x15, fflags, x0
fnmadd.d f16, f20, f20, f15, dyn
csrrs x17, fflags, x0
fcvt.d.w f17, x16
csrrs x15, fflags, x0
sh1add x15, x14, x19
bset x17, x18, x20
li x9, 2415919055
lwu x15, 14(x9)
fmin.s f18, f18, f14
csrrs x14, fflags, x0
fsqrt.s f17, f18, rup
csrrs x18, fflags, x0
fcvtmod.w.d x19, f19, rtz
csrrs x18, fflags, x0
srliw x18, x16, 31
bseti x16, x15, 42
c.add x14, x17
c.andi x14, 15
rem x15, x16, x14
li x11, 2415919063
amoswap.w.rl x17, x13, (x11)
sltiu x13, x15, -1014
sraw x14, x15, x13
li x11, 2415919050
amoxor.d.aqrl x16, x20, (x11)
c.sub x13, x14
mulh x15, x19, x17
c.ebreak
fltq.s x18, f17, f13
csrrs x20, fflags, x0
srli x17, x16, 23
fcvt.s.lu f17, x18, rmm
csrrs x19, fflags, x0
li x8, 2415919041
flw f15, 3(x8)
csrrs x14, fflags, x0
fdiv.d f13, f16, f17, rne
csrrs x19, fflags, x0
c.addw x14, x14
froundnx.d f19, f13, dyn
csrrs x17, fflags, x0
fsgnjx.s f15, f15, f17
csrrs x15, fflags, x0
minu x17, x14, x19
c.add x18, x15
c.addw x13, x13
c.or x13, x14
li x12, 2415919066
lbu x13, 12(x12)
li x11, 2415919059
amomax.d.aqrl x16, x16, (x11)
c.xor x15, x14
li x11, 2415919052
amomin.d.rl x17, x14, (x11)
remu x17, x16, x20
fdiv.d f20, f19, f19, rtz
csrrs x16, fflags, x0
or x14, x13, x16
mulh x15, x17, x18
xor x14, x13, x20
fsub.s f14, f19, f13, dyn
csrrs x17, fflags, x0
fmv.w.x f19, x19
csrrs x18, fflags, x0
mulw x19, x15, x20
zext.h x19, x20
froundnx.d f17, f16, dyn
csrrs x19, fflags, x0
fadd.d f17, f17, f17, rne
csrrs x17, fflags, x0
srl x15, x17, x13
fround.s f15, f18, rtz
csrrs x17, fflags, x0
fmul.s f17, f19, f14, rne
csrrs x20, fflags, x0
c.addw x15, x14
li x11, 2415919037
amoswap.d.aqrl x13, x19, (x11)
fcvt.w.s x14, f15, dyn
csrrs x15, fflags, x0
li x11, 2415919042
amomaxu.d.aqrl x16, x14, (x11)
li x2, 2415919042
c.swsp x17, 12(sp)
c.slli x18, 2
li x11, 2415919066
amominu.d.aqrl x18, x17, (x11)
li x11, 2415919059
amoand.d.rl x14, x14, (x11)
li x10, 2415919060
sd x20, 3(x10)
sraiw x15, x18, 0
fmv.x.d x19, f19
csrrs x18, fflags, x0
fsqrt.d f15, f16, rne
csrrs x18, fflags, x0
sh1add x20, x14, x19
sllw x20, x14, x17
li x2, 2415919033
c.swsp x19, 0(sp)
fmv.x.d x15, f14
csrrs x15, fflags, x0
slli x17, x20, 23
fmul.s f18, f15, f16, rup
csrrs x14, fflags, x0
and x17, x19, x18
li x11, 2415919054
amoand.w.rl x16, x19, (x11)
fclass.d x17, f18
csrrs x17, fflags, x0
fminm.s f17, f19, f16
csrrs x17, fflags, x0
fence.i
fltq.s x18, f16, f17
csrrs x17, fflags, x0
sh3add x18, x18, x13
fmaxm.d f20, f15, f14
csrrs x17, fflags, x0
li x2, 2415919047
c.lwsp x20, 12(sp)
sh1add x20, x13, x18
fmin.s f13, f19, f14
csrrs x17, fflags, x0
clzw x14, x19
fltq.s x20, f16, f19
csrrs x17, fflags, x0
li x8, 2415919070
lb x14, 7(x8)
subw x16, x14, x17
flt.s x18, f17, f17
csrrs x19, fflags, x0
sraiw x18, x17, 19
froundnx.d f16, f13, rmm
csrrs x14, fflags, x0
li x10, 2415919049
lw x18, 16(x10)
fmv.w.x f16, x19
csrrs x20, fflags, x0
fminm.d f19, f16, f13
csrrs x16, fflags, x0
li x9, 2415919052
sd x14, 4(x9)
remuw x19, x15, x15
fence.i
remw x15, x13, x16
li x2, 2415919066
c.lwsp x17, 4(sp)
li x12, 2415919046
amoxor.d x20, x20, (x12)
li x11, 2415919063
ld x18, 8(x11)
li x9, 2415919062
amoxor.w x18, x19, (x9)
c.slli x19, 43
slti x18, x14, -579
fmaxm.d f16, f15, f15
csrrs x17, fflags, x0
mulh x13, x19, x16
fcvt.wu.d x13, f18, dyn
csrrs x19, fflags, x0
clzw x14, x18
divuw x13, x20, x20
fcvt.s.l f18, x19, rup
csrrs x16, fflags, x0
fence.i
csrrsi x20, fcsr, 11
fmax.d f17, f15, f16
csrrs x15, fflags, x0
sllw x16, x20, x16
minu x17, x19, x16
c.mv x19, x20
c.srli x15, 57
fleq.s x19, f15, f20
csrrs x19, fflags, x0
fence.i
fround.s f19, f17, rup
csrrs x18, fflags, x0
sh1add.uw x16, x19, x15
fmin.d f20, f19, f20
csrrs x20, fflags, x0
clzw x14, x20
flt.s x20, f16, f19
csrrs x19, fflags, x0
subw x15, x15, x20
bclr x16, x13, x17
fence.tso
fsub.s f18, f13, f16, rdn
csrrs x13, fflags, x0
fadd.d f18, f13, f16, rne
csrrs x17, fflags, x0
li x12, 2415919058
ld x14, 15(x12)
sraiw x18, x19, 1
fence.i
fmax.s f19, f13, f18
csrrs x15, fflags, x0
zext.h x13, x14
li x2, 2415919065
c.swsp x14, 0(sp)
xori x17, x13, -1014
li x9, 2415919038
amomaxu.d.aq x15, x17, (x9)
fmax.d f17, f17, f13
csrrs x17, fflags, x0
fltq.d x17, f13, f19
csrrs x17, fflags, x0
fmin.d f20, f15, f18
csrrs x15, fflags, x0
xori x19, x13, -1094
max x18, x17, x20
flt.s x20, f17, f19
csrrs x20, fflags, x0
li x12, 2415919065
amomax.w.aq x14, x15, (x12)
divuw x14, x15, x15
fltq.d x18, f17, f20
csrrs x16, fflags, x0
fsgnj.s f14, f19, f17
csrrs x20, fflags, x0
fclass.s x13, f17
csrrs x17, fflags, x0
fence.i
add.uw x17, x19, x15
addi x14, x16, -1666
li x2, 2415919039
c.ldsp x13, 16(sp)
fence.i
bseti x19, x15, 33
xori x17, x15, -1800
fmv.x.d x20, f14
csrrs x17, fflags, x0
fsgnj.s f14, f16, f15
csrrs x14, fflags, x0
fadd.s f20, f14, f13, rtz
csrrs x13, fflags, x0
li x12, 2415919044
fld f20, 13(x12)
csrrs x18, fflags, x0
fence.tso
li x11, 2415919058
flw f18, 8(x11)
csrrs x17, fflags, x0
c.addi16sp sp, 16
ctzw x20, x14
fcvt.s.l f17, x18, rup
csrrs x15, fflags, x0
sh1add x18, x14, x13
slt x18, x17, x19
slli.uw x14, x17, 57
sh2add.uw x14, x18, x13
bext x20, x20, x20
fminm.d f19, f19, f20
csrrs x13, fflags, x0
fnmadd.d f19, f18, f16, f19, dyn
csrrs x17, fflags, x0
li x10, 2415919069
lwu x17, 2(x10)
slli.uw x14, x17, 16
fmax.d f20, f16, f20
csrrs x19, fflags, x0
mulhu x13, x20, x20
fcvt.lu.s x16, f13, dyn
csrrs x20, fflags, x0
fle.d x17, f13, f15
csrrs x19, fflags, x0
c.addiw x19, 3
xor x15, x20, x14
fle.s x13, f18, f14
csrrs x18, fflags, x0
feq.s x15, f13, f15
csrrs x15, fflags, x0
li x10, 2415919070
fsd f16, 10(x10)
csrrs x18, fflags, x0
bclri x15, x15, 1
zext.h x14, x17
c.srai x13, 5
li x12, 2415919071
lwu x14, 12(x12)
flt.d x20, f13, f13
csrrs x19, fflags, x0
slt x17, x20, x18
remu x13, x17, x14
minu x19, x20, x19
bext x15, x13, x13
binvi x14, x15, 63
li x9, 2415919042
fsw f15, 9(x9)
csrrs x20, fflags, x0
mul x20, x20, x20
fdiv.d f16, f20, f14, rup
csrrs x16, fflags, x0
srai x15, x18, 26
li x11, 2415919052
amominu.w.aqrl x14, x16, (x11)
fmin.s f16, f18, f14
csrrs x17, fflags, x0
li x11, 2415919060
sh x15, 9(x11)
c.slli x16, 30
fround.s f14, f20, dyn
csrrs x19, fflags, x0
sh3add.uw x20, x20, x13
fsgnjn.s f13, f20, f17
csrrs x16, fflags, x0
fmv.x.d x18, f16
csrrs x20, fflags, x0
li x8, 2415919054
amoor.d.rl x20, x13, (x8)
ctz x16, x15
fle.s x15, f19, f20
csrrs x14, fflags, x0
fmadd.s f20, f19, f19, f19, rne
csrrs x14, fflags, x0
li x10, 2415919032
c.sd x15, 8(x10)
c.addi x18, 23
srliw x16, x18, 25
fcvt.wu.s x14, f13, rup
csrrs x15, fflags, x0
li x9, 2415919042
amomin.d.aq x17, x14, (x9)
fence.i
li x10, 2415919047
c.ld x15, 8(x10)
li x8, 2415919034
amoswap.d.aq x20, x18, (x8)
li x2, 2415919039
c.ldsp x15, 8(sp)
bset x14, x13, x13
bseti x17, x18, 24
fmul.d f17, f20, f14, rdn
csrrs x18, fflags, x0
li x11, 2415919032
amoxor.w.aq x20, x17, (x11)
fnmadd.d f19, f14, f15, f16, rmm
csrrs x20, fflags, x0
sraiw x18, x19, 13
c.srai x15, 17
srlw x13, x17, x17
sh2add x16, x14, x19
clz x18, x20
li x12, 2415919063
sd x15, 5(x12)
li x10, 2415919039
c.lw x14, 8(x10)
minu x16, x16, x14
sh2add.uw x17, x18, x14
li x9, 2415919051
amoand.d.aqrl x18, x16, (x9)
add x16, x17, x17
li x12, 2415919071
sh x15, 4(x12)
li x2, 2415919034
c.ldsp x14, 16(sp)
fcvt.d.lu f14, x17, rtz
csrrs x14, fflags, x0
bclr x13, x17, x19
bseti x16, x14, 53
c.addi x16, 14
c.li x20, -3
fmv.d.x f14, x18
csrrs x20, fflags, x0
li x12, 2415919070
ld x17, 12(x12)
li x8, 2415919048
amominu.d.aq x17, x19, (x8)
fcvt.d.lu f14, x13, rtz
csrrs x14, fflags, x0
li x12, 2415919064
fsd f19, 6(x12)
csrrs x20, fflags, x0
srliw x17, x18, 4
li x9, 2415919064
c.sw x14, 0(x9)
fsub.d f18, f19, f14, dyn
csrrs x20, fflags, x0
fli.d f17, inf
csrrs x20, fflags, x0
sh2add x15, x19, x17
fnmsub.d f16, f14, f20, f13, dyn
csrrs x20, fflags, x0
flt.d x16, f20, f14
csrrs x19, fflags, x0
fdiv.d f17, f17, f18, dyn
csrrs x20, fflags, x0
c.addi16sp sp, 16
fence.i
li x10, 2415919041
sb x15, 16(x10)
clzw x15, x19
addw x17, x17, x19
flt.d x15, f14, f14
csrrs x20, fflags, x0
c.lui x19, 0xc
sltu x14, x14, x13
fcvt.lu.s x20, f18, dyn
csrrs x14, fflags, x0
remuw x20, x19, x20
bclr x16, x14, x13
ori x15, x19, -292
li x12, 2415919043
amoswap.w x20, x16, (x12)
max x15, x16, x18
li x16, 21
csrrc x17, fflags, x16
bext x19, x20, x16
fcvt.s.wu f13, x18, rtz
csrrs x14, fflags, x0
fsgnjx.d f15, f19, f14
csrrs x13, fflags, x0
rem x15, x13, x17
fsgnj.s f13, f14, f14
csrrs x14, fflags, x0
fminm.d f15, f20, f16
csrrs x16, fflags, x0
li x16, -1110764508089836422
csrrc x16, cycle, x16
fmin.s f20, f19, f17
csrrs x17, fflags, x0
li x11, 2415919046
sh x16, 16(x11)
xori x20, x19, -1566
froundnx.s f15, f15, rmm
csrrs x14, fflags, x0
fsub.s f16, f16, f18, dyn
csrrs x20, fflags, x0
fcvt.s.wu f14, x19, rtz
csrrs x19, fflags, x0
fmadd.s f15, f16, f16, f20, dyn
csrrs x19, fflags, x0
sh3add x20, x16, x15
fcvt.lu.d x20, f18, rne
csrrs x17, fflags, x0
slt x19, x20, x18
divuw x15, x20, x15
fcvt.d.s f14, f18
csrrs x13, fflags, x0
fence.i
fround.d f18, f16, rup
csrrs x13, fflags, x0
remu x14, x20, x20
sh1add x16, x14, x19
addiw x14, x15, 1040
sraw x18, x13, x13
fsgnjx.s f18, f17, f13
csrrs x19, fflags, x0
fsub.s f20, f17, f17, dyn
csrrs x19, fflags, x0
li x9, 2415919056
amomax.d.aqrl x17, x17, (x9)
sext.h x17, x14
li x8, 2415919038
amoxor.w x16, x17, (x8)
c.xor x14, x14
c.slli x17, 9
fcvt.w.d x16, f13, rmm
csrrs x18, fflags, x0
minu x15, x17, x19
fnmadd.d f13, f17, f15, f19, rup
csrrs x13, fflags, x0
remw x18, x18, x20
fsgnj.s f19, f14, f20
csrrs x15, fflags, x0
and x13, x15, x20
fmv.x.d x15, f14
csrrs x19, fflags, x0
fcvt.d.lu f19, x19, dyn
csrrs x18, fflags, x0
fmin.d f16, f14, f15
csrrs x16, fflags, x0
li x19, 7422096453264052652
csrrs x20, dscratch1, x19
mulw x18, x14, x15
fmv.x.w x19, f16
csrrs x18, fflags, x0
c.lui x17, 0xffff8
c.addw x14, x14
divu x14, x20, x20
li x11, 2415919062
amoswap.w x20, x20, (x11)
sh3add.uw x19, x20, x18
li x11, 2415919058
lbu x14, 13(x11)
li x12, 2415919062
amominu.w x19, x17, (x12)
fcvt.w.d x14, f17, rtz
csrrs x20, fflags, x0
fle.s x17, f16, f20
csrrs x17, fflags, x0
csrrci x13, time, 31
slti x20, x18, -1476
c.srai x14, 3
div x13, x20, x16
c.xor x15, x15
maxu x18, x14, x15
sext.b x19, x20
fcvt.s.d f17, f13, dyn
csrrs x13, fflags, x0
fcvt.lu.s x16, f16, rmm
csrrs x13, fflags, x0
slliw x13, x13, 9
li x8, 2415919049
amoswap.w x15, x20, (x8)
c.or x13, x14
fcvt.d.l f13, x13, rup
csrrs x16, fflags, x0
slli x20, x18, 54
fcvt.d.lu f17, x19, rdn
csrrs x13, fflags, x0
bexti x13, x13, 12
sra x13, x14, x16
fmax.s f14, f14, f13
csrrs x19, fflags, x0
c.sub x13, x13
c.li x13, 16
fleq.s x17, f14, f16
csrrs x19, fflags, x0
bext x15, x17, x20
fsub.d f16, f20, f20, rne
csrrs x14, fflags, x0
clz x14, x18
srai x15, x15, 32
fcvt.wu.d x14, f16, rup
csrrs x13, fflags, x0
rem x16, x20, x15
sll x16, x13, x18
max x13, x19, x17
fence.i
fmaxm.d f19, f17, f14
csrrs x18, fflags, x0
li x17, 4874472583759481691
csrrw x14, mtval, x17
fmaxm.s f17, f13, f15
csrrs x20, fflags, x0
slli x19, x15, 15
sub x18, x15, x15
sra x16, x20, x20
csrrsi x19, mtval, 3
fence.i
fmsub.d f16, f17, f13, f17, rtz
csrrs x15, fflags, x0
fence.i
li x11, 2415919037
sw x13, 13(x11)
fcvt.w.d x13, f19, rdn
csrrs x16, fflags, x0
clz x16, x20
froundnx.s f15, f15, dyn
csrrs x18, fflags, x0
c.slli x13, 16
c.li x15, 10
c.srai x15, 3
fsgnjn.s f14, f17, f16
csrrs x18, fflags, x0
xori x14, x18, 85
li x11, 2415919034
c.sw x15, 12(x11)
srl x17, x20, x15
divuw x13, x16, x19
ori x16, x17, 1730
li x11, 2415919062
lh x15, 15(x11)
li x9, 2415919041
amoswap.d.rl x15, x17, (x9)
bexti x15, x13, 49
li x11, 2415919042
amoxor.d.aqrl x19, x13, (x11)
fltq.s x20, f13, f14
csrrs x19, fflags, x0
li x11, 2415919060
sd x14, 11(x11)
srl x16, x18, x17
li x8, 2415919033
amomax.d.aq x13, x14, (x8)
fcvt.s.w f15, x13, rmm
csrrs x15, fflags, x0
sh3add.uw x13, x19, x16
cpop x19, x13
li x12, 2415919069
lwu x20, 8(x12)
slli x19, x19, 41
fadd.s f16, f20, f16, dyn
csrrs x18, fflags, x0
srli x17, x19, 2
fmv.x.d x19, f17
csrrs x20, fflags, x0
fence.i
li x12, 2415919052
lh x13, 14(x12)
and x18, x13, x17
fnmsub.d f13, f16, f18, f19, rne
csrrs x13, fflags, x0
c.sub x15, x15
fmsub.s f14, f16, f13, f16, rup
csrrs x15, fflags, x0
li x2, 2415919064
c.lwsp x14, 12(sp)
fence.i
fcvt.w.d x20, f17, rup
csrrs x15, fflags, x0
li x11, 2415919068
fld f20, 9(x11)
csrrs x13, fflags, x0
li x2, 2415919067
c.swsp x16, 0(sp)
li x10, 2415919054
c.sd x15, 0(x10)
cpop x20, x14
fence.tso
c.sub x13, x14
c.addw x15, x15
mulw x16, x17, x15
li x8, 2415919070
amomin.w.rl x20, x13, (x8)
fcvt.s.w f13, x13, rtz
csrrs x14, fflags, x0
fsqrt.d f20, f16, dyn
csrrs x17, fflags, x0
fmin.s f14, f14, f16
csrrs x18, fflags, x0
sra x15, x18, x20
li x8, 2415919045
amoadd.w.aq x17, x15, (x8)
c.add x17, x16
slliw x16, x15, 4
li x10, 2415919037
amoor.d x14, x16, (x10)
fcvt.s.w f16, x14, rne
csrrs x20, fflags, x0
fsgnj.d f13, f16, f20
csrrs x18, fflags, x0
fround.s f17, f17, rdn
csrrs x19, fflags, x0
divu x17, x14, x16
bset x14, x20, x17
lui x13, 905216
c.xor x15, x13
fli.d f19, 128.0
csrrs x14, fflags, x0
li x10, 2415919047
amoswap.d.rl x20, x17, (x10)
c.andi x14, 23
bseti x16, x16, 56
ctzw x13, x18
c.sub x13, x14
li x11, 2415919048
lhu x20, 8(x11)
li x12, 2415919057
sd x17, 7(x12)
li x9, 2415919039
sb x18, 8(x9)
sh3add x19, x16, x14
li x11, 2415919054
c.ld x14, 0(x11)
fcvtmod.w.d x13, f13, rtz
csrrs x15, fflags, x0
fround.d f17, f14, rup
csrrs x16, fflags, x0
addw x18, x16, x19
fence.i
li x12, 2415919032
amoor.d x19, x16, (x12)
orc.b x13, x19
fcvt.d.w f14, x13
csrrs x13, fflags, x0
fminm.d f14, f14, f14
csrrs x18, fflags, x0
li x9, 2415919069
sd x18, 0(x9)
fminm.s f16, f14, f19
csrrs x13, fflags, x0
lui x15, 868352
li x9, 2415919035
amoadd.d.aq x17, x16, (x9)
fmsub.d f17, f19, f19, f19, rne
csrrs x16, fflags, x0
slliw x18, x14, 7
li x9, 2415919060
lwu x19, 2(x9)
fmadd.s f16, f16, f17, f17, rdn
csrrs x18, fflags, x0
c.and x13, x13
divuw x18, x15, x18
fsqrt.s f20, f20, rup
csrrs x13, fflags, x0
li x9, 2415919032
amoor.w.rl x18, x13, (x9)
li x10, 2415919038
amoxor.w.aqrl x19, x19, (x10)
xori x16, x18, 1134
li x10, 2415919067
amomaxu.w.aqrl x19, x14, (x10)
li x9, 2415919059
amoadd.w.rl x18, x13, (x9)
fdiv.d f13, f19, f17, dyn
csrrs x16, fflags, x0
remu x18, x13, x14
fnmsub.d f15, f13, f14, f18, rdn
csrrs x15, fflags, x0
max x14, x19, x20
sra x16, x14, x19
fcvt.s.l f15, x17, rtz
csrrs x20, fflags, x0
ctzw x18, x18
flt.s x13, f19, f13
csrrs x13, fflags, x0
li x20, 2666033576445627992
csrrs x17, dpc, x20
sext.h x15, x16
fcvt.wu.d x20, f18, rmm
csrrs x20, fflags, x0
sraiw x19, x20, 4
li x8, 2415919055
lhu x15, 9(x8)
fcvt.s.d f14, f14, rne
csrrs x18, fflags, x0
li x8, 2415919043
fsw f16, 3(x8)
csrrs x13, fflags, x0
fclass.d x13, f18
csrrs x18, fflags, x0
fcvt.wu.s x16, f17, dyn
csrrs x16, fflags, x0
froundnx.d f20, f13, rmm
csrrs x18, fflags, x0
fmsub.s f16, f13, f13, f19, dyn
csrrs x15, fflags, x0
or x19, x19, x13
lui x17, 872448
fmadd.s f14, f18, f13, f17, rup
csrrs x14, fflags, x0
fcvt.lu.d x14, f18, dyn
csrrs x15, fflags, x0
fleq.d x14, f15, f13
csrrs x13, fflags, x0
remuw x17, x20, x14
fcvt.wu.d x14, f13, rne
csrrs x19, fflags, x0
clzw x14, x13
sltu x13, x15, x15
fnmadd.s f13, f18, f17, f13, dyn
csrrs x16, fflags, x0
li x11, 2415919049
amomaxu.d.rl x15, x14, (x11)
fsqrt.s f18, f16, rup
csrrs x19, fflags, x0
fle.s x19, f14, f20
csrrs x14, fflags, x0
li x8, 2415919059
amomin.w.rl x18, x19, (x8)
fence ow, w
li x10, 2415919053
amomin.w.aq x16, x20, (x10)
fsgnjn.s f13, f13, f17
csrrs x14, fflags, x0
mulhsu x13, x17, x16
c.addi16sp sp, 16
li x8, 2415919057
c.ld x15, 16(x8)
bexti x14, x14, 63
sub x16, x16, x15
fmv.x.w x15, f13
csrrs x15, fflags, x0
srliw x20, x19, 2
fmaxm.d f14, f16, f14
csrrs x18, fflags, x0
fmaxm.s f19, f19, f19
csrrs x16, fflags, x0
fsgnjn.d f13, f20, f16
csrrs x16, fflags, x0
li x8, 2415919059
lh x15, 15(x8)
srli x13, x14, 36
mulhsu x18, x14, x17
li x12, 2415919037
amomax.w.aq x17, x13, (x12)
mulhu x13, x16, x13
c.andi x13, -21
li x2, 2415919046
c.lwsp x15, 8(sp)
srai x20, x18, 60
li x10, 2415919041
c.lw x13, 16(x10)
li x8, 2415919059
c.sw x13, 4(x8)
fcvtmod.w.d x18, f13, rtz
csrrs x20, fflags, x0
li x11, 2415919062
c.sw x15, 16(x11)
c.andi x13, 0
fcvt.d.s f14, f18
csrrs x17, fflags, x0
max x14, x16, x13
fclass.s x17, f15
csrrs x17, fflags, x0
fmin.s f20, f14, f15
csrrs x15, fflags, x0
fsgnjx.s f18, f15, f18
csrrs x18, fflags, x0
li x12, 2415919049
c.sd x15, 0(x12)
mul x18, x14, x14
addiw x13, x13, -621
li x12, 2415919059
sb x17, 10(x12)
fsub.d f14, f20, f19, rtz
csrrs x13, fflags, x0
fcvt.wu.d x20, f16, rup
csrrs x13, fflags, x0
fadd.d f18, f19, f13, rup
csrrs x15, fflags, x0
fcvt.d.w f18, x19
csrrs x17, fflags, x0
fmsub.s f19, f20, f18, f19, rmm
csrrs x15, fflags, x0
sltu x16, x18, x15
xori x18, x19, 1443
subw x19, x18, x15
fnmadd.s f17, f20, f18, f15, rup
csrrs x17, fflags, x0
fcvt.d.w f19, x18
csrrs x20, fflags, x0
bseti x13, x18, 55
slli x15, x19, 59
or x18, x18, x15
binv x18, x13, x20
c.srli x14, 29
li x10, 2415919054
amomaxu.d x18, x19, (x10)
fleq.s x19, f17, f19
csrrs x17, fflags, x0
fcvt.wu.s x17, f15, rne
csrrs x20, fflags, x0
li x11, 2415919049
amomax.d.rl x18, x14, (x11)
c.add x17, x17
fence w, iorw
fle.d x17, f14, f14
csrrs x20, fflags, x0
li x10, 2415919039
ld x15, 16(x10)
sltu x18, x14, x20
fle.s x14, f17, f14
csrrs x17, fflags, x0
c.nop
srai x14, x19, 10
fcvt.s.lu f13, x18, rtz
csrrs x17, fflags, x0
sub x17, x16, x14
c.addiw x14, -15
sh2add x17, x16, x20
srl x16, x19, x15
fleq.d x20, f18, f16
csrrs x14, fflags, x0
flt.d x20, f20, f19
csrrs x17, fflags, x0
li x13, -9223372036854775793
csrrs x17, mcause, x13
bseti x17, x15, 9
flt.s x18, f16, f16
csrrs x15, fflags, x0
li x9, 2415919057
amoxor.w x14, x19, (x9)
divw x19, x17, x19
fle.s x20, f20, f14
csrrs x13, fflags, x0
bseti x19, x18, 48
c.or x15, x13
li x10, 2415919046
amominu.w.rl x20, x16, (x10)
fence.i
fsqrt.s f13, f18, dyn
csrrs x19, fflags, x0
addi x16, x14, -540
flt.s x14, f19, f19
csrrs x14, fflags, x0
li x10, 2415919044
amoxor.w.rl x17, x18, (x10)
c.srai x13, 49
cpopw x15, x14
fdiv.s f14, f18, f15, rtz
csrrs x14, fflags, x0
c.mv x20, x18
fcvt.s.d f17, f20, dyn
csrrs x17, fflags, x0
fmv.x.d x15, f18
csrrs x15, fflags, x0
fli.d f18, 16.0
csrrs x18, fflags, x0
sraiw x16, x15, 25
li x11, 2415919069
lhu x20, 1(x11)
sltiu x17, x16, 351
fcvt.w.s x15, f14, rtz
csrrs x20, fflags, x0
c.or x15, x13
xori x19, x20, -1572
fsgnjn.d f16, f13, f17
csrrs x19, fflags, x0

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