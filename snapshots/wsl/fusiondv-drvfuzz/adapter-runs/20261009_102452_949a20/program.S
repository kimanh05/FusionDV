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
li x13, 0xf9981278cbe94dbd
li x14, 0x1e790b77b3ab2712
li x15, 0x3e33b4755ea0c02e
li x16, 0xb75c0fe4ab6fcf00
li x17, 0xa2103345607c70fe
li x18, 0x7288a00aea31b08e
li x19, 0x9383350275e0f82a
li x20, 0xdbecf5a5f32d64c8
li x8, 0x367ad97d8492b8a6
fmv.d.x f13, x8
li x8, 0x71f4628e3e12def1
fmv.d.x f14, x8
li x8, 0x5c7bcce5b3e164d
fmv.d.x f15, x8
li x8, 0x589a2a950ffdeeed
fmv.d.x f16, x8
li x8, 0xe0ba23569406e01a
fmv.d.x f17, x8
li x8, 0x999258794b921ccb
fmv.d.x f18, x8
li x8, 0xd6f38ac47f058eda
fmv.d.x f19, x8
li x8, 0xc49c7a9f532c7c61
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc3463f19a0148292
sd x10, 0(x9)
li x10, 0x2ebab21c8facb1d9
sd x10, 8(x9)
li x10, 0xa721ca9f62fbb70f
sd x10, 16(x9)
li x10, 0xb9d7220dafafe079
sd x10, 24(x9)
li x10, 0xba93239c69d2fa8f
sd x10, 32(x9)
li x10, 0xb78a2798a81f90a8
sd x10, 40(x9)
li x10, 0xcb5d264af96bbbd6
sd x10, 48(x9)
li x10, 0x16c71c4aa1b7c5bd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x20, 338
li x12, 2415919061
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x17, (x12)
fence.i
fence r, iorw
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rtz
csrrs x20, fflags, x0
fli.d f20, -1.0
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x15, x20, (x12)
fcvt.s.wu f18, x19, dyn
csrrs x19, fflags, x0
fsub.s f18, f19, f15, rup
csrrs x17, fflags, x0
ori x14, x16, -1270
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
orc.b x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x15, (x12)
li x8, 2415919035
amoadd.d.aq x19, x13, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, rdn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 44
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x19
fadd.s f16, f16, f16, rmm
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 3
fence.i
c.lui x17, 0x11
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 38
fmadd.s f17, f15, f14, f20, rne
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x14, 57
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x17, x16
mul x15, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f14, f13, f13, f15, rmm
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x17
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 7(x9)
fsgnjn.d f15, f17, f14
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x18, x16, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x13, x19, 227
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x14, x18
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f14, f19, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x14, 26
fmadd.s f19, f19, f15, f14, rne
csrrs x20, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 2(x10)
fsgnjn.s f16, f18, f18
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f17, f18, f18
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
li x12, 2415919060
amomin.w x16, x18, (x12)
fleq.d x15, f19, f20
csrrs x20, fflags, x0
sub x19, x14, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x18, x17, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x20, x13
add x15, x19, x16
fminm.d f15, f19, f13
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, dyn
csrrs x19, fflags, x0
li x8, 2415919037
amoadd.d.aqrl x20, x18, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x10)
fminm.s f17, f18, f19
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x16, rdn
csrrs x16, fflags, x0
c.lui x20, 0x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919047
c.swsp x17, 4(sp)
li x8, 2415919051
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x16, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x20
li x8, 2415919045
lbu x20, 11(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
srl x16, x16, x16
li x9, 2415919064
amoswap.w x15, x17, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x20, x20, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x14, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x15
fmaxm.s f15, f18, f13
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x19, 52
sltiu x14, x16, 4
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
fltq.d x13, f20, f16
csrrs x14, fflags, x0
li x11, 2415919068
amomin.d x18, x13, (x11)
sll x19, x13, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x9)
fnmsub.d f18, f18, f14, f13, dyn
csrrs x20, fflags, x0
subw x19, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
maxu x13, x13, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x18, f16, f16
csrrs x14, fflags, x0
fence.i
fltq.d x13, f18, f19
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bexti x14, x14, 41
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f15, f13, f13
csrrs x17, fflags, x0
bseti x20, x20, 0
srlw x13, x20, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x20, 397312
feq.s x15, f16, f15
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x20, x19, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 24
fli.d f16, 0.875
csrrs x14, fflags, x0
li x11, 2415919067
c.sw x13, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
or x14, x15, x19
li x9, 2415919071
amoand.w.rl x16, x15, (x9)
fmaxm.s f16, f16, f15
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x20
fcvt.d.lu f20, x15, dyn
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x13, x16, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x19, x20, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
fli.d f14, 0.375
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x17, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, dyn
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 10(x12)
srliw x18, x16, 18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f15, f15, rmm
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
cpop x17, x18
fmaxm.d f17, f18, f15
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x13, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x20
fcvt.d.wu f18, x18
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.d f14, f15, f19
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
maxu x19, x17, x13
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 10(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f14, f16, f19
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x14, x20, 250
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x18, x19, (x12)
li x8, 2415919038
sb x14, 14(x8)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 2(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, -12
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f17, f13, f20, f14, dyn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x19, 45
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 61904495 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3990360524 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f20, f19, f19, dyn
csrrs x16, fflags, x0
maxu x17, x15, x16
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x19, 1570
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 4
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x18
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x20, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x14, x19, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x18, -1985
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 16(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x19, x14, (x9)
li x14, -8404202132111552875
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x13, time, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rne
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x19, x14, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x14, x20, (x9)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x15, x15, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x17, 1278
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 61
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x18, x19
fmadd.s f16, f17, f20, f18, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x15, x13
div x16, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f15, f18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x14, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 15
fmv.w.x f17, x15
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 22
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x16, 541
bclr x19, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x15, x13, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2480397671 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2370006948 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x20, x16, 41
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f14, f18, f17
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x16
c.srli x14, 21
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x13, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f20, f15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 29
srliw x17, x17, 29
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, dyn
csrrs x20, fflags, x0
slli.uw x18, x15, 45
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x15, x13
srliw x13, x20, 5
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x15, 15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x20, -2042
fcvt.s.wu f20, x17, dyn
csrrs x14, fflags, x0
li x8, 2415919053
fsd f17, 14(x8)
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x16
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 1(x9)
csrrs x20, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x11, 2415919052
li x17, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x13, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919061
lh x14, 7(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -1
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 10(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 54
fmsub.s f16, f19, f14, f14, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x15, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rtz
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x14, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x14
fence.i
fmaxm.s f15, f19, f18
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x20, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x19, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x16, x20
c.or x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x15, x16, 1909
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x15, x16, (x8)
c.srai x15, 33
remu x14, x17, x20
fcvt.s.d f16, f20, rmm
csrrs x18, fflags, x0
li x12, 2415919046
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x20, (x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x20, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x16, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x19, x17, x15
c.addw x14, x15
max x15, x15, x14
flt.d x14, f15, f15
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x13, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x14
fsgnj.s f13, f18, f18
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 44
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x12, 2415919037
ld x18, 0(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x18, x16
bclr x17, x16, x14
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x14, x17, -2014
fli.d f19, 0.75
csrrs x13, fflags, x0
fmv.x.d x13, f17
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
fltq.s x15, f14, f14
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x19, x19, -829
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x13, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x17, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 32
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 5(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x18, x20
li x20, 16
csrrs x17, fcsr, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
fence.i
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 2
addw x19, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f15, -1.0
csrrs x20, fflags, x0
fcvt.s.lu f16, x13, rne
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 26
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 8(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x19, x15
fmin.d f14, f20, f16
csrrs x14, fflags, x0
fli.s f17, 0.25
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclr x17, x17, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x17, x14, (x10)
li x9, 2415919068
lh x13, 4(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
fleq.d x18, f16, f19
csrrs x20, fflags, x0
fcvt.l.s x18, f20, rdn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
bset x18, x19, x17
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 6(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x18, 19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f17, f13, f19, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919045
fsd f14, 16(x8)
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 39
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x13, x14, (x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x17
fmsub.s f17, f14, f14, f18, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x13
c.nop
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x16, 2
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 12(x12)
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x14
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.d f16, f16, f16, rmm
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x20, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x15, x15, x20
fcvt.d.wu f13, x15
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x18, (x10)
fltq.s x13, f19, f20
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f19, f18, f13
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x13, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x20
cpopw x18, x20
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
srli x20, x13, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x15, x20, x15
li x9, 2415919060
li x20, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x18, (x9)
fence.i
fcvt.lu.d x13, f19, rtz
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x20, x16, 6
fnmsub.d f14, f14, f14, f17, rup
csrrs x20, fflags, x0
sh3add.uw x17, x13, x17
c.andi x14, -4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 11(x8)
sh2add x16, x20, x15
li x9, 2415919049
fld f19, 13(x9)
csrrs x16, fflags, x0
fmv.x.d x19, f15
csrrs x19, fflags, x0
fminm.s f15, f17, f13
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f18, f14, f14
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x14
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 15(x9)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x15
fmul.d f20, f16, f16, dyn
csrrs x15, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 8(x12)
and x15, x15, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x20, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x20
fminm.d f15, f18, f20
csrrs x13, fflags, x0
xor x17, x15, x13
slliw x16, x17, 2
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rtz
csrrs x15, fflags, x0
fence irw, r
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addi x20, -23
fli.s f18, 1.25
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f19, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x14, x15
srlw x20, x16, x19
li x9, 2415919064
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x19, (x9)
froundnx.s f13, f15, rdn
csrrs x18, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 9(x10)
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x19, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x17
fence.i
fltq.s x17, f17, f18
csrrs x16, fflags, x0
fltq.d x19, f18, f18
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x16, (x10)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 8(x11)
li x14, -5325936307725554
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval2, x14
clzw x18, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x13, fflags, x0
li x12, 2415919058
amoadd.d.aq x16, x18, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x13, x18, x15
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 7(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 45
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
fence iow, irw
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x14, x18, (x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x15, 409600
slli x19, x18, 23
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x13, (x11)
clzw x13, x20
fence.i
sraw x15, x19, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x19, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x17, -489
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x15
li x10, 2415919070
sb x14, 0(x10)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919035
amoor.w.aq x14, x20, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
srai x20, x20, 22
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 4
sll x19, x19, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x17, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 55
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, rne
csrrs x13, fflags, x0
fnmadd.d f16, f17, f18, f15, dyn
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
c.sub x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
min x17, x20, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rtz
csrrs x16, fflags, x0
fltq.d x13, f19, f18
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
froundnx.s f16, f19, rdn
csrrs x17, fflags, x0
ctzw x15, x20
li x11, 2415919056
amoand.w.rl x14, x19, (x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x14, x17, 937
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 11(x10)
li x8, 2415919068
amoswap.d.aqrl x14, x16, (x8)
cpop x17, x17
lui x15, 155648
li x9, 2415919044
lbu x17, 0(x9)
fmin.s f16, f16, f20
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, -1927
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 11(x9)
fence.i
fence.tso
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f15, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x20, x17
fdiv.d f14, f15, f20, rne
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x15, -1852
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 4(x9)
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x19, x15, (x12)
li x10, 2415919068
amomin.w.aqrl x18, x13, (x10)
fleq.d x13, f13, f20
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x13
csrrwi x13, fflags, 8
fminm.d f15, f15, f13
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fcvt.d.w f13, x20
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x14, x14, 34
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x17, 12
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x17, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x14, (x10)
csrrwi x20, mcause, 6
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x16
fdiv.d f20, f17, f17, dyn
csrrs x19, fflags, x0
fence iorw, io
fleq.d x19, f20, f13
csrrs x20, fflags, x0
c.nop
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x13, (x11)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 16(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2704980383 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x17
max x19, x20, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x19
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, rmm
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
fli.s f16, 2.0
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x13, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x14, f16, f19
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6808331371499593503 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 6607702616378634162 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh1add x18, x15, x20
fnmadd.s f17, f17, f17, f13, rtz
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 58
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f16, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x15, instret, 21
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x14, x19, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f20, f20, f13
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 30
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x20, x18, (x8)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x15
fltq.s x17, f18, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919038
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x15, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x15, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x14, x15, -1539
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x14, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 48
c.srai x14, 23
li x10, 2415919064
fsd f16, 9(x10)
csrrs x19, fflags, x0
fcvt.w.s x17, f13, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 1
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x19, f13, f16
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x20, 1371
add x20, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x15, f15, f18
csrrs x13, fflags, x0
li x8, 2415919061
amoand.d.rl x15, x13, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -24
li x12, 2415919044
amoand.d.aqrl x18, x18, (x12)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 13(x11)
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
sllw x16, x17, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x16, x15, 21
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x20, x19
subw x16, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
min x14, x18, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
sh3add x14, x16, x13
minu x14, x13, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
fnmadd.d f20, f14, f16, f18, rne
csrrs x20, fflags, x0
lui x16, 262144
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f19, f14, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x13
c.add x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x15, 0x10
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x16, x14, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x17, x18, x13
lui x20, 507904
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 16(x8)
c.and x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
slt x13, x19, x13
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f20, 256.0
csrrs x14, fflags, x0
fltq.s x17, f20, f19
csrrs x16, fflags, x0
sh3add.uw x13, x13, x19
fclass.d x16, f20
csrrs x18, fflags, x0
fsqrt.s f15, f19, dyn
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, -26
fle.s x14, f17, f13
csrrs x20, fflags, x0
c.add x14, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 7(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
and x17, x18, x15
add.uw x17, x14, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x19, x14, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x17, 410
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x19, mcause, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x20, f17
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
clz x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x15, (x9)
csrrsi x20, mscratch, 31
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divw x19, x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x14, (x9)
fleq.s x19, f18, f13
csrrs x16, fflags, x0
csrrsi x19, fcsr, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x10)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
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