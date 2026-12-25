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
li x13, 0x29087bca37ad342c
li x14, 0x191fc99855438105
li x15, 0x962a415f61c481a9
li x16, 0xb659d14c19e83de2
li x17, 0x25c53284a0a9b4d9
li x18, 0x42662f21b915a901
li x19, 0x26280ae60eef8655
li x20, 0xc2cdf7e534a3c2a8
li x8, 0xeb0475c29fc4cc63
fmv.d.x f13, x8
li x8, 0xec21423e8db8b03c
fmv.d.x f14, x8
li x8, 0x39093565092340c0
fmv.d.x f15, x8
li x8, 0x731baca1b415ef0d
fmv.d.x f16, x8
li x8, 0x414041211f7f5103
fmv.d.x f17, x8
li x8, 0xbd322dcd439a14e5
fmv.d.x f18, x8
li x8, 0xcb77ce15bce8f230
fmv.d.x f19, x8
li x8, 0x1efd45613c988fca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x84546c9b275d56ff
sd x10, 0(x9)
li x10, 0x101c60fc03fac9d5
sd x10, 8(x9)
li x10, 0x1efbefef9bbeb680
sd x10, 16(x9)
li x10, 0x5383cb7979a68723
sd x10, 24(x9)
li x10, 0x83cd385ea0bc94ca
sd x10, 32(x9)
li x10, 0xf2653e1513cefa3b
sd x10, 40(x9)
li x10, 0x88289a5e5e14e13b
sd x10, 48(x9)
li x10, 0xcea829feca44f6d9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x15
fminm.s f20, f15, f16
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x18, x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x20, x14, 58
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x14, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x16, 59
fence ow, ior
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, dyn
csrrs x15, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 12(x11)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x10)
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x20, x20, 62
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 97
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x17, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x18, x13, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x16, -98
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x15, x13, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 4
fli.d f14, 0.5
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bseti x20, x18, 47
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x19, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x18, x15, 5
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x20
fence.i
fmaxm.d f13, f17, f14
csrrs x19, fflags, x0
fence.tso
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x14, x17, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 45
li x19, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x19, 1201
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x15, f13, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 4247581836761281935
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch1, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
min x13, x17, x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 24
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x20, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x19, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f19, nan
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 9(x10)
csrrs x14, fflags, x0
fleq.s x13, f14, f20
csrrs x19, fflags, x0
li x12, 2415919055
li x14, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x13, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binv x20, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x18, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x18, f18, f18
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x16
li x11, 2415919040
li x15, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x19, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x16, rup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3983133373 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x14, 288
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x19, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 0(x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -30
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x16, (x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x18
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 13(x12)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 9(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctz x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x18, fflags, x0
csrrci x14, instret, 7
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x17, x19, 1441
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f13, f15, f15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1155892665576728567 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 246511022146668084 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x19, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 4(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x17, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x16, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x16, x16, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x20, x20
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x20, x14
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 10(x9)
csrrsi x14, cycle, 25
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f13, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3443521631 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x18, -8
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x16, x16, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f13, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
min x18, x13, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x20, (x12)
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x18, (x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x15, x13, -703
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x13
c.nop
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x13, x15
li x9, 2415919067
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x14, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x20, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x16, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x14, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x20, x14, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x16, -2
li x16, 0 # SDModel boundary_value: integer boundary operand
or x13, x16, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x19
fli.d f15, inf
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rdn
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x20, (x9)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x19
fleq.s x18, f14, f17
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x18, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x19, x16, x14
fnmsub.s f13, f14, f14, f20, rup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3255508842 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1498050265 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x20
fleq.d x17, f14, f17
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, dyn
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x17, 23
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x16, x15, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 27
li x10, 2415919058
li x16, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x19, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x15
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 8(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sll x14, x20, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x19, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x15, x20, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x14, x15
fleq.d x13, f20, f16
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 47
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x16
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 10(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x20, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x18, x19
flt.d x17, f14, f14
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 23
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x16, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -23
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 13(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence irw, or
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x15, x15
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 5(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, -28
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x13, x14, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x15, x13, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fleq.s x19, f18, f15
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x17
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 9(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
max x20, x20, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 15
li x12, 2415919058
li x17, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x16, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x17
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x20, x15
li x11, 2415919042
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x14, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, dyn
csrrs x20, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 9(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x20, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 1484
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f19, f20, f20
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x18, f15, f13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x19, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 6
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 62
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x13, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x13, x20
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 23
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -20
fmsub.s f13, f18, f13, f13, dyn
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x15, -69
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 64453776 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4128038694 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x20, x18
fmaxm.d f15, f16, f18
csrrs x15, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 5(x11)
fmin.d f14, f18, f18
csrrs x13, fflags, x0
csrrci x13, frm, 9
li x8, 2415919070
li x14, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x20, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x17
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919041
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x18, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x20, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x17
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 11(x12)
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x18, 40
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -1566
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x16, f13, f15
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x18, 797
fltq.s x13, f16, f19
csrrs x13, fflags, x0
feq.s x15, f17, f17
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x15, 6
li x19, -1 # SDModel boundary_value: integer boundary operand
binv x19, x19, x19
csrrwi x16, mtval2, 25
fmadd.s f17, f17, f17, f19, dyn
csrrs x17, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 13(x10)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x20, f13, f13
csrrs x20, fflags, x0
li x12, 2415919052
li x17, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x13, (x12)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f18, f16, f16
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x14, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 16
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x18, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bext x17, x15, x14
flt.s x20, f13, f13
csrrs x17, fflags, x0
fli.d f17, 32768.0
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x14, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x17, x20
fence.tso
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x15, x18, (x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x20, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x20, x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x14, x17
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x17
fminm.s f13, f18, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x16, (x8)
fli.s f19, 0.375
csrrs x15, fflags, x0
fence.i
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 37
li x8, 2415919052
li x14, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x17, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x19, x14, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x13, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
max x14, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 77219827 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 9
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, dyn
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x17, fflags, x0
flt.s x17, f16, f16
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 22
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x14
fence.tso
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f14, f13, f15
csrrs x17, fflags, x0
fli.s f16, 0.375
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x15, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x17, 17
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 8(x10)
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x14, x19, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x15, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 13(x8)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 1(x9)
fminm.d f18, f17, f15
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rdn
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x18, x20, 462
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x14, 12
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x15, (x12)
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 2(x12)
fminm.s f17, f13, f14
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x20, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x18, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f20, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x16, 651264
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x17, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
slli x20, x14, 42
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x17, x19, 19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x14, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -324
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x18, (x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 27
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x18, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x13
fmax.s f15, f18, f18
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 15(x12)
fminm.s f18, f19, f20
csrrs x14, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x18, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x20, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x14, 16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x13, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919046
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x16, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, rtz
csrrs x17, fflags, x0
fli.d f20, 65536.0
csrrs x18, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 3(x12)
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x20, x20, -685
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 16(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x16, f20, f20
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x16, x13, x18
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x19, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
addi x16, x15, 302
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x16, x15, 2
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 4(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x19, x14, (x11)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 5(x11)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x15, x20, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x13, 890
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x18, x17, x18
li x9, 2415919051
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x19, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x16, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919038
li x18, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x16, (x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x17, -672
fli.d f17, 0x1.0p-4
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 1(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, 1915
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x20, 6
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x14
fleq.s x17, f14, f13
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f16, f20, f20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 5193359724239804676 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 839423084932369904 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 63
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x17, x15, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f14, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x19, x16, 1744
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x14, (x8)
fmin.s f17, f17, f17
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x16, x14
c.nop
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bset x16, x19, x14
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 6(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x15, -808
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, dyn
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x20, 1866
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 13(x11)
fltq.d x16, f18, f17
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 29
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, rne
csrrs x14, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2415919055
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x13, (x8)
li x12, 2415919045
li x18, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x14, (x12)
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 12
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 9(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x19
c.li x18, -27
li x13, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f13, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f14, 0x1.0p-7
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x16, x16, x18
fle.d x17, f20, f20
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x13, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x20, 434
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x13, fflags, x0
li x11, 2415919052
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x17, (x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x9, 2415919068
li x14, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x20, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x20, -2002
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x16, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x13, x20
lui x15, 737280
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x18, 9
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x13, x16, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x13, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x15, x14
fleq.s x13, f14, f15
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x15, x13, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x16, x16, -1419
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x18, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 26
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 15(x8)
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x14, x13, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x13, x19, 1866
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 6316396052160093144 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
max x14, x14, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f14, f17, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 38
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x18, -1953
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x20, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x17, x17
fnmsub.s f20, f17, f17, f19, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x18, -1797
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 4(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x17, x15, 62
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, dyn
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x14, -1302
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x19
fmaxm.d f19, f18, f14
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x20, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x19, x20
fmaxm.d f13, f19, f18
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 28
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 6(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x20, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f13, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrwi x13, dscratch0, 1
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x13, (x12)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 5(x11)
csrrs x15, fflags, x0
flt.s x20, f13, f13
csrrs x16, fflags, x0
fli.d f13, 0x1.0p-7
csrrs x20, fflags, x0
fli.s f15, 8.0
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 8(x9)
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x20, x15, x15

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