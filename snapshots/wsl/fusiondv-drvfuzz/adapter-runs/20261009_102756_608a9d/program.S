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
li x13, 0x75181e2a63b7f11a
li x14, 0x6050de23abd69a2b
li x15, 0xe2af39c3e6bf7e27
li x16, 0x788fe2260b0235c0
li x17, 0x25e9d88503a0ce0c
li x18, 0x7932200d8987705e
li x19, 0xf38c49cf9b4f7958
li x20, 0xe28015233617593b
li x8, 0x3f06e71669186f20
fmv.d.x f13, x8
li x8, 0x76b72b77c5c41f4d
fmv.d.x f14, x8
li x8, 0xd6134186a3da839
fmv.d.x f15, x8
li x8, 0xc315d98d97528f08
fmv.d.x f16, x8
li x8, 0x7774be2b690d1c02
fmv.d.x f17, x8
li x8, 0x94c1f7398f37ce1a
fmv.d.x f18, x8
li x8, 0xc7ddaefb9d1778d9
fmv.d.x f19, x8
li x8, 0x9b5c582ed535ed9d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x40b66cac1fa38287
sd x10, 0(x9)
li x10, 0xc18aa1bbcdcbea22
sd x10, 8(x9)
li x10, 0x1b8fc0f1255fc18
sd x10, 16(x9)
li x10, 0x61577c3975847e98
sd x10, 24(x9)
li x10, 0x23aaf4e2451f81f5
sd x10, 32(x9)
li x10, 0xe783a99616c5f80a
sd x10, 40(x9)
li x10, 0x322dfb247b7a89ca
sd x10, 48(x9)
li x10, 0xbcd77423daaba5d8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x13, x16
csrrci x14, dscratch1, 0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x20, (x8)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 0(sp)
c.li x17, 9
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x15, x17
li x10, 2415919072
li x13, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 30
li x18, 1 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x11)
c.lui x13, 0x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 9(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 7
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x20, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x20, (x9)
fminm.s f19, f17, f16
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x19, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x19, -958
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rtz
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, dyn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f18, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x13, x15, 17
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 8(x11)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x18, x13, 57
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 13(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x15, x18
fmadd.d f18, f15, f17, f17, dyn
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x14, 8
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 177684816 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1481802775 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x14, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x19, x17
fltq.s x17, f18, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 13(x9)
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 12(x12)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x16, 1015808
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 39
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x15, (x8)
lui x17, 536576
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f19, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x13, -1
c.ebreak
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 6(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 9(x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f17, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x18, f18, f14
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x16, x20
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x10)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x14
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x16, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x14, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x15, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x17, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 11(x11)
fminm.d f19, f15, f20
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x18, (x12)
fmax.s f15, f17, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x18, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x17
fli.s f17, 0x1.0p-15
csrrs x13, fflags, x0
csrrci x17, dcsr, 17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x19, (x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f17, f17, f17, dyn
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 27
li x11, 2415919070
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x18, (x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 60
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
fmsub.d f16, f18, f18, f19, rup
csrrs x20, fflags, x0
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, 1453
fleq.s x13, f15, f15
csrrs x15, fflags, x0
csrrsi x15, fflags, 10
fltq.d x14, f16, f20
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sra x15, x15, x14
li x8, 2415919067
li x16, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 15(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x18, x13, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x18
c.ebreak
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 11(x9)
csrrs x20, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 13(x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
srl x17, x17, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x15, x14, (x11)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 7(x10)
csrrs x14, fflags, x0
fleq.d x16, f15, f13
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x17, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x13, x18
csrrsi x14, dpc, 4
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 11(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x13, x19, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 10(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x19, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 62
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x18
fltq.d x13, f13, f18
csrrs x16, fflags, x0
c.nop
li x10, 2415919072
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x15, (x10)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x20, x18, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f17, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x18
li x12, 2415919033
li x20, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x18, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x20, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, rmm
csrrs x17, fflags, x0
c.li x13, 27
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x15, x15, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 21
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x14, 22
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x20, x18, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x15, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x13, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x17, x18, (x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 10(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f16, f20, f18
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x13, x17, 11
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x13, x13, 6
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x15, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x13, 1112
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x13
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 11(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x18
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 11(x8)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 23
c.lui x19, 0x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4245333899 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 806533739 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x20
c.lui x16, 0xfffe9
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x19, f20, f18
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 6(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 0(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 11(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x14
fleq.d x13, f14, f13
csrrs x17, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x13
fli.s f13, 256.0
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 4(x10)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 2(x8)
fli.s f13, 1.75
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, dyn
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x17, x13, (x10)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x15, 1616
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 5(x12)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x13, 6
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rdn
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x13, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fleq.s x13, f15, f16
csrrs x13, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x8, 2415919057
li x17, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x17, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x15, (x12)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x13, x14, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x19, 1593
fli.d f18, 16.0
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x18, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x14, x20, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, -7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x9, 2415919059
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x15, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x19
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 14(x8)
li x9, 2415919040
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x18, (x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x20, x18, (x10)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x19, cycle, 26
fltq.d x18, f20, f20
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x15, x17, (x8)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f16, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rdn
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x17, (x11)
c.ebreak
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 13(x9)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f17, f18, f15
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 42
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fminm.s f17, f20, f17
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x14, fflags, x0
fminm.d f15, f17, f16
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x15, x14, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x14, x20, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
ctz x19, x16
fle.d x16, f16, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 62
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f14, f13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x18, x20
flt.s x15, f19, f19
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 4(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x15, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f16, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 0(x9)
c.li x20, 20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x20, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x20, x19
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 50
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 14(x9)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f13, f16, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 1(x11)
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x19, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fmaxm.s f16, f18, f20
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x20, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x17, x13, -1280
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 7(x9)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x19, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x16, x18, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 4(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x20, x18
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x11)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 3(x12)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 3(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x17, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rne
csrrs x19, fflags, x0
li x12, 2415919048
li x18, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x17, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x13, x19, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x19, (x9)
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x18, x15, -1408
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f20, f15, f15, f20, rdn
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x17, x14, x15
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 10(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x18, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x20, x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x13, x19, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 16(x12)
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x13, x17, 46
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x17, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x15, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f19, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -387009248718818578 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2799004933247929528 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 9(x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x15, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
or x14, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 4(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
fence.i
fleq.d x18, f20, f20
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x16, (x10)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 5(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 5
li x12, 2415919043
li x19, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x17, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x13, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
fmaxm.s f15, f17, f18
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
fli.s f15, 2.0
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f13, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x15, x19, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x19, (x9)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 15(x12)
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f14, f15, f15, f13, dyn
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x15, x16
fminm.s f13, f13, f18
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x14, x14
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 15(x11)
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x16, 1019
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x17, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 12(x10)
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x16, 1058
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 9(x12)
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x14, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x20, x15, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x18
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 4(x10)
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x15, 17
flt.d x17, f18, f18
csrrs x14, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 2(x11)
fence o, r
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x17, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x18, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x20, x15, 2
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 9(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x14, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x14, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x13, x19, x19
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 3(x10)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 0(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x15
c.lui x15, 0xf
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 30
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrci x19, instret, 21
li x14, -1 # SDModel boundary_value: integer boundary operand
addi x18, x14, -7
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x13, (x9)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x17
fli.s f13, min
csrrs x19, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 12(x12)
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x16
fsgnjx.s f19, f20, f20
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x17, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x17, x20, x13
fence ior, o
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x14, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x15, 41
fleq.d x19, f20, f20
csrrs x17, fflags, x0
fleq.s x19, f19, f14
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rtz
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
binvi x13, x17, 63
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x19, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x19, x17, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.d f14, f19, f19
csrrs x17, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 29
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x19, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 49
li x9, 2415919062
li x18, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x13, (x9)
fltq.s x15, f14, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.d f14, f19, f19
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x16, x17, 19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 7385559503829575331 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2513001517291442005 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x20, x19, (x9)
c.nop
fleq.d x17, f15, f17
csrrs x15, fflags, x0
lui x16, 802816
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x16, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x17
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 2
fli.s f13, 0.3125
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x19, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x17, x14
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 3(x11)
fence ior, orw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 3(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x18
fli.d f16, 256.0
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x14, x16, x16
csrrwi x19, fcsr, 1
csrrci x13, mtval, 11
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x15, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 4(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x14
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x16, x16
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 51
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x14, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, rdn
csrrs x13, fflags, x0
csrrsi x14, time, 18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x16, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x17, x18
li x8, 2415919065
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x13, (x8)
li x16, 1124729500
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrw x19, dcsr, x16
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x15, x15, 8
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 6(x9)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 8(x8)
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x14, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x14, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x20
csrrwi x19, mtval, 30
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x17, x15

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