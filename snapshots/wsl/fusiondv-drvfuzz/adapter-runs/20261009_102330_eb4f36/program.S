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
li x13, 0x4bd3fb3b11e68ced
li x14, 0xf92d9df30fff1ac6
li x15, 0x90a8624bfc325e38
li x16, 0x644a576e52e413a3
li x17, 0x231e6e13bb3fe463
li x18, 0x29e1f779279c3e4e
li x19, 0xdd7cebc597a3a7c
li x20, 0x4609fcd2c12fe377
li x8, 0xda95447598987830
fmv.d.x f13, x8
li x8, 0x6565c52b2b9c9848
fmv.d.x f14, x8
li x8, 0xcbcc76715bae17be
fmv.d.x f15, x8
li x8, 0x5222e83376b61586
fmv.d.x f16, x8
li x8, 0x364c031105e2fe9e
fmv.d.x f17, x8
li x8, 0x782fa8040cd4d5d6
fmv.d.x f18, x8
li x8, 0x37ceaf00d75fc31f
fmv.d.x f19, x8
li x8, 0x933e764e980be2d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc9229f8380ee01bf
sd x10, 0(x9)
li x10, 0x47a2ebe9b40ca4b7
sd x10, 8(x9)
li x10, 0xa08d2794cab98030
sd x10, 16(x9)
li x10, 0x7d8cfeca59a8253d
sd x10, 24(x9)
li x10, 0x609b5c2a9dabd48b
sd x10, 32(x9)
li x10, 0x21470382c81b51dd
sd x10, 40(x9)
li x10, 0x529179aced710f52
sd x10, 48(x9)
li x10, 0xda8cf07a4652f48d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srliw x20, x20, 23
fcvt.wu.s x19, f14, dyn
csrrs x20, fflags, x0
froundnx.s f14, f17, dyn
csrrs x16, fflags, x0
slli.uw x13, x20, 10
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x14, dyn
csrrs x14, fflags, x0
li x15, -4088431029884681192
csrrc x19, dpc, x15
li x9, 2415919036
amoadd.d x15, x13, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2118578785 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 421843799 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f19, f16, f15, dyn
csrrs x20, fflags, x0
fcvt.wu.d x15, f14, dyn
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x13
fmul.d f20, f13, f16, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f18, f13, f15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f16, f17, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 3(x12)
fltq.s x14, f20, f15
csrrs x17, fflags, x0
divuw x13, x16, x16
li x9, 2415919063
amomin.w.aq x15, x14, (x9)
fcvt.s.l f13, x17, rup
csrrs x17, fflags, x0
fmaxm.s f19, f20, f20
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.d f18, f15, rup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x16, 221184
mulw x17, x19, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.d.x f16, x14
csrrs x13, fflags, x0
srliw x15, x16, 0
minu x20, x19, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 0(x11)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919061
fsw f17, 0(x10)
csrrs x15, fflags, x0
bset x20, x14, x18
fmv.x.d x20, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x16, x15, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x14, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x17
c.li x15, 29
bclri x18, x17, 41
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
andi x16, x15, -501
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x15
mulw x20, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
slliw x14, x16, 23
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x16
li x9, 2415919035
li x19, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x15, (x9)
li x2, 2415919058
c.sdsp x17, 16(sp)
fence.i
feq.d x14, f20, f16
csrrs x16, fflags, x0
c.nop
fcvt.d.w f16, x14
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -1386
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f15, f17, f15, f17, rne
csrrs x20, fflags, x0
fcvt.lu.d x14, f13, rne
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x13, x20, x16
orc.b x16, x16
fmul.s f20, f13, f20, rdn
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x17
cpop x15, x15
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x17, x16, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x17, x17, 1865
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x20, 0x17
fleq.d x17, f16, f15
csrrs x14, fflags, x0
li x10, 2415919059
lb x17, 5(x10)
c.lui x14, 0xfffe8
clz x16, x15
li x11, 2415919040
c.sw x13, 12(x11)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x9)
div x15, x20, x20
bext x19, x14, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f13, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x19, -14
fcvt.w.s x16, f15, rdn
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 6(x9)
bclri x19, x20, 20
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 7(x8)
max x14, x14, x16
min x14, x20, x20
csrrwi x18, dpc, 25
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x13, x15, 1210
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 3(x8)
bexti x16, x19, 15
li x8, 2415919053
amoadd.d.aqrl x20, x13, (x8)
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x16, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x19, x13, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x14
fmsub.s f19, f18, f20, f16, rne
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x16, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x13, f20, dyn
csrrs x15, fflags, x0
sll x18, x13, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x13, 52
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 13(x12)
fcvt.d.s f15, f17
csrrs x14, fflags, x0
binvi x15, x15, 43
fmax.s f18, f19, f14
csrrs x14, fflags, x0
sraw x16, x20, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x20
sllw x14, x19, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 28
fle.s x19, f14, f17
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f14, f13, f17
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
fence.i
fclass.d x19, f20
csrrs x14, fflags, x0
sllw x14, x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x16
li x8, 2415919056
sb x20, 13(x8)
xor x17, x17, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
fnmsub.s f16, f13, f16, f18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x14, x18, x17
fltq.d x16, f20, f14
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 23
cpopw x15, x19
fcvt.d.lu f16, x15, rup
csrrs x15, fflags, x0
c.nop
fmul.s f13, f16, f17, dyn
csrrs x18, fflags, x0
fmv.d.x f14, x18
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x14, (x8)
max x20, x18, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x18, x18, 50
divu x14, x19, x14
fadd.s f20, f19, f14, rmm
csrrs x13, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x20
div x14, x18, x14
c.addw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srliw x13, x19, 16
fence.i
csrrwi x20, time, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x17, x17, x13
fence.i
sub x15, x20, x17
fleq.d x18, f20, f16
csrrs x19, fflags, x0
fleq.s x15, f18, f19
csrrs x17, fflags, x0
xori x15, x19, 1062
fleq.s x19, f20, f15
csrrs x16, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 15(x12)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f19, f16, f16
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence r, iw
slliw x20, x18, 28
li x15, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x20
c.slli x13, 20
froundnx.d f13, f14, rtz
csrrs x16, fflags, x0
fcvt.w.s x18, f17, dyn
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x20, x17, (x10)
li x9, 2415919064
lw x19, 9(x9)
remu x18, x14, x14
c.slli x15, 27
c.lui x14, 0x1d
max x19, x19, x15
li x12, 2415919038
fld f20, 14(x12)
csrrs x15, fflags, x0
sll x18, x13, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x20, x18
fcvt.s.wu f16, x13, dyn
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x18, x19
fmv.d.x f17, x14
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 20
sext.b x18, x17
c.add x17, x15
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x18, x14, x18
srai x14, x14, 63
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x2, 2415919048
c.sdsp x13, 16(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 17
fcvt.w.d x19, f17, dyn
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 11(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x18, x18
fcvt.lu.s x13, f14, rdn
csrrs x15, fflags, x0
li x8, 2415919039
fsd f13, 0(x8)
csrrs x20, fflags, x0
sh2add.uw x13, x17, x19
fence.tso
li x9, 2415919049
amoadd.d.aqrl x13, x14, (x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
froundnx.d f19, f16, rmm
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x13, x19
slliw x18, x16, 12
c.addi16sp sp, 16
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x15
fnmsub.d f13, f19, f14, f20, dyn
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add x19, x15, x13
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 5(x11)
fmaxm.d f14, f15, f17
csrrs x14, fflags, x0
c.sub x13, x13
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rmm
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x11, 2415919041
c.sd x13, 16(x11)
fmadd.s f17, f15, f14, f15, rmm
csrrs x17, fflags, x0
clz x18, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x19, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x17, x19, x13
sext.b x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x15, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 1(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rtz
csrrs x13, fflags, x0
fmaxm.s f14, f16, f19
csrrs x19, fflags, x0
fmin.d f18, f16, f19
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x14, (x8)
li x9, 2415919051
c.sd x14, 0(x9)
fcvt.d.w f19, x20
csrrs x14, fflags, x0
ori x19, x16, 165
li x13, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x13, 0
sh1add.uw x19, x17, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x12)
li x8, 2415919072
amoadd.d.aq x18, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f14, f13, f13, f15, rmm
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
li x10, 2415919046
lw x14, 10(x10)
fsgnj.s f14, f20, f14
csrrs x16, fflags, x0
fclass.s x15, f15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x14, x16, x15
divu x18, x18, x16
remuw x19, x14, x19
fmul.d f17, f18, f13, dyn
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 13(x11)
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, -4
c.subw x13, x15
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 1(x8)
mulhu x17, x15, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x17
li x11, 2415919053
sw x17, 7(x11)
fminm.d f16, f18, f19
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x16, x13, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -880
li x11, 2415919047
amoxor.w.rl x18, x15, (x11)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 15(x8)
c.nop
sll x19, x20, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rtz
csrrs x20, fflags, x0
fcvt.s.lu f15, x20, rmm
csrrs x18, fflags, x0
sltu x19, x16, x13
bclr x16, x14, x14
li x16, -4656813191060185330
csrrc x19, mtval2, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
and x13, x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x18, x14, (x10)
li x8, 2415919053
amomaxu.d.aqrl x20, x17, (x8)
fmv.x.d x20, f16
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 31
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
c.srai x14, 9
sraiw x15, x13, 31
mulh x20, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x18, fflags, x0
fdiv.s f13, f19, f13, rne
csrrs x14, fflags, x0
fmv.d.x f17, x17
csrrs x13, fflags, x0
max x20, x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x15
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x16, x15
fcvt.w.s x18, f13, rmm
csrrs x17, fflags, x0
sltu x18, x20, x16
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 13(x11)
fli.s f14, -1.0
csrrs x16, fflags, x0
fcvt.s.l f13, x14, rdn
csrrs x13, fflags, x0
fcvt.w.s x15, f18, rtz
csrrs x16, fflags, x0
fmin.s f13, f16, f13
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x14
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
li x12, 2415919069
li x20, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x19, (x12)
li x9, 2415919036
flw f18, 13(x9)
csrrs x17, fflags, x0
fcvt.lu.s x19, f19, rne
csrrs x19, fflags, x0
li x12, 2415919061
sd x19, 5(x12)
fltq.s x19, f13, f18
csrrs x20, fflags, x0
c.or x13, x15
fli.d f15, 0x1.0p-3
csrrs x18, fflags, x0
fli.d f19, 0x1.0p-15
csrrs x17, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 4(x8)
sllw x17, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 1072
fence.i
sext.b x17, x18
li x10, 2415919054
fld f20, 15(x10)
csrrs x14, fflags, x0
li x12, 2415919055
lb x16, 6(x12)
binvi x17, x14, 5
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x13, -1266
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x19
fence.i
li x12, 2415919032
amoand.d.aq x15, x15, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x16, x15, 825
fli.d f18, 1.75
csrrs x14, fflags, x0
li x8, 2415919058
fsw f13, 9(x8)
csrrs x20, fflags, x0
li x11, 2415919068
lbu x19, 2(x11)
fsgnj.d f20, f15, f17
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
srli x17, x16, 39
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x18, x13, 400
flt.s x20, f14, f17
csrrs x17, fflags, x0
sh3add.uw x20, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x16, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x15
li x10, 2415919054
fsd f15, 8(x10)
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x19, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rdn
csrrs x20, fflags, x0
csrrci x18, dpc, 26
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x14, 1521
fence.i
sraw x17, x13, x16
divuw x13, x18, x16
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
mulw x18, x14, x15
fcvt.w.d x20, f18, dyn
csrrs x19, fflags, x0
minu x20, x18, x18
c.mv x16, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x14, fflags, x0
fltq.d x19, f13, f16
csrrs x20, fflags, x0
fmadd.s f16, f20, f17, f20, rtz
csrrs x19, fflags, x0
ctz x14, x17
fmul.d f14, f15, f14, rtz
csrrs x19, fflags, x0
li x2, 2415919052
c.sdsp x18, 0(sp)
c.add x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f15, f19, f15, f19, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence r, rw
fmaxm.s f19, f13, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x17, f16, f18
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x20, x14
fdiv.d f18, f17, f17, rne
csrrs x18, fflags, x0
srli x14, x14, 7
c.sub x13, x13
fence orw, or
flt.d x18, f13, f15
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x16, x16
fcvt.lu.s x18, f17, dyn
csrrs x19, fflags, x0
fsgnjx.d f13, f20, f20
csrrs x17, fflags, x0
fminm.d f14, f15, f20
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, -13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 63
fadd.d f19, f17, f17, rtz
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x18, x19, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x13
li x8, 2415919057
amomin.d.aq x19, x13, (x8)
zext.h x17, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x19, -321
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x19, x19, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x16
li x9, 2415919068
amomax.d.aq x17, x18, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x20, x13, (x9)
fence.i
li x11, 2415919041
amoand.w x13, x13, (x11)
lui x19, 528384
fnmsub.s f17, f19, f16, f16, rtz
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x19, x18
c.li x18, 0
mulh x15, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fence.i
li x8, 2415919070
amominu.w.aq x16, x15, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x19, x13, x16
fcvt.s.d f19, f19, rne
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1553124017 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2378543167 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x14, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -19
srai x19, x15, 9
binvi x15, x19, 63
c.addi x14, -14
fcvt.d.l f17, x15, rne
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x13, x14, (x8)
fcvt.d.l f16, x14, rdn
csrrs x13, fflags, x0
fmax.d f13, f13, f13
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, 1
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f19, f16, f16
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x19, x20
divuw x14, x16, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rdn
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x19, x19, x17
fmin.d f18, f16, f16
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x19, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x16
csrrwi x16, dpc, 15
sll x14, x14, x20
li x9, 2415919045
sd x13, 4(x9)
fnmsub.s f18, f19, f16, f20, rmm
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x16, x13
srlw x16, x17, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x14, x17, (x9)
fcvtmod.w.d x16, f20, rtz
csrrs x15, fflags, x0
clzw x18, x17
fence.i
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 10(x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f19, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.w f14, x18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvtmod.w.d x14, f15, rtz
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x17
li x11, 2415919046
c.ld x15, 0(x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x17, x13
fminm.s f18, f15, f19
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
fcvt.wu.d x16, f17, dyn
csrrs x19, fflags, x0
froundnx.d f17, f16, rup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x18, (x10)
fsgnjx.s f17, f14, f14
csrrs x17, fflags, x0
li x8, 2415919048
fsd f15, 12(x8)
csrrs x16, fflags, x0
remuw x13, x16, x15
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x17
lui x20, 552960
li x9, 2415919057
c.lw x15, 0(x9)
divu x17, x14, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x20, (x11)
fmv.w.x f14, x15
csrrs x19, fflags, x0
sh1add x20, x15, x17
li x10, 2415919057
amoand.d.rl x18, x18, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x16, x15
fmax.d f19, f17, f13
csrrs x19, fflags, x0
fence.i
li x11, 2415919038
amoadd.d x14, x13, (x11)
li x9, 2415919051
flw f15, 15(x9)
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x14, x15, -894
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
clzw x19, x13
fence.i
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 13(x11)
flt.s x16, f13, f16
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x16, x19, (x8)
fli.s f16, 16.0
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x14
li x9, 2415919071
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x19, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x15, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x18
slli x20, x16, 40
li x8, 2415919071
amoswap.w x18, x19, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh2add x16, x19, x17
li x2, 2415919068
c.ldsp x15, 8(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x15
fcvt.w.d x13, f13, dyn
csrrs x13, fflags, x0
add.uw x19, x17, x18
li x10, 2415919046
amominu.w.rl x16, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
srli x15, x18, 27
sh2add x18, x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f14, f19, f20
csrrs x19, fflags, x0
cpop x19, x19
fnmsub.d f20, f13, f17, f18, rne
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
xori x16, x17, 1362
fltq.s x20, f17, f16
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x16
fsgnjn.d f18, f14, f15
csrrs x17, fflags, x0
fnmsub.s f14, f13, f15, f19, rne
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x17
li x12, 2415919033
amoand.d.aq x15, x15, (x12)
fmadd.s f13, f16, f17, f20, rmm
csrrs x14, fflags, x0
sext.b x17, x17
flt.s x19, f13, f20
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 8
fsgnj.s f17, f17, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x17, f14, f17
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
addi x20, x14, 233
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.s f17, f16, f16
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f19, f17, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f17, f14, f18
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
bclri x14, x14, 34
li x8, 2415919059
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x16, (x8)
bclri x18, x19, 42
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 14
li x9, 2415919036
sw x13, 12(x9)
li x12, 2415919050
ld x18, 14(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 5568233751623302427 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x19, x18, x15
slliw x16, x13, 21
add.uw x18, x17, x13
c.ebreak
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, dyn
csrrs x15, fflags, x0
andi x13, x20, 1491
fcvt.d.wu f18, x16
csrrs x18, fflags, x0
or x16, x15, x15
fcvt.wu.d x20, f19, dyn
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x20, x19, (x10)
mulhsu x13, x14, x16
c.addw x15, x13
li x10, 2415919061
amoadd.d.rl x16, x18, (x10)
fminm.d f18, f18, f16
csrrs x19, fflags, x0
srl x18, x14, x19
max x19, x19, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, -1697
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x13
fsub.d f13, f14, f17, dyn
csrrs x19, fflags, x0
fmul.s f13, f20, f18, rmm
csrrs x18, fflags, x0
li x8, 2415919036
amoand.w.aq x20, x18, (x8)
fltq.d x20, f13, f18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f16, x19, dyn
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x14, (x11)
fcvt.l.s x20, f19, dyn
csrrs x20, fflags, x0
li x10, 2415919042
amoor.w.aqrl x17, x17, (x10)
fnmsub.d f13, f19, f14, f15, dyn
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x20
sraiw x15, x19, 29
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bext x20, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x16, x15, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
add x18, x18, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x19, 1735
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x20, (x10)
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x19, (x10)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x19
fleq.s x20, f15, f14
csrrs x15, fflags, x0
bclri x13, x15, 34
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
maxu x18, x13, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.d x15, f13
csrrs x19, fflags, x0
fsub.s f15, f14, f20, dyn
csrrs x15, fflags, x0
fcvt.l.s x14, f20, rup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x13, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x19, x15, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x16, (x11)
cpopw x15, x17
c.or x15, x15
li x9, 2415919041
amomaxu.w x20, x19, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x17, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sll x20, x15, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, rdn
csrrs x19, fflags, x0
mul x17, x15, x14
cpopw x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x17, f13, rup
csrrs x19, fflags, x0
binv x19, x17, x20
sub x15, x19, x14
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 7(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x19, 1618
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 16(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
or x20, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919046
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x17, (x8)
fcvt.wu.d x14, f18, dyn
csrrs x16, fflags, x0
fsub.s f14, f20, f16, rmm
csrrs x17, fflags, x0
li x10, 2415919053
sb x19, 3(x10)
fmv.d.x f14, x14
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x15
li x11, 2415919051
li x17, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x17, (x11)
c.srli x13, 10
c.addi16sp sp, 16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x17, x20, (x9)
fsgnj.d f15, f16, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
sllw x13, x14, x17
fence iorw, iow
li x10, 2415919059
li x15, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x20, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 22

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