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
li x13, 0x2f74bd9174a95f4a
li x14, 0x2cfdaa843c77b059
li x15, 0xf89cb84716509a88
li x16, 0x36f01decd62893c5
li x17, 0x5df3c98c161f3836
li x18, 0x4f189bc234a27690
li x19, 0x5e02cd9e7157a00
li x20, 0x6addae6b35228082
li x8, 0x9143d2fcd0b0f98f
fmv.d.x f13, x8
li x8, 0xeba91f75155ef9d2
fmv.d.x f14, x8
li x8, 0x2d18b52fd79dfe77
fmv.d.x f15, x8
li x8, 0x5107d7f2a81a2acb
fmv.d.x f16, x8
li x8, 0x6fe15b8b8be7b3d3
fmv.d.x f17, x8
li x8, 0x5bd97eed2ae25461
fmv.d.x f18, x8
li x8, 0x9f692f28ee25d7
fmv.d.x f19, x8
li x8, 0x114378deb75f271d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x32cbc8c8cf76e24c
sd x10, 0(x9)
li x10, 0xb1503ad9909bef8e
sd x10, 8(x9)
li x10, 0x854a47373d771139
sd x10, 16(x9)
li x10, 0x713c87c6be032dcf
sd x10, 24(x9)
li x10, 0x25bf3849625f1314
sd x10, 32(x9)
li x10, 0xe2551ff595d2f3b0
sd x10, 40(x9)
li x10, 0x11811ec002690386
sd x10, 48(x9)
li x10, 0xe4bc6a112a2fc2ba
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x17, x15
fleq.s x18, f17, f17
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x14, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x14, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x15
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 13(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x18, 1659
li x12, 2415919053
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x20, (x12)
fleq.s x13, f16, f18
csrrs x18, fflags, x0
fleq.d x20, f18, f16
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f13, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 2(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
fence.i
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 2(x9)
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
min x20, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f18, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 29
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x15
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 3(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x19, -2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f16, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x16
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, dyn
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x15
fdiv.s f17, f13, f13, rup
csrrs x16, fflags, x0
fmaxm.d f16, f19, f14
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x17, x19, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rtz
csrrs x15, fflags, x0
fence.i
c.li x15, -4
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 12(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rne
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x18
fence.tso
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, dyn
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x19, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x19, 45
li x20, 1 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 33
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x15, x18, -1877
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x16, (x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x13, x16, (x9)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 7(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2663208052841667642 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5026463585084026021 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f14, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 4(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x19, x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -6
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 52
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2588680886 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1247965802 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919066
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f20, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f14, f14, f17
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x16, (x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x18, x17
fmaxm.d f13, f13, f13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x20, x19
fli.d f13, 0.5
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 13(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 4(x11)
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x20
li x8, 2415919047
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x14, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x14, (x10)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 10(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x14, (x8)
c.nop
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
lui x19, 905216
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 3(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x16, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x16, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 3
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 40
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 35
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x19, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x20, (x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f19, f16, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919069
li x14, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x13, (x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 3(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x18, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x17, x19, x13
fminm.d f17, f19, f17
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x17, fflags, x0
fmaxm.s f17, f15, f18
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x19, x19, (x8)
c.nop
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, dyn
csrrs x19, fflags, x0
c.nop
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 2(x9)
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x13
lui x19, 49152
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x19, x16, x14
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 10(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 2(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 11
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x19, x19, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x20, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x19, 1267
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 0(x9)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 11(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 16
fmaxm.d f14, f15, f15
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x14, f19, f16
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -32
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
c.li x13, 17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x20, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x17, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x13, 63
li x15, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x15, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 4
feq.s x19, f16, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 16(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x13, x20, x16
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 16(x11)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 16(x10)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 8(x9)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
fleq.d x18, f18, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x19, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, 2
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 5(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
fminm.d f15, f19, f17
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x19, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x17, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 16
fminm.s f17, f18, f15
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x19
li x12, 2415919053
li x18, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x15, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x13, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x18, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x16, (x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x15, x13, (x10)
fmax.d f17, f19, f19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x16, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rtz
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 4(x9)
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 5
li x9, 2415919038
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x17, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 23
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x18, -1044
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 16(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x16, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, dyn
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x20, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x13, 327
li x8, 2415919035
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x14, (x8)
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 5(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x14, 21
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x14, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x13, -1
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x19, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x18, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x18, x18, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x15, x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x14, (x8)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f16, 1.0
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 28
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, rdn
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x16, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 26
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x20, x13, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -32
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x20, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x15, (x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x16, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, dyn
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x13, x17, (x9)
fli.d f20, 1.25
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rmm
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
max x18, x14, x19
fminm.s f16, f18, f18
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 0(x11)
li x10, 2415919066
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x20, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x13, x18, -1396
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x14, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x20
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x14, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x16, x13, (x11)
fadd.s f18, f20, f20, rdn
csrrs x17, fflags, x0
li x12, 2415919040
li x13, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x20, (x12)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
ctz x18, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x14, x17, 32
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 62
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 22
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rmm
csrrs x17, fflags, x0
li x12, 2415919062
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
min x15, x14, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x19, 2
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fmaxm.d f15, f13, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 11(x12)
csrrs x16, fflags, x0
fli.s f17, 0.5
csrrs x14, fflags, x0
li x12, 2415919047
li x17, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 26
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fmax.d f18, f15, f15
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 0(x8)
fmaxm.s f17, f18, f20
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rmm
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 23
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x14, x20
li x11, 2415919061
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x13, (x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x14, x19, 1152
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x20, x20, -94
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x19
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x19, x17
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 2(x8)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 8(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x14, x14, x16
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x13
csrrci x19, mscratch, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 14(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 3(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 14
fmaxm.s f19, f20, f17
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 5
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 9(x10)
li x8, 2415919033
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x13, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x15, x18, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, -11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x15
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 12(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x15, -980
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x19, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x13, x13, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x14
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 9(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2792798174 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1674930623 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2145673737 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x18, 1137
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x19, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x16, 965
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f14, f20, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x13, 1
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, dyn
csrrs x13, fflags, x0
fmax.d f17, f15, f15
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x14, x18, x19
fleq.s x14, f14, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x9)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 1(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x14
fence.i
fence or, ow
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x13
fmaxm.s f20, f18, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x13, x14, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
or x15, x17, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 54
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x20
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 13(x8)
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
fence r, io
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 1(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x18
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x18, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x14, x15
csrrwi x17, dscratch1, 12
fmaxm.d f16, f16, f16
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f20, f17, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x20, 1359
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x16
fmaxm.s f17, f13, f20
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4581364091169243343 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3984726340243494412 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -1 # SDModel boundary_value: integer boundary operand
and x15, x13, x14
c.ebreak
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x14, x14
c.li x19, -6
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x14
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x20, x15, 45
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x13, x19, -1896
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x14, (x8)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 16(x9)
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x13, x15, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x20, (x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 2(x8)
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f19, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x14, x19, 18
li x11, 2415919051
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x14, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 3
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x16, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x18, 936
fnmsub.s f19, f13, f13, f14, dyn
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x13
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x19, fflags, x0
li x10, 2415919063
li x18, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x16, (x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
fsgnj.s f19, f19, f19
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x14, x18, x14
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 6(x10)
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 2(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, -11
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 11(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x14, 8
c.nop
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, dyn
csrrs x14, fflags, x0
csrrci x19, dpc, 29
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x13, x17, 1900
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 0(x10)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 12(x8)
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 5(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f20, f18, f18, dyn
csrrs x20, fflags, x0
c.li x16, 12
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x20, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 45
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 29
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 21
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 8(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x13, 0x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -28
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 12(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x17, x16
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x9)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x10)
fmadd.d f20, f17, f16, f16, dyn
csrrs x20, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 1(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 15(x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 6(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x18, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 21
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x13, 1
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rne
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x19
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x20, 1007616
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 8(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x15, x20, -1174
fnmadd.d f14, f17, f15, f15, rdn
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x18, -1967
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
min x19, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x16, x14, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x14, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x20, x16, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fminm.s f15, f13, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 32
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x16, x19, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x13
fence.i
csrrsi x19, mtval2, 22
fence ow, r
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rup
csrrs x15, fflags, x0
li x12, 2415919035
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x17, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x13, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rmm
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x13, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x17, x18
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 12(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x13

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