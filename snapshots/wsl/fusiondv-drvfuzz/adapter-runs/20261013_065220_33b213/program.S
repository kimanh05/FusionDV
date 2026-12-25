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
li x13, 0x1305763f64079837
li x14, 0x7659cac885555538
li x15, 0x9b3ad21ffbc14e55
li x16, 0xd7b1d2086f716524
li x17, 0x93e379966f3e117b
li x18, 0x23d6e139cf61293c
li x19, 0x42ef7854ff99a988
li x20, 0xfce926171c4b34c0
li x8, 0x8e49924c125bc207
fmv.d.x f13, x8
li x8, 0x20b941565b5f5546
fmv.d.x f14, x8
li x8, 0xf67b6533b5fa6e4a
fmv.d.x f15, x8
li x8, 0xdcab66b4a79ce64d
fmv.d.x f16, x8
li x8, 0x4a9334eae162d893
fmv.d.x f17, x8
li x8, 0x33db387e3dc4073d
fmv.d.x f18, x8
li x8, 0xb71576c1dc8c5f62
fmv.d.x f19, x8
li x8, 0x5efa135217af72c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9401a2158887d359
sd x10, 0(x9)
li x10, 0x1be27a8c7e1f0c01
sd x10, 8(x9)
li x10, 0xb07011ff91b4985f
sd x10, 16(x9)
li x10, 0x62f2019c529ce1f5
sd x10, 24(x9)
li x10, 0x3a54f131a791f05d
sd x10, 32(x9)
li x10, 0x6d1f33c4ef2264f3
sd x10, 40(x9)
li x10, 0x88b905932105a793
sd x10, 48(x9)
li x10, 0xe3b076b0fa9837ec
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919066
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x18, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8153482128391066228 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -62438895018191460 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, dyn
csrrs x18, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 2(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x13, (x8)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 10(x12)
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f13, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 34
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 7(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x19
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 14(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 5
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
or x19, x17, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919052
li x13, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x18, (x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x16
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x16, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 22
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x18, x18
fence.tso
c.lui x15, 0xffffe
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 3
fli.s f14, 3.0
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
and x15, x16, x20
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x17, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 15(x12)
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sub x14, x14, x15
fmaxm.s f13, f19, f18
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -184
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x20, x18, 29
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x18, x15, 781
fmin.d f19, f17, f17
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
min x15, x20, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x17, x15, 1541
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775795
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, mcause, x16
c.lui x15, 0x1b
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 1(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x16, -1010
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x19, -17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x18, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f19, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x19, 24
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x15, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x16
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rtz
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x16, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x16, (x12)
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, dyn
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x19, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x14, 8
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 13(x8)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 8(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 7(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x19, 15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x15, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x13
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x11)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 7(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x17, (x9)
fle.s x18, f14, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f19, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x20, x19, -341
li x17, 1074346432
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, dcsr, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 57
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rne
csrrs x20, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 53
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x19, f19, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4186687825 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2930355958 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x16
fsgnj.d f18, f14, f14
csrrs x14, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f17, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 8(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 9(x8)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 9(x8)
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bclr x19, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, dyn
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 0(x9)
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x13, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x19, x16, (x10)
fence.tso
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x16
fmadd.d f15, f16, f16, f18, dyn
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x14, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x20, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x19, 45
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f16, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, dyn
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x13, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x17, x13, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x18, f20, f18
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x13, x19, 4
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x17, x18
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 1(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x20
fminm.d f17, f17, f15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 7(x12)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 9(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x13, -21
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x16, x16, 2037
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x14, (x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 7
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x14
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x14, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x13, x17, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x20
fltq.d x13, f16, f17
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x13, x18, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x15, x18, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x18, (x12)
fminm.s f20, f19, f14
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x17, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x15, x17, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, rdn
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
binv x16, x16, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x17, x20, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f15, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x20, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x14, x18, -444
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x19, x14
fence.i
fminm.d f16, f19, f17
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 56
fsgnjn.d f14, f20, f20
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x20, 56
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x20, x18, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 60
fleq.d x19, f18, f16
csrrs x15, fflags, x0
csrrwi x17, mtval2, 28
li x18, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x14, x13, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x15, fflags, x0
fli.s f20, 0.875
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x15, x13
li x8, 2415919048
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x13, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x14, -705
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x20, f15, f14
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 12
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x17
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x13, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 1
li x11, 2415919071
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x16, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x18, 10
fmsub.s f17, f19, f20, f20, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x18, x16, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, rdn
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -893
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
add x19, x14, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919049
li x20, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x13, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x20
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 5(x9)
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 16(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x18, x18, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
max x20, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f14, f20, f20, f15, dyn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, rup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x15, x17, (x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x17, x19
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x16, x13, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x20, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 11(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x13, x14, x19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x20, x14, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x17, x14, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -6240176243794738835 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x14, x17, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x20, x20
li x20, 3261643082980932220
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x16, time, x20
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 11(x11)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x20, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x20
fli.d f18, 0.75
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x13, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 15(x8)
fltq.d x15, f19, f14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 12(x12)
fltq.d x18, f15, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, 265
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x17, 53
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x19, 26
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x20, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x18, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
clz x19, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
binv x18, x20, x20
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 15(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1502
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f20, f18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srl x17, x19, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x17, x16, 12
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x19, 43
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f20, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x14, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f13, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x19, 46
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x15, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 53
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x19, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x20, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x13, x19, (x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rdn
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x19, 947
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 12(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rmm
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rne
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x18, x15
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x16, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rmm
csrrs x20, fflags, x0
fadd.d f14, f18, f18, rup
csrrs x19, fflags, x0
fmaxm.s f18, f17, f20
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x19
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x11)
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x18, x13, 37
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x20, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, -21
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x20, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x15, x13
fleq.d x17, f17, f18
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x16, 1428
fadd.s f15, f18, f18, rdn
csrrs x18, fflags, x0
fence ior, iw
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 26
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x13, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x17, (x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
li x18, -1493163710610391874
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch0, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x18, (x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x13, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
fsgnj.d f15, f20, f20
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x15, (x10)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x19
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x17, -74
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x14, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x16, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -167
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rne
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bset x19, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919041
li x16, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x13, (x10)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 13(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 30
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x20, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x18, x15, 1660
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x14, x13, 48
fdiv.s f17, f20, f20, rne
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x15, x15
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x15, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x20, x17, 1494
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 5
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addw x19, x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f13, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add x14, x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x14
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x13
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x19, x20, x17
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x15, 8
li x20, 1 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 26
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x17, 226
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f16, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 7(x12)
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, rup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x20, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x20, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x14, x20
c.nop
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f14, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x19, x19
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x18, 59
li x20, 1 # SDModel boundary_value: integer boundary operand
maxu x19, x20, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 3(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x19
fleq.d x17, f18, f13
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 6(x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x18, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x15
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 9(x12)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f20, 8.0
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bset x18, x15, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x20, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x17, x18, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x15, x19, x14
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x19, x17, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 25
fsgnjn.d f16, f20, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x19
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 31
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x17, 1823
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x13, x15
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 5(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 29
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, rtz
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x14, 10
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x13, x15, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
fence.i
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -2
fnmsub.d f16, f17, f17, f17, rup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x15, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
add x13, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x20, x16, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x13
fence ow, iw
li x17, -1 # SDModel boundary_value: integer boundary operand
max x20, x17, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x15, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x18, x19, -290
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 814336829 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1207845499 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, rne
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x20
fminm.d f16, f15, f14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x13, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 6(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x17, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x18, 1547
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f14, f15, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x19, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x13
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 35
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x13, 7
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x13
fltq.s x14, f19, f19
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x15, x14, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 2(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
and x17, x18, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f20, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x18, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x16, fflags, x0
fli.s f15, min
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x17, x19, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x19, x16, (x12)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 10(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -17
fli.s f15, 2.5
csrrs x14, fflags, x0
fence ior, io
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 55
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, dyn
csrrs x20, fflags, x0
c.nop
c.nop
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x16, x18
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 12(x9)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x16, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3884332513 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f19, f14, f13, f13, dyn
csrrs x14, fflags, x0
li x9, 2415919037
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x14, (x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rne
csrrs x16, fflags, x0
c.nop
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3329641755443243548 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 6619159502417724025 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f18, f19, f16
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x14, 39
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 10
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x15, x15, 20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x20, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f18, f15, f17, f17, rtz
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919043
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x19, (x12)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 4
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x13, x13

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