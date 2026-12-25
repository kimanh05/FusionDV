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
li x13, 0x8da6e659b30a3127
li x14, 0xb6584a6a5ac4e6fb
li x15, 0x2337e3f9fbd2d557
li x16, 0x48f64fd4d4af0585
li x17, 0x6872d0e59b6ad549
li x18, 0x856ea7d0c88177c4
li x19, 0xa30f711817ec01ff
li x20, 0x5c946fec49ec44de
li x8, 0x12b9e2eb041538b5
fmv.d.x f13, x8
li x8, 0x51a7de4aabf53f18
fmv.d.x f14, x8
li x8, 0xa5f0fe827862b2d9
fmv.d.x f15, x8
li x8, 0xfbac2f7801b3eb8b
fmv.d.x f16, x8
li x8, 0xd946a7a587292bbd
fmv.d.x f17, x8
li x8, 0xfa65916091bc78a3
fmv.d.x f18, x8
li x8, 0x78a307299631bf76
fmv.d.x f19, x8
li x8, 0xd17398e067de2c26
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb21def35ddcd402d
sd x10, 0(x9)
li x10, 0xc84d5378057d1917
sd x10, 8(x9)
li x10, 0xc5b6dbc24954c422
sd x10, 16(x9)
li x10, 0x400440bc71c758d7
sd x10, 24(x9)
li x10, 0xf3fe36ffc612cf7
sd x10, 32(x9)
li x10, 0x74369ee6237db31e
sd x10, 40(x9)
li x10, 0xa071a3d7abde8592
sd x10, 48(x9)
li x10, 0x16d42a67dabc2826
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x9, 2415919045
amominu.w x19, x14, (x9)
div x19, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f16, f18, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
sll x15, x20, x13
fence.tso
fli.s f14, 256.0
csrrs x20, fflags, x0
fclass.s x14, f16
csrrs x17, fflags, x0
rem x18, x16, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x14, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x19, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x12, 2415919041
amomax.w.rl x13, x18, (x12)
froundnx.s f13, f16, rdn
csrrs x16, fflags, x0
sraw x15, x17, x20
fcvt.lu.s x18, f18, dyn
csrrs x13, fflags, x0
li x11, 2415919032
fld f19, 7(x11)
csrrs x19, fflags, x0
fsgnjx.d f15, f16, f16
csrrs x17, fflags, x0
li x8, 2415919060
amoand.d.aqrl x14, x13, (x8)
fcvt.s.l f20, x15, rtz
csrrs x17, fflags, x0
fsub.s f14, f16, f16, rup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x14, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fnmadd.s f16, f13, f13, f20, dyn
csrrs x17, fflags, x0
c.li x13, -6
sext.h x14, x17
fltq.s x16, f16, f14
csrrs x20, fflags, x0
li x12, 2415919038
amoswap.w.rl x20, x16, (x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f18, f20, f17
csrrs x14, fflags, x0
slt x17, x17, x20
sltu x13, x13, x15
li x10, 2415919067
amomax.w x16, x20, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x13, (x8)
fsqrt.s f20, f16, rdn
csrrs x14, fflags, x0
sext.h x16, x16
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 8(x12)
csrrs x15, fflags, x0
fcvt.d.l f16, x14, rne
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x14, x18, x13
fclass.s x18, f20
csrrs x13, fflags, x0
fnmsub.d f13, f20, f16, f14, dyn
csrrs x18, fflags, x0
cpop x20, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x17, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x20, x15
li x9, 2415919034
sh x20, 3(x9)
fsub.s f15, f13, f15, rup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x19, (x12)
li x8, 2415919037
amoadd.w.rl x13, x13, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x13
fence.i
li x11, 2415919070
amoxor.d.rl x20, x15, (x11)
c.ebreak
fli.d f14, 16.0
csrrs x14, fflags, x0
li x11, 2415919068
sd x18, 4(x11)
andi x14, x20, 92
li x8, 2415919067
amoand.d x20, x19, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x19, 410
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x20, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x18, x13, x16
fmax.d f13, f15, f14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add.uw x14, x17, x16
c.li x20, 14
li x10, 2415919067
amoor.w.rl x13, x14, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5649539796431568636 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -3599601026997939506 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f13, f14, f13, rmm
csrrs x13, fflags, x0
li x9, 2415919067
fld f19, 8(x9)
csrrs x18, fflags, x0
li x12, 2415919066
lbu x15, 0(x12)
li x10, 2415919069
sb x16, 2(x10)
li x11, 2415919033
amoor.d x15, x18, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x19, x13, (x12)
mulhsu x17, x17, x16
froundnx.s f13, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919070
c.sd x13, 0(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x18, fflags, x0
mulhu x19, x18, x17
cpopw x14, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x15, x14, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x20, x15
li x9, 2415919058
amomin.w.aqrl x15, x18, (x9)
li x8, 2415919063
amomin.w.aq x19, x17, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x13
li x10, 2415919040
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x20, (x10)
bext x18, x13, x20
fltq.d x19, f17, f15
csrrs x17, fflags, x0
max x19, x15, x14
fclass.s x20, f17
csrrs x14, fflags, x0
li x11, 2415919058
c.lw x15, 16(x11)
fsgnjn.d f18, f15, f14
csrrs x15, fflags, x0
li x9, 2415919070
amoor.d x17, x14, (x9)
feq.d x17, f17, f17
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x18, x20
li x11, 2415919042
lw x16, 15(x11)
li x12, 2415919035
amominu.w x17, x18, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x16, x18, x13
slli.uw x16, x15, 51
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fleq.s x13, f19, f16
csrrs x18, fflags, x0
div x15, x16, x15
fltq.d x15, f15, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh2add.uw x18, x13, x15
fround.d f20, f15, dyn
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x16
cpopw x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919039
amoswap.w x14, x17, (x11)
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, 17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x18
divw x14, x18, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x20, x13
li x9, 2415919060
lbu x18, 7(x9)
li x11, 2415919056
li x17, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x17, (x11)
fmaxm.d f18, f15, f18
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x17, x19
fle.d x13, f15, f14
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 6
li x9, 2415919047
amomax.w.aqrl x13, x20, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x17, fflags, x0
fcvt.s.d f15, f16, dyn
csrrs x17, fflags, x0
fnmadd.d f16, f14, f15, f19, rne
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 2(x10)
csrrs x17, fflags, x0
csrrci x14, time, 28
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x16, x13, x17
remw x15, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1107854620
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x14, dcsr, x14
li x2, 2415919067
c.sdsp x19, 0(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x13, x14
subw x16, x16, x14
fcvt.wu.s x13, f13, rmm
csrrs x13, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 3(x10)
csrrs x14, fflags, x0
c.addi x13, -23
sra x15, x15, x18
li x8, 2415919041
c.sw x13, 12(x8)
fence.i
srli x13, x19, 11
fence.i
fence.i
subw x16, x19, x13
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 12(x10)
fmv.x.w x17, f18
csrrs x20, fflags, x0
fence.i
subw x19, x16, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
fdiv.s f17, f15, f17, rne
csrrs x17, fflags, x0
fminm.s f13, f20, f14
csrrs x20, fflags, x0
li x2, 2415919046
c.sdsp x20, 16(sp)
li x10, 2415919054
sh x19, 4(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x17, x13, x16
fcvt.s.l f15, x17, rdn
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rtz
csrrs x20, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 11(x10)
li x2, 2415919067
c.sdsp x20, 0(sp)
fmaxm.d f14, f18, f17
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x16
sh3add.uw x19, x15, x20
li x2, 2415919067
c.lwsp x19, 12(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x20, x14
li x8, 2415919035
sd x16, 6(x8)
fmsub.s f19, f14, f18, f18, rne
csrrs x13, fflags, x0
fltq.s x19, f20, f16
csrrs x17, fflags, x0
fminm.s f20, f18, f13
csrrs x14, fflags, x0
sraiw x15, x20, 18
fsgnjn.s f20, f14, f20
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 2
srliw x16, x20, 23
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x18
fmul.s f19, f15, f15, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f14, f20, f14
csrrs x17, fflags, x0
remuw x20, x20, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -802
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, -20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x19
fcvt.l.d x18, f19, dyn
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x20, x16
fdiv.s f20, f14, f18, dyn
csrrs x20, fflags, x0
li x10, 2415919045
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x13, (x10)
li x10, 2415919050
lb x14, 7(x10)
mul x15, x13, x14
mulhu x15, x19, x18
fcvt.d.l f15, x13, rmm
csrrs x18, fflags, x0
li x2, 2415919033
c.sdsp x13, 0(sp)
c.addi x14, -32
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 6(x11)
li x8, 2415919043
amoor.w.aq x13, x14, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x17, f14, f14
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 25
fmin.s f20, f19, f19
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x19, x17, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x16, x18
fadd.s f20, f18, f19, dyn
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x18, x14
fmul.d f17, f14, f20, rmm
csrrs x13, fflags, x0
fnmadd.s f13, f16, f14, f13, dyn
csrrs x16, fflags, x0
fence.tso
fcvt.wu.d x14, f19, rmm
csrrs x14, fflags, x0
sh1add x16, x15, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x15
li x12, 2415919056
flw f19, 9(x12)
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x17, x15
sh3add x16, x17, x20
li x8, 2415919038
fsd f14, 6(x8)
csrrs x18, fflags, x0
fdiv.d f16, f18, f19, dyn
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
sh3add x19, x13, x15
fmul.d f18, f17, f14, rne
csrrs x13, fflags, x0
fclass.d x20, f17
csrrs x15, fflags, x0
subw x16, x17, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x14, -1813
c.lui x19, 0x1a
li x15, 0 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 8
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 16(x11)
csrrs x15, fflags, x0
fence.i
fround.d f18, f16, rmm
csrrs x14, fflags, x0
sraw x15, x19, x18
li x2, 2415919069
c.lwsp x16, 4(sp)
fence.i
srliw x13, x19, 9
c.ebreak
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x14
srli x15, x20, 6
fcvt.s.d f14, f18, rne
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x15, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 14
li x9, 2415919040
amoadd.d.aq x13, x19, (x9)
feq.d x18, f18, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x18, x17, x15
c.srli x15, 11
srlw x19, x20, x16
bexti x13, x13, 26
li x11, 2415919054
c.sd x15, 8(x11)
lui x17, 348160
fli.s f17, inf
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x18, 16
fcvt.w.d x20, f20, rup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x16
fleq.s x20, f13, f19
csrrs x14, fflags, x0
fltq.s x13, f13, f15
csrrs x17, fflags, x0
li x8, 2415919065
li x20, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x17, (x8)
li x10, 2415919033
lb x16, 8(x10)
sh2add x14, x15, x19
fsgnj.s f17, f17, f13
csrrs x13, fflags, x0
fcvt.d.l f19, x15, dyn
csrrs x17, fflags, x0
fltq.s x13, f15, f18
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, -1940
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
bext x13, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919054
amomaxu.d.aqrl x17, x14, (x10)
mul x20, x20, x17
max x19, x14, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, dyn
csrrs x13, fflags, x0
li x9, 2415919047
lh x15, 1(x9)
c.sub x14, x15
feq.s x18, f15, f14
csrrs x13, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 40
fle.s x14, f15, f19
csrrs x13, fflags, x0
li x12, 2415919034
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x17, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x16
divuw x15, x17, x17
sraw x17, x18, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x13, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x15
csrrwi x13, dscratch0, 3
andi x19, x13, 934
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x11)
fence.i
fence.i
fnmsub.d f14, f14, f19, f20, rdn
csrrs x17, fflags, x0
li x8, 2415919057
sb x20, 8(x8)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x14, 28
li x11, 2415919034
lh x18, 4(x11)
bseti x16, x13, 33
li x12, 2415919064
amoand.w.rl x13, x14, (x12)
fmadd.s f17, f19, f13, f15, rne
csrrs x20, fflags, x0
c.ebreak
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x14, (x8)
fmaxm.d f16, f17, f17
csrrs x16, fflags, x0
fmax.d f14, f17, f13
csrrs x18, fflags, x0
fcvt.d.wu f20, x16
csrrs x15, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x11)
bext x20, x19, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x18, x20
li x9, 2415919070
lbu x13, 16(x9)
maxu x13, x16, x17
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x16, x17
bset x19, x18, x18
li x8, 2415919058
flw f19, 15(x8)
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x18, x18
fence.i
fmsub.s f14, f18, f16, f14, rmm
csrrs x16, fflags, x0
fnmsub.s f17, f18, f16, f18, dyn
csrrs x20, fflags, x0
binvi x15, x17, 25
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, -21
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x20, x20, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, dyn
csrrs x20, fflags, x0
mul x15, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x15, 3
sh3add.uw x20, x20, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x19, (x9)
li x12, 2415919037
ld x19, 12(x12)
sext.b x20, x17
zext.h x18, x20
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 9(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
fli.d f20, -1.0
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, -12
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x18
fli.d f14, 0.3125
csrrs x18, fflags, x0
fltq.s x14, f18, f18
csrrs x14, fflags, x0
c.nop
xori x19, x16, 2006
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x14
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 10(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x13, f13, f13
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 31
slti x14, x20, 235
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
sll x20, x16, x17
fmaxm.d f17, f19, f15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x13, x17, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 28
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x17, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x13
divuw x13, x18, x17
fminm.d f13, f14, f13
csrrs x17, fflags, x0
li x12, 2415919034
sb x13, 14(x12)
li x12, 2415919059
sb x14, 15(x12)
li x8, 2415919058
amoxor.d.aq x18, x19, (x8)
li x11, 2415919054
amoxor.d x19, x19, (x11)
li x11, 2415919044
amoswap.d.aqrl x15, x19, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x20, fflags, x0
fence.i
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x18
subw x15, x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x19, x18
li x12, 2415919038
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x18, (x12)
fcvt.s.wu f19, x15, rup
csrrs x19, fflags, x0
fround.s f18, f16, dyn
csrrs x19, fflags, x0
c.and x14, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 23
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
feq.d x16, f13, f20
csrrs x16, fflags, x0
minu x19, x13, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x15, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f17, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x17, fflags, x0
bclr x18, x17, x20
fli.s f19, 3.0
csrrs x15, fflags, x0
fmin.d f14, f15, f16
csrrs x16, fflags, x0
srai x16, x14, 22
li x11, 2415919050
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x18, (x11)
li x12, 2415919061
lhu x17, 6(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x14, fflags, x0
fence.i
fclass.s x17, f15
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x20, (x11)
fsgnjn.d f13, f16, f18
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x18, x13
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x15
fdiv.d f17, f19, f14, dyn
csrrs x13, fflags, x0
and x16, x14, x17
flt.d x14, f17, f17
csrrs x18, fflags, x0
fcvt.s.w f13, x16, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919045
lw x20, 16(x10)
fmaxm.d f19, f13, f18
csrrs x17, fflags, x0
mulhu x15, x17, x19
cpop x15, x15
c.and x13, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x16, (x12)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x15
li x20, -2006375340045601828
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval2, x20
fli.s f16, 0.75
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x19, fflags, x0
csrrwi x16, mscratch, 28
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x18, x20, (x12)
fltq.d x20, f19, f16
csrrs x18, fflags, x0
fcvt.l.s x20, f13, rup
csrrs x18, fflags, x0
fnmsub.s f19, f14, f18, f17, rdn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
fleq.s x17, f13, f15
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, rup
csrrs x18, fflags, x0
fmsub.d f17, f15, f18, f16, rtz
csrrs x14, fflags, x0
li x11, 2415919068
fsd f17, 12(x11)
csrrs x20, fflags, x0
fminm.s f15, f20, f16
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x20, x20, x16
fminm.d f15, f15, f20
csrrs x16, fflags, x0
fclass.s x14, f17
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, rup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x9, 2415919052
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x18, (x9)
fli.s f16, 0.875
csrrs x17, fflags, x0
ori x15, x15, -889
li x12, 2415919044
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x19, (x12)
fclass.d x19, f15
csrrs x16, fflags, x0
fminm.s f18, f14, f17
csrrs x20, fflags, x0
fence.i
fmv.d.x f14, x13
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x18
sext.b x16, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
sext.b x15, x13
fcvt.d.l f19, x16, rup
csrrs x13, fflags, x0
fcvt.l.d x13, f19, rtz
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x19, x16
mulhsu x17, x17, x19
bclr x16, x14, x20
fmsub.d f18, f15, f13, f17, rtz
csrrs x14, fflags, x0
fclass.d x19, f15
csrrs x13, fflags, x0
li x11, 2415919058
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x16, (x11)
fleq.s x19, f13, f17
csrrs x19, fflags, x0
feq.s x19, f13, f20
csrrs x17, fflags, x0
fadd.d f18, f20, f20, rdn
csrrs x19, fflags, x0
add x17, x13, x17
cpop x17, x15
bseti x14, x15, 21
fcvt.s.lu f14, x14, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f17, f17, f18, dyn
csrrs x15, fflags, x0
xori x16, x19, 1264
maxu x19, x15, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f19, f19, f14, rdn
csrrs x20, fflags, x0
li x12, 2415919055
c.sw x14, 8(x12)
c.andi x13, -32
fmsub.s f17, f14, f19, f14, rtz
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x16
srlw x14, x20, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x15, x15, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sext.b x17, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x18
fcvt.s.w f16, x15, rne
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f14, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919057
lh x17, 0(x11)
fleq.d x15, f14, f16
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x13, x16
li x10, 2415919032
amoand.d x14, x13, (x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x18, x16, 7
fence.tso
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x11)
li x8, 2415919056
amoadd.w.rl x17, x14, (x8)
sraw x15, x14, x19
fleq.s x16, f13, f17
csrrs x13, fflags, x0
fsgnj.d f13, f16, f13
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x15, -1586
fleq.s x13, f14, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
rem x17, x14, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x17, x13
bext x19, x15, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 43
li x9, 2415919048
amomin.w.aqrl x13, x20, (x9)
c.li x17, -23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addi x20, x18, 909
c.addi16sp sp, 16
addiw x13, x19, -525
sh3add.uw x18, x16, x15
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919046
amominu.d x19, x15, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f14, f17, f19, f15, rne
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x20, (x10)
fcvt.d.wu f16, x14
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x18, x20, x20
fcvtmod.w.d x13, f20, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x14, 8
srlw x19, x16, x13
sh3add x14, x17, x17
fence.tso
sraiw x20, x17, 18
c.li x16, 13
li x12, 2415919070
lw x14, 16(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x13, x13
maxu x15, x13, x20
fnmsub.d f20, f20, f16, f17, dyn
csrrs x13, fflags, x0
fmin.s f15, f16, f16
csrrs x16, fflags, x0
feq.s x14, f19, f14
csrrs x20, fflags, x0
mulhu x19, x20, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x18, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fmaxm.d f16, f15, f20
csrrs x19, fflags, x0
fmin.s f18, f15, f13
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x17, x15, x15
mulhu x20, x16, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.d f17, f20, f13, rmm
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x20
csrrwi x14, dscratch0, 24
srl x14, x18, x16
fmv.w.x f16, x13
csrrs x20, fflags, x0
fence.i
fmadd.d f13, f16, f17, f18, dyn
csrrs x17, fflags, x0
li x12, 2415919072
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x13, (x12)
clzw x16, x16
xor x15, x15, x14
li x9, 2415919042
lw x19, 14(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x15, x15, x18
li x9, 2415919071
sb x15, 5(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x15, x14
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 5(x10)
csrrs x16, fflags, x0
fsub.d f18, f20, f18, rne
csrrs x20, fflags, x0
fcvt.w.d x13, f16, dyn
csrrs x18, fflags, x0
fsqrt.d f13, f15, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slt x16, x19, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x15
fence r, orw
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -24
fnmsub.s f18, f16, f18, f20, rtz
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x15
fence.tso
fle.s x13, f15, f16
csrrs x13, fflags, x0
fcvt.w.s x20, f15, rtz
csrrs x20, fflags, x0
fsgnjx.s f13, f16, f15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x13, 0xffff6
fnmadd.d f20, f18, f19, f17, rmm
csrrs x20, fflags, x0
clz x14, x14
sext.b x13, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x17, x16
fmv.d.x f18, x13
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 1(x8)
csrrs x17, fflags, x0
fsub.s f19, f19, f19, rmm
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x17, (x10)
fclass.d x14, f20
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x15, x19, x15
li x12, 2415919055
amomaxu.w x20, x20, (x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x13, x16, 1192
li x11, 2415919041
c.sd x13, 0(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 23
fli.s f15, 0.625
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 26
c.srli x15, 2
orc.b x16, x13
fnmadd.s f14, f16, f17, f19, rdn
csrrs x19, fflags, x0
fmsub.s f14, f15, f15, f13, rup
csrrs x19, fflags, x0
bset x13, x14, x16
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -25
li x19, 2047504277946640913
csrrw x14, instret, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fclass.s x20, f17
csrrs x16, fflags, x0
fcvt.d.w f20, x19
csrrs x14, fflags, x0
bexti x16, x19, 12
fcvt.wu.d x20, f14, rmm
csrrs x20, fflags, x0
add.uw x18, x18, x17
li x10, 2415919072
c.ld x13, 16(x10)
li x12, 2415919045
lh x13, 15(x12)
addi x14, x14, -1352
fmul.d f14, f13, f20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpopw x18, x18
sh1add x18, x19, x19
li x9, 2415919051
fsw f15, 10(x9)
csrrs x15, fflags, x0
fltq.s x15, f13, f18
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x18, x16, -588
sraw x20, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0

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