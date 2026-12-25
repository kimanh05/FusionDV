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
li x13, 0x1bc7663adc98bd3a
li x14, 0xf3d36da94dd49977
li x15, 0x36269a651a61c0ec
li x16, 0x4e90d0bac4dfccd
li x17, 0xc0722b13845562c6
li x18, 0x36ed37ea74ad2a5a
li x19, 0x32f291c5be225b5f
li x20, 0x4e87471a36d15e6d
li x8, 0x94e1e4dd99c5deb
fmv.d.x f13, x8
li x8, 0x9049b5f8b40f5a5e
fmv.d.x f14, x8
li x8, 0x53693bc6a0231e15
fmv.d.x f15, x8
li x8, 0x232fe85ce42e01dd
fmv.d.x f16, x8
li x8, 0x4e33064f4b56a927
fmv.d.x f17, x8
li x8, 0xdb4b3e23e8443cc4
fmv.d.x f18, x8
li x8, 0x6eee4b5adf69598c
fmv.d.x f19, x8
li x8, 0x72add3de81139968
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x66347a2d59cda530
sd x10, 0(x9)
li x10, 0x1dde0c790de83f90
sd x10, 8(x9)
li x10, 0xcb04738e51cee884
sd x10, 16(x9)
li x10, 0xaa3c1e4ad5d1165
sd x10, 24(x9)
li x10, 0x8bce065b2430942f
sd x10, 32(x9)
li x10, 0x29615fe1d772951
sd x10, 40(x9)
li x10, 0xdfa9d3f8efe18147
sd x10, 48(x9)
li x10, 0x759c3e84f746c188
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 1(x10)
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x20, x15, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x17, x13, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f20, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rne
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x14, x18, 37
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 333
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x13, x14, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 7(x11)
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x14, x18, x15
lui x15, 131072
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x16, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x18, x13, (x11)
csrrci x19, frm, 25
fsgnjx.s f20, f13, f13
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -9
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x14, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x20, (x11)
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 0(x12)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 8(x10)
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, rne
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
or x20, x15, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, 2
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f15, f17, f15
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x15, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x16, x16, x20
fminm.s f19, f18, f15
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 41
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 12(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x19, x18
csrrwi x18, mcause, 30
li x20, 0 # SDModel boundary_value: integer boundary operand
min x13, x20, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rdn
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, dyn
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 0(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, rne
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x16, (x10)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 11(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x15, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x17, 26
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 23
fence.i
li x11, 2415919071
li x18, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x15, (x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x15
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x15, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 14(x11)
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x13, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x13, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x18, (x12)
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1099378749 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3354496386 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x20, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x15
li x18, 2122316219950413388
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval2, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x16, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x20, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x17, x15, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, -23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 8(x10)
fli.d f20, 1.25
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x17, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x16, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x19, x17
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x20
fdiv.d f16, f18, f18, dyn
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
fnmadd.d f14, f17, f15, f15, dyn
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x19, (x8)
fence.i
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x12)
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -31
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x14, x20, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
or x16, x17, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rmm
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x14, x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x20, x15
fadd.d f18, f20, f20, rup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x17, (x12)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 5(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x17, (x9)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x20, x17, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f19, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x13, x17, 17
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x13, x15, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x16, instret, 24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x14, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -10
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x15, x17, -866
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x16, (x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x19, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x16, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x19, x15, 334
fnmadd.d f14, f17, f13, f13, rtz
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x13, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x14, x13, (x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 23
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 33
li x13, 1140949200
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x17, dcsr, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 12
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x14, x17, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -26
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x19, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 12
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
clzw x16, x16
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 11(x11)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 2(x10)
fdiv.d f16, f13, f13, rmm
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
addw x15, x20, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x14, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x15, 116
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f19, f19, f19, dyn
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -23
li x20, 0 # SDModel boundary_value: integer boundary operand
max x16, x20, x19
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
clz x18, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, dyn
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 1(x8)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 12(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x18, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 34
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f18, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x17, (x9)
fence.tso
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rmm
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x17, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7971618633234283803 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5119806511568399894 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x19, 1972
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x17, (x10)
fence.i
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x20, x14, 21
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 27
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 14(x10)
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x16, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 12(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 9
fli.s f16, inf
csrrs x17, fflags, x0
li x8, 2415919061
li x17, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f15, f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 6(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x15, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f14, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 12(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x18, x18
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x15, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x19, -397
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 49
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 293578697 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2632851728 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919037
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x16, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x18, 15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x14, x18, 16
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 853
li x12, 2415919047
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x15, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x19, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
or x14, x16, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, -32
fmadd.d f15, f14, f14, f14, rmm
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x17, x14, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, 24
li x18, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -1235
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 7(x10)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 9(x11)
csrrs x15, fflags, x0
fsgnj.s f19, f13, f13
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 1(x10)
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x20, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x15, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x18
fence.i
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 3(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x15, x16, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
fleq.s x14, f15, f14
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 38
li x17, 0 # SDModel boundary_value: integer boundary operand
addi x19, x17, -1967
fli.d f19, 32768.0
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x19, 0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x13, (x9)
li x12, 2415919067
li x19, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 41
li x17, -1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x14, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x15, x17, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x16, x16, 11
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 8(x8)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f16, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x17
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 12(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x16, x17, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 5(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x15, 577536
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 13(x12)
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 11(x10)
fsgnjn.s f14, f15, f15
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 7(x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x13, 48
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x17, -1713
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -16
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 1(x10)
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f14, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -29
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
max x16, x16, x20
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 3(x12)
csrrs x15, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f19, f19, f18
csrrs x14, fflags, x0
lui x13, 581632
c.lui x13, 0xffff6
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 0(x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, dyn
csrrs x13, fflags, x0
lui x18, 581632
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x13, 1603
li x10, 2415919039
li x18, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slti x18, x19, 207
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x15, 20
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x16
c.lui x14, 0xfffe8
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f20, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x18, x15, -1519
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x15, -799
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x17, (x12)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 14(x10)
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, -1120
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, rup
csrrs x14, fflags, x0
fmaxm.d f14, f19, f18
csrrs x19, fflags, x0
fmsub.s f14, f14, f19, f19, rdn
csrrs x19, fflags, x0
fminm.d f18, f15, f13
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
fence.i
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 4(x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f19, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x19, x20, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 0(x10)
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x19, 1180
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x20, -1024
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 2(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x14, x19
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 1(x12)
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 4(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x13
fsgnjn.d f17, f19, f19
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
li x11, 2415919046
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x15, (x11)
li x15, 7293621103134805293
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x18, cycle, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x16, fflags, x0
li x11, 2415919065
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x19, (x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x18, x18, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 4(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f18, f18, f19
csrrs x20, fflags, x0
fence.i
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 31
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x18
c.li x17, 19
fli.d f16, 2.0
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x15, x17, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 54
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
min x19, x16, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x16
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 10(x8)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, dyn
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 3
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919067
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x16, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence ior, orw
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x19, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x15, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919051
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x18, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1771568077257752807 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2892135343355855531 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x15
fmax.d f18, f16, f16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x19
fmsub.d f15, f19, f19, f13, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 12
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, rdn
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x20, x17, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x13, x19, 15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 37
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x12)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x15, -1856
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x20, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x16, 46
fadd.s f20, f17, f17, dyn
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x20
lui x18, 925696
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x19, (x10)
fli.d f13, 4.0
csrrs x13, fflags, x0
csrrsi x16, dscratch0, 0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x18, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x16, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
addi x20, x14, 298
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x17, x16, 1371
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x14, x19, x20
lui x14, 118784
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 2(x10)
csrrs x19, fflags, x0
fmadd.s f16, f20, f20, f16, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x14, f15, f15
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 2(x12)
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x13, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 34
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 6
c.li x16, -30
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f20, f14, f18
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x19, x15, x13
fle.s x18, f17, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x10)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x14
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 4(x9)
flt.d x18, f20, f20
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x19, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x17, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 16(x11)
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, -23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x13, x20, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x14, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x16, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 37
li x9, 2415919039
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x13, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x14, x16
fence ir, iorw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x15, f14, f13
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f13, 0.4375
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x18, 32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 4(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x19, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x16, x17
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x18, 3
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x19, (x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x15, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, dyn
csrrs x15, fflags, x0
fminm.s f20, f15, f15
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x18, x13, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x20, x19, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f19, f17, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f18, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x13, x16, x14
c.li x14, -6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x20, x16, 729
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x13, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x16, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x14, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x18, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x15, x17
fdiv.s f20, f14, f14, rne
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 15
li x11, 2415919061
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x16, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bseti x16, x15, 41
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x20, -773
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
bexti x19, x18, 62
li x10, 2415919057
li x15, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x14, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, rdn
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x15, x17, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x16, (x9)
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 2(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 16
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 7(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f17, f13, f16, f16, rne
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0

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