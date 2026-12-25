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
li x13, 0x64f0d68bebfeb3ff
li x14, 0x9f503796b4650d2b
li x15, 0xa847c7ee17a5a952
li x16, 0x9d49369359d3e048
li x17, 0xb920879cb262a379
li x18, 0xbbdd26b3a203c97d
li x19, 0xb86e121e035b2f3c
li x20, 0x304571988c6a6364
li x8, 0xe7cc6aa1788804
fmv.d.x f13, x8
li x8, 0xe06fdbf60171baa
fmv.d.x f14, x8
li x8, 0x6fe02246ab9131b4
fmv.d.x f15, x8
li x8, 0xc90a52d70a72e9bf
fmv.d.x f16, x8
li x8, 0xc043f2d20684bf8d
fmv.d.x f17, x8
li x8, 0xc1bcdfd4ec0738cd
fmv.d.x f18, x8
li x8, 0xf78f93523e78cc68
fmv.d.x f19, x8
li x8, 0xc0279848b6eb63c2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd1cb1cc2ee8aa441
sd x10, 0(x9)
li x10, 0xfe16bb21cde09027
sd x10, 8(x9)
li x10, 0xa39a38692d35685a
sd x10, 16(x9)
li x10, 0x134eb32a8d0c0ff7
sd x10, 24(x9)
li x10, 0x70b665c38aca7e99
sd x10, 32(x9)
li x10, 0xa0db1496968c8e0d
sd x10, 40(x9)
li x10, 0x136714e3f994ec15
sd x10, 48(x9)
li x10, 0xaa9176ecd729d0d5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, -30
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x15
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 2(x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binv x17, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x19, x17, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x18, x13
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 6(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x20, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x17, x15, (x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x20
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x15, 531
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 7
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x19, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x15, x19, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 9(x12)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x14, 7
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x15, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x19, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x20, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f13, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x20, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x17, 774
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x20, x18
csrrsi x13, mtval2, 19
fleq.d x16, f13, f17
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x13, x14, (x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x18, x20
fence.tso
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 3(x10)
li x10, 2415919038
li x14, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x15, (x10)
fdiv.d f20, f19, f19, rtz
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -607
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x17, x18, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x18, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
fnmsub.d f17, f14, f17, f17, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x17, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, rmm
csrrs x19, fflags, x0
fmul.s f19, f13, f13, rmm
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 38
li x16, 0 # SDModel boundary_value: integer boundary operand
or x17, x16, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x18, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x14, x19, 19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2942641315 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5557870452776113930 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4077822176487685239 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x9)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bset x20, x16, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 12
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 32
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x18, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919064
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x13, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x18, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rne
csrrs x18, fflags, x0
fli.d f17, 0x1.0p-16
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x15
fmsub.d f20, f13, f13, f15, rne
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x13, 41
fence.i
li x10, 2415919047
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x17, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x16, x13, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x13, x19
fli.s f17, 0x1.0p-16
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x20, x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 7(x11)
fmaxm.s f16, f20, f20
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f19, f17, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f14, f19, f18, f18, dyn
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x15, x19, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x15, (x8)
fltq.s x14, f19, f16
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rdn
csrrs x20, fflags, x0
fmadd.s f19, f16, f18, f18, rup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2998506287 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1373144065 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f14, f19, f19, f14, rmm
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x14, x17
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 5(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x14, x18, -1249
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x20, 382
c.nop
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x15, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
binv x20, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x14, (x11)
li x8, 2415919040
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x18, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x15, f19, f16
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x18, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x16, 1415
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 631
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x16, x14
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 15(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x18, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x18, (x8)
c.lui x14, 0x1a
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x15
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x20
fltq.s x19, f20, f17
csrrs x19, fflags, x0
c.nop
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 15(x12)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 11(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f14, 0x1.0p-15
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
li x14, -434673158991639902
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x15, x15, x15
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x14, 223
c.ebreak
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x14, x16, 33
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x20, -1325
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x19, x13, x20
fleq.s x13, f15, f14
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x20, f16, f16
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmin.s f20, f15, f15
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 8(sp)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x15, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x20, 1714
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x16, x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x15, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x17, 57
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x19
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 9(x12)
c.nop
li x15, 0 # SDModel boundary_value: integer boundary operand
clz x14, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x13, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x18, x14, 522
fsgnjn.d f15, f13, f13
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f20, f16, f16, rne
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x18, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x15
fmul.d f13, f15, f15, dyn
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rtz
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x14, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x18, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -1
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x15, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x19, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x16
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x20, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -22
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x15, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slli x14, x13, 1
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 16(x12)
li x12, 2415919048
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x16, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x13, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x20, x16, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 6437515076019501205 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -640455258083115511 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -1427
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 7(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x15, x19, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x20, (x9)
fmaxm.s f19, f15, f14
csrrs x17, fflags, x0
fleq.d x14, f17, f14
csrrs x16, fflags, x0
fnmsub.d f15, f14, f14, f17, rdn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x19, 29
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x20, (x10)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 11(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x19, x17, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x18, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x13, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 24
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 9(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x19, dpc, 27
fadd.d f18, f17, f17, dyn
csrrs x15, fflags, x0
fnmadd.s f13, f20, f20, f13, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
cpopw x13, x18
fence.tso
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 1(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 4(x11)
csrrs x17, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add x14, x18, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x16, -1425
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f14, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x13, 813
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x16
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 5(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x18, (x10)
fence w, ow
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x13, x14, x19
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 6(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, rne
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x14, x14
fltq.s x14, f18, f14
csrrs x15, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 10(x12)
csrrs x20, fflags, x0
fmaxm.s f20, f18, f17
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, -6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x13, x17
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x19, x14, 412
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x14, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x13, x18, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 5(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
c.ebreak
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 2
fmadd.s f15, f16, f16, f15, rup
csrrs x13, fflags, x0
fltq.s x17, f18, f14
csrrs x18, fflags, x0
fence.tso
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f20, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x13, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x19, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x17, x20
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 12
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x13, 18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x17, x20, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 16(x10)
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 13(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rmm
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x19, x16
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, dyn
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 15(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, dyn
csrrs x18, fflags, x0
c.ebreak
fmaxm.d f15, f18, f19
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x15, x18, (x10)
flt.d x14, f16, f16
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x14, fflags, x0
c.li x14, -28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrsi x19, fcsr, 30
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x15
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 7(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmin.s f14, f19, f19
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x16, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x20, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x20, fflags, x0
csrrwi x19, dpc, 13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x16, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x13
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x15
fminm.d f16, f15, f19
csrrs x19, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x18, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x10)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x15, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 13(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 9(x12)
csrrci x15, mscratch, 13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x14, x14, (x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 12
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x16, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rup
csrrs x15, fflags, x0
fleq.d x17, f13, f20
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 62
fnmsub.s f16, f13, f19, f19, dyn
csrrs x18, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 1(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f14, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x18, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x17
fleq.s x14, f20, f19
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rtz
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x14, 20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rtz
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 16
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 2(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 56
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 4
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x16, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 3
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x14, x19, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x16, (x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, -32
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x15, x13
fmaxm.s f20, f13, f13
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 50
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 28
fnmadd.d f17, f14, f17, f17, rtz
csrrs x18, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 10(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x15, x19, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x15, 0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x17, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x16, 15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x19, 84
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x19, x16, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x15, x15, -87
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 13(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 62
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x15, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x20, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x15, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x15, (x10)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x15, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rtz
csrrs x19, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 10(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x19, x17
fltq.s x18, f14, f16
csrrs x13, fflags, x0
c.nop
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x18, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x16, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x19, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x19, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
fnmadd.d f15, f17, f17, f19, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 275079765 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3910684180 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x17
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x20, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x16, x19
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 2(x9)
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x13, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x13, x20, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x17
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 21
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x15, 1724
fmaxm.d f14, f16, f18
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 4
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 5(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x13, (x9)
feq.s x13, f17, f17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f15, f15, f13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bset x19, x18, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x11)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x18, x20, -1268
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x19, x17, 36
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 23
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f18, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x15, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x20, x18, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fltq.d x16, f15, f14
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x19, (x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x19, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x18, x19
c.li x16, 19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x18, x18
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 5(x12)
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
fence iorw, io
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x17, -789
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 31
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x18, -1691
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x20, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x16, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f17, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rtz
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x17, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 5(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rtz
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x15, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x14, -3
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x14, x19, 10
li x9, 2415919033
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x14, (x9)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x19, 26
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rne
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 7911716799097593462 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
min x18, x20, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x17, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 26
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 46
fltq.d x16, f20, f20
csrrs x17, fflags, x0
csrrci x19, time, 27
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x13, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x17, x14, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0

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