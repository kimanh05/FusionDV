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
li x13, 0x1d1e8d2fb22a7102
li x14, 0x2120694f9c79a541
li x15, 0x2d9b660aba2a591f
li x16, 0xfd61957d8048f090
li x17, 0x84de3b803a07e9a2
li x18, 0x6aaf56bd1efbc40b
li x19, 0xa7ea33e6ef795f07
li x20, 0xcf1c64f0b092b450
li x8, 0x8c828bc67bacf0a8
fmv.d.x f13, x8
li x8, 0xbda0efe6b7d4611f
fmv.d.x f14, x8
li x8, 0x4957b0ee8f330573
fmv.d.x f15, x8
li x8, 0x914b93cbf6939f0b
fmv.d.x f16, x8
li x8, 0x1ee2353f6aaa4ddc
fmv.d.x f17, x8
li x8, 0x9b8e0e2082350706
fmv.d.x f18, x8
li x8, 0x265d318ae8853396
fmv.d.x f19, x8
li x8, 0x3ac4ba25c9ebcc08
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5fba59bc026c265f
sd x10, 0(x9)
li x10, 0xd2db85b6c7fa6a7
sd x10, 8(x9)
li x10, 0x5fda67df4e49ff
sd x10, 16(x9)
li x10, 0x40c40e2aefc26ce1
sd x10, 24(x9)
li x10, 0xbcb0de584f318a5f
sd x10, 32(x9)
li x10, 0x5f8e6006fdee0cf9
sd x10, 40(x9)
li x10, 0xc2a5d9043545c1c5
sd x10, 48(x9)
li x10, 0xdee8b345aa52ca2f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x17, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x20, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 52
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x13, x16
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x20, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x14, -901
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x18, x19, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, 1986
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 2
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x13, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 1
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x16, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x14
fnmsub.s f15, f15, f15, f19, rdn
csrrs x19, fflags, x0
fltq.d x19, f17, f17
csrrs x15, fflags, x0
fence.tso
fli.d f15, 16.0
csrrs x13, fflags, x0
li x9, 2415919042
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x15, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x16
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x17, x17, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x15, x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 10(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7816174102290496618 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -7246227277457763819 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f18, f20, f18
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 5(x12)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x13, x14, (x8)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 6(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x20, 11
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x14, x14, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -3165341352703826461
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch1, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x20, x19, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, -25
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 39
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x20, x13, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 30
fltq.s x18, f19, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 16(x9)
lui x13, 770048
fli.d f17, 2.0
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x18, 50
fle.d x20, f17, f17
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 13(x11)
fleq.d x13, f18, f14
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x17, x16
fsgnjx.s f14, f16, f16
csrrs x18, fflags, x0
fence irw, o
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x13, fflags, x0
li x18, 6602843995155690112
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x13, dscratch1, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x19, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
min x19, x15, x20
li x11, 2415919068
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x13, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x17, (x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x19, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x17, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x18, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x18, 1686
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x20, x15, (x10)
fmsub.s f14, f13, f13, f17, rmm
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x19, x17, 42
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x13, x17, x15
li x8, 2415919065
li x18, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x17, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x14, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x16, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 4
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x16, x18
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
and x14, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x16, 536576
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, rmm
csrrs x17, fflags, x0
fli.s f17, 65536.0
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f17, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 1(x10)
csrrs x13, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 5(x12)
li x10, 2415919070
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x20, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x15, 1605
li x18, 1 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 23
lui x15, 102400
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x19, (x10)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x17, dyn
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x20
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x13, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x15
fltq.d x20, f14, f17
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x17, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x15, x17, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x19, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 0(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x17
fence iorw, iorw
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x17, (x9)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, rup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 2(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x15, 561
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x14, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x17, x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rdn
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x17, -1942
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 21
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x18
fleq.s x18, f16, f20
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 3(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x14, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 30
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x19
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x18, x19
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rdn
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x18, 446
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x15, x18, -872
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 0(x12)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fence.i
fence.i
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x15, x14
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x9)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 12(x11)
li x12, 2415919042
li x16, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x15, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bext x13, x16, x16
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 11(x12)
csrrs x14, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 15(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 0(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x14, (x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 5956957913650848080 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x16, x17
li x12, 2415919035
li x13, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x20, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f14, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x13, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x13, x20, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 44
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x17, f15, f18
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x20, -448
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x17, x14, (x9)
fleq.d x16, f14, f17
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
li x9, 2415919070
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x14, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binv x14, x15, x15
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x14
fnmsub.s f17, f17, f13, f13, dyn
csrrs x16, fflags, x0
li x20, 1259083559382958884
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x18, mtval, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x16, x13, (x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x14, x19, 320
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 2(x9)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 11(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7476582788559509328 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, dyn
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, 8
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x17, x17, (x9)
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x16
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x16, x20
fltq.s x15, f19, f16
csrrs x20, fflags, x0
li x11, 2415919041
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x13, (x11)
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x13
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 3(x12)
csrrsi x14, dscratch0, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x10)
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 12
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x16, x20, 15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x18, rmm
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 9
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x20, 16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x13, x15, x17
fence.i
fltq.d x13, f16, f19
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2798784720 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2016826785 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x17, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 33
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x16, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x14, x16, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x13, fflags, x0
fmaxm.d f13, f14, f14
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rdn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x14
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x15, x18
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 10(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x18, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 19
li x14, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x14, 1663
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 63
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x14, x19, x14
fmadd.s f16, f13, f17, f17, rmm
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, -20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x14, x13, 6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5998914897735450925 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 5012812318692563121 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fli.d f18, 0.3125
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x13, 52
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 24
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 2(x12)
csrrci x18, mscratch, 30
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x11)
c.li x15, -22
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 8(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x14, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x13, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x20, x20, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f20, f18, f19
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 5
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x16, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x17, x17, (x11)
fleq.s x17, f17, f20
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x16, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x13, x15, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x20, x13, x18
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 10(x10)
fmaxm.s f19, f14, f17
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x17, x15
c.lui x17, 0xffffa
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f17, f16, f16, f17, rtz
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x18, x19, (x11)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 55
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x18, x13, x18
fleq.d x14, f18, f15
csrrs x17, fflags, x0
fli.d f20, 0.375
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x19, fflags, 21
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x13, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x15
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 3(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x20, 10
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 22
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x18, 46
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bset x13, x20, x15
c.li x14, -5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rne
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x13, rup
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 3(x11)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 16(x8)
csrrs x17, fflags, x0
fmin.s f19, f14, f14
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x14, 749568
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rdn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rdn
csrrs x13, fflags, x0
c.li x17, 1
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x13, 44
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x19, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x19, -387
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 4(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f17, f15, f15, f19, dyn
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 11(x10)
csrrs x15, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 15(x10)
csrrs x15, fflags, x0
csrrci x20, frm, 8
fsgnjn.d f14, f13, f13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x14, 0x8
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 24
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 24
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, rtz
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x15, 1055
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 8(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fence irw, i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 11(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x15, x20, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x16, x16, 790
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x19, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x13, x18
fence orw, iorw
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x14, f17, f17
csrrs x15, fflags, x0
fnmsub.d f20, f17, f17, f20, rdn
csrrs x17, fflags, x0
csrrsi x13, fflags, 2
fence.i
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x19, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x13, -804
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 11(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f15, f16, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 7(x8)
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
fsgnjx.d f20, f18, f18
csrrs x15, fflags, x0
li x12, 2415919064
li x20, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x18, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fminm.d f18, f13, f19
csrrs x20, fflags, x0
c.li x17, 1
fmaxm.s f13, f13, f15
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 35
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x15, (x11)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 1(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x18, x18, 4
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x20, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x19, 921600
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 3(x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bseti x19, x16, 26
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x16, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -770
fsgnj.d f13, f19, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x13
li x16, -7342479511355928629
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch1, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x17
fli.d f17, min
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xor x14, x16, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x16, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bset x15, x18, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, rmm
csrrs x15, fflags, x0
fle.d x18, f15, f15
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x13, (x11)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x18
li x12, 2415919069
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x13, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
fmaxm.s f13, f17, f16
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 8(x11)
fli.s f14, 0x1.0p-8
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x13, fflags, x0
fnmsub.d f13, f19, f20, f20, rtz
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
fli.d f16, 1.25
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f17, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x17, 61
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fence.i
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 55
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x17, x19, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x20, (x12)
c.ebreak
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 3(x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x14, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fnmadd.s f19, f13, f16, f16, dyn
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x16
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 8(x8)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x8)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x20, x20, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x18, x19
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 9(x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x15, (x12)
fsgnjx.d f17, f17, f17
csrrs x19, fflags, x0
c.li x17, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
ctzw x16, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 16(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x19, x13
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 15
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 40
fence iw, irw
li x8, 2415919053
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x16, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919055
li x13, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x18, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x13, x19, 62
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f13, f13, f20
csrrs x17, fflags, x0
li x10, 2415919049
li x19, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x15, (x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, 815
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x15, 1
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2684526293 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 346025783 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x14, x14, 5
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
ori x18, x16, 1061
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 26
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x13
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 1(x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x20, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x15, x14
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 3(x11)
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x14, x13, (x8)
lui x20, 20480
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x14, x14, (x9)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x18, x15, 25
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x20, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.d f13, f18, f19, f19, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -11
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 13(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 39
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 4(x8)
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f19, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f17, inf
csrrs x18, fflags, x0
lui x15, 589824
li x15, -2075717933561886826
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x20, 24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x14
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -510198664249885777 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x13, x15, 1080
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x12, 2415919032
li x16, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x20, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x14, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence ir, rw
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x15, x20
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 4(x8)
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 7(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919049
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x16, x18, x19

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