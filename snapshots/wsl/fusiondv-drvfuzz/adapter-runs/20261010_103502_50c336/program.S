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
li x13, 0xca9bb9680104925c
li x14, 0x3132441c34699ee8
li x15, 0x1e46055dd4e445ca
li x16, 0x38f73b2b5bb20aaf
li x17, 0x67eb200a3c223ab5
li x18, 0x9e9112969eda3ba0
li x19, 0x897f68ae93833b40
li x20, 0x86bc4bc1d2c5d3f
li x8, 0xb69cf1af80e0cdb3
fmv.d.x f13, x8
li x8, 0x1845d4bab335d22c
fmv.d.x f14, x8
li x8, 0x92dd633fcc170300
fmv.d.x f15, x8
li x8, 0x45f8a17abe7db1f5
fmv.d.x f16, x8
li x8, 0xc27c182832c56f4f
fmv.d.x f17, x8
li x8, 0x4050b9c4f16d7d80
fmv.d.x f18, x8
li x8, 0x8a6d48bd5965e8a4
fmv.d.x f19, x8
li x8, 0x515107421e9d9e71
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2ef1a304d152b35c
sd x10, 0(x9)
li x10, 0xe0dc3122d2b778b9
sd x10, 8(x9)
li x10, 0xfb0d5923e0e008a7
sd x10, 16(x9)
li x10, 0xee505d1c2cf22eb6
sd x10, 24(x9)
li x10, 0x1b661ac3d513bc79
sd x10, 32(x9)
li x10, 0x7f179b11f4777c94
sd x10, 40(x9)
li x10, 0x93240fc9a56cf751
sd x10, 48(x9)
li x10, 0xcc8a79a6aa3e8997
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x13, x15, x20
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f19, f16, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
fli.d f17, 0x1.0p-16
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, dyn
csrrs x18, fflags, x0
fdiv.d f14, f15, f15, dyn
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x18, 13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x16, x15
fltq.s x16, f13, f13
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x17, (x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 15
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x14, x20
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
clz x18, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x18, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x15, fflags, x0
c.li x17, 21
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fmaxm.d f15, f13, f13
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x20
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 4(x10)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 34
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence ir, ow
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 4(sp)
lui x13, 32768
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 7
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 10
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
li x20, 77
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrc x17, fcsr, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x14, f18, f18
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
binv x17, x20, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x20, x17, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x16, x17, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, rmm
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 12(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x16, x19, 1923
feq.s x19, f15, f15
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
and x18, x19, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x18, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x19, x19
c.nop
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 3
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 6
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 53
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x16, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x19, x20, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rtz
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x16, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x11)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rmm
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x14, x14
li x9, 2415919071
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x18, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f19, f15, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x15
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x18, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x13, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x15, x14, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x15, (x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x20, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, dyn
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 41
li x17, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x17, 63
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x20, 26
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 10(x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x15, x19
li x17, 2
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, frm, x17
lui x13, 987136
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 7(x12)
fnmsub.s f19, f15, f15, f18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
min x14, x15, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x18
csrrs x15, fflags, x0
fminm.d f20, f20, f19
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x16, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x17, x13, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x17, x14
li x12, 2415919039
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x16, (x12)
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x13, x20, x14
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x20, 57
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, dyn
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x13, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 3
csrrci x16, dscratch1, 10
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x17, x17, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x20, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 47
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x19, -24
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 58
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 9(x12)
csrrsi x18, mscratch, 14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 6(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x13, x16, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 32
li x19, 2233517640132817201
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, dscratch0, x19
lui x20, 274432
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rne
csrrs x13, fflags, x0
li x12, 2415919053
li x18, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 12(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 15(x9)
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
fltq.d x18, f16, f19
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x17, x15, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x14, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x16, x14, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919042
li x14, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f17, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x20, f18, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x16, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 3
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x13, x13, x17
c.lui x13, 0xfffe5
fsgnjn.d f18, f20, f20
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f15, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
and x19, x15, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x15, 1216
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 58
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 796
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
li x9, 2415919042
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -4
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 5(x10)
csrrs x13, fflags, x0
fmaxm.s f16, f19, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x13, -1105
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 186
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x19, x14, -661
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3438316894 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 339441750 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x16, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x20, x15, x20
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 13(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
max x18, x20, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 16(x9)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 2(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x13, x17, x20
fli.s f13, nan
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add x17, x13, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, rne
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, 13
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 6(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x14, x13, x16
fltq.d x18, f19, f18
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x20, 50
fli.d f13, 0x1.0p-8
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919072
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x17, (x10)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x20
fmax.s f18, f19, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8803703712403983121 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3177258893758706868 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, dyn
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x16
li x11, 2415919054
li x13, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x20, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x16, x17, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x18, x13
fmax.d f19, f20, f20
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rtz
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x13, x17, x16
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 7(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 5
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x17, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x16, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x17, x14
li x8, 2415919041
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x18, (x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x13, x19
fltq.s x13, f14, f18
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x19, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x17, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
max x19, x17, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x17, x20, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x14, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x14, 21
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x19, f14, f15
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x16
fmaxm.s f18, f13, f17
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8218033746129060023 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1953910437084200456 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 39
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x16, (x8)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 8(x8)
li x10, 2415919069
li x14, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x20, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
c.li x14, 8
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, dyn
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x12)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x19, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 53
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 39
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, -1252
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 15
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x9)
fmadd.d f16, f16, f16, f14, dyn
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 8(x8)
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x19, x19, 14
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x14, x14, x19
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f19, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x18, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x14
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 6(x8)
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x13, x14, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 61
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x18, (x9)
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 5(x8)
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x18, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f18, 4.0
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -11
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 23
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x16, fflags, x0
fnmsub.s f14, f15, f14, f14, dyn
csrrs x16, fflags, x0
fminm.s f15, f17, f17
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 13(x8)
fleq.s x14, f18, f19
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x14, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x18
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 3(x10)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x15, x17, 36
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x8)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 13(x8)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f18, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x15, x16, -68
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 33
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 15(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x17, x20
fsgnjn.s f16, f16, f16
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x19, x17, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x16, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x19, x17, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f13, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 9(x12)
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 10(x12)
fli.d f15, 0x1.0p-7
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x17, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 4
fminm.s f19, f15, f20
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -29
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919035
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x19, 33
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
fli.s f18, 65536.0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x20, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x14, 53
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f19, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x20, x17, 162
li x20, -1 # SDModel boundary_value: integer boundary operand
and x15, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x17, x14
fmin.s f17, f19, f19
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x15, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x14, 20
fnmadd.d f15, f20, f18, f18, dyn
csrrs x16, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
lui x18, 790528
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x14, f20, f18
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x20, 59
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x17, x20, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bset x17, x18, x20
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
min x16, x17, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 6(x12)
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x15, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 4(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2452191439 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3352668031 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x13, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x13, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x16, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 38
c.nop
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 55
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, dyn
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x18, x13, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x14, x17, (x8)
fle.d x18, f14, f14
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x10)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 63
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 61
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x13
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
maxu x17, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 16(x9)
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 24
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 0(x10)
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x17, (x12)
li x10, 2415919049
li x17, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x19, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x16, (x12)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 8(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x20, (x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, -3
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x17
fli.d f13, 0.3125
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 30
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f15, f14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x17, 25
fmaxm.s f14, f19, f17
csrrs x14, fflags, x0
fleq.d x13, f18, f13
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 27
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 11(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x13, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x19, x16, x17
fminm.s f18, f13, f17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x15, x19, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x20, (x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x13
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 10(x11)
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x15, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x17, x20, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x18
fltq.d x19, f15, f18
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x16, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 0(x9)
fnmsub.s f20, f17, f17, f13, dyn
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, rtz
csrrs x18, fflags, x0
c.ebreak
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 16(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x19, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
fmadd.s f15, f16, f16, f14, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033
li x13, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x20, (x10)
c.lui x19, 0x1b
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 4(x9)
csrrs x13, fflags, x0
fli.d f14, 0x1.0p-7
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 1(x11)
fmaxm.s f13, f17, f13
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x19, x18, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 12(x9)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 2(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x15, -1145
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x15, x20, x13
csrrsi x14, dscratch0, 17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x13, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 7
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 1680
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 8
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x16
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 14(x10)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x8)
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 7(x12)
li x9, 2415919038
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x16, (x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 16(sp)
fltq.s x19, f17, f16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x16, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 5(x11)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 1(x11)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x20, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
or x19, x16, x16
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x15, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x16
fmaxm.d f20, f13, f17
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 13(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 11(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f17, f13, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rmm
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x18, 14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x19
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 5(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x17, x13, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x18, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x15, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x14, x19, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x20, fflags, x0
fmaxm.d f17, f17, f18
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
min x20, x16, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x17, (x11)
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