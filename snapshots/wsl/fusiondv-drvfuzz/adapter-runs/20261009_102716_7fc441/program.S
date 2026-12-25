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
li x13, 0x87ae1bb02b11e35d
li x14, 0x993973c792262e3
li x15, 0x120e6d268b5ed003
li x16, 0x5cbf5c50647149db
li x17, 0xba845cdc2d0f9b1b
li x18, 0xf1bbb56d855eb3a2
li x19, 0x26d4f250acf0b06d
li x20, 0xf3a6942df9a120f7
li x8, 0x333dc7f59597c409
fmv.d.x f13, x8
li x8, 0x8729e8b86428c4c4
fmv.d.x f14, x8
li x8, 0x31849964fb3eca36
fmv.d.x f15, x8
li x8, 0x6a4a76baed794abb
fmv.d.x f16, x8
li x8, 0x7eb1a89ce8fe1a1b
fmv.d.x f17, x8
li x8, 0xb9e256ea739ee21
fmv.d.x f18, x8
li x8, 0xdeff19e3f3e1d474
fmv.d.x f19, x8
li x8, 0x4c1645691b0a1ce6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x890fa58b91ca7c37
sd x10, 0(x9)
li x10, 0xe8c22493686d1bf6
sd x10, 8(x9)
li x10, 0x52cd7dbdcd11c3e6
sd x10, 16(x9)
li x10, 0x150a594e4a117b7
sd x10, 24(x9)
li x10, 0xd7fc4333ad2b84f2
sd x10, 32(x9)
li x10, 0x924336145ca27326
sd x10, 40(x9)
li x10, 0xbd9f9f4d6d065fd8
sd x10, 48(x9)
li x10, 0x5e26a851c6175d7c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, 2
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, frm, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x16, x19
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x13, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x17, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x19
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 9(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x20, (x9)
fmaxm.s f13, f20, f17
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x16, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x18, x14, x20
c.nop
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x17, x19
li x11, 2415919064
li x18, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x19, (x11)
c.ebreak
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x14, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x18, (x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x15, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x20, x13, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x13, (x8)
fence orw, rw
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x17, x16, 65
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f14, f16, f19
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 5(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x17, dyn
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 4(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add x20, x15, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x18
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x15, 47
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x14
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x16
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x20, x13, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x15, x19
fltq.s x15, f13, f20
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x15
fminm.d f14, f16, f20
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x14, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x20, f16, f20
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x15, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x20, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x16, 0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence r, ow
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x14, x18, x13
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 10(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, rmm
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x14, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x18, x13, (x10)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 12(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x19, 6
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f14, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x15, x17, 114
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 5(x12)
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 58
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x13, x20, x13
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 14(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x20
li x11, 2415919063
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x19, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919039
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x19, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x16, x15
fmaxm.d f16, f18, f13
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
and x20, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, rne
csrrs x14, fflags, x0
fltq.s x20, f18, f18
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x16, 1420
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 4(sp)
fltq.s x20, f16, f16
csrrs x20, fflags, x0
fnmadd.s f13, f14, f14, f16, dyn
csrrs x13, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 13(x10)
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bext x15, x19, x15
fli.d f13, 0.75
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x17, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
and x20, x20, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x14, x17, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
slli.uw x16, x17, 29
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 2(x10)
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, dyn
csrrs x19, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x18, x18, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x17, x13, (x9)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x14, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x14, 15
fltq.s x16, f20, f14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f13, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f19, f19, f14
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x16, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x19, x17, 42
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, rne
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x17, (x9)
fence.i
c.lui x15, 0x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x14, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x15, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x18, f20, f20
csrrs x18, fflags, x0
li x15, 7173678655055875963
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, instret, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x20, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2260015143790663443 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3118543090351104964 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bext x20, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x17, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x16, x17, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 10(x9)
fence ow, rw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f17, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919062
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x20, (x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f19, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x18, x20
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 15(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 9
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x13, x16, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
addi x17, x14, -544
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, 1595
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x20, (x11)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f18, f18, f18
csrrs x19, fflags, x0
fmadd.d f15, f16, f16, f20, dyn
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x14, 39
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x9)
csrrsi x13, dscratch1, 5
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x19, x17
fleq.s x17, f13, f15
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x13, 43
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 8(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x16, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919040
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x13, x15, (x9)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
lui x20, 958464
fence.i
fmadd.s f13, f19, f19, f17, rne
csrrs x19, fflags, x0
fmaxm.d f13, f14, f16
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x15, x15, -456
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x15, x16, 657
fence.tso
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x15, x16, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 36
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x15
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 54
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 9(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f18, f16, f15
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 16(x8)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x13, 25
li x15, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 1723
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 0(x11)
c.li x16, -6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x18, x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x16
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x17, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x14, x20, 25
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x13, x18, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, dyn
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 10
lui x15, 159744
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 11(x11)
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 5(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f14, f19, f16
csrrs x20, fflags, x0
li x10, 2415919068
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x13, (x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 7
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 6(x8)
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x17, x17, (x11)
li x10, 2415919053
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 54
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x18, x16, x15
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 9(x10)
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, -991
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x20, x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 1323
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x18, 673
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x15, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x18, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x14, 1833
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x20, (x10)
fence.i
fminm.s f18, f18, f15
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x18, (x9)
fmaxm.s f19, f18, f16
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, -2
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 14(x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x18, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x14, x16
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x17, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 51
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x19, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f16, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x16, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x13, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 55
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x13, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, dyn
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 10(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x13
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 2(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rtz
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, -547
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x18, x13
li x16, 155
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, fcsr, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x17, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x17, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x20, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 39
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 3
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x17, (x12)
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 14(x8)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 10(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f20, f19, f17
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x20, -1983
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f16, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x17, x14, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x15, 0xffff3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x19, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x14, x14, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x14, (x11)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 15(x8)
csrrs x20, fflags, x0
li x9, 2415919047
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x19, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x15, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 11
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
fminm.s f13, f13, f14
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x13, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x17
fmaxm.s f20, f18, f17
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 2(x8)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 11(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x18, x16, x13
fmaxm.s f15, f15, f15
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x20, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f16, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x18, x20, 27
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x14, x18, -625
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 864
c.lui x18, 0xffffd
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f15, f18, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x18, x18, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x14, x14
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 9(x8)
csrrs x18, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x14, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 980994200 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 16(x12)
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x15, x15, x15
fnmadd.d f17, f15, f13, f13, rup
csrrs x13, fflags, x0
li x10, 2415919055
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x15, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x15, x18, 49
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 13(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 3
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x16, 980
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x16, x15, 6
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rne
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x16, x15, (x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x18, x16, x15
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x11)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 12(x11)
csrrs x17, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 7(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x13
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x8, 2415919032
li x13, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x17, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f16, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f13, 0x1.0p-3
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x14, x19, 55
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x18, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
add x18, x16, x15
fli.s f19, 1.25
csrrs x16, fflags, x0
fminm.d f20, f14, f18
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, 102
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 11(x10)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x17, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
srl x15, x18, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x20, (x12)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 8(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x19, x19
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 11(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 55
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 40
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rne
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1631056052 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x17, x15, 464
fle.s x16, f17, f17
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x18
c.nop
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x14, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 7
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 11(x8)
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, -1577
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -6865052688303327142 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x14, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f14, f15, f13
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x19, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1645924512 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3394153309 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x15, 974
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence i, irw
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -28
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f17, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7522278969348237301 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -2919937561692131581 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 45
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f19, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fminm.d f20, f19, f14
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x15, x20, 743
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
fence ow, w
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x16, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x14
li x18, 8
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrw x17, mcause, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x14, x13, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, rne
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x17, (x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 46
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x16, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x14, x19, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x13, x15, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f16, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 12
csrrsi x13, mtval, 7
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x18, x13, 20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x17, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x17, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 35
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f18, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
clzw x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x19, x19, x14
li x15, -8179779666007044312
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x20, instret, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x16, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
fltq.d x20, f15, f14
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x18
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x16, f15, f16
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x19, mscratch, 26
fminm.s f20, f15, f19
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x18
fsgnjx.d f14, f19, f19
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x16, 1052
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x19, (x12)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x10)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 8(x10)
fminm.d f16, f17, f16
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x17, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x16, x19
fmsub.d f18, f17, f17, f16, dyn
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addi x20, 3
li x17, -1 # SDModel boundary_value: integer boundary operand
add x16, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrwi x16, dscratch1, 18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1309610851 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1398860258 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f17, 0.75
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x19, 30
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x13, (x9)
li x18, 1
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, frm, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x17
li x12, 2415919057
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x15, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x14, x15, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x16, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, dyn
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
min x19, x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x18, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 9(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919035
li x19, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
fleq.d x14, f15, f19
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x13
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919046
li x13, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x19, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f16, f15, f18, f18, rne
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x16
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 38
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x17, x15, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 14(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x17, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x13, x19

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