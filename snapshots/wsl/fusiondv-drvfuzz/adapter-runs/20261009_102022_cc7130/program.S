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
li x13, 0xc362c9cda22be8dd
li x14, 0x1b1a82c8a7a866ea
li x15, 0x3276a3c7a686ab59
li x16, 0x5f47dc0e3de48722
li x17, 0x5a07a760dbd8264e
li x18, 0x87c271baba895843
li x19, 0x5fa903337aa994c2
li x20, 0x50f933b3ff45078b
li x8, 0x7eb63d0057884887
fmv.d.x f13, x8
li x8, 0x2bee1c351f4cd030
fmv.d.x f14, x8
li x8, 0x8a8b25459ed271c4
fmv.d.x f15, x8
li x8, 0x9338d94fc7a88aa1
fmv.d.x f16, x8
li x8, 0x3c874e83cc3ba0d2
fmv.d.x f17, x8
li x8, 0xc36a2724fa61460e
fmv.d.x f18, x8
li x8, 0x4e4aa1b668cd5211
fmv.d.x f19, x8
li x8, 0x4ddea048b82b1cf1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2baa4dd5491a64a1
sd x10, 0(x9)
li x10, 0x12fe8d062c6b71be
sd x10, 8(x9)
li x10, 0xf8d5d57930d4435e
sd x10, 16(x9)
li x10, 0x556fb024928cb28c
sd x10, 24(x9)
li x10, 0xcdb389e609c22ae6
sd x10, 32(x9)
li x10, 0xa5bde9adbc0c922a
sd x10, 40(x9)
li x10, 0x9cc55854c4ea67ee
sd x10, 48(x9)
li x10, 0xd5bb51e14b35d9b4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.l.s x14, f14, rmm
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x19, 44
fli.d f19, 0x1.0p-8
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
slli.uw x19, x13, 56
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x19, x17
li x8, 2415919032
amoand.d.aq x17, x16, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -18
li x15, 0 # SDModel boundary_value: integer boundary operand
slli x17, x15, 0
fcvt.lu.s x15, f19, rmm
csrrs x20, fflags, x0
c.or x13, x14
fleq.s x18, f17, f13
csrrs x13, fflags, x0
fli.d f20, 1.5
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x17, x14, x15
or x19, x16, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x20, x16
li x11, 2415919061
li x14, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x16, (x11)
fnmsub.s f16, f16, f14, f14, dyn
csrrs x18, fflags, x0
sltu x18, x19, x19
fsgnjn.d f14, f16, f19
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 37
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x20, x15, -1584
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x20, x16
mulhu x20, x18, x14
sh3add.uw x19, x19, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x20, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f16, f13, f17, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1961734889268319275 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -7523111321613991571 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 13(x10)
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x17, x13
sltiu x14, x15, -1561
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f19, f14, f20
csrrs x13, fflags, x0
binvi x19, x15, 1
fle.d x17, f14, f14
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh1add x16, x17, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x13
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x17
fsqrt.s f15, f20, rdn
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 15
feq.d x16, f13, f18
csrrs x14, fflags, x0
li x2, 2415919057
c.swsp x15, 0(sp)
feq.s x13, f13, f14
csrrs x13, fflags, x0
sh2add.uw x15, x19, x14
li x14, 510445393216023215
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrw x17, instret, x14
fltq.s x14, f19, f17
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x20, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, 489
li x12, 2415919060
ld x15, 2(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x19, (x11)
c.addw x14, x13
fence.i
csrrwi x14, time, 15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
bseti x20, x19, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.b x18, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x18, 630
li x10, 2415919059
amoswap.w x16, x16, (x10)
srli x17, x15, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f14, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x20, x17, 31
fcvtmod.w.d x20, f15, rtz
csrrs x13, fflags, x0
remu x20, x13, x13
fmv.x.d x18, f16
csrrs x20, fflags, x0
slli.uw x15, x14, 62
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x15, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x14
c.addiw x19, -16
sext.h x13, x16
fcvt.s.w f20, x18, rtz
csrrs x19, fflags, x0
flt.s x16, f17, f14
csrrs x16, fflags, x0
li x12, 2415919039
sd x15, 15(x12)
c.addw x15, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 0(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x15
slti x15, x18, 1386
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x19, fflags, x0
fcvt.d.w f19, x15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fli.d f20, 3.0
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x16, x20, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, dyn
csrrs x17, fflags, x0
li x11, 2415919055
ld x20, 14(x11)
fcvt.s.wu f17, x14, dyn
csrrs x13, fflags, x0
srliw x20, x14, 18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
binv x15, x17, x14
bclri x15, x16, 42
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x9, 2415919035
c.lw x15, 4(x9)
fmv.x.w x13, f15
csrrs x20, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x18
fnmadd.s f19, f16, f20, f19, rup
csrrs x20, fflags, x0
fmax.d f19, f16, f15
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x17, 57
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 1(x11)
csrrs x19, fflags, x0
li x11, 2415919034
flw f18, 4(x11)
csrrs x15, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slli.uw x13, x18, 46
fence orw, ow
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x14, x17, 18
xori x14, x14, 1747
fadd.s f20, f18, f19, rup
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 8(x8)
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x15, fflags, x0
and x20, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x16, (x12)
fence w, r
fmin.d f20, f13, f20
csrrs x18, fflags, x0
clzw x15, x13
sltu x19, x13, x19
fmadd.s f18, f18, f14, f14, rtz
csrrs x15, fflags, x0
sext.h x18, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x16
fsgnj.s f20, f13, f14
csrrs x17, fflags, x0
fcvt.s.wu f20, x20, rdn
csrrs x17, fflags, x0
fltq.s x18, f16, f14
csrrs x19, fflags, x0
li x12, 2415919051
c.lw x15, 16(x12)
fence.i
li x11, 2415919037
sw x15, 12(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x15
fsgnjx.s f20, f16, f13
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 2
fmin.d f19, f15, f20
csrrs x17, fflags, x0
fround.s f14, f18, rne
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x14, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 21
li x10, 2415919046
c.ld x14, 8(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x18, x17
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 5(x10)
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rne
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
li x10, 2415919058
amomin.d.rl x15, x16, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x15, x19
c.lui x20, 0xfffea
c.addw x14, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, rmm
csrrs x13, fflags, x0
li x12, 2415919041
sh x13, 15(x12)
fcvt.d.lu f15, x20, dyn
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x17
fence.i
fle.s x14, f14, f19
csrrs x19, fflags, x0
feq.d x14, f20, f17
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
add x13, x13, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, rup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f15, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919036
amoadd.d.aqrl x20, x19, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x14, 1503
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 31
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x18, x15, x17
min x20, x17, x13
li x8, 2415919069
amoswap.w.aqrl x18, x16, (x8)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x16
li x9, 2415919067
amoswap.w.rl x13, x19, (x9)
c.mv x17, x18
fcvt.l.d x16, f17, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, 13
sll x19, x19, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x17, x16, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
addiw x14, x14, 1822
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x15, x17
ori x15, x14, 1460
div x13, x15, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x16
fmsub.d f13, f19, f14, f13, rdn
csrrs x17, fflags, x0
lui x14, 143360
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
fnmsub.d f19, f14, f18, f18, rup
csrrs x17, fflags, x0
li x12, 2415919069
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x20, (x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x13, (x9)
li x9, 2415919048
amoswap.d x20, x14, (x9)
li x10, 2415919039
amoswap.w.rl x20, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f18, f17, f15
csrrs x16, fflags, x0
sh3add x13, x18, x18
add.uw x18, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x14, 0xffff6
binvi x14, x16, 1
remu x15, x18, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
sltiu x20, x13, -1728
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x13, -1812
c.nop
li x9, 2415919054
sw x17, 5(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x14, f15, f20
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x19, (x10)
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 6(x11)
csrrs x13, fflags, x0
fmaxm.s f13, f14, f20
csrrs x15, fflags, x0
fmaxm.d f17, f14, f20
csrrs x16, fflags, x0
sext.h x17, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x14
li x10, 2415919064
lhu x16, 9(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x13, 55
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x14, x20
fli.d f14, 0.3125
csrrs x20, fflags, x0
fcvt.d.w f15, x16
csrrs x13, fflags, x0
c.and x15, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, -8
sh2add.uw x16, x17, x14
feq.d x17, f16, f15
csrrs x13, fflags, x0
fsqrt.d f13, f17, rmm
csrrs x14, fflags, x0
lui x17, 1024000
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
fleq.s x13, f14, f20
csrrs x13, fflags, x0
li x10, 2415919035
sd x19, 2(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, dyn
csrrs x17, fflags, x0
fcvt.s.lu f15, x19, rmm
csrrs x13, fflags, x0
clzw x14, x18
c.or x14, x13
mul x16, x14, x14
li x12, 2415919051
lh x15, 15(x12)
fence.i
c.addiw x16, 1
li x8, 2415919032
c.ld x14, 8(x8)
c.add x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f17, f17, f13
csrrs x18, fflags, x0
lui x17, 61440
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, dyn
csrrs x13, fflags, x0
fli.d f14, 3.0
csrrs x13, fflags, x0
froundnx.d f16, f20, rtz
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x15, fflags, x0
sraiw x19, x19, 5
fclass.d x16, f16
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x18, (x10)
li x8, 2415919056
lwu x17, 3(x8)
fltq.d x18, f14, f19
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x16, -1858
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 6
fcvt.wu.d x18, f20, dyn
csrrs x20, fflags, x0
div x13, x13, x19
remuw x14, x13, x20
slt x14, x14, x18
li x10, 2415919034
amomin.d.aq x17, x14, (x10)
srl x16, x13, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x20, x18, x13
fsqrt.d f18, f17, rtz
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x19, fflags, x0
li x9, 2415919048
amominu.w x13, x16, (x9)
fround.d f17, f14, rtz
csrrs x15, fflags, x0
sext.h x13, x18
li x9, 2415919070
amoand.w.rl x19, x13, (x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x20, x16
li x9, 2415919060
amoand.d.rl x18, x15, (x9)
sh2add x20, x18, x16
fmax.s f17, f18, f15
csrrs x17, fflags, x0
c.add x15, x15
li x12, 2415919063
amomax.d x18, x17, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f13, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x14, f16, f15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.lu f15, x15, rmm
csrrs x16, fflags, x0
srli x20, x13, 45
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x15, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.lu.d x13, f14, dyn
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 8(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x13, x14, x18
bext x16, x20, x14
bext x13, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f18, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x19, f18, f17
csrrs x16, fflags, x0
c.addw x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
cpop x19, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f13, f14, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
feq.s x16, f16, f19
csrrs x16, fflags, x0
li x11, 2415919054
amoor.d.aqrl x20, x16, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x20, x15
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x15, x14
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x20, x18, x14
li x9, 2415919064
amominu.d.rl x13, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x13, f16, f15
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x19, x18, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x14
fsgnjn.s f16, f17, f14
csrrs x17, fflags, x0
li x11, 2415919049
amoand.d.aq x15, x13, (x11)
fence ior, iow
c.li x20, 26
li x11, 2415919068
sb x19, 5(x11)
li x8, 2415919044
lwu x16, 12(x8)
fcvt.s.l f20, x19, rtz
csrrs x14, fflags, x0
li x10, 2415919067
li x16, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x20, (x10)
flt.s x20, f20, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
fltq.d x14, f14, f20
csrrs x20, fflags, x0
c.addw x14, x13
remu x15, x17, x20
flt.s x15, f18, f15
csrrs x18, fflags, x0
li x9, 2415919039
sw x16, 5(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x20, x17, (x11)
bclri x16, x16, 32
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, dyn
csrrs x20, fflags, x0
ori x17, x18, 360
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, 1535
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 4(x10)
csrrs x15, fflags, x0
li x12, 2415919056
c.sd x15, 16(x12)
cpopw x13, x15
sllw x20, x20, x20
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 7(x11)
addi x20, x16, -160
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x16, x19, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f20, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919059
amoswap.d.aqrl x13, x16, (x9)
fli.d f13, 2.0
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -1038
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x18, (x10)
feq.d x13, f20, f20
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x14
li x10, 2415919038
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x17, (x10)
fcvt.wu.d x14, f18, rup
csrrs x19, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
bseti x17, x18, 12
fcvt.wu.s x13, f16, rdn
csrrs x20, fflags, x0
li x9, 2415919050
amomax.d.rl x16, x16, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x16
froundnx.s f17, f17, rne
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919038
lh x19, 6(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x18
fcvt.w.d x17, f19, rdn
csrrs x19, fflags, x0
fence.i
fence.i
fsgnjx.d f20, f13, f13
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x18
li x8, 2415919038
amominu.w.aqrl x13, x19, (x8)
c.subw x15, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x16, x16, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x10, 2415919066
lhu x20, 12(x10)
mulhu x18, x19, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x17, x16, 32
ctzw x19, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x14
li x11, 2415919071
flw f13, 4(x11)
csrrs x17, fflags, x0
binv x19, x17, x19
li x9, 2415919036
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x14, (x9)
bclri x14, x17, 52
c.subw x15, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x17
subw x18, x14, x14
xori x19, x13, 808
fclass.d x17, f14
csrrs x13, fflags, x0
fclass.d x18, f15
csrrs x13, fflags, x0
fmadd.s f15, f13, f13, f15, rup
csrrs x15, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 13(x8)
fround.s f18, f18, rmm
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x19, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x17, x14, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919065
amoor.d.aqrl x19, x14, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x18, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x17, f14, f15
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -4
fcvt.s.w f19, x17, dyn
csrrs x18, fflags, x0
c.nop
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x9, 2415919033
amoadd.w.rl x17, x13, (x9)
fence.i
li x11, 2415919057
amomin.w.aqrl x16, x18, (x11)
li x9, 2415919056
amoxor.d.aq x20, x16, (x9)
sraw x13, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, -4
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x13, x18, 12
fence.i
fcvt.wu.s x16, f14, rup
csrrs x13, fflags, x0
c.lui x19, 0xffff4
li x13, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x17, 37
fminm.d f15, f20, f19
csrrs x15, fflags, x0
remw x19, x13, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919059
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x18, (x9)
fmul.s f18, f18, f18, dyn
csrrs x15, fflags, x0
clzw x15, x16
slt x18, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 5
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrc x17, fflags, x20
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
srlw x17, x16, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 44
clz x14, x13
and x15, x20, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x12, 2415919048
amomax.w x13, x17, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x17, (x8)
bexti x15, x13, 8
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f14, x20, dyn
csrrs x14, fflags, x0
remuw x15, x14, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f15, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x14, -32
c.lui x14, 0xffff3
c.andi x15, 20
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x13, fflags, x0
maxu x16, x18, x13
c.li x20, 31
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
fcvt.wu.d x14, f19, dyn
csrrs x14, fflags, x0
fcvt.s.d f14, f20, dyn
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
fleq.d x19, f14, f13
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, dyn
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x13
subw x13, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 39
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x19
sllw x13, x15, x20
froundnx.s f13, f20, dyn
csrrs x19, fflags, x0
mulw x15, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f19, f15, f17, f15, rmm
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3299641443 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x18, x16
srlw x18, x18, x20
li x9, 2415919047
c.lw x15, 4(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3040968368 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2204017663 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x20, x15
or x19, x19, x17
ctzw x19, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x13, x17
fence.i
fsgnj.d f17, f20, f13
csrrs x18, fflags, x0
fdiv.d f19, f13, f15, dyn
csrrs x20, fflags, x0
li x11, 2415919046
amomaxu.w.aqrl x17, x18, (x11)
li x9, 2415919045
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x19, (x9)
bclri x14, x17, 38
li x10, 2415919043
c.ld x15, 0(x10)
c.and x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 54
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x15, x13
cpopw x20, x13
froundnx.d f15, f19, rmm
csrrs x13, fflags, x0
fmv.w.x f16, x15
csrrs x19, fflags, x0
c.addiw x18, -28
fence.tso
fcvt.s.wu f17, x15, rne
csrrs x19, fflags, x0
ctz x20, x18
csrrwi x19, instret, 19
fence.i
li x8, 2415919058
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x18, (x8)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, 10
srlw x18, x17, x17
li x8, 2415919044
lw x20, 6(x8)
fsgnj.s f18, f13, f15
csrrs x17, fflags, x0
fsgnjn.s f13, f15, f19
csrrs x19, fflags, x0
fleq.d x13, f15, f13
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x19
fmaxm.s f18, f15, f16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.d f20, f15, f20, f20, rne
csrrs x15, fflags, x0
fmaxm.s f17, f19, f17
csrrs x18, fflags, x0
li x11, 2415919069
c.lw x14, 12(x11)
fcvt.lu.s x14, f16, dyn
csrrs x15, fflags, x0
fleq.s x17, f15, f14
csrrs x13, fflags, x0
li x11, 2415919070
lwu x16, 11(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
or x14, x17, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x17, x15, x20
li x11, 2415919034
amomin.w.rl x19, x20, (x11)
fcvt.wu.s x20, f14, dyn
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x15, x13, 56
li x8, 2415919065
amomin.w.aqrl x13, x19, (x8)
srai x18, x20, 9
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
addw x20, x15, x13
froundnx.s f20, f15, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x13, f15, f15
csrrs x18, fflags, x0
clzw x13, x20
fmaxm.d f17, f15, f16
csrrs x13, fflags, x0
sltiu x17, x16, 271
slt x13, x16, x13
fdiv.d f20, f17, f14, rdn
csrrs x18, fflags, x0
fmv.d.x f16, x17
csrrs x18, fflags, x0
fcvt.w.d x16, f13, rtz
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4559539009098617949 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2595375002187073441 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x19, x15, x20
fmaxm.d f18, f14, f19
csrrs x17, fflags, x0
fcvt.d.s f17, f16
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x13, -865
fleq.d x20, f13, f15
csrrs x17, fflags, x0
fence.i
fmsub.d f20, f20, f14, f18, rdn
csrrs x20, fflags, x0
slti x16, x14, -1952
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x15, x20, x19
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x19, x19, x14
li x9, 2415919063
fsw f17, 9(x9)
csrrs x20, fflags, x0
lui x16, 643072
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 12(x10)
binv x17, x17, x14
fdiv.d f13, f17, f13, rup
csrrs x13, fflags, x0
sext.h x19, x19
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 12(x12)
fsgnj.d f20, f14, f19
csrrs x19, fflags, x0
li x12, 2415919068
amoswap.d.aqrl x19, x19, (x12)
c.add x19, x17
fli.d f18, 0.75
csrrs x17, fflags, x0
fmin.s f14, f18, f13
csrrs x20, fflags, x0
li x11, 2415919062
li x16, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x17, (x11)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x18, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x20, x15
li x8, 2415919059
amomin.w.aq x17, x13, (x8)
froundnx.d f13, f17, dyn
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, dyn
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x15, (x12)
fence.i
min x16, x16, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x18, x20
fmaxm.d f15, f15, f15
csrrs x19, fflags, x0
feq.s x18, f16, f13
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x14
fcvt.d.wu f16, x19
csrrs x15, fflags, x0
sra x20, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
max x17, x15, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
xor x17, x15, x20
fcvt.s.wu f19, x15, rmm
csrrs x19, fflags, x0
li x11, 2415919035
amoadd.d x16, x13, (x11)
fltq.d x18, f19, f13
csrrs x16, fflags, x0
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x17
li x9, 2415919047
fsw f14, 3(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f15, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
sltiu x18, x17, 241
fltq.s x15, f15, f19
csrrs x14, fflags, x0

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