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
li x13, 0x6f5098189d3f8098
li x14, 0xb14e6752fb6cab07
li x15, 0x69520ba9f97ebaac
li x16, 0xe52e1aa164b3959
li x17, 0xba39f2dbab104c4d
li x18, 0x3bf12abfd79c1031
li x19, 0x56f6abb5a56ea350
li x20, 0x87200c983573d110
li x8, 0x8d5674bb2fc058ed
fmv.d.x f13, x8
li x8, 0x17d2401cf8707e79
fmv.d.x f14, x8
li x8, 0xc3811cd520c925a2
fmv.d.x f15, x8
li x8, 0x95212693a64a8b77
fmv.d.x f16, x8
li x8, 0xe8c4b83d1a2ee0e9
fmv.d.x f17, x8
li x8, 0x9cff016913a0cd86
fmv.d.x f18, x8
li x8, 0x454c9bc088018213
fmv.d.x f19, x8
li x8, 0x21999aeba1e643f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf657cbe77460e52
sd x10, 0(x9)
li x10, 0x910e63a3b54b57e5
sd x10, 8(x9)
li x10, 0xf09ef32b9057bce9
sd x10, 16(x9)
li x10, 0xd0843ce1641538d0
sd x10, 24(x9)
li x10, 0xc3e52fd07630274d
sd x10, 32(x9)
li x10, 0x70d82502a4bf367a
sd x10, 40(x9)
li x10, 0xcf88dcac0e56039f
sd x10, 48(x9)
li x10, 0x6a90c90bebf56e73
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x17, (x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x16
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, -27
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x13
li x10, 2415919065
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x20, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
minu x20, x15, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -4
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x16, x15, (x12)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 2(x9)
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x15, 43
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -2
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 61
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x20, x17, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x13, x16, 145
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x13, x16
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 12(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x15, x16, -45
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x17, 57
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x13, x18, (x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
ctz x15, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x13, (x9)
c.ebreak
li x12, 2415919037
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x15, (x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 4(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x14, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binv x15, x18, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rtz
csrrs x17, fflags, x0
li x9, 2415919069
li x16, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x15, (x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f13, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f17, f19, f19, f18, dyn
csrrs x15, fflags, x0
li x9, 2415919064
li x16, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x19, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x16, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8557308706919338939 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6071409425070964833 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 26
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x16, x15, x18
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 4(x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x18, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, 6
li x15, 0 # SDModel boundary_value: integer boundary operand
bext x19, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f13, f20, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f18, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x17, (x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, -32
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 5(x8)
csrrs x17, fflags, x0
fmin.d f20, f17, f17
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 9(x10)
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 58
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x18, x19, x16
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 2(x10)
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x19, x15, 42
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919070
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x18, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x18, (x10)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x17, -1163
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x18, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x13
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 9(x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x14, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rtz
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x13, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 1(x12)
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x19
fltq.s x19, f17, f19
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x13, x16, 57
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x20, x16
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 3(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.s f14, f16, f16
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x15, (x9)
fence.i
fmaxm.s f19, f20, f18
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
binv x17, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x17, x17
fence.tso
fleq.s x20, f19, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 15
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x19, x18, -1103
li x10, 2415919046
li x17, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x15, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 10
fleq.s x17, f18, f16
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x18, x16
li x11, 2415919070
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x16, (x11)
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 3(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x13, (x8)
c.ebreak
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x20, x20
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x19, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x13, x14, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x16
fence ir, rw
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x13, (x10)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x15, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x18
fltq.s x20, f20, f20
csrrs x18, fflags, x0
c.nop
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rup
csrrs x20, fflags, x0
c.ebreak
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x14, 969
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 2(x11)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1656014698 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x16, x14
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 5(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x17, -814
fsub.d f17, f14, f14, dyn
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x14, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x15, (x10)
fmsub.d f15, f18, f18, f16, rmm
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x12)
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x13, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x14, 20
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 7(x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f17, f16, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x17, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x15, x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x16, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x20
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 13(x12)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 2(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x16
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x15, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x18, x17, (x10)
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 40
fli.s f18, 0x1.0p-8
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f13, f14, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f19, f20, f14
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
add x14, x19, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x17, fflags, x0
fminm.s f14, f14, f16
csrrs x20, fflags, x0
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x15, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x13
fence.tso
fmaxm.s f19, f17, f14
csrrs x17, fflags, x0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 16(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x16, (x10)
fmaxm.d f17, f15, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x17, x19
li x8, 2415919052
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x19, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x20
fnmsub.s f15, f17, f18, f18, rmm
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x13, (x10)
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
orc.b x20, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x15
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f18, 0.4375
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x19, x17, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x14, x19, 23
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
li x9, 2415919067
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x20, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x18, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x20, x18, 41
fence io, ior
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1566427641 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 12
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 34
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x13, x20, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x17, x19, x20
fltq.d x20, f13, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f16, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x11, 2415919047
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x15, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
fmaxm.d f20, f17, f16
csrrs x18, fflags, x0
csrrsi x20, fflags, 10
li x14, 128
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x13, fcsr, x14
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1749943451 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1931455201 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x13, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x13, (x8)
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, dyn
csrrs x16, fflags, x0
fence.i
fleq.s x16, f14, f13
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 1(x11)
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x14, x14, x20
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 5(x10)
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f18, 1.25
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rdn
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rdn
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x13, (x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -2
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x16, -1901
fence irw, ow
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x15, 703
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 998
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 46
c.nop
li x12, 2415919070
li x20, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x14, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x14, (x9)
fence.tso
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 15(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 1(x8)
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x19, 1443
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x17, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x14, x20
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 4(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x20, x15, 29
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x16, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f15, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -1806
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x18, x13, 149
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x17, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x13, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x15
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x14, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x18, x16, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rdn
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slt x17, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 9(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence ior, o
fence orw, i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x13, x16, 53
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x19, x15, -1487
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x14, x16, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x13, f17, f19
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x18, x13, 1551
li x13, 1 # SDModel boundary_value: integer boundary operand
min x16, x13, x20
fleq.d x17, f14, f18
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 420
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 10
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x15, fflags, x0
fence.i
li x11, 2415919034
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x19, (x11)
flt.s x15, f13, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 14(x10)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 13(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x13, x16, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rdn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x13, 745
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x19, f15, f15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f13, 0x1.0p-16
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x15, 40
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 30
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x15, x13, x19
fleq.d x20, f15, f14
csrrs x16, fflags, x0
fleq.d x20, f13, f16
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 327221017 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x20, x15
li x12, 2415919055
li x19, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x19, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x15, 1270
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slt x14, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919053
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x14, (x8)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 2(x9)
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 1(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
binvi x18, x15, 44
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x17, 354
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x18, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x16, x16
fnmadd.s f14, f17, f16, f16, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x16
li x20, 2902777083059517955
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch0, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919040
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x13, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x15, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x18, -1908
li x18, 0 # SDModel boundary_value: integer boundary operand
add x20, x18, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x14, (x10)
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x15, 1692
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 32
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add x19, x18, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x17, x16
c.lui x20, 0xffff1
li x10, 2415919071
li x17, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x17, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f15, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x17, x16, x13
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fltq.d x17, f13, f20
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x20, x19, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, rne
csrrs x16, fflags, x0
fmin.s f16, f17, f17
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f20, f19, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x14, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x20, x15, x15
fminm.s f17, f15, f18
csrrs x18, fflags, x0
fmsub.d f14, f16, f19, f19, rtz
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x14
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 8(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x17, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x14, rmm
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x15
li x12, 2415919063
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x17, (x12)
fence.i
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -1
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x19
fence.tso
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x14
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 10(x9)
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x19, x20, 1787
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x19, x17, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x18, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x20, f14, f14
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x19, x15
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add x16, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x20
fleq.s x19, f14, f20
csrrs x19, fflags, x0
c.lui x16, 0xfffe5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f13, f20, f20
csrrs x13, fflags, x0
fminm.s f19, f17, f19
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x16, x17, -635
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1063
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x13, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
fminm.s f14, f15, f14
csrrs x16, fflags, x0
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x15, x15, 30
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 31
fltq.d x18, f19, f15
csrrs x13, fflags, x0
fli.s f18, 32768.0
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bclr x16, x20, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 0(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x18, x20, (x10)
lui x13, 1003520
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 9(x9)
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 19
li x19, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 9(x12)
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x15, x13, -147
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f14, 0x1.0p-7
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f15, f14, f16, f16, dyn
csrrs x13, fflags, x0
csrrwi x14, dscratch1, 22
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x17, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 0(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rdn
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fmax.d f20, f13, f13
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 45
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x14, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1697397953 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1439432599 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x15, dscratch1, 31
li x13, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 13(x10)
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x18, x13, 38
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 59
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x15, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 3(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x17, x19, x13
fence.tso
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 15
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x16
fsub.s f19, f15, f15, dyn
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x18, x18, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, dyn
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 12(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x18, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x15, x18
fminm.d f16, f17, f13
csrrs x14, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 5(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
add x14, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 0(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x13, x19, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x13, x20, (x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x19, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x15, x20, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -820
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7690574262771245501 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 528603733465494732 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f19, f16, f19
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x16, 6
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x19, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x18, 21
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x17
fmaxm.d f13, f19, f20
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, rdn
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 9(x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x14
fli.d f13, 1.25
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 53
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, dyn
csrrs x18, fflags, x0
fence.i
fli.s f14, min
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 10(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x14, fflags, x0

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