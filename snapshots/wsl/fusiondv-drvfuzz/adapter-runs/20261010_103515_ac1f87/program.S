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
li x13, 0xf0c24bd6279e1cdd
li x14, 0x1ac578b472e7f364
li x15, 0x12cb9825c9cc4afe
li x16, 0x69a4dd8657eb8fd
li x17, 0xb6e1136ab0aead1d
li x18, 0x9b42b7c27aaeb7ba
li x19, 0x9c991129bce47c4a
li x20, 0x883e394da7d4663a
li x8, 0x357a172b65eec019
fmv.d.x f13, x8
li x8, 0x816b17a9e5e48884
fmv.d.x f14, x8
li x8, 0x5bfb476809c4e4d
fmv.d.x f15, x8
li x8, 0x1f375d27253531bd
fmv.d.x f16, x8
li x8, 0x26a0a5a1b099a154
fmv.d.x f17, x8
li x8, 0x14b1a660a379a2aa
fmv.d.x f18, x8
li x8, 0xeae86b32f039c63c
fmv.d.x f19, x8
li x8, 0xe9deac9724e48d6e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x19e2bcff6be44844
sd x10, 0(x9)
li x10, 0x5b49c528705e2f82
sd x10, 8(x9)
li x10, 0xba1bb3c0cfc739e3
sd x10, 16(x9)
li x10, 0xb97b3384af4a9ebb
sd x10, 24(x9)
li x10, 0x8affdf0e1595e319
sd x10, 32(x9)
li x10, 0x9746fe3b35f74956
sd x10, 40(x9)
li x10, 0x322cb2617d365b8a
sd x10, 48(x9)
li x10, 0xd9bfe3df61f3fa88
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 9(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 8(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x17, x19, -278
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 7(x12)
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x15, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x15, x18
fminm.s f17, f18, f18
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x16, (x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x14, x20, -1073
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
addw x16, x13, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x19, x17, -1433
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x16, -1560
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.d x20, f20, f13
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
c.li x16, 29
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 16(x10)
csrrs x13, fflags, x0
fnmadd.s f15, f16, f14, f14, rmm
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
c.li x20, 31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f14, f15, f20
csrrs x14, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 9(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x13, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x19
fsgnjx.d f20, f16, f16
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 9(x12)
li x11, 2415919039
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x20, (x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x13, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x17, (x9)
li x11, 2415919043
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x19
li x9, 2415919044
li x16, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x16, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x13, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -1
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x15
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
fence.i
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 1(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x16
li x8, 2415919037
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x18, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 13
csrrci x18, instret, 5
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x14, x18
li x9, 2415919065
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x16, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x18, x15, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rne
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x17, f18, f18
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x13, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x15, x14, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x15, x16
fmaxm.d f20, f13, f20
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x14, x18
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x18, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x13, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x17, x19, 1775
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x13, x16, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x13, x16, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 41
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
and x13, x14, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
min x19, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x16, x13, -57
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 6(x9)
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 5(x9)
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 35
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
and x14, x17, x18
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 16(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x14
fleq.s x15, f20, f17
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fltq.d x14, f19, f14
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x16, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 7(x12)
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 45
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x20, x14, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 0(x10)
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x13, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, 1344
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x20, x14, x20
fmaxm.s f19, f19, f19
csrrs x19, fflags, x0
fsgnjn.s f14, f14, f14
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 4
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x17, x13
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 13(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x15, 1437
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x19, x14
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 2(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x14, x16, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x14, x18, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x16, x19, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x19, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x15, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x18, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 51
li x16, 1 # SDModel boundary_value: integer boundary operand
min x18, x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x17, 1576
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x16, (x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 3(x12)
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 7(x11)
fence iw, i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.slli x13, 49
fltq.s x19, f17, f19
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f17, f18, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x15, f17, f15
csrrs x19, fflags, x0
csrrci x15, fflags, 17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x20, (x11)
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x19
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x13, x17
fence.tso
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x15, 62
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 14(x8)
csrrsi x15, mcause, 30
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x18, x20, (x10)
c.lui x18, 0xd
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x19
fli.d f20, 8.0
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x17, x18, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 45
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x15, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 5(x11)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3861430400 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 697984183 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 12(x11)
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
max x14, x13, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x15, x15, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x16, x18, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x20, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 51
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x13, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x15, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x14, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x13, x13, (x8)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x18, x14, 364
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 20
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x15, (x8)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
fltq.d x19, f15, f15
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x17, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 34
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -12
li x19, 0 # SDModel boundary_value: integer boundary operand
min x15, x19, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, dyn
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x18
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 11(x10)
csrrs x20, fflags, x0
fadd.s f18, f13, f13, dyn
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x16, x13, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x13
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 13(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f16, f19, f20, f20, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f19, f18, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 0(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rmm
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x19, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
add x15, x15, x17
fmaxm.d f14, f17, f19
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x20, x18, 981
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x17
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x20, 167
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x17, (x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, dyn
csrrs x14, fflags, x0
li x8, 2415919058
li x16, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x19, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x20, x18, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
fmaxm.d f19, f17, f18
csrrs x17, fflags, x0
fminm.s f15, f18, f15
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x18, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 8(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x20
c.nop
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
add.uw x14, x16, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x18, x14, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x13, x19, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x18, -1425
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rtz
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x15, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rtz
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x14, -1649
fmaxm.s f16, f14, f20
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x15, f15, f15
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x16, x13, (x11)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 4(x12)
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
maxu x16, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 15(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 10(x10)
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x16, x17, 18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x14, x19, 1924
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x16, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, 6
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 13(x8)
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 8(x11)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x18, f18, f15
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x18, (x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x13, 159
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x17, fcsr, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x18, x19, 832
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x18, x15, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x13, x15, 9
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
max x17, x15, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x18, x20, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x17, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, dyn
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, 30
fleq.s x17, f15, f20
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919035
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x13, (x9)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x19, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x19, x17
fli.d f13, 0x1.0p-15
csrrs x17, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 6(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x17, x18, 6
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
min x14, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 8(x12)
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x19, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rne
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x14, 7
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x17, (x8)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 4(x11)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 5(x9)
csrrs x20, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 31
fnmsub.d f18, f13, f13, f16, dyn
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rtz
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 9(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919037
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x15, (x8)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f13, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2318927587155411159 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1559759808363942494 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 15(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x17, 1769
fence iorw, irw
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 14
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x13
fltq.s x15, f18, f19
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x19, (x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f19, f18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x14, x16, (x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x15, -701
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bset x15, x20, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x14, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x18, x17, 947
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x14, x18
li x9, 2415919065
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x15, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x15, x13
li x11, 2415919063
li x17, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x14, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f19, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x13, 704512
fmul.d f16, f17, f17, dyn
csrrs x15, fflags, x0
fminm.d f20, f16, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x13, (x10)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x18
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 28
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x19, x15, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
clzw x19, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 15(x12)
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 12(x8)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x13, x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x13, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x13, 3
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x20
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 7(x9)
c.li x14, -4
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 1264
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x13, x20
fmaxm.d f19, f20, f14
csrrs x15, fflags, x0
fnmsub.s f20, f18, f16, f16, rmm
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f19, f16, f16, f17, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f19, f17, f17
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bext x15, x20, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x18, x15, -1420
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x18, -1391
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 12(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x14, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 50
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
clzw x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 32914746930318930 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2300260025580336677 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x20, -31
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 58
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f20, f13, f13, f19, dyn
csrrs x20, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 7(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x18, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
or x16, x19, x16
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x15, x14, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x16, 37
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x20, 6
c.ebreak
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 3(x9)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x15, 47
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f13, f16, f16
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x13, x16
fmul.d f19, f16, f16, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 9(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 576590173 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 5(x9)
fmaxm.d f13, f18, f16
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x16, x15, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f16, f14, f14, f13, dyn
csrrs x16, fflags, x0
fmaxm.d f16, f17, f20
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
binvi x14, x16, 48
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x14, x15, 1536
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x19, x16
fmaxm.s f17, f19, f19
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x18, 590
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x19, x17, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x17, x16, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x17, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x20, x13, 34
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x13, (x8)
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x19
flt.d x14, f18, f18
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 50
fminm.s f13, f14, f17
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x15
csrrsi x17, mtval2, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3186582380 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x13, x19, 1664
fence io, ior
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 36
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
fmaxm.s f15, f16, f16
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x19, x17
fmaxm.d f18, f15, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 16(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x14, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
li x8, 2415919041
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x14, (x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x16, x20, x17
fltq.s x20, f18, f16
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slti x20, x15, 1413
li x10, 2415919053
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x14, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x14, x15, x14
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 6(x10)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x13
fleq.d x16, f19, f16
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bset x20, x16, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x15, x20, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 11(x11)
fltq.s x18, f16, f16
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1090542008 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1108263466 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x16, x17, 61
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x18, 931
fli.s f15, nan
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x17, x19, -1062
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 8(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, dyn
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -19
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -1953
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 14(x12)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, dyn
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -1839
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x20, (x8)
li x10, 2415919043
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 16(x8)
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x14, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rup
csrrs x20, fflags, x0
fmsub.s f15, f14, f17, f17, dyn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x13, 37
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x14, x16, -1750
fli.s f18, 3.0
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919060
li x19, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x15, (x11)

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