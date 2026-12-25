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
li x13, 0xd66268dcf854faf2
li x14, 0x3255814eb3549b06
li x15, 0xbc81212bb9dd623c
li x16, 0x466eaeac8910da34
li x17, 0x440fa510ae4700f9
li x18, 0x78ab1252beb059c4
li x19, 0x65713b15dd76d628
li x20, 0xc842649bd35fe050
li x8, 0x48c91d371fb111e9
fmv.d.x f13, x8
li x8, 0x253abbeca37f2d3a
fmv.d.x f14, x8
li x8, 0xc8333f283d81614c
fmv.d.x f15, x8
li x8, 0xef1dd4a2824d99de
fmv.d.x f16, x8
li x8, 0x7ab6a703e02e404d
fmv.d.x f17, x8
li x8, 0x5a156fc6e0c7ccb4
fmv.d.x f18, x8
li x8, 0x2ebf071a0fbc18a2
fmv.d.x f19, x8
li x8, 0x2f12949d8ccb53da
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x91b4b68a6352c603
sd x10, 0(x9)
li x10, 0xf887a3075f809d82
sd x10, 8(x9)
li x10, 0x79cbc4ecbd93d219
sd x10, 16(x9)
li x10, 0x87b4780e169a5834
sd x10, 24(x9)
li x10, 0xec2197102000e7a0
sd x10, 32(x9)
li x10, 0x45c2230d60364395
sd x10, 40(x9)
li x10, 0xe23959f88090279c
sd x10, 48(x9)
li x10, 0x824f2701ecf2557d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x14, x18, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x20, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x15, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 51
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 24
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f16, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x15, f13, f19
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x20, (x8)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x18, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 0(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x15, x20, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x17, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x20
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 4(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, rdn
csrrs x15, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x17, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
fence.i
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 1(x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f16, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x18, x17, x16
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 14(x11)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 13(x11)
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 4
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add x13, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x18, x14, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x13, x14, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x18
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x20, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x14, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x15, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x16, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x11)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 15(x9)
fleq.s x18, f17, f20
csrrs x15, fflags, x0
fadd.d f18, f17, f17, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 15
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 5(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
cpop x18, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, 1835
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x14
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x19, 564
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x13, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 1
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 7(x10)
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x19, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x17, 2029
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 22
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x19, x18, (x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x19, x19
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f15, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.lui x13, 0xb
li x10, 2415919045
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x16, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
min x17, x15, x13
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 4(x10)
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 5(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
min x15, x17, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919044
li x16, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x17, (x10)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 8(x11)
csrrs x18, fflags, x0
fence.i
fmin.s f15, f17, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x13, x16
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x10)
fltq.d x16, f14, f20
csrrs x16, fflags, x0
fltq.d x19, f13, f17
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x17, x19
fminm.s f19, f14, f14
csrrs x16, fflags, x0
li x11, 2415919035
li x18, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x13, (x11)
li x10, 2415919054
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x18, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 58
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x16, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x18
fleq.d x14, f16, f13
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x17, x19, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x14, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, rtz
csrrs x18, fflags, x0
fence.tso
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x19, (x8)
fence o, iw
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x18
c.nop
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x18, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x20, x18, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x19, (x10)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x20, f16, f15
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x16, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x19, x20, 2
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x18, x15, 843
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x14, 52
c.lui x15, 0x5
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x16, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x18, x18
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 15(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x20, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x15
fleq.s x16, f14, f18
csrrs x15, fflags, x0
c.lui x19, 0x4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 29
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 3(x10)
csrrs x20, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 5(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x15
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 2(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x19, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x14, x20, (x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, rdn
csrrs x19, fflags, x0
fminm.s f14, f17, f20
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x20, -2008
li x15, 22
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, fflags, x15
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f20, f15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x17, x16, -502
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -4027487825366138176 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 7146001998064304004 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x16, x13
c.ebreak
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9174489008966253230 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -5394083780116736388 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
minu x18, x15, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x14, x16, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x18, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x19, fflags, x0
fmul.s f15, f14, f14, dyn
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x16, 462848
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x19, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x14, 40
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x16
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 13(x11)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x19, 59
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 8(x11)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 16(x8)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 16(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x18, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x18, x15, -822
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x15, (x8)
fnmadd.d f18, f16, f20, f20, dyn
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x20, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 0(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x17, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x17
fli.s f19, 0.375
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x20, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x15, x14
fdiv.d f15, f19, f19, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x15, x17, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x17
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 12(x10)
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x13, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
min x13, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x14, x17
fli.d f15, 0x1.0p-7
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x18, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
c.nop
fence.i
fltq.s x13, f14, f15
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x20, 3
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 7(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f20, f13, f13
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 6
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 9
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 1968
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x12)
fltq.s x13, f17, f15
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fence ow, ior
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x16
fmaxm.s f19, f15, f17
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x16, x17
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 12(x12)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 1(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x17, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rtz
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 34
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
add x19, x16, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x19, x18, (x12)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x17, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x20, x13, (x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x13
fleq.d x17, f19, f20
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f14, f19, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x14, (x11)
fsgnjx.s f15, f17, f17
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 6(x11)
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 15(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x20, (x12)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x8)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
c.ebreak
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 12(x9)
fence.tso
li x17, 0 # SDModel boundary_value: integer boundary operand
and x17, x17, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x17, x18, 929
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x16, x19, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x13, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x18, x13
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x15
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rdn
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x13
fminm.d f13, f13, f15
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x13, x15, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x16, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x15
c.nop
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 4(x8)
fminm.d f13, f15, f14
csrrs x20, fflags, x0
li x8, 2415919067
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x13, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x13, -1884
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bext x19, x13, x17
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 2(x10)
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x16
fleq.s x18, f18, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x16, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
minu x13, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, -1460
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x13, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x17, f15, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, 1105
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 16(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x16, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x17, -1882
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 16(x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x16
li x12, 2415919071
li x14, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x14, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 1343
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x18, 46
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x19, f17, f20
csrrs x18, fflags, x0
fli.d f19, 128.0
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x19, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 0(x11)
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f15, 0.4375
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x16, 46
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 10(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 59
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x17, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 10
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x17, x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x15, x16, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
minu x14, x20, x13
fminm.d f14, f20, f14
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x17, x13, (x8)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 4(x11)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 14(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x16
li x10, 2415919061
li x13, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x14, (x10)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 3(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x20, x19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
lui x17, 913408
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f19, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 61906781 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 313226882 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 49
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f19, f19, f18
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 37
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
c.li x18, -31
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 16(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x17, x17, 36
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x15, 28
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 9(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x19
li x10, 2415919072
li x20, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x17, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 15
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x14, x18, 22
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2200815364 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1897264872 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x13, x16, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x18, 916
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x16, x17, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x19, (x11)
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 7(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x19, x18, x16
flt.d x13, f19, f19
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x19, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x17, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x13
fdiv.s f19, f13, f13, rdn
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 14(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x17, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fle.d x17, f17, f17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x13, f15, f15
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f18, f20, f16
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -10
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x17, 49
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x12, 2415919067
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x17, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x17, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
add x14, x18, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x15, 6
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 8
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 1869
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x20, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 35
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x17, x17, 1952
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 12(x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x14, (x9)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 11(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x16, (x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 48
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f16, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f17, f14, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x20, x16, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, -16
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x14
li x11, 2415919059
li x16, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x20, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, 1702
fence.i
fminm.s f15, f15, f17
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 12(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x17, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x14, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, rmm
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x19, x18, (x11)
lui x17, 958464
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 3
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, frm, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919070
li x18, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x13, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -8993750237877951375 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f20, f15, f18
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x16, x16, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 261
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x19
c.lui x20, 0x1c
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fli.s f13, 0.4375
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919070
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x16, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 28
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x20, 14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x20, (x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -1547
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, dyn
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x13, 147456
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x16, x18, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x15, x16, 910
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x15, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
clzw x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f16, 2.5
csrrs x14, fflags, x0
fli.s f20, 0x1.0p-8
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x14, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, rup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rtz
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -1445
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x17, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x16, (x11)
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x18, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f18, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x14, 40
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x15, x17
fli.s f15, 16.0
csrrs x16, fflags, x0
fminm.d f14, f18, f16
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 7
li x13, 4390976187111461873
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f18, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 0 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f18, f17, f15
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 15(x9)
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x18, x17
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 4360382321445041073
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x14
fmaxm.d f20, f19, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
min x14, x19, x15
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 7(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x15, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x13, x15, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x20, x17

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