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
li x13, 0x6601c382b548642a
li x14, 0xae7781e39a3f4f44
li x15, 0x6da72923e4ca79e8
li x16, 0xb9bea1692f2766bb
li x17, 0x5f4983d76ea0cbe
li x18, 0x60c7759bca82ae78
li x19, 0x470786fc69676ee3
li x20, 0x40e241484e713b6c
li x8, 0x6808710beb042804
fmv.d.x f13, x8
li x8, 0xe6f9080512af7d04
fmv.d.x f14, x8
li x8, 0x7c9ce4e806e028b2
fmv.d.x f15, x8
li x8, 0xf47b41bd4e0c4026
fmv.d.x f16, x8
li x8, 0x26e7af332f13b9ac
fmv.d.x f17, x8
li x8, 0x93ce7eb4b7e6fca7
fmv.d.x f18, x8
li x8, 0xfc3358922ae0c72b
fmv.d.x f19, x8
li x8, 0x60b1d7b49c7214c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f3653973288f34d
sd x10, 0(x9)
li x10, 0x6d6813cd8f3378db
sd x10, 8(x9)
li x10, 0xb0aa49968841b84e
sd x10, 16(x9)
li x10, 0xebb088e5047d46
sd x10, 24(x9)
li x10, 0x8b75b47bc0a3dc25
sd x10, 32(x9)
li x10, 0xf396e2566662dd1
sd x10, 40(x9)
li x10, 0xf4b82a1af67b9c44
sd x10, 48(x9)
li x10, 0x8f6b7323be1c605b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rdn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2620724106 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3080335459 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x14, x19, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x14, fflags, x0
fmaxm.s f17, f20, f17
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x14, x19, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x13, (x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x18
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x14, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f13, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f20, f18, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x18, x14, 1363
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, dyn
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x14, (x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 46
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x17
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 8(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addi x13, 21
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 4(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 765993572173331460 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3699039485342728531 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x14, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 49
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x16, x18
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x16
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x14, x15
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x16, fflags, x0
c.lui x17, 0xe
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 15(x8)
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
fsgnj.s f13, f20, f20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6425124717358511462 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f16, f20, f16
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x19, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 3(x11)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -787
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x15, 28
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x13, 13
fminm.s f18, f18, f15
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x14, (x9)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 11(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x16, 46
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x19, (x8)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x14, x16, x14
fence.tso
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 302033021 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3886272120 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 9(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x13, f13, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, rmm
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x20, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x17, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x14, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2116663523 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x19, x17, 33
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x17, -4046410445530919961
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval2, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x19, x18, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srl x14, x17, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x13, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x14, 2
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x17, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x17, 114
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x14
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 16(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x16
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 13(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 33
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x19, -225
fli.s f13, 1.0
csrrs x19, fflags, x0
li x8, 2415919048
li x17, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x16, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x20, x17, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x13, x17, 30
c.ebreak
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 6(x9)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f20, f19, f18
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f17, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 7
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 3(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x13, x15
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x16, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 14(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
max x16, x20, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x14, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x15
fli.s f16, 0x1.0p-3
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 6
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x20, (x10)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 25
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x14, (x10)
fence.tso
fadd.s f16, f16, f16, dyn
csrrs x16, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 6(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 1(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rtz
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x19, x16, 1497
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, -728
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x14, x19, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x17, x20
fmaxm.d f16, f17, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x15, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 61
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f13, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x18, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 24
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, rtz
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f15, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x19, x16, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, dyn
csrrs x16, fflags, x0
fence.tso
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 13(x12)
c.li x19, 3
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
fli.d f17, 0x1.0p-3
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add x13, x17, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x18, x14
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x18
fence.i
li x11, 2415919048
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x13, 27
li x12, 2415919067
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x19, (x12)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 9(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x15, x16
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 2(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x15, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bext x17, x19, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x17
li x9, 2415919071
li x20, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x17, (x9)
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x14, x13, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, -5
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x15, x14, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 6(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x14, -1895
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x11, 2415919055
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x13, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x18, x20
fdiv.d f16, f18, f18, rdn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 11
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x14
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x14
lui x20, 995328
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x16, x19, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x14, 658
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x16, x15, (x8)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 3(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, 409
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f19, 0x1.0p-15
csrrs x18, fflags, x0
fence.i
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 13(x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 11(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x20, x14, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x20, (x12)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 14(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4302196011356136585 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 5(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x14, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x14, 1971
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x20, x14, -1029
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, dyn
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 7(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x13, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x13, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x17, 17
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x13, x17, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x19, x19, 37
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x14, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 9
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x19, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fmaxm.s f16, f13, f19
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x16, x20, x20
fli.d f18, 2.5
csrrs x15, fflags, x0
fli.s f18, 0.4375
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919050
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x15, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x15, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x13, x18, (x11)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x14, x19, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 4
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 5(x8)
csrrs x18, fflags, x0
fnmadd.d f17, f16, f14, f14, dyn
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x13
fmaxm.d f13, f19, f16
csrrs x13, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 0 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x18, fflags, x0
fminm.d f17, f13, f16
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x20, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x13, x18, 13
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x14, x14
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x20, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x13
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 9(x12)
fnmadd.d f17, f16, f13, f13, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6178570804335983415 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 785781139939108181 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, rup
csrrs x15, fflags, x0
li x9, 2415919033
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x19, f17, f19
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x18, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
ori x18, x16, -1210
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x13, x14, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f17, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x20, x14, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 1(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x14, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 13(x10)
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x18, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x20, x16, 39
csrrci x14, dscratch0, 6
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x19, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x13
fminm.d f18, f17, f13
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x15, x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
csrrci x16, mtval2, 30
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x13, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x20, x15, 31
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x14, x16, 889
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x13, x15
li x10, 2415919039
li x19, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x19, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x17, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x15, x13, 39
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f18, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x16, x18
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 1(x10)
csrrsi x18, cycle, 3
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 24
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x19, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 9(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x13, (x10)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 9(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3570220048 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 0(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rtz
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, dyn
csrrs x17, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 8(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x15, x19, (x10)
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, rtz
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
add.uw x13, x20, x14
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 16(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x18, (x10)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 9(x11)
fmaxm.s f17, f16, f13
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x15, x14, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x17, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, dyn
csrrs x15, fflags, x0
csrrsi x19, mcause, 29
fsub.d f17, f15, f15, rdn
csrrs x20, fflags, x0
fence.i
fmsub.d f19, f19, f14, f14, rup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x17, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x13, x13
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 11(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x18, x17, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, -31
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x14, x20, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 9(x11)
csrrs x17, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 3(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rmm
csrrs x20, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 1(x8)
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x17, (x10)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 4(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x20, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, dyn
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x9)
fence.i
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x18, f14, f20
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x13
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 2(x12)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, dyn
csrrs x14, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 1(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f15, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x14, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x8)
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.slli x13, 23
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x15
fmadd.s f13, f13, f17, f17, dyn
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x16, x14
c.lui x16, 0xa
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x17, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f16, 0.25
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 61
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f13, f17
csrrs x20, fflags, x0
fence.i
fnmadd.s f19, f19, f14, f14, dyn
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x14, x18, 1742
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x13, x16, x15
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x16, -1477
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x19, x14
fli.d f20, 0x1.0p-7
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x16, 413
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 16(x11)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 5(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919044
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x19, (x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x20, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f16, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
csrrwi x17, fflags, 25
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x19, 1238
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x9)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f20, f18, f18, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x16, x14
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 8(x9)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 12(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 98
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x18, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x17, f20, f17
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x18, x17, 21
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x17, 511
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x20, x13, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x14, x13, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x19, (x11)
li x14, 2356031790237740813
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch1, x14
li x12, 2415919058
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x20, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x14, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x19, 22
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 11(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 353
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rdn
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x14, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f19, f15, f15
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x16, x16, 1149
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x14, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x19, -204
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x17, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x13, x17, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x19, x15, -1748
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x19
fmaxm.d f17, f19, f13
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 9(x10)
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, rup
csrrs x17, fflags, x0
c.ebreak
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, -262
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x16, (x10)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
max x14, x16, x19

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