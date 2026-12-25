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
li x13, 0xbdb0593e6be57e02
li x14, 0xbc0238a94588c317
li x15, 0xa4845bb3d4e5628f
li x16, 0xdba2b99d29245bd3
li x17, 0x95f52e1a3bcb9651
li x18, 0x9fc4b881f9b589d1
li x19, 0xcc571435f5b811ef
li x20, 0x6627cf3cce5fbc9a
li x8, 0x43afb79a7f26cc98
fmv.d.x f13, x8
li x8, 0x9fc4b01990c8ed8b
fmv.d.x f14, x8
li x8, 0x8d9fa318239ec7cf
fmv.d.x f15, x8
li x8, 0xdfd868793d07f450
fmv.d.x f16, x8
li x8, 0x86bd320379a6d3b0
fmv.d.x f17, x8
li x8, 0x839483afa6c90837
fmv.d.x f18, x8
li x8, 0x57d7bd971ab95e28
fmv.d.x f19, x8
li x8, 0x6cc3ec71978f622b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71379f3770a0139f
sd x10, 0(x9)
li x10, 0x6e3e3b8dff512867
sd x10, 8(x9)
li x10, 0x92734c250f227bb9
sd x10, 16(x9)
li x10, 0x91d95156e6395eba
sd x10, 24(x9)
li x10, 0xcd2b95861ec96426
sd x10, 32(x9)
li x10, 0xacd69f907c114523
sd x10, 40(x9)
li x10, 0x6182da1dd17f6a52
sd x10, 48(x9)
li x10, 0x1dab73f56bf00cf0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x17
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 5(x11)
csrrs x15, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 15(x9)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence ior, orw
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x16, x18
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x18, x16, (x12)
fmsub.s f14, f18, f15, f15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f15, f15, f15, f15, rdn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x16, x15, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x16, 1111
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x20, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x17, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
c.ebreak
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 10(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f18, f16, f16, f19, dyn
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x18
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 2(x10)
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 31
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x19, x15
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 14(x8)
csrrs x14, fflags, x0
li x8, 2415919044
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 3(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x17, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x16, x14
fmsub.d f15, f13, f13, f19, dyn
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x18, -1693
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
max x19, x15, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 52
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
add x16, x17, x20
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x20, (x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 0(x8)
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x18, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x20
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 10(x8)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 8(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, rmm
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x19, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x15
fltq.s x16, f17, f19
csrrs x14, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
li x9, 2415919063
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x20, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f15, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x15, f15, f16
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x20, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 24
li x18, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x15
c.li x19, 14
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x17, f19, f20
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x18
fli.s f15, 0.5
csrrs x15, fflags, x0
fnmadd.s f17, f16, f16, f13, dyn
csrrs x17, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 10(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 46
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 4(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f20, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919048
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x14, (x8)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 1(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 62
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x19, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 3(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, 10
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, -17
li x13, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x18, x13
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 6(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 2
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x19, x14, x16
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x19, 48
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x17, x16, 357
c.lui x16, 0xffff8
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x19, 0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 0(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x19, x20, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x19, x18, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x17, x13, x16
fmaxm.d f13, f17, f17
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x13, x14, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x14, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x19, (x8)
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x15, -624
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 12(x10)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmul.s f14, f16, f16, rne
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6569915649511098752 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2179817553984586546 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 8(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 9(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x15, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 3(x11)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x15, x19, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x14
li x10, 2415919053
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x20, (x10)
li x10, 2415919035
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x19, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rne
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x13
fmaxm.d f15, f17, f15
csrrs x14, fflags, x0
li x12, 2415919061
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x13, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x13, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x16, x15, (x10)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 3(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x11, 2415919060
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x20, x19, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x16, (x11)
fmin.d f14, f19, f19
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
csrrsi x20, mtval, 24
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsub.s f18, f19, f19, rtz
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, dyn
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 9
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 1(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
add.uw x15, x16, x13
fleq.s x16, f14, f20
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 14(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f13, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f13, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 0(x9)
csrrs x15, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 15(x9)
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x8)
fltq.s x20, f15, f20
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
binv x15, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
fence.tso
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add x13, x17, x19
fli.s f13, 0.875
csrrs x17, fflags, x0
li x12, 2415919059
li x18, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x15, (x12)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x20, 1274
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x20, 26
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x17, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x13
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 11(x9)
csrrs x20, fflags, x0
csrrsi x20, fcsr, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x13, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x14, (x8)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x20, x15, x14
fmin.s f14, f15, f15
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x16, f15, f19
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x18, -253
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 62
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x11, 2415919069
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x17, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x16
li x11, 2415919043
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x16, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x19, (x12)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x16, x13
li x12, 2415919060
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x18, (x12)
fence.tso
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x20, x20, -478
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x15
fli.s f13, 8.0
csrrs x17, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 2(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x19, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 1499
fli.d f18, 8.0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f14, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x20, x17, (x11)
li x10, 2415919044
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x14, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x19
c.ebreak
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x14, x20, x20
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 3(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f14, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919072
li x13, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x20, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x14, (x11)
fmul.d f15, f14, f14, rmm
csrrs x13, fflags, x0
li x9, 2415919036
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x15, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x19, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, dyn
csrrs x14, fflags, x0
fmaxm.s f20, f17, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slt x13, x17, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x16, -399
fltq.d x19, f14, f15
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x19, 20
fminm.s f14, f15, f20
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x13, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x20, x16, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x18, 39
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -32
fltq.d x16, f13, f17
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919067
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x15, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 0(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 14(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x17, 829
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 10
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x19, -2005
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x16, x13
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x16, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x17, x20, x17
li x10, 2415919039
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x17, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x17, x17, -306
fli.s f19, 8.0
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 40
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x16, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 44
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919059
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x19, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x20, x15, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bset x15, x19, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x13, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, -17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x18, x20
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 1(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 62
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x19, (x10)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x19, 618496
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bext x16, x16, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x15, x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f20, f16, f16
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x20, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x15
fltq.d x18, f19, f17
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x17, (x9)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 4(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x13, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 7
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rtz
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x19, x15, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence w, or
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 10
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, -433
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x13, x13, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3148740033914441044 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6373554315410701091 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 13(x10)
csrrs x20, fflags, x0
lui x20, 970752
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x18, 500
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x18, (x11)
fmaxm.d f18, f15, f13
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 63
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x19, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x19, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x13
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x20, -1289
lui x15, 8192
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 47
li x11, 2415919039
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x15
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 10(x10)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 3(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 32
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 2(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f20, f18, f18
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x14, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmsub.d f20, f15, f17, f17, rtz
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3971440017 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x17, f18, f19
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, -10
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bset x17, x14, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x20, x16, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x14, x14
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 13(x9)
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x14, x20, x16
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 11(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x19
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 13(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x20, 96
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x18
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, 10
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x16, 1253
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f16, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x17
c.li x18, -5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f14, f18, f18, dyn
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, 1703
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x15
fence irw, ir
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x16, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x15, (x11)
c.lui x13, 0xfffed
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 3(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 41
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3428365811 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 200816858 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, -8
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x19, (x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x19, x16
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x20, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x16, 1123
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 12(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x18, x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 0(x11)
csrrs x14, fflags, x0
fleq.d x17, f15, f20
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 13(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x16, x15, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rmm
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x20, 1137
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x20, x18, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, dyn
csrrs x14, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x17, 1868
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x9)
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, 10
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x19, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f15, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x16, x14, 9
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, -2032
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x18, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x17, 1122
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x18
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x11)
fli.d f16, 0x1.0p-8
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x14, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x18, -1188
li x17, 2
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x16, frm, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x16, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rmm
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x19, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, dyn
csrrs x20, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x19, x14, x13
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 5(x9)
fle.d x15, f15, f15
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 2(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x14, 755
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x20, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x14, x20, 1003
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f20, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f16, f19, f15
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x16, x20
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 2(x9)
csrrs x15, fflags, x0
li x11, 2415919057
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x13, (x11)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 0(x12)
csrrs x15, fflags, x0
fli.d f18, 1.25
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 24
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 7(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x14, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, dyn
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 8
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 16(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, -11
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x14, (x8)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 7(x8)
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x14, x16
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 5(x12)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 6(x12)
fmaxm.d f14, f19, f18
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, rdn
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rne
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x14, 42
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x14, x13, 18
fence irw, iw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x16, x14, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 11(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x15, x15, x20
fleq.s x15, f17, f17
csrrs x20, fflags, x0
fli.s f20, 0x1.0p-7
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 14(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x17, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
add x17, x18, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 13(x10)
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x15, x17, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x17, 16
li x12, 2415919046
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x19, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 1
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x16, 41
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x15, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, -13
lui x19, 151552
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f18, f13, f13
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x14, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x16
fence.i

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