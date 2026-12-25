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
li x13, 0x2200a67b8c0af73b
li x14, 0xe3e791e0476845a9
li x15, 0xb75e91ae16d30fa2
li x16, 0xb92ded8497263bd7
li x17, 0x1d1cd434de6de438
li x18, 0x2709e118c79d622f
li x19, 0xdb0b265152d6fd92
li x20, 0xb93793e662bfb1ee
li x8, 0xdbfc024c6adf599c
fmv.d.x f13, x8
li x8, 0xf4581465422bbf09
fmv.d.x f14, x8
li x8, 0xd5432c1949dec409
fmv.d.x f15, x8
li x8, 0x1c7acc2e5b0db3
fmv.d.x f16, x8
li x8, 0xd4b4825930a35148
fmv.d.x f17, x8
li x8, 0xc68989ffdc81a0d5
fmv.d.x f18, x8
li x8, 0x239e87fb7ef14666
fmv.d.x f19, x8
li x8, 0xa5fa974c6721f332
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71f21ec1bed7bd4a
sd x10, 0(x9)
li x10, 0x6fee05d65f64e35d
sd x10, 8(x9)
li x10, 0xc92217e69108ea1
sd x10, 16(x9)
li x10, 0x3cf11e9e1cd5b1bc
sd x10, 24(x9)
li x10, 0x129f3717fd5c78dc
sd x10, 32(x9)
li x10, 0x1845e96488c96fbf
sd x10, 40(x9)
li x10, 0x1cd6a3b04b3bd520
sd x10, 48(x9)
li x10, 0x37247fe54a3b1bda
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919050
amoxor.d.rl x18, x13, (x10)
fleq.d x15, f18, f17
csrrs x13, fflags, x0
srlw x18, x20, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
lui x16, 368640
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x8, 2415919038
sd x18, 9(x8)
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x17, x19
fli.s f16, 0x1.0p-4
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x17, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x15, x19
fnmsub.s f20, f16, f16, f13, rne
csrrs x15, fflags, x0
li x8, 2415919072
amoor.w.rl x20, x14, (x8)
lui x13, 167936
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x15
feq.s x19, f14, f15
csrrs x14, fflags, x0
slliw x13, x18, 19
orc.b x19, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x11, 2415919055
amoadd.d.aqrl x16, x18, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x13
lui x16, 245760
divu x17, x14, x17
c.mv x19, x17
sub x20, x15, x15
c.addw x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x19, 31
bclri x16, x20, 47
li x11, 2415919066
amoxor.d x16, x20, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x14, x18, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x18, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x17
mulh x14, x14, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 43
fmax.d f14, f17, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
flt.d x20, f16, f14
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpop x20, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x19
lui x19, 339968
rem x18, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2128787953 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3329647858 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 13(x11)
fdiv.d f17, f20, f20, dyn
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rdn
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x16, x16
c.mv x14, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x14, x14
sh2add.uw x20, x13, x19
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x19
add.uw x13, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f13, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f18, f19, f13
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x14, fflags, x0
fmv.d.x f19, x15
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x14, x19, x20
li x8, 2415919069
c.ld x13, 8(x8)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 6(x9)
bseti x13, x20, 8
clz x20, x18
c.li x15, -26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x14
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 5(x10)
csrrs x16, fflags, x0
addiw x18, x14, -4
c.li x16, 30
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
c.addi x16, 24
orc.b x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh3add.uw x17, x19, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fmsub.s f20, f15, f20, f15, rdn
csrrs x18, fflags, x0
fcvt.d.s f18, f17
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x13, x20
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f20, f17, f15
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x13, x17
fmaxm.s f18, f13, f14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f16, f18, rtz
csrrs x20, fflags, x0
li x10, 2415919061
amoadd.d.aqrl x18, x19, (x10)
fleq.s x14, f19, f20
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x20, fflags, x0
mulhu x19, x14, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
cpopw x15, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x16, x15, 386
or x18, x18, x17
fence.i
fmaxm.s f17, f18, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x19, 0xc
fcvt.d.l f16, x17, rdn
csrrs x16, fflags, x0
fmsub.s f18, f13, f20, f17, rmm
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x15, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x20, x14, x19
fsqrt.s f18, f15, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh1add.uw x14, x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x20, x13
c.sub x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, dyn
csrrs x19, fflags, x0
ctz x15, x17
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 1(x11)
sh1add x19, x16, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x18, x17
srliw x13, x15, 27
fcvt.lu.s x14, f14, rtz
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
fnmadd.s f13, f20, f20, f15, rne
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 32
fmaxm.d f18, f15, f20
csrrs x20, fflags, x0
srlw x16, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f19, f18, f17
csrrs x16, fflags, x0
c.addiw x18, -15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f15, f17, f18
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x19, 50
fcvt.d.l f20, x17, rup
csrrs x18, fflags, x0
csrrsi x13, time, 30
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f16, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 0(x12)
fence.i
fcvt.wu.d x14, f19, rtz
csrrs x20, fflags, x0
c.subw x14, x14
sh1add x14, x20, x15
fence.i
fnmadd.s f14, f14, f19, f18, rup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x19, x19, x19
li x12, 2415919068
lb x20, 8(x12)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 1(x8)
bext x20, x17, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x16, 1523
bclri x20, x19, 49
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x17, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x17, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x14, x16, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x20, x14, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x20, x18, x14
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x15
fmadd.s f14, f13, f13, f16, rup
csrrs x20, fflags, x0
add.uw x13, x17, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
fmul.s f16, f13, f13, rdn
csrrs x17, fflags, x0
zext.h x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x16, x15, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fcvt.s.d f17, f19, rup
csrrs x13, fflags, x0
fleq.s x15, f15, f19
csrrs x19, fflags, x0
fence.i
fnmsub.d f20, f16, f16, f17, dyn
csrrs x19, fflags, x0
mulh x20, x14, x17
fle.s x15, f17, f16
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
c.add x20, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x18, (x9)
c.mv x14, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x13, x13
srliw x13, x16, 17
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x10)
li x12, 2415919059
ld x20, 11(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
bext x15, x16, x16
fcvt.d.lu f17, x14, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -609518529086028540 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 5451743742816954106 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919049
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x17, (x11)
li x10, 2415919042
c.ld x13, 16(x10)
sh1add.uw x18, x13, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x18, x16, x19
fmul.s f14, f20, f14, rne
csrrs x17, fflags, x0
fmsub.s f17, f15, f18, f16, rup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x16, rtz
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x15, x20, x17
sh1add.uw x18, x14, x17
fleq.d x13, f15, f18
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x17, (x11)
bclri x14, x19, 48
fmin.s f20, f15, f15
csrrs x17, fflags, x0
divu x20, x15, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x14
fsgnjn.d f19, f16, f18
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x15, x19, (x11)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x20
li x11, 2415919070
amomaxu.d.aqrl x15, x18, (x11)
zext.h x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 0(x10)
fdiv.s f15, f20, f20, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f18, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x14, x20, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 8
fcvt.l.s x13, f14, rtz
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x13, 15
fmax.d f19, f16, f17
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x18, -1912
fmax.s f13, f17, f14
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x18
sh3add.uw x15, x19, x16
sh3add.uw x20, x14, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x17, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x18
c.li x18, 27
li x10, 2415919061
amomaxu.d.aq x15, x19, (x10)
fmaxm.s f16, f20, f20
csrrs x17, fflags, x0
li x11, 2415919057
sw x15, 8(x11)
fnmsub.s f18, f16, f19, f20, dyn
csrrs x20, fflags, x0
c.nop
fcvt.s.d f17, f15, dyn
csrrs x18, fflags, x0
li x2, 2415919067
c.lwsp x19, 8(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x15, x18, x16
fnmsub.d f14, f20, f16, f18, dyn
csrrs x20, fflags, x0
fcvt.s.d f17, f14, dyn
csrrs x19, fflags, x0
fmsub.s f18, f20, f13, f13, dyn
csrrs x20, fflags, x0
csrrwi x18, mtval2, 14
li x15, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x13, (x9)
fround.d f20, f17, rne
csrrs x15, fflags, x0
fcvt.l.d x19, f14, rdn
csrrs x13, fflags, x0
fleq.s x15, f15, f15
csrrs x20, fflags, x0
ori x15, x14, 1741
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x13
fsub.s f13, f13, f16, rtz
csrrs x19, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f15, x20
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x10, 2415919035
fsd f15, 9(x10)
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srli x20, x17, 44
fle.s x15, f16, f19
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x20, x20, x16
li x11, 2415919053
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x15, (x11)
fltq.s x18, f19, f19
csrrs x13, fflags, x0
mul x17, x17, x19
c.li x14, 29
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x14
slli x13, x19, 8
srli x13, x17, 41
feq.s x19, f19, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032
c.sdsp x16, 8(sp)
feq.s x17, f13, f19
csrrs x19, fflags, x0
c.ebreak
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f16, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fcvt.s.w f14, x14, dyn
csrrs x20, fflags, x0
fli.d f13, 1.0
csrrs x15, fflags, x0
slti x20, x14, -860
li x12, 2415919040
lbu x15, 12(x12)
fcvt.d.lu f17, x19, dyn
csrrs x19, fflags, x0
li x9, 2415919035
fld f14, 15(x9)
csrrs x19, fflags, x0
li x12, 2415919064
amoor.d.aqrl x16, x17, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
c.srli x13, 35
fclass.s x15, f17
csrrs x16, fflags, x0
c.addi x20, 3
froundnx.d f14, f15, rdn
csrrs x16, fflags, x0
fnmsub.d f13, f14, f14, f18, rtz
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x17
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 4(x11)
fnmadd.d f15, f15, f17, f13, rmm
csrrs x13, fflags, x0
c.sub x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x14
fence.i
li x10, 2415919035
li x14, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x16, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x17, x14
csrrsi x15, dscratch0, 9
lui x19, 1003520
li x11, 2415919054
fld f20, 11(x11)
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x10)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)
li x10, 2415919049
sb x16, 2(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x14, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x14, (x8)
bexti x17, x16, 37
fcvt.d.l f14, x19, dyn
csrrs x15, fflags, x0
li x11, 2415919059
c.lw x15, 4(x11)
c.li x15, 19
li x11, 2415919035
amomin.w.aq x17, x20, (x11)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x15, 8
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x18, -1746
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x14, x19, 1410
li x19, -1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 31
feq.s x13, f15, f19
csrrs x15, fflags, x0
fence.i
fmaxm.s f15, f13, f15
csrrs x16, fflags, x0
fadd.d f14, f17, f14, rne
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x14, x13, x18
fcvt.l.s x18, f20, dyn
csrrs x17, fflags, x0
flt.s x19, f14, f17
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xor x16, x15, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x13, x13, x15
fnmadd.s f19, f18, f14, f14, rup
csrrs x13, fflags, x0
c.li x13, -19
fli.s f15, -1.0
csrrs x16, fflags, x0
sext.h x16, x18
fence ir, o
lui x15, 331776
fence.i
li x10, 2415919043
fld f14, 6(x10)
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x18, x17, (x8)
c.nop
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x13, x19, (x8)
maxu x18, x13, x18
sllw x19, x14, x20
sh1add x13, x19, x15
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 2(x10)
csrrs x20, fflags, x0
fsgnjx.d f15, f14, f15
csrrs x18, fflags, x0
clz x13, x13
fround.s f18, f15, dyn
csrrs x18, fflags, x0
fminm.s f16, f14, f19
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x13
li x10, 2415919070
amoswap.d.aq x20, x18, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x17, x16, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x15, 40
slt x16, x17, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x20
bclr x19, x17, x15
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f19, f15, f15
csrrs x15, fflags, x0
fcvt.wu.s x17, f19, rmm
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x18, 1419
clzw x17, x13
fleq.s x18, f16, f16
csrrs x14, fflags, x0
li x8, 2415919037
amomaxu.d.aq x16, x13, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x15, x18, (x11)
li x2, 2415919054
c.ldsp x16, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.h x13, x18
fence.i
lui x19, 831488
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x13, -2002
fcvt.d.wu f17, x18
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltiu x14, x20, -348
fcvt.d.w f14, x20
csrrs x16, fflags, x0
csrrwi x19, time, 28
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
c.li x18, 9
li x14, 1 # SDModel boundary_value: integer boundary operand
bseti x20, x14, 15
c.xor x14, x14
fli.s f14, 1.25
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x19, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919053
amomaxu.w x13, x20, (x8)
li x2, 2415919048
c.ldsp x14, 8(sp)
li x12, 2415919039
amomax.d x17, x17, (x12)
cpop x18, x15
c.ebreak
fnmadd.s f14, f14, f14, f18, rmm
csrrs x18, fflags, x0
li x10, 2415919034
lw x20, 16(x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x16
fsgnjn.d f13, f16, f19
csrrs x13, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x18, (x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x16, -434
li x8, 2415919064
c.sd x15, 8(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x19, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919044
amominu.d.rl x13, x13, (x10)
c.xor x13, x15
sltiu x13, x16, -2033
fmaxm.d f14, f17, f17
csrrs x15, fflags, x0
mulh x20, x13, x16
c.srai x15, 45
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x17
c.add x13, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x13, 5
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x15, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x13, x18
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 16(x8)
csrrs x17, fflags, x0
fsgnjx.d f13, f20, f16
csrrs x14, fflags, x0
slliw x15, x20, 9
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x15, x13, x18
sllw x14, x19, x17
li x11, 2415919068
amomin.d.aqrl x16, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.s f17, f17, f16
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sext.b x13, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x17, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
maxu x20, x15, x19
and x19, x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, dyn
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x14, x19
divuw x13, x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x16
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
fmax.d f15, f20, f16
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x16
li x9, 2415919035
li x13, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x13, (x9)
fle.d x15, f14, f19
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fence.tso
addw x13, x19, x15
li x8, 2415919061
li x13, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x20, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
cpopw x18, x15
srlw x19, x17, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f19, f19, f19, f16, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f20, f19, f18, rdn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919058
flw f19, 11(x8)
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x13, x16, (x8)
fsub.s f13, f18, f14, rup
csrrs x18, fflags, x0
fnmadd.d f20, f17, f13, f18, rup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
li x11, 2415919065
amoand.d x13, x19, (x11)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 15(x11)
sra x20, x16, x16
li x11, 2415919067
sh x16, 4(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
bset x18, x19, x19
fcvt.s.d f19, f17, dyn
csrrs x14, fflags, x0
li x9, 2415919040
amomaxu.w.aq x17, x18, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 2
sh2add.uw x13, x14, x20
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x13
c.nop
flt.s x15, f17, f17
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x13, fflags, x0
li x12, 2415919065
ld x18, 3(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x18, x19, x15
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 13(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -12
li x2, 2415919042
c.lwsp x16, 8(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 48
fnmsub.s f13, f20, f19, f19, dyn
csrrs x14, fflags, x0
sra x18, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x20, x14
sltiu x15, x17, 201
c.mv x20, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x17, 24
fli.d f15, 3.0
csrrs x13, fflags, x0
li x11, 2415919042
lb x14, 6(x11)
li x10, 2415919061
c.ld x13, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
xori x17, x18, -1906
divuw x20, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033
amoand.w.aqrl x20, x13, (x8)
froundnx.d f19, f18, rdn
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x14, 5
ctz x17, x18
li x10, 2415919055
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x18, (x10)
c.mv x18, x14
feq.s x20, f20, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x13, x18, x18
fcvt.s.wu f17, x17, rmm
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x14, fflags, x0
li x12, 2415919062
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x13, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x18, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x14, x20, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x9, 2415919066
sw x20, 7(x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 19
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x18, x19, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, 26
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 46
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x17
fcvt.d.s f19, f17
csrrs x16, fflags, x0
fsgnj.s f19, f18, f13
csrrs x19, fflags, x0
fsgnjn.d f15, f13, f20
csrrs x13, fflags, x0
sraw x13, x14, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x19, x15
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 29
fence.i
fcvt.d.l f16, x17, rtz
csrrs x19, fflags, x0
fcvt.lu.s x15, f14, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919054
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x16, (x8)
srlw x17, x14, x20
c.or x14, x13
fleq.d x19, f14, f13
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 2
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, rne
csrrs x20, fflags, x0
srlw x20, x16, x13
c.li x16, -10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fnmsub.d f17, f17, f15, f20, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f14, f20, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f17, f19, f13, f16, rmm
csrrs x20, fflags, x0
sext.h x18, x13
divuw x18, x13, x20
flt.d x15, f15, f17
csrrs x18, fflags, x0
c.subw x14, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x20, x17, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x13, x18, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x13, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
div x17, x13, x18
sra x16, x20, x16
addi x17, x14, 712
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 20
srliw x18, x13, 6
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x18, x19, x19
c.sub x15, x15
fnmsub.s f16, f14, f14, f16, dyn
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, dyn
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x14, x18, (x12)
fence io, r
li x8, 2415919038
lb x20, 12(x8)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 10(x8)
sh3add.uw x17, x15, x20
fminm.d f20, f19, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
bset x14, x17, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
subw x16, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x19, x18
fcvt.lu.s x13, f18, rmm
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x19
li x12, 2415919072
amoand.d.rl x15, x15, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8755428842487120954 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -8026943751988831518 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919068
amoand.w x18, x17, (x11)
sh1add x16, x19, x20
fsgnj.d f20, f13, f13
csrrs x17, fflags, x0
li x11, 2415919063
amoand.d x18, x15, (x11)
fadd.d f18, f14, f14, rne
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x13, x16, 19
mulhsu x17, x20, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x13, x18, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2394822980 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4273445301 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x18, f13, f18
csrrs x18, fflags, x0
fnmadd.s f20, f16, f15, f19, rup
csrrs x16, fflags, x0
li x10, 2415919045
amominu.w x15, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x16, 55
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x20, fflags, x0
fcvt.lu.s x15, f17, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh2add x13, x15, x16
bclr x18, x20, x17
fcvt.s.wu f13, x13, rtz
csrrs x13, fflags, x0
li x10, 2415919069
lw x14, 9(x10)
fmv.w.x f20, x13
csrrs x20, fflags, x0
li x8, 2415919050
amomaxu.d.aqrl x14, x16, (x8)
li x12, 2415919040
ld x15, 10(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 31
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 10(x11)
bclri x13, x19, 6
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x18, (x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, rne
csrrs x17, fflags, x0
fsgnj.s f19, f20, f20
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 29
fcvt.d.wu f14, x15
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x19, x18, -815
fleq.d x17, f19, f15
csrrs x13, fflags, x0
fcvt.wu.d x20, f16, dyn
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 60
c.srai x15, 29
fsgnj.d f17, f18, f19
csrrs x20, fflags, x0
fmadd.d f16, f16, f14, f13, dyn
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 6
froundnx.s f19, f14, rup
csrrs x15, fflags, x0
fnmsub.d f15, f20, f20, f13, dyn
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x20, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
max x15, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0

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