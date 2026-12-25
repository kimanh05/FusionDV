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
li x13, 0x48872abd5841aeef
li x14, 0xa916eda8137b5741
li x15, 0xde9e4d4372ba196a
li x16, 0x2fb95ebb58d7c37c
li x17, 0xf6dd9b391f4ac641
li x18, 0x7843cdfc71b7c191
li x19, 0x322100080ba73f2c
li x20, 0xc13ccb223117f7e4
li x8, 0x7bb6c8c7abe37ea2
fmv.d.x f13, x8
li x8, 0x7aebb0f6f8a6a904
fmv.d.x f14, x8
li x8, 0x1bf543d93cf95623
fmv.d.x f15, x8
li x8, 0xc136af82e45f4ef1
fmv.d.x f16, x8
li x8, 0x4e5894c0fd9125a2
fmv.d.x f17, x8
li x8, 0xa8bf2031329772bc
fmv.d.x f18, x8
li x8, 0x5d382ab97b3c81b4
fmv.d.x f19, x8
li x8, 0xa2abeca09d422e1a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1611cd6be59d5477
sd x10, 0(x9)
li x10, 0x354e90adf8c4710d
sd x10, 8(x9)
li x10, 0xd5f976e27a07bce3
sd x10, 16(x9)
li x10, 0x3cdd4397d8d505a2
sd x10, 24(x9)
li x10, 0xdd48ec2d91774d63
sd x10, 32(x9)
li x10, 0xf28d1a2fe9b2b56
sd x10, 40(x9)
li x10, 0x74cdcef73e0518c1
sd x10, 48(x9)
li x10, 0xa750ffb10097b798
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
addw x17, x15, x13
fmul.s f15, f13, f17, rne
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x17
li x10, 2415919053
amominu.d.aqrl x16, x16, (x10)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x19, x16
sext.b x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
slli.uw x13, x20, 20
li x19, 3
csrrs x15, frm, x19
srli x13, x20, 62
c.andi x15, -11
fence.i
fmsub.s f14, f20, f19, f13, rdn
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x19
fsgnjn.d f16, f16, f18
csrrs x15, fflags, x0
li x2, 2415919053
c.ldsp x16, 16(sp)
fmul.s f18, f17, f16, rtz
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x18
li x12, 2415919047
amominu.d.aq x16, x20, (x12)
fmin.s f15, f17, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919037
ld x15, 13(x8)
div x15, x18, x15
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 4(x11)
c.srai x15, 33
c.li x16, -8
divu x17, x16, x16
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
srlw x15, x17, x14
srlw x16, x17, x17
fsgnj.d f20, f19, f19
csrrs x17, fflags, x0
fsub.d f18, f18, f15, rne
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x20, (x8)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 9(x11)
fsgnjx.s f13, f14, f15
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x14, x20
fence.tso
c.addiw x18, 1
fmaxm.s f20, f19, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x18, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 9(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x18, fflags, x0
li x11, 2415919051
lbu x17, 11(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x14
li x8, 2415919038
lhu x13, 2(x8)
orc.b x17, x20
fltq.d x15, f19, f16
csrrs x15, fflags, x0
fmadd.s f13, f20, f13, f13, rdn
csrrs x15, fflags, x0
fcvt.d.lu f13, x15, dyn
csrrs x13, fflags, x0
li x9, 2415919045
c.sd x15, 8(x9)
srai x13, x20, 42
li x9, 2415919052
amomaxu.d.aqrl x16, x17, (x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x13, 0xffff7
divu x13, x19, x13
orc.b x15, x19
fround.s f20, f17, dyn
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slt x13, x17, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x18, x19, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x13, x16
li x12, 2415919045
sb x18, 2(x12)
li x12, 2415919068
sh x14, 3(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x15
slti x18, x19, -1833
fsub.s f18, f13, f13, dyn
csrrs x14, fflags, x0
li x8, 2415919049
amomax.d.rl x14, x16, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032
ld x14, 11(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh3add.uw x14, x17, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -11
fnmsub.d f17, f17, f17, f13, dyn
csrrs x14, fflags, x0
fsqrt.d f19, f14, rmm
csrrs x17, fflags, x0
flt.d x14, f19, f18
csrrs x17, fflags, x0
slti x13, x20, -938
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x15, x18, (x10)
fmax.d f19, f15, f16
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x18, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x18, fflags, x0
fsgnjn.s f13, f20, f15
csrrs x15, fflags, x0
fmin.d f19, f16, f14
csrrs x18, fflags, x0
li x11, 2415919050
sd x19, 5(x11)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x12)
csrrs x17, fflags, x0
fcvt.s.d f19, f16, rdn
csrrs x16, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f13, x14
csrrs x13, fflags, x0
mulhsu x16, x19, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x19, 44
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, 2046
c.and x13, x15
fmv.d.x f16, x16
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f19, f20, dyn
csrrs x17, fflags, x0
sub x19, x15, x13
fmin.d f14, f13, f13
csrrs x15, fflags, x0
flt.d x14, f20, f19
csrrs x14, fflags, x0
sh2add x19, x19, x15
fround.d f17, f20, rtz
csrrs x19, fflags, x0
fmadd.d f17, f20, f13, f14, dyn
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x17, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh2add.uw x14, x18, x18
binvi x16, x13, 8
fcvt.d.s f20, f17
csrrs x18, fflags, x0
li x9, 2415919033
flw f13, 11(x9)
csrrs x15, fflags, x0
remuw x18, x20, x16
c.and x15, x15
fnmsub.d f17, f16, f16, f14, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x16, x18, x20
c.li x13, 19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 5
fcvt.s.wu f16, x13, rmm
csrrs x13, fflags, x0
sub x16, x13, x16
c.subw x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 51
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 57
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f20, f17, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919049
sh x19, 16(x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, dyn
csrrs x18, fflags, x0
li x8, 2415919069
fsd f19, 13(x8)
csrrs x20, fflags, x0
clz x14, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
c.srai x13, 61
froundnx.d f16, f15, dyn
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.d x14, f14, dyn
csrrs x16, fflags, x0
li x2, 2415919069
c.lwsp x14, 8(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x16, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
fround.s f16, f15, rdn
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x13
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.wu f17, x13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f16, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f15, f17, rmm
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 1
li x20, 1 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 61
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x16, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x17, x16, 40
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x15
clzw x14, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x13
li x11, 2415919056
amoswap.d x14, x20, (x11)
li x18, -859634676716587263
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval, x18
fcvt.d.wu f20, x13
csrrs x17, fflags, x0
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x20, (x8)
slti x19, x18, -357
c.ebreak
remuw x17, x19, x18
li x12, 2415919070
sb x18, 11(x12)
fcvt.s.d f15, f13, dyn
csrrs x17, fflags, x0
fsgnj.d f15, f13, f13
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x19
fnmsub.s f18, f19, f19, f14, rup
csrrs x13, fflags, x0
fsgnj.s f17, f16, f14
csrrs x17, fflags, x0
sh3add x17, x14, x16
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh2add.uw x15, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
bset x15, x14, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x17, f20
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x20, x16, x16
fltq.d x14, f18, f14
csrrs x16, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 9(x9)
fcvt.d.w f17, x20
csrrs x14, fflags, x0
c.subw x14, x13
fence.i
subw x20, x14, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
add.uw x20, x17, x20
fsgnjx.d f19, f19, f15
csrrs x20, fflags, x0
li x12, 2415919059
amomin.d.aqrl x14, x17, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x13, x15, x14
fnmsub.s f13, f19, f15, f17, rtz
csrrs x14, fflags, x0
c.lui x13, 0xfffff
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 16(x11)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 8(x12)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x17, x14
add x18, x15, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x15, (x10)
sraw x18, x16, x17
and x20, x16, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919038
c.sd x15, 0(x9)
fmin.d f13, f13, f13
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x14
li x10, 2415919033
sh x18, 4(x10)
slti x15, x20, 889
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 13(x8)
bext x15, x15, x15
c.subw x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x13, -943
c.andi x15, 18
divw x17, x20, x14
sraw x13, x18, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x20, x13
fadd.s f17, f17, f17, dyn
csrrs x20, fflags, x0
csrrci x18, instret, 1
sext.h x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x13, x18, (x9)
c.nop
c.srli x13, 20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f20, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x20, x17
li x12, 2415919058
lwu x19, 1(x12)
li x10, 2415919066
lh x16, 13(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 752
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
fsgnj.d f14, f18, f13
csrrs x20, fflags, x0
sllw x17, x13, x15
li x12, 2415919072
amoswap.d.rl x15, x16, (x12)
fleq.s x17, f15, f20
csrrs x19, fflags, x0
li x18, 1090590916
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, dcsr, x18
fsgnj.s f15, f18, f19
csrrs x14, fflags, x0
fltq.d x14, f16, f17
csrrs x18, fflags, x0
fminm.d f20, f19, f17
csrrs x19, fflags, x0
fnmsub.s f16, f19, f20, f16, rtz
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rtz
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x19, fflags, x0
slli x20, x14, 32
li x14, -1 # SDModel boundary_value: integer boundary operand
cpopw x16, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 0
fmin.d f17, f20, f20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919053
amoadd.d.rl x15, x20, (x11)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x19
li x9, 2415919067
amoor.w.rl x13, x17, (x9)
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x13, f18, f19
csrrs x16, fflags, x0
divuw x18, x18, x18
lui x20, 983040
remu x17, x17, x14
bclr x17, x18, x13
fcvt.d.lu f14, x14, rmm
csrrs x19, fflags, x0
c.addiw x14, -32
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x16, x13
ori x20, x13, 202
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x15, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rmm
csrrs x19, fflags, x0
li x15, 2617641143322936229
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, cycle, x15
csrrci x17, cycle, 2
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x16, x20
c.addi16sp sp, 16
fround.d f19, f15, rmm
csrrs x14, fflags, x0
fmax.d f14, f15, f19
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x14, x14, (x11)
li x9, 2415919056
sh x18, 15(x9)
fcvt.l.s x19, f19, rup
csrrs x13, fflags, x0
fleq.s x19, f17, f13
csrrs x13, fflags, x0
li x9, 2415919050
amoxor.d.rl x18, x19, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x18, x18
zext.h x18, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x15, -517
li x17, 0 # SDModel boundary_value: integer boundary operand
max x15, x17, x19
c.nop
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
or x17, x16, x14
li x11, 2415919069
c.ld x13, 16(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 0(x8)
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
li x11, 2415919046
sd x15, 15(x11)
binv x13, x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x17, x14
fmsub.s f20, f13, f14, f18, dyn
csrrs x13, fflags, x0
fsub.d f15, f13, f13, rne
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f18, f14, f16, f18, rdn
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x15
fmul.s f14, f16, f19, dyn
csrrs x17, fflags, x0
fmaxm.d f16, f14, f20
csrrs x14, fflags, x0
fclass.s x13, f18
csrrs x20, fflags, x0
divuw x17, x20, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x19
c.lui x16, 0xffff9
li x10, 2415919061
amomax.d.aqrl x20, x18, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x13, x17
li x11, 2415919035
fld f14, 1(x11)
csrrs x19, fflags, x0
fli.d f19, 0.4375
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919072
amomaxu.d x19, x16, (x11)
slli.uw x13, x17, 53
li x12, 2415919066
amomaxu.d.rl x18, x17, (x12)
li x11, 2415919052
amomax.d.rl x15, x13, (x11)
fmv.w.x f19, x15
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 58
srl x20, x13, x13
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x8)
li x8, 2415919064
amomaxu.w.aq x18, x13, (x8)
fclass.s x13, f16
csrrs x19, fflags, x0
fsgnjn.s f13, f18, f18
csrrs x19, fflags, x0
li x12, 2415919043
c.lw x13, 4(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x20, (x11)
fcvt.wu.s x18, f20, dyn
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919054
sd x19, 15(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rdn
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x20, x13
fsgnjx.s f16, f18, f14
csrrs x15, fflags, x0
mul x13, x20, x16
li x8, 2415919055
amoor.d.aq x18, x16, (x8)
bseti x14, x20, 35
fcvt.d.lu f17, x14, rup
csrrs x15, fflags, x0
fence.i
fminm.s f13, f18, f13
csrrs x13, fflags, x0
li x11, 2415919051
amoxor.d.aqrl x17, x18, (x11)
li x8, 2415919044
li x18, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x13, (x8)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 3(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
bext x15, x20, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x15, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x10)
srai x18, x20, 58
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fence.i
fcvt.s.w f15, x19, rdn
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 28
li x8, 2415919060
c.sw x14, 8(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 34
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x17, x16, 2
remu x17, x16, x16
li x8, 2415919037
amomax.w.rl x13, x18, (x8)
li x9, 2415919061
amoor.w.rl x13, x17, (x9)
fli.s f18, 2.5
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srl x17, x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x13, x19
fnmadd.d f13, f13, f13, f15, dyn
csrrs x16, fflags, x0
sltiu x17, x19, 885
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 11(x8)
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x15
fclass.s x15, f14
csrrs x16, fflags, x0
li x12, 2415919047
amoand.d.aqrl x20, x18, (x12)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x20, x17, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
li x12, 2415919064
lwu x13, 14(x12)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 3(x9)
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919054
amomin.d.aqrl x15, x18, (x10)
c.addi x19, -12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.d.x f17, x17
csrrs x20, fflags, x0
slt x16, x15, x18
fmv.d.x f17, x13
csrrs x18, fflags, x0
li x12, 2415919066
c.sw x13, 4(x12)
fence.i
fnmadd.s f20, f13, f16, f13, dyn
csrrs x16, fflags, x0
li x16, 1074379740
csrrc x13, dcsr, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x17, x19, 498
mulhu x13, x17, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x17, x18
csrrsi x17, instret, 27
li x11, 2415919043
amoswap.d.rl x20, x14, (x11)
li x12, 2415919052
fsw f17, 6(x12)
csrrs x13, fflags, x0
fle.d x19, f14, f17
csrrs x16, fflags, x0
c.slli x19, 63
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 0(x8)
li x10, 2415919032
amominu.w x19, x20, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 2(x8)
csrrs x13, fflags, x0
xori x16, x14, -1702
li x9, 2415919072
sd x13, 8(x9)
fence.i
clz x18, x20
li x9, 2415919045
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x17, (x9)
fdiv.d f15, f14, f20, rtz
csrrs x19, fflags, x0
fli.s f16, 0x1.0p-4
csrrs x14, fflags, x0
li x8, 2415919059
amoxor.d.aqrl x15, x18, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x18, x18, x19
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x17, 23
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f18, f16, f15
csrrs x19, fflags, x0
c.addi16sp sp, 16
sltu x14, x20, x18
flt.s x16, f15, f16
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x18
li x8, 2415919041
fld f20, 2(x8)
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
fence ir, i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x14, x15
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5256779599225222993 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8556130091746264181 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f13, f15, f15, f20, rdn
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, dyn
csrrs x19, fflags, x0
srai x13, x17, 24
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x20, fflags, x0
sraw x19, x19, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x18
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 2(x9)
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x9, 2415919070
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x18, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x16, x20, x14
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 2(x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f18, f19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
binv x18, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x17, x14, (x9)
fence.i
flt.s x17, f20, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f16, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3326137185 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1092271446 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.d f18, f15, f18, f16, dyn
csrrs x14, fflags, x0
fminm.d f17, f13, f18
csrrs x20, fflags, x0
li x11, 2415919049
lhu x14, 6(x11)
fence.i
c.andi x13, -1
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x17, -1513
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 1036
fsgnjx.d f20, f14, f14
csrrs x15, fflags, x0
lui x13, 245760
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x20
li x10, 2415919042
li x19, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x13, (x10)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 6(x11)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 6(x12)
fltq.d x20, f13, f16
csrrs x13, fflags, x0
fsgnjn.s f16, f13, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
c.li x16, -14
c.ebreak
li x20, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraiw x13, x15, 25
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 56
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f16, f15, rup
csrrs x19, fflags, x0
bclr x19, x13, x20
lui x13, 163840
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, -1335
bclri x19, x13, 9
li x8, 2415919071
fsw f17, 8(x8)
csrrs x16, fflags, x0
addiw x20, x13, 102
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 1
and x19, x18, x18
li x10, 2415919035
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x20, (x10)
fmsub.s f13, f19, f17, f17, rdn
csrrs x18, fflags, x0
fnmadd.s f16, f13, f13, f17, dyn
csrrs x20, fflags, x0
c.addiw x15, 17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x16, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fmv.d.x f20, x15
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x18, x19, 31
li x9, 2415919045
lw x19, 8(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, -861
sext.b x13, x17
fcvt.lu.s x14, f13, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f19, f20, f18
csrrs x20, fflags, x0
fnmsub.s f18, f14, f16, f18, dyn
csrrs x16, fflags, x0
binv x16, x15, x17
fence.i
c.add x17, x17
srlw x14, x20, x19
sext.h x16, x18
fence.tso
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x14, 428
add x14, x18, x16
sllw x20, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f19, f19, f18
csrrs x19, fflags, x0
fli.s f19, 0.4375
csrrs x15, fflags, x0
c.ebreak
fsqrt.d f18, f19, rmm
csrrs x18, fflags, x0
max x15, x13, x16
bext x16, x18, x18
fsub.s f19, f18, f19, rne
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 4
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fcvtmod.w.d x16, f19, rtz
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x17, x19, x15
li x12, 2415919051
lw x16, 11(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 16
srl x15, x17, x14
li x11, 2415919065
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x19, (x11)
fcvt.d.s f15, f18
csrrs x13, fflags, x0
c.andi x14, 5
fmax.d f14, f16, f18
csrrs x20, fflags, x0
li x10, 2415919052
amomax.w.aq x18, x16, (x10)
binvi x20, x15, 53
cpopw x13, x17
clz x14, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x17, 34
div x16, x15, x17
mul x18, x14, x19
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
minu x19, x19, x19
flt.s x19, f17, f19
csrrs x15, fflags, x0
fmv.w.x f14, x16
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 13(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x16, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x18, mtval2, 6
sh3add x18, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x16, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x18, f13, rdn
csrrs x14, fflags, x0
fcvt.d.s f17, f18
csrrs x13, fflags, x0
fcvt.d.wu f16, x14
csrrs x13, fflags, x0
addiw x20, x18, 589
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, -6
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x14, x16, -520
fmax.s f15, f16, f15
csrrs x14, fflags, x0
sh1add x13, x17, x15
c.ebreak
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 13(x8)
lui x19, 274432
add.uw x19, x16, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x16, x14, x20
andi x19, x18, -1542
fmaxm.d f18, f15, f20
csrrs x19, fflags, x0
li x12, 2415919056
amoand.w.aqrl x16, x18, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x17
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 8(x9)
li x10, 2415919070
amoadd.d x19, x17, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 402
fmin.d f16, f16, f14
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 1(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
max x18, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 28
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x19, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x13, (x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f19, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919056
c.sd x13, 16(x11)
c.nop
li x11, 2415919044
lb x14, 6(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919034
li x18, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x20, (x11)
fmadd.s f14, f20, f19, f19, rmm
csrrs x19, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 1(x11)
mul x16, x16, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x17, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
c.srai x15, 26
feq.d x13, f20, f16
csrrs x14, fflags, x0
fsqrt.d f17, f17, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f13, f19, f15
csrrs x19, fflags, x0
fcvt.s.l f13, x19, rtz
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x18
fcvt.d.wu f16, x13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919054
fld f20, 5(x8)
csrrs x15, fflags, x0
fnmsub.d f18, f15, f19, f14, rmm
csrrs x18, fflags, x0
feq.s x14, f18, f20
csrrs x16, fflags, x0
fminm.s f13, f13, f13
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x14, f19, f17
csrrs x19, fflags, x0
fence.i
fence.i
fmin.s f15, f17, f13
csrrs x15, fflags, x0
fcvt.lu.s x16, f19, rne
csrrs x19, fflags, x0
fmv.d.x f13, x14
csrrs x14, fflags, x0
sext.h x19, x18
divw x17, x18, x14
sh2add x20, x20, x18
fmaxm.d f14, f16, f13
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x20, 1005
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x16, (x9)
fsgnjn.d f17, f16, f20
csrrs x18, fflags, x0
srli x18, x15, 28
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
slli.uw x20, x18, 24
li x2, 2415919059
c.ldsp x19, 16(sp)
add x16, x15, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x13, x14, 7
li x10, 2415919066
amoswap.d.rl x13, x14, (x10)
li x9, 2415919042
fsd f19, 5(x9)
csrrs x13, fflags, x0
fcvt.d.w f19, x17
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 14(x8)
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rne
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 24
subw x17, x20, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.wu.d x14, f16, rdn
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x16, x15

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