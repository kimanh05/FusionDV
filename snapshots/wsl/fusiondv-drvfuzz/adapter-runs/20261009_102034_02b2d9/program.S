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
li x13, 0x55b29bd3fc6a8281
li x14, 0xd4a64d4c8411d7b5
li x15, 0x3a8b1415e81ae8dc
li x16, 0x6e4b3c40cf3a37a4
li x17, 0x4899cff04d3b337
li x18, 0x3acf529c6662472
li x19, 0xd72132af1826cc8c
li x20, 0xfce58398c4a87ad9
li x8, 0x5822de0fdd7fa985
fmv.d.x f13, x8
li x8, 0x458d230a8bcf81d6
fmv.d.x f14, x8
li x8, 0x2d7f4c8e1ce6201e
fmv.d.x f15, x8
li x8, 0xc8677c07ee57cbac
fmv.d.x f16, x8
li x8, 0x2f5172eea3a96cf6
fmv.d.x f17, x8
li x8, 0xc7165e8d5c267740
fmv.d.x f18, x8
li x8, 0xf4bee92836288de
fmv.d.x f19, x8
li x8, 0x59f75c80b5a25552
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe5c58f16812ed2a4
sd x10, 0(x9)
li x10, 0x617731a6e8fb86e
sd x10, 8(x9)
li x10, 0x43dd54b930d1119b
sd x10, 16(x9)
li x10, 0x2fdc28cde758514b
sd x10, 24(x9)
li x10, 0xbd62cf2b1d94395b
sd x10, 32(x9)
li x10, 0xd4dab150e1fb87aa
sd x10, 40(x9)
li x10, 0x9ab10f366695e68e
sd x10, 48(x9)
li x10, 0xb5b250a1e111d6a6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f19, f19, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2477793449 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1259234250 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f13, f14, f14
csrrs x15, fflags, x0
fmax.d f17, f13, f17
csrrs x20, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x20, x20, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 24
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x15, x17, x18
c.addiw x15, 1
fli.d f16, 4.0
csrrs x15, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 6(x12)
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 43
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f18, f15, f20, rtz
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srai x15, 55
li x12, 2415919044
lh x18, 3(x12)
fcvt.wu.s x15, f20, dyn
csrrs x15, fflags, x0
fence.i
fcvt.d.wu f15, x16
csrrs x17, fflags, x0
li x11, 2415919038
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x20, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x15, x17, x13
fence.tso
xor x14, x13, x16
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
srli x17, x17, 50
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rup
csrrs x19, fflags, x0
mul x20, x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
bexti x15, x20, 61
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x16, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x13, x13
fltq.d x14, f15, f15
csrrs x17, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 13(x12)
li x11, 2415919041
amomaxu.w.rl x15, x15, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x19, -1404
fmsub.d f15, f18, f16, f15, rup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 719
fcvt.s.l f16, x15, dyn
csrrs x14, fflags, x0
slli x17, x13, 16
fmsub.s f20, f19, f19, f17, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x13, x13
addw x18, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x14, 886
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x18, f20, f20
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x17, x15, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x19, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x16, x14
li x8, 2415919045
c.lw x13, 12(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x18, x20, x18
fltq.s x17, f19, f14
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x20, x17, x14
slt x15, x13, x18
fltq.s x17, f19, f17
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, -20
fsgnjn.d f15, f16, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x14, x13, x13
li x10, 2415919045
sd x17, 11(x10)
fmul.s f15, f18, f18, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
addw x19, x18, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x17, x14, x18
fmaxm.d f15, f17, f19
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x13, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
ctz x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x18, 14
li x12, 2415919065
fsw f17, 5(x12)
csrrs x20, fflags, x0
srai x15, x13, 59
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x19, x19, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x18, x18, x15
fsgnjn.s f14, f18, f16
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f20, f19, f14
csrrs x14, fflags, x0
froundnx.d f17, f20, rdn
csrrs x16, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, dyn
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence r, o
srliw x13, x15, 7
fsub.s f14, f18, f18, rup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f18, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
bseti x16, x17, 57
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x17, (x9)
c.subw x14, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x17, (x12)
fmv.x.d x16, f19
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x15, -287
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f15, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 56
c.add x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f17, f18, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x13, x18, x16
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x16, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x18, x16, (x8)
mulhu x13, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f18, 0.25
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, rdn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f20, f14, f14
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x20, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f20, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 15(x12)
li x10, 2415919044
amoxor.d.aqrl x17, x17, (x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x20, x14, x15
fmadd.d f17, f19, f18, f18, rne
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x14
froundnx.d f17, f20, dyn
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rtz
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x13, x19
subw x13, x18, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x14, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f17, f15, f15, f18, rtz
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x19, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x20, (x12)
fmul.d f18, f14, f14, rmm
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x14, x17, -972
fltq.d x18, f14, f13
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, -29
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x17, 51
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2935202056498825934 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh2add x18, x15, x18
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x14, -1437
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x19
slli x15, x13, 54
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x14, x17
li x11, 2415919046
fsd f14, 12(x11)
csrrs x17, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 2(x11)
csrrs x19, fflags, x0
flt.s x18, f17, f20
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x14, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
sh1add.uw x20, x16, x14
li x11, 2415919055
c.lw x14, 12(x11)
lui x17, 462848
fdiv.s f19, f14, f16, rdn
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x16, x16
fround.s f17, f13, rdn
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 16
srliw x14, x17, 4
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 2(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 13
li x10, 2415919035
c.ld x15, 16(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x20, (x8)
fsgnjx.s f14, f15, f15
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x17, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x13, (x10)
slli.uw x18, x19, 36
fence.i
li x12, 2415919066
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x18, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x16
c.slli x18, 6
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 20
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x13, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
slt x17, x20, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x15, (x11)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x19, x19
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x17, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh1add x20, x17, x15
fence.tso
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x19, fflags, x0
bclri x20, x19, 36
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x20
li x11, 2415919050
amoadd.w.aqrl x19, x19, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
sltiu x15, x20, -497
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f19, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 22
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 12(x11)
fminm.s f20, f20, f19
csrrs x14, fflags, x0
li x8, 2415919042
ld x20, 2(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x16
csrrs x17, fflags, x0
bext x14, x17, x13
li x10, 2415919045
li x17, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x14, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x17, 6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x15, (x8)
li x10, 2415919070
lwu x13, 11(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x18, 6
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, dyn
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x14
li x2, 2415919040
c.swsp x18, 4(sp)
fence.i
li x9, 2415919032
amomin.w.aqrl x14, x19, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x13, 0xfffe6
fcvt.d.lu f14, x19, dyn
csrrs x13, fflags, x0
c.li x18, -23
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 10(x8)
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f20, f19, f17
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x17, x17
divuw x15, x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x16, 0xffff5
fmsub.d f19, f16, f18, f16, dyn
csrrs x17, fflags, x0
fltq.s x15, f20, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919047
fsw f16, 8(x9)
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x15, 21
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x17, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, 21
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x16, x19
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x18, 6
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x19, x20
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x19
fround.d f13, f17, dyn
csrrs x13, fflags, x0
li x8, 2415919069
amomin.d x15, x14, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x18, -583
fadd.s f18, f14, f19, rne
csrrs x20, fflags, x0
fmaxm.d f18, f18, f13
csrrs x20, fflags, x0
li x10, 2415919053
c.sw x14, 8(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x15
fsgnjn.s f19, f16, f13
csrrs x18, fflags, x0
fltq.d x18, f14, f20
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x10, 2415919038
amoadd.d.aqrl x15, x14, (x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.d f18, f16, f16
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x14
fmaxm.d f14, f13, f20
csrrs x17, fflags, x0
li x8, 2415919050
fsd f15, 14(x8)
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x11)
fmsub.d f16, f20, f20, f19, rmm
csrrs x19, fflags, x0
c.subw x15, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x20, x18, (x11)
fnmsub.s f14, f14, f14, f13, rne
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x15, x20, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x14, x14
fminm.s f13, f15, f14
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x14, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x20
fmaxm.s f19, f19, f19
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x11, 2415919038
sh x16, 0(x11)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 9(x10)
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 2(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
clz x19, x17
c.nop
li x13, 1 # SDModel boundary_value: integer boundary operand
max x14, x13, x17
cpop x19, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x19, 486
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x18, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, rmm
csrrs x20, fflags, x0
slt x16, x18, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x16
sh3add x16, x16, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x20, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f17, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 11(x9)
csrrs x13, fflags, x0
fcvt.d.lu f19, x18, rup
csrrs x16, fflags, x0
li x8, 2415919056
lh x20, 4(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
zext.h x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x9, 2415919038
amomaxu.w x13, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f16, f18, dyn
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x13, x16, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x14, x16
c.nop
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 7(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x19
c.and x15, x15
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x19, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f13, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x9, 2415919050
li x19, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x15, (x9)
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 31
fltq.s x20, f17, f19
csrrs x17, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 2(x9)
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x16, x14, (x8)
fmul.s f14, f18, f14, rmm
csrrs x14, fflags, x0
li x10, 2415919062
li x14, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x16, (x10)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 48
fltq.d x19, f19, f13
csrrs x20, fflags, x0
fsgnj.d f19, f16, f16
csrrs x16, fflags, x0
fence iow, iw
fnmadd.s f17, f14, f14, f17, dyn
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x19, x14
fli.s f19, 256.0
csrrs x17, fflags, x0
li x9, 2415919046
amoswap.w x18, x17, (x9)
li x8, 2415919054
amominu.d.aqrl x17, x18, (x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x16, 276
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x16, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add x13, x15, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x15, 86
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 10(x11)
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x14
fence ir, iorw
fence iow, orw
sext.h x13, x15
fence.i
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x20, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x20, fflags, x0
add x20, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f20, f17, f19, f19, dyn
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x17, x13, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x14, x20, -1908
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x14
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 10(x8)
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x13, x17, 1505
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x14, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f19, f13, f13
csrrs x17, fflags, x0
feq.s x19, f13, f18
csrrs x16, fflags, x0
li x10, 2415919066
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x18
c.lui x15, 0xffffe
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x19, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x14, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x18, 1415
fltq.s x20, f20, f20
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
fmaxm.s f19, f19, f15
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
li x11, 2415919071
amominu.d.rl x18, x15, (x11)
li x12, 2415919064
sh x15, 3(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add x13, x19, x14
li x12, 2415919058
c.sd x15, 8(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, 1293
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x13, x19, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x15, (x11)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2562783442 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3625365284 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 5
li x13, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x20, 1099
fcvt.d.w f17, x17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 15(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 29
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f18, f14, f14, dyn
csrrs x17, fflags, x0
li x8, 2415919041
lwu x15, 1(x8)
divu x18, x19, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x20, 1990
li x8, 2415919046
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x14, (x8)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 1(x8)
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x14, 46
fsgnjx.s f14, f20, f16
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, rtz
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 30
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x16, 2012
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 1
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x17, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x19, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x13, (x10)
li x11, 2415919059
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x15, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f14, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x19, x16, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x13, x14, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 12
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1970354466571746317 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -6654283386661311222 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x14
fleq.s x16, f20, f16
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x18, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033
amomin.w.aq x20, x18, (x8)
fence.i
flt.d x13, f16, f16
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x17, 28
orc.b x18, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x14, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x16, x20
c.addi16sp sp, 16
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x12)
csrrs x18, fflags, x0
fmin.s f15, f17, f15
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x13
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
minu x19, x20, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x19
fcvt.s.l f17, x13, dyn
csrrs x16, fflags, x0
slliw x14, x18, 28
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x14, x19
c.addi x18, 17
li x20, 0 # SDModel boundary_value: integer boundary operand
bclr x16, x20, x13
li x12, 2415919050
fsw f17, 5(x12)
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x14, (x8)
fleq.s x16, f18, f18
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x15, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x18, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x20, x19
fli.d f15, 0x1.0p-15
csrrs x19, fflags, x0
li x10, 2415919065
amoadd.w.aqrl x20, x17, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x14
fleq.s x17, f13, f18
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x19, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x13, x16, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x19, x15, x19
fmin.s f15, f20, f16
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x18, 37
fmsub.d f17, f15, f15, f20, dyn
csrrs x14, fflags, x0
feq.s x19, f20, f16
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, dyn
csrrs x18, fflags, x0
andi x15, x17, -46
sh2add x17, x14, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x17, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
c.li x19, -1
li x12, 2415919043
amoor.d.aqrl x13, x17, (x12)
fleq.d x13, f13, f17
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 3(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x18
c.addi x19, 11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f18, f13, f13
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x19, x18, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x13
li x8, 2415919046
sb x14, 3(x8)
sh1add x15, x20, x15
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 3(x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x16
srai x17, x14, 44
mul x17, x19, x16
fmsub.s f16, f15, f15, f16, rup
csrrs x19, fflags, x0
li x10, 2415919050
amoswap.w x18, x15, (x10)
fcvt.wu.s x18, f14, rne
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x19, (x9)
zext.h x13, x15
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x8)
li x12, 2415919038
amomaxu.w.aq x13, x15, (x12)
fltq.s x19, f18, f13
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 9(x9)
csrrs x14, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 7(x9)
c.nop
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x15, (x8)
fence iorw, w
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slliw x19, x15, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bclri x16, x17, 28
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8814151352227539136 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4657436117571624350 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x19, x18, x16
addi x15, x16, -948
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f14, f20, f18
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x18, 1145
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x15, x13
fltq.s x20, f18, f14
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x18, x18, -1688
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
bext x15, x19, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x19
fcvt.d.w f17, x17
csrrs x15, fflags, x0
fnmadd.s f13, f13, f15, f18, dyn
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x17
divu x20, x15, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x18, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x17
srli x18, x19, 54
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x13, x13
fmaxm.d f13, f19, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 16(x10)
csrrs x18, fflags, x0
clz x16, x13
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919070
c.lwsp x19, 4(sp)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
add x15, x18, x19
fcvt.s.lu f15, x17, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f17, f15, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, 45
li x8, 2415919038
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x16, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 60
fcvt.d.w f14, x16
csrrs x16, fflags, x0
fdiv.s f13, f13, f14, dyn
csrrs x14, fflags, x0
addw x14, x17, x18
li x12, 2415919046
amoadd.d.aqrl x16, x19, (x12)
csrrci x14, mcause, 10
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 45
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bset x19, x17, x20
fnmadd.s f17, f19, f17, f19, rmm
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 9(x8)
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x15, x13
sltu x15, x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, rup
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x15, x18
fmaxm.d f19, f13, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 14(x10)
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, -22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -7
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x10, 2415919057
fld f15, 12(x10)
csrrs x16, fflags, x0
bexti x13, x15, 61
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 16(sp)
li x9, 2415919036
c.sd x14, 8(x9)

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