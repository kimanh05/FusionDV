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
li x13, 0x508bb9da7d1d20c9
li x14, 0x50747eef7e09ad11
li x15, 0x3bc59df0bceef681
li x16, 0x5d03b09c5a0b00b8
li x17, 0x62b6da9ef98f98d9
li x18, 0xfc4b9c6f2736ff73
li x19, 0xe40d06c4fe8a1e5e
li x20, 0xbb98a28608a5296e
li x8, 0xd66cb0d75b0f49f2
fmv.d.x f13, x8
li x8, 0x3fb6cfbd5a2c10af
fmv.d.x f14, x8
li x8, 0xfbc53f4940cd842
fmv.d.x f15, x8
li x8, 0x23690917a101d0d1
fmv.d.x f16, x8
li x8, 0x6527ca8d72ed0895
fmv.d.x f17, x8
li x8, 0x1ead9d808af4d824
fmv.d.x f18, x8
li x8, 0x36e89df6423cff3e
fmv.d.x f19, x8
li x8, 0x4ff8c3a8a23143f6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22010bc277b4dc35
sd x10, 0(x9)
li x10, 0x343620b22283d815
sd x10, 8(x9)
li x10, 0x8be4f9288070d65a
sd x10, 16(x9)
li x10, 0x608265e15d4f888f
sd x10, 24(x9)
li x10, 0xab35727a36beae5
sd x10, 32(x9)
li x10, 0xd96d1b013cb2ba9b
sd x10, 40(x9)
li x10, 0x20d932e91c44e47d
sd x10, 48(x9)
li x10, 0x5548b6c32856369a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919038
amoadd.w.rl x18, x18, (x11)
addi x19, x16, -1673
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, -10
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
lui x14, 507904
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x13, (x10)
c.li x16, -21
fminm.s f17, f19, f17
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x14, x14, -154
fnmsub.d f13, f18, f15, f19, dyn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x18, x15, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f13, f17, f18, f15, rup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x20, x15, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x20, x14
srl x15, x20, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, dyn
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x15, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x19, (x9)
fnmsub.d f20, f14, f13, f16, rup
csrrs x19, fflags, x0
sltu x15, x20, x16
fmsub.s f15, f15, f14, f13, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x15, 1423
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x14
c.andi x15, -5
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
c.srai x14, 1
fleq.d x20, f13, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x18, x15, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x20, 1478
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x16
divuw x20, x18, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x17, x14
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x20, x17, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x20, x20, x15
fli.d f17, 0.5
csrrs x20, fflags, x0
fli.d f18, 1.5
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1095052204 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 84737481 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, rtz
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x16, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x14, (x8)
fence.i
fltq.s x16, f15, f13
csrrs x15, fflags, x0
divu x19, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3948376664 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1579444193 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919065
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f16, f17, f17
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x13, x20, (x12)
fmaxm.d f13, f13, f15
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x20, x13, (x10)
c.srli x13, 48
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 5(x9)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -13
srai x14, x20, 24
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, dyn
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x17, x20
c.addi16sp sp, 16
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
li x10, 2415919039
amomin.w x14, x19, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 4891142646565671482
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x18
fround.d f20, f17, rne
csrrs x16, fflags, x0
fclass.d x15, f16
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x15, x20, x15
fsgnjx.s f16, f13, f20
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
ori x20, x16, 489
orc.b x19, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 11(x9)
li x12, 2415919055
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x17, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6525550885028348949 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5573710448525316484 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x13, x15
fence.i
minu x14, x16, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 1(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x17, 1475
fli.s f14, 3.0
csrrs x19, fflags, x0
fence ow, iorw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x20, fflags, x0
li x13, 5706733317690944187
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x18, instret, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x14
fminm.s f14, f20, f15
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -1
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x18, x13, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
min x19, x17, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x15, x19, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x13, x15
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 13(x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh3add x15, x20, x13
c.srai x15, 48
fcvt.s.lu f16, x18, dyn
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x20
c.add x20, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x20, (x10)
fence.i
sh1add.uw x15, x13, x15
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 11(x8)
csrrs x14, fflags, x0
sllw x17, x15, x13
fltq.d x16, f20, f14
csrrs x15, fflags, x0
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
li x9, 2415919050
amomin.w.aqrl x17, x17, (x9)
bclri x17, x17, 31
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x16, x13, x16
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -30
fmul.s f17, f18, f20, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 0(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
sra x14, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x14, x17
li x11, 2415919046
li x16, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x19, (x11)
lui x14, 798720
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919042
amomin.d.rl x17, x17, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f20, 16.0
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 3(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
bext x18, x13, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x17
subw x14, x16, x20
sltiu x18, x16, -1027
li x11, 2415919051
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x17, (x9)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 7(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x18, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, dyn
csrrs x16, fflags, x0
li x11, 2415919056
fld f20, 14(x11)
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 15(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x14, fflags, x0
fminm.s f19, f18, f17
csrrs x13, fflags, x0
fnmadd.d f14, f19, f14, f14, rne
csrrs x19, fflags, x0
c.ebreak
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x19, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi16sp sp, 16
fmv.w.x f19, x13
csrrs x16, fflags, x0
lui x15, 720896
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclr x16, x15, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x16, 53
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x15, x16, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x15, x13, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
fence.i
li x11, 2415919034
lhu x15, 14(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x18
li x10, 2415919049
amomin.d.aq x15, x17, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 6
sraw x17, x18, x17
li x15, 1107466568
csrrs x19, dcsr, x15
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 11(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 24
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x20, x14, (x10)
addi x20, x17, -709
fminm.s f17, f18, f15
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x20, (x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x15, x16, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x20, (x10)
fnmsub.d f19, f20, f17, f13, dyn
csrrs x17, fflags, x0
srai x17, x13, 62
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919071
lb x17, 6(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x16
fence.i
fltq.s x17, f18, f16
csrrs x15, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x19, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sltu x20, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f13, f15, f15, f14, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919057
c.swsp x15, 0(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, dyn
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -1712
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x13
mulhsu x13, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919057
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x16, (x10)
fsub.s f15, f13, f18, rne
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x14, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x16
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 13(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x18, (x9)
remuw x20, x14, x20
li x8, 2415919066
amomaxu.d.aqrl x15, x18, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 1
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
ori x18, x16, 414
li x18, -1 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x19, x14, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x17, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x14
sllw x20, x16, x14
bseti x19, x14, 29
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x18, (x8)
fmul.d f18, f18, f18, dyn
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x19, x14
fcvt.lu.s x16, f19, rmm
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f19, f20, f18
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f20, f14, f14
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x20, x18, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x14, (x12)
c.ebreak
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x13
binv x15, x16, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 1(x11)
divu x16, x14, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x19, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
sll x17, x19, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x17, (x10)
sext.b x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f14, f13, f17
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 6(x11)
binvi x14, x17, 21
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x18, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
addw x15, x20, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x14, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rne
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x17, f17, f14
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x16, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 16(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x17, x14, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x14, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x14, -848
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x18, mtval2, 19
c.nop
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 11(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f13, 0x1.0p-4
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x19, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x15, x17, x16
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 16(x12)
csrrs x17, fflags, x0
xori x18, x20, 1055
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
maxu x13, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.d f13, f17, f20
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
fleq.d x20, f14, f13
csrrs x13, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 5(x10)
csrrs x17, fflags, x0
li x11, 2415919047
amomin.d x16, x20, (x11)
fmax.s f15, f15, f19
csrrs x14, fflags, x0
bexti x14, x15, 50
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x19, x13
fclass.d x18, f16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919066
c.sdsp x20, 0(sp)
fltq.d x16, f17, f17
csrrs x17, fflags, x0
fence.i
li x12, 2415919036
amominu.d x19, x17, (x12)
sraiw x20, x20, 17
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 8(x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 29
fli.d f18, 0.75
csrrs x16, fflags, x0
clz x16, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x17, 25
remu x18, x17, x19
froundnx.d f14, f19, rmm
csrrs x14, fflags, x0
fadd.d f15, f15, f15, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x15, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sub x14, x17, x19
fence.tso
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x16
feq.d x18, f19, f14
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 53
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x17, x20, (x9)
fcvt.d.w f19, x17
csrrs x14, fflags, x0
bclri x20, x20, 41
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x20, x14, 1
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x20, -1481
li x12, 2415919036
lb x15, 11(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x17, 15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 7(x11)
ctz x19, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 22
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 8(x10)
fnmadd.s f20, f17, f19, f20, dyn
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x15, x19, x14
fcvt.s.l f13, x16, dyn
csrrs x20, fflags, x0
divw x20, x13, x16
fsgnjx.s f19, f14, f14
csrrs x20, fflags, x0
remw x19, x19, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x14, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x19, (x8)
fence.tso
fmadd.s f13, f13, f18, f18, rup
csrrs x16, fflags, x0
c.addiw x13, 11
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
maxu x14, x19, x17
li x11, 2415919070
amoxor.d.aqrl x16, x15, (x11)
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 9(x8)
fmax.s f18, f20, f15
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x14, (x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x13, x16, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x18, -885
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x20, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 10(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 12(x8)
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
minu x15, x20, x17
divw x20, x20, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 31
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x13, x16
sh1add.uw x16, x13, x13
fence.i
fminm.s f17, f19, f15
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x19, x17, (x8)
slli.uw x18, x19, 53
c.add x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f13, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.d f15, f13, rup
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
fltq.s x18, f17, f19
csrrs x17, fflags, x0
li x18, -8586125059180659271
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x14, cycle, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 36
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x15, x16
fence.i
fsgnj.d f16, f19, f20
csrrs x16, fflags, x0
c.lui x19, 0x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x17, 569344
c.slli x16, 41
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x18, mscratch, 4
fcvt.lu.d x17, f17, dyn
csrrs x14, fflags, x0
fsgnjn.d f20, f14, f15
csrrs x19, fflags, x0
fence.i
lui x20, 733184
li x9, 2415919055
lb x19, 6(x9)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 11(x11)
fcvt.d.wu f17, x18
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
zext.h x14, x17
fadd.d f19, f17, f14, rup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x13, x18, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
minu x13, x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x20, x16, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x15, (x12)
fcvt.wu.s x15, f14, rne
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 59
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x17
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 53
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2276202425712800008 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1317560788599496656 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 13(x9)
csrrs x19, fflags, x0
fcvtmod.w.d x20, f14, rtz
csrrs x13, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 9(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
ctz x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f20, f15, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 24
bclri x17, x17, 47
srli x18, x20, 11
fmaxm.s f15, f19, f17
csrrs x16, fflags, x0
fleq.d x13, f14, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f16, 0.625
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rdn
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
bset x19, x19, x16
slt x16, x15, x16
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
fcvt.w.d x13, f16, dyn
csrrs x18, fflags, x0
li x11, 2415919059
amomin.d.aqrl x15, x16, (x11)
add.uw x20, x15, x17
fmv.d.x f20, x14
csrrs x18, fflags, x0
c.li x17, -10
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 4
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binv x14, x13, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x20, -1013
flt.d x16, f20, f18
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x14, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f15, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.s f15, f14, f14, rup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x18, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x18, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x13, fflags, x0
c.lui x19, 0x19
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 1956
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 7(x9)
fcvt.s.w f13, x18, dyn
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f13, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x15, x20, x13
li x2, 2415919051
c.swsp x20, 4(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, rmm
csrrs x14, fflags, x0
sh1add.uw x14, x16, x17
li x15, 16
csrrs x20, mcause, x15
mulhsu x16, x18, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x19
fminm.s f16, f15, f15
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x16, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x20
froundnx.d f14, f20, rmm
csrrs x19, fflags, x0
c.nop
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x13, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
fltq.d x15, f16, f18
csrrs x16, fflags, x0
fmaxm.d f17, f19, f15
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x14, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x13, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
bexti x19, x18, 59
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 16(x12)
fence.i
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 11(x10)
fnmadd.d f13, f16, f16, f15, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
maxu x15, x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x13, x15, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x13, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x17, x19
li x12, 2415919043
lh x14, 4(x12)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x13
ctzw x20, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x15
fcvt.s.w f14, x16, rne
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x18, x20, (x11)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x12)
bclr x18, x13, x18
li x10, 2415919048
lh x20, 14(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x19, 446464
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 19
li x8, 2415919050
li x20, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x16, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
add x15, x16, x13
clzw x18, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x17
fli.s f17, -1.0
csrrs x14, fflags, x0
sh2add.uw x18, x19, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 44
fdiv.d f15, f14, f17, dyn
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x18, 9
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x17, x15, 499
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x14, x18
c.srli x13, 7
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x14, x16, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x15, 42
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x19, x20
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x17, 1
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rmm
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rmm
csrrs x17, fflags, x0
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
andi x14, x19, -1497
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 984
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f17, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919045
c.sd x15, 8(x11)
froundnx.s f16, f18, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
clzw x19, x13
bset x15, x20, x17
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f15, f18, f13, rtz
csrrs x19, fflags, x0
fence.i
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 1(x8)
fle.d x16, f16, f13
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x14, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f17, f13, f13
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x13, x19
fadd.d f20, f17, f18, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add x20, x16, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x16, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x19, x20, 276
li x20, 0 # SDModel boundary_value: integer boundary operand
binv x17, x20, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x13, 50
binv x18, x17, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x19, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh1add x15, x18, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
sh2add x16, x15, x17
li x14, -527383166246434936
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x17, dpc, x14
fmul.s f17, f16, f16, rtz
csrrs x19, fflags, x0
fnmadd.d f20, f16, f15, f19, rdn
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x16, x17, 53
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x13, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
maxu x13, x19, x16
fminm.d f17, f15, f15
csrrs x18, fflags, x0
remw x20, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x14, (x9)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x12)
fmax.s f18, f18, f18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 4
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f16, f19, f16
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 12(x10)
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
max x13, x13, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
max x19, x20, x13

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