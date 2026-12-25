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
li x13, 0x8332e1e895da4693
li x14, 0xf4ee562c9380159
li x15, 0x477943d799e718f6
li x16, 0xa796d8d6cc7e73c
li x17, 0xb059733c9e0d42d
li x18, 0x149378b1d4cbe361
li x19, 0x6c4a95fcbeecf8cc
li x20, 0xd5caac5bf591d34e
li x8, 0xc7a2c10c5c58d579
fmv.d.x f13, x8
li x8, 0xb8f7ede10392d128
fmv.d.x f14, x8
li x8, 0xf9e58eb72dda9bf0
fmv.d.x f15, x8
li x8, 0xf59623f9fd678b9e
fmv.d.x f16, x8
li x8, 0xda8315484dd57611
fmv.d.x f17, x8
li x8, 0xd968dab5160a04f1
fmv.d.x f18, x8
li x8, 0xb104e7acf5494ac8
fmv.d.x f19, x8
li x8, 0x52fef13be660fd97
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8375feff4ee5b1e3
sd x10, 0(x9)
li x10, 0xd1119667122cb855
sd x10, 8(x9)
li x10, 0xb41d3c14982af8e3
sd x10, 16(x9)
li x10, 0x1c46c0b5cafc72ec
sd x10, 24(x9)
li x10, 0x360031eb10683f2f
sd x10, 32(x9)
li x10, 0x83a14b384db74af1
sd x10, 40(x9)
li x10, 0x69667da6e19cf7e2
sd x10, 48(x9)
li x10, 0x4f3e3ea74cfda22b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -263
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x18, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
and x14, x20, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 14(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
fmaxm.d f15, f19, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, dyn
csrrs x14, fflags, x0
fence.tso
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x17, x18, (x10)
fsub.d f18, f13, f13, rtz
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x16, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x13, x20
c.li x17, -20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x17, x16
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 15(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, rmm
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x13
fli.d f16, 0.875
csrrs x19, fflags, x0
fli.d f14, inf
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x15, x17, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x14, x13, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f14, f20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x20
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 9(x11)
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x16, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x18, x15
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f14, f20, f18
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x20, x15, 12
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 8(x12)
csrrs x14, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 33
fence.tso
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x17, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -22
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x20, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x14, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x17, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 8(x9)
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x15
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x19
fsgnjx.d f17, f15, f15
csrrs x19, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 3(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 5
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
csrrwi x18, fcsr, 19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x14, 44
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x14, x19
c.lui x20, 0xfffe2
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x15
c.li x16, -8
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -180
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, -22
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 5(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x19, x20, x16
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 4(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x17, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x14, x19
fleq.d x18, f17, f18
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 44
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, dyn
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 6(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
andi x15, x17, 1544
lui x17, 757760
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f14, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x16, (x9)
fmaxm.s f14, f15, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 24
fminm.s f19, f15, f20
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x14
fsub.s f20, f17, f17, rtz
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x19, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 21
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x13, f17, f20
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x10)
fltq.d x20, f13, f20
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rmm
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, rmm
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x15, x13, x16
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 4(x10)
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919061
li x20, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x20, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x16, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x16, x14, 21
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 1(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x19, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x18, x13, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x17
fli.d f13, 0x1.0p-15
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x17, x17
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.li x16, 21
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x13, (x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f16, f20, f16
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 5(x9)
fsgnjn.s f13, f14, f14
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x19, x13, (x10)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x14, (x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f17, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 15
fsgnjn.d f14, f16, f16
csrrs x17, fflags, x0
fli.d f17, 0.875
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x16, x15, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.li x20, 16
csrrwi x17, frm, 7
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, dyn
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.lui x14, 0xfffe7
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 38
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 42
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 5(x10)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x15
fence ow, iow
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x14, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
csrrci x20, frm, 31
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x14, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 15(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x18, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x15, (x12)
fli.d f13, 16.0
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rtz
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x15, x16, (x11)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 16(x10)
csrrs x17, fflags, x0
lui x16, 819200
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x17, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x14, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x13, x15, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, rup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x17, x20, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x14, fflags, x0
fnmadd.s f14, f13, f13, f20, rmm
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add x17, x20, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x14, 5
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x17, x17, 1446
c.ebreak
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919062
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x16, (x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, 671
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 9(x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
c.li x19, -3
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x14
fminm.d f17, f17, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
and x15, x20, x17
fmaxm.s f16, f16, f17
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x16, x17
lui x18, 188416
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x15, 17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x15, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x15, x17, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x13, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x20, 27
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x13, x15, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x16, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x20, x15, 19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addi x14, x18, -1363
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, dyn
csrrs x20, fflags, x0
csrrci x19, instret, 3
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x20, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x18, -1148
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x14, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x20, 47
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x20, x17, x19
fminm.s f14, f19, f15
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 61
li x18, 1 # SDModel boundary_value: integer boundary operand
minu x13, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x19, x17
fltq.s x16, f13, f19
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x20, 55
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x12)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x16, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x20, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x18, x19, x14
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 9(x10)
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x15, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x17, 149
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4607666477914125598 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -422452323706405242 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x15, x15, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x19, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x19, x15, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x17, x17, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 59
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x19
fltq.d x18, f13, f18
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x17, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x15, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x20, x13, (x11)
fli.s f18, 0x1.0p-15
csrrs x20, fflags, x0
fdiv.s f15, f15, f15, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 16(x11)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 3(x10)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 9(x12)
fnmadd.d f14, f18, f18, f19, rne
csrrs x20, fflags, x0
fli.d f15, min
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x17, x20
fli.d f15, 0x1.0p-16
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 8(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 12(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x20, (x10)
fence.i
fltq.s x13, f20, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x18, x13, 60
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x19, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -1982
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x17, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, 2
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x14, x15, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x15, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x13, x16
fadd.d f17, f19, f19, rmm
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x18, 16
fleq.s x18, f14, f14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f14, f18, f17
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmaxm.d f18, f15, f15
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f18, f15, f18
csrrs x15, fflags, x0
c.lui x15, 0xe
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f16, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, dyn
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x19, x17, x16
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 12(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x14, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x13, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x15, 52
fence.i
fleq.s x18, f16, f14
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.b x15, x20
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919067
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x15, (x8)
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x14, 782
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f19, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x17, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
fence.tso
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sra x19, x19, x16
c.lui x13, 0xffff1
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 10(x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x18, x20, 56
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 57
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 42
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rmm
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x15, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f18, f15, f15, dyn
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x16, x20, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x17, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x16, x13, (x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, 1245
flt.s x16, f15, f15
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, rmm
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x17, x19, (x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x16, x14, 1884
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f14, f15, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rdn
csrrs x17, fflags, x0
c.lui x19, 0xfffe0
li x10, 2415919037
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x14, (x10)
fnmadd.s f20, f18, f18, f14, rdn
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x13
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x18, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x20, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x17, (x10)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f19, f20, f20
csrrs x13, fflags, x0
fence ir, w
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x14, x15, 406
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, -842
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 6(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f15, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x20, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x15, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x15, x17, x18
flt.s x15, f19, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f13, f15
csrrs x17, fflags, x0
fence io, ow
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x17, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
fleq.d x19, f14, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x20, (x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence o, ior
fsgnj.d f16, f20, f20
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x19, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x14, x19, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
fltq.d x17, f17, f14
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x13, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
slli.uw x19, x13, 35
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x18, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x16, x15, (x12)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x14, x18, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, -10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1099702941320719107 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 12(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x19, 1847
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x16, (x11)
fli.d f20, 0x1.0p-7
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 10(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x16, x20, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x16, x15
fminm.d f20, f17, f19
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x20, x18
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 22
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x18, x15
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x18, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 10
li x17, 0 # SDModel boundary_value: integer boundary operand
add x20, x17, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x13, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, rup
csrrs x14, fflags, x0
fli.s f15, 1.25
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x19, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7184668211079067667 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5332824486816316270 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, rmm
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x17, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x9, 2415919044
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x15, (x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x19, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x15, x16, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x16, x15, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x14, x15, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x14, x18, 6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sub x16, x16, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x18, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -6
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, -1802
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x16, x19
fminm.d f17, f18, f19
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x13, x20, (x10)
li x10, 2415919032
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x14, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x19, x15, x13
fmaxm.d f15, f19, f13
csrrs x14, fflags, x0
fltq.s x19, f16, f18
csrrs x20, fflags, x0
fnmsub.s f15, f19, f18, f18, rup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x13, (x12)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 6(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 1(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x16, 2
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, frm, x16
fence r, iorw
fence.tso
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x17, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x14, x13
csrrsi x15, mtval, 15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f20, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x14, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x14, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, rup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x15, x15, x19
fleq.s x19, f16, f20
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, -4
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x19, x20, (x9)
fltq.d x14, f17, f14
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2745743532 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1415060753 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x16, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x13, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x19, x19, -9
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x16, x13, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, 1929
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 14(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x16
fleq.d x14, f19, f19
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, -26
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 552201316 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x17, x20
fence iw, w
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, -1290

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