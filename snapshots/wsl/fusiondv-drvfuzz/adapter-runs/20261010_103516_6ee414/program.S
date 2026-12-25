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
li x13, 0x33091773d2cc4d5f
li x14, 0x4cbc085d59c81489
li x15, 0x6136d072d7ce0366
li x16, 0x9dd90ff86dc3dc03
li x17, 0x320d99d15e608d51
li x18, 0x5cfaf011ab54ddba
li x19, 0x38e7f52575d76d5
li x20, 0x1e0bbb23bd61a664
li x8, 0xf2e87eec55c56829
fmv.d.x f13, x8
li x8, 0xb94e718171486c71
fmv.d.x f14, x8
li x8, 0x6c35b4b68619793e
fmv.d.x f15, x8
li x8, 0xeb2f8abb770a4991
fmv.d.x f16, x8
li x8, 0x54f612652098d249
fmv.d.x f17, x8
li x8, 0x37cc4333ea65ed25
fmv.d.x f18, x8
li x8, 0xcacc8e79621b2fc5
fmv.d.x f19, x8
li x8, 0x5096bd33fadc0884
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb011d2eda4fcbc99
sd x10, 0(x9)
li x10, 0x1387a179e9796c96
sd x10, 8(x9)
li x10, 0xb1489db3f076bcd1
sd x10, 16(x9)
li x10, 0xc534d41384ef7ff0
sd x10, 24(x9)
li x10, 0xd1af76eeb8a86340
sd x10, 32(x9)
li x10, 0xec68d2f58227b60c
sd x10, 40(x9)
li x10, 0x8383499414486275
sd x10, 48(x9)
li x10, 0xf5fccbfeed4ac22a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x19, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x14, -8790477072360217788
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x17, dpc, x14
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 4(sp)
c.nop
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rmm
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x19
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 2(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x16, x14, (x11)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 6(x11)
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 3(x10)
fmaxm.d f19, f14, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f18, f14, f14
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x14, x20, (x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 2(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x17, 560
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x17, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x16, x15, (x8)
li x8, 2415919043
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x17, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x17, 6
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 2
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x18, (x8)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 8(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x18, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 4(x10)
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x16, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x20
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x18, -70
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 4
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x15, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x16, x18
li x9, 2415919037
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x14, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x17, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x14, 21
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x20, 38
fmaxm.s f17, f14, f18
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x16
li x8, 2415919056
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x17, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f13, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 45
fence.i
fltq.d x17, f18, f20
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f18, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x16, 3
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x19, (x10)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919040
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x16, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x18, x18, x16
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 12(x11)
csrrs x14, fflags, x0
fmadd.d f20, f18, f18, f13, rne
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x15, x15, -771
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x17, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
and x15, x14, x13
li x11, 2415919072
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x14, (x11)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 16(x11)
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rup
csrrs x20, fflags, x0
fadd.d f13, f18, f18, rne
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -156
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x20, x20, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 49
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x16, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 45
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 13(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 62
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x18, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919059
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x20, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
ori x18, x13, -493
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 11(x9)
csrrsi x19, dscratch0, 27
li x12, 2415919040
li x17, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x18, (x12)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 15(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
or x17, x17, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x19, (x8)
c.li x14, -29
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1799398654653411355 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1087293797927220879 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, -8
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x20, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x17, x17
c.li x16, -7
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f14, f16, f19
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x17
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 13(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f15, 1.5
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x20, x20, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x14, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919068
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x13, (x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x14
fli.s f17, 2.5
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x16, 1949
fltq.s x18, f19, f15
csrrs x20, fflags, x0
fleq.d x16, f19, f20
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x19, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f17, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x20, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
add x16, x19, x14
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x15, x13, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x16, x18
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 2(x9)
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x13, -1603
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x13, (x9)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 9(x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x16, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x15, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 63
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x14, x20, -723
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x17, f16, f15
csrrs x19, fflags, x0
fminm.s f18, f13, f16
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 11(x10)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x14, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x19, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x15, 14
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x17, x14, (x8)
fence.i
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
addw x19, x20, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, dyn
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x15
fmaxm.s f13, f14, f18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 6(x10)
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x19, (x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x15, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x15, (x11)
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 10(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x17, x18, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x13, rne
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x14, 50
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 14(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x18, x20, 33
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x14, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x19, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x19, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x14
li x11, 2415919040
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x16, (x11)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x18
fence.i
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 2(x12)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fminm.d f20, f17, f20
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x17, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x16, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x15, 1330
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x16, 57
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x14, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x17, x19, (x8)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 1(x10)
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rdn
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, 18
fltq.d x14, f16, f17
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 59
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 4(x11)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x13, x18, 1860
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f14, f15, f19, f19, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 11
fnmadd.s f17, f18, f18, f20, rne
csrrs x20, fflags, x0
lui x18, 888832
li x17, 1 # SDModel boundary_value: integer boundary operand
add x15, x17, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
and x18, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x20
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f20, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x17, -1499
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rne
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x16, (x11)
c.ebreak
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -24
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x15, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f14, f13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x14, 48
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x16, x15, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 29
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x17, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x15, x18, 6
li x20, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x17, x14, (x12)
lui x14, 577536
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x18, 229
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x15, x18, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x20, x18, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x15
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
c.lui x19, 0x1b
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x16, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x17, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 497705877 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 857914304 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x18, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x18
fminm.d f13, f14, f16
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f13, f15, f13
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bext x20, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 7(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x14, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f18, f20, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bext x17, x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 10
fminm.d f13, f15, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f13, f13, f20
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 11(x10)
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add x17, x17, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x13, f13, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, -30
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x18, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x13, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 42
li x8, 2415919051
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x13, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x17, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 5
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 29
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x17, (x9)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x8)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x19, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x20, x19
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x19
fmul.s f18, f14, f14, rup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x20, x15
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 6(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x19, x16, 1006
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x16, x15, x13
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x16, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x16, x15, 48
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, dyn
csrrs x19, fflags, x0
c.nop
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x14
c.lui x16, 0xfffea
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x17, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x19, (x11)
fleq.d x13, f15, f13
csrrs x15, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x18, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x19, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x13, 53
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x16, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x15, x17, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x15, x18, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, rtz
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x18, x18, x18
fleq.d x18, f16, f18
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 42
c.ebreak
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x14, x20, 18
li x13, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3544425463 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2086696464 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x19, 294912
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x18, fflags, x0
fleq.s x15, f16, f14
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x20, x15, x17
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x13
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x17, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 32
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x17, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x14, x17
fli.s f18, 0.625
csrrs x20, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
maxu x20, x18, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x15, x16
fmin.d f14, f17, f17
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x14, -192
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
fltq.s x20, f14, f17
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 2(x10)
fence o, orw
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x14, -1286
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 2(x11)
fmin.d f16, f14, f14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, 17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f13, f13, f13
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x19, x20, x20
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 9
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 57
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x15
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 5(x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
addi x18, x18, -233
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f17, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x20, x18, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x13
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 8(x8)
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, -8
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 22
fmax.s f19, f16, f16
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x14, -1564
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 10(x10)
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x15, (x9)
fence.tso
li x15, -1 # SDModel boundary_value: integer boundary operand
add x18, x15, x13
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 8(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x15, -49
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x13, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
cpop x19, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 10
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x14, x19, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, 4
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 5(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x19, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x16, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
lui x17, 270336
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x19, x18, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x13, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x15, fflags, x0
flt.s x17, f13, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x14, x15
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 11(x11)
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x20, x16, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence iow, o
li x13, 0 # SDModel boundary_value: integer boundary operand
and x20, x13, x18
flt.d x17, f20, f20
csrrs x14, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
add x14, x18, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x13, x17, (x10)
fltq.d x16, f19, f14
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x15
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 26
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1125561787645090155 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1517695049527076901 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 10(x11)
fence.i
li x15, 52
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x20, fcsr, x15
fltq.s x13, f20, f20
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f18, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x14, x20, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x14
csrrsi x15, dscratch1, 12
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f18, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f15, f16, f20
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x20, (x11)
fnmsub.d f13, f15, f15, f20, rne
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x18, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rdn
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
minu x14, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x14, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x18, x15, 1085
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
fmaxm.d f17, f15, f19
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 29
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 54
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x16
fltq.d x19, f16, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x13
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x19, f14, f14
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 2(x11)
csrrs x16, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x15, x15
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 10(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x15, -1865
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x19, x18, x20
c.nop
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x17, x20, x13
fmsub.s f15, f14, f16, f16, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x19, 193
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, rdn
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x17, x15, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 27
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 4168299478870444933
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch1, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x20, 1643
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f14, f15, f15
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x16, x19, x13
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x15, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x18, 26
fli.s f15, 0x1.0p-4
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x18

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