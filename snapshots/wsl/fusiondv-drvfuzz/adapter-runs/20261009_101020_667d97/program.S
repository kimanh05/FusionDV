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
li x13, 0x8c3837902c7c8426
li x14, 0x4f36734c162aa5b7
li x15, 0xd456689b8ec9a356
li x16, 0xbc7cf40276ad842b
li x17, 0x5f2b547132ce18ef
li x18, 0xe7065583c2b10b4a
li x19, 0x1447aee491cbcf5
li x20, 0xb06e47bb7927700a
li x8, 0x78409b6d28404838
fmv.d.x f13, x8
li x8, 0x90b02506d92f25f9
fmv.d.x f14, x8
li x8, 0xaf064f8b51e90b2e
fmv.d.x f15, x8
li x8, 0x74305cf5539149fc
fmv.d.x f16, x8
li x8, 0x53c19d6b8c46d1b8
fmv.d.x f17, x8
li x8, 0x1387ff8cc7eb11c1
fmv.d.x f18, x8
li x8, 0x82b1225746541f66
fmv.d.x f19, x8
li x8, 0x52284709d9d13d56
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x65e71182e8f5baaf
sd x10, 0(x9)
li x10, 0x48c66fa84334ea9
sd x10, 8(x9)
li x10, 0x33d9d6335df959e7
sd x10, 16(x9)
li x10, 0x54909f9771c89ae2
sd x10, 24(x9)
li x10, 0xf592993251336e30
sd x10, 32(x9)
li x10, 0xaa91fd7aade295ea
sd x10, 40(x9)
li x10, 0xec0dd7b8f12877a0
sd x10, 48(x9)
li x10, 0x45dd0be6efe26cc2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919060
c.ldsp x14, 0(sp)
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x15, x18, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x14, x13
fnmadd.d f17, f13, f16, f19, dyn
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 14(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2717572903 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1974583663 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x19, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 53
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x17, f13, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x18, 843776
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 15(x10)
csrrs x19, fflags, x0
fround.s f20, f19, dyn
csrrs x14, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 14(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x19
csrrwi x16, dscratch1, 4
ctz x19, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x20, x18, (x12)
max x14, x16, x14
bclri x19, x16, 43
li x15, -1 # SDModel boundary_value: integer boundary operand
bext x20, x15, x16
fsgnj.d f20, f19, f13
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, 599
li x18, 1 # SDModel boundary_value: integer boundary operand
slli x17, x18, 56
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f19, f16, f20
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 6(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x20, (x8)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 15(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x20, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x13, x17, x16
c.li x20, 29
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x14, x13, x16
clzw x14, x18
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 16(x8)
csrrs x13, fflags, x0
fnmadd.d f13, f14, f20, f20, rup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 0(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x14, x20, 46
fcvt.s.l f16, x20, rne
csrrs x17, fflags, x0
c.or x15, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x20, x19, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x19, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
fence.i
fround.s f18, f13, rtz
csrrs x17, fflags, x0
zext.h x16, x19
fmin.d f13, f19, f13
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x17
sllw x20, x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x14
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 10(x10)
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
fcvt.d.lu f19, x18, rdn
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x20, (x12)
fnmsub.s f14, f20, f17, f15, dyn
csrrs x15, fflags, x0
fcvt.d.w f15, x13
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x15, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919070
amoxor.d.rl x17, x17, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.w x18, f20
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fle.d x13, f17, f16
csrrs x17, fflags, x0
c.ebreak
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x17, f20, f13
csrrs x20, fflags, x0
c.nop
froundnx.d f17, f17, dyn
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x14, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, dyn
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x20, x15, 15
ctz x14, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x11, 2415919069
sh x17, 5(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x18, x15, (x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x19, x16, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x14
fadd.d f15, f20, f13, rup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x17, x20, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
ctz x17, x14
fround.s f14, f16, rdn
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, rtz
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 3(x8)
csrrs x13, fflags, x0
cpopw x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x13, x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x16, 40
addi x13, x16, 657
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
add.uw x18, x19, x13
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 1(x8)
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 23
fmin.s f17, f20, f20
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x13
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 10(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.s x13, f16, f15
csrrs x14, fflags, x0
fence.i
li x10, 2415919072
amomax.d.aq x17, x19, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
and x19, x20, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x13, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x15, (x8)
c.nop
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x13, x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x20
div x14, x19, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x15
li x9, 2415919060
c.ld x15, 0(x9)
li x8, 2415919042
c.sd x15, 0(x8)
fnmsub.d f17, f14, f20, f18, rne
csrrs x13, fflags, x0
maxu x19, x19, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 43
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x16, x20, 31
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x13, x17, x15
fence.tso
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x16, x20
fcvt.wu.s x14, f14, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x18, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
fltq.s x14, f17, f17
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 42
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, dyn
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 30
fltq.s x17, f14, f17
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 25
li x10, 2415919040
fsd f17, 7(x10)
csrrs x17, fflags, x0
fmul.d f16, f20, f18, dyn
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, dyn
csrrs x18, fflags, x0
fence.tso
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x17
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, dyn
csrrs x20, fflags, x0
li x9, 2415919069
c.sd x13, 8(x9)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x17
fli.s f14, 0.375
csrrs x20, fflags, x0
c.add x20, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x17, x16, 16
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 1(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x20
li x9, 2415919068
amominu.d.aq x16, x14, (x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x19, -1251
li x18, -4090663549168380138
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, dscratch0, x18
fltq.d x17, f19, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x18, x16, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x17, x16, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6124293427834033945
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x16, instret, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x17, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f18, f15, rup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x15, x15
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 15(x11)
csrrs x17, fflags, x0
li x9, 2415919058
c.sw x13, 4(x9)
sra x20, x14, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x13
divuw x14, x13, x13
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 6(x12)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x16, 62
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 7(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, dyn
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
c.li x20, 5
li x11, 2415919040
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x15, (x11)
fence.i
fence ir, io
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x18, x19
li x9, 2415919034
sh x19, 1(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x14, 43
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x13, (x11)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 15(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x19, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x19, x13, -2042
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x19, x18, x15
csrrwi x16, fcsr, 3
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, dyn
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 16(x10)
csrrs x20, fflags, x0
c.addw x13, x15
remw x18, x13, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x16, (x8)
fmaxm.s f13, f20, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x15, x15, x17
fli.d f20, 2.5
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
fcvt.d.s f20, f16
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x14, fflags, x0
c.mv x14, x18
xori x14, x13, -1259
li x12, 2415919042
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x13, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
slli x17, x15, 3
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x15, x16, (x10)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 4(x9)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f13, 1.75
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x16
xor x17, x17, x17
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 2(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x13, x14
li x10, 2415919044
fsw f13, 3(x10)
csrrs x15, fflags, x0
c.subw x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 1
fminm.d f19, f20, f16
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f13, f14, f19
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x18
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 10(x12)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x15, 8
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 8(x11)
li x10, 2415919037
amominu.w.rl x18, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f17, f18, f18, f15, rup
csrrs x20, fflags, x0
froundnx.d f17, f15, dyn
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
min x14, x19, x18
li x9, 2415919060
amominu.d.aqrl x19, x19, (x9)
c.nop
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x18
li x10, 2415919032
c.sd x13, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.d x16, f15
csrrs x13, fflags, x0
fcvtmod.w.d x13, f19, rtz
csrrs x14, fflags, x0
andi x19, x17, 340
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
max x19, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x18, x13, x13
lui x14, 413696
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x13, fflags, x0
mulh x13, x14, x18
fnmsub.s f16, f15, f19, f19, rmm
csrrs x16, fflags, x0
fence.i
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 14(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x16, x15, (x11)
li x11, 2415919036
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x16, (x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x16, x15, x17
sh2add x20, x20, x19
li x10, 2415919064
amoxor.w.rl x19, x14, (x10)
addiw x16, x20, 126
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x17, x19
fmsub.s f18, f13, f13, f17, rne
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh2add.uw x16, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 14(x10)
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 0(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, dyn
csrrs x18, fflags, x0
fminm.d f19, f19, f13
csrrs x18, fflags, x0
sext.b x20, x16
c.lui x13, 0x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x15, x18, (x9)
c.nop
sh2add x13, x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x13, x15, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x20, (x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x18, x20
fcvt.s.wu f17, x18, rne
csrrs x13, fflags, x0
flt.s x16, f13, f18
csrrs x19, fflags, x0
fmul.s f13, f16, f20, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x8)
fcvt.lu.s x18, f17, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x15
fsub.d f14, f16, f14, dyn
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x19
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 7(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x13
li x9, 2415919046
sb x14, 8(x9)
li x12, 2415919042
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x19, (x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
max x14, x17, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x13, (x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x20
c.ebreak
fli.d f17, 2.5
csrrs x17, fflags, x0
c.nop
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x16, (x9)
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
andi x13, x17, -727
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
fence iow, o
c.and x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 6(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x14, f13, f13
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, 1737
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x15, fflags, x0
li x12, 2415919038
amominu.d.aqrl x15, x19, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x15, (x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x15, x20, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x14, x17, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x15, x15, (x9)
fcvt.d.s f13, f13
csrrs x17, fflags, x0
li x9, 2415919070
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x16, (x9)
fclass.d x14, f13
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
and x19, x15, x13
fadd.d f19, f15, f20, dyn
csrrs x13, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 13(x9)
fltq.s x13, f19, f20
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x13, rmm
csrrs x16, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 4631443936888952488
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch0, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x13, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 9(x11)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 13(x9)
csrrs x20, fflags, x0
fnmsub.d f16, f18, f14, f20, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x15, 0x1a
li x8, 2415919038
amoor.w x18, x20, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
andi x19, x17, -757
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x16, x20
fence iw, iw
li x9, 2415919056
sw x19, 1(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x20, (x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x10, 2415919068
amomin.w.aqrl x14, x16, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 54
fleq.d x18, f13, f14
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh2add.uw x18, x18, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, dyn
csrrs x15, fflags, x0
slt x14, x16, x15
li x11, 2415919054
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x18, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x20, x20, (x8)
sraw x15, x17, x18
li x9, 2415919037
amomaxu.d.rl x17, x19, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919054
amomaxu.w x16, x20, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x14, x15, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x17, fflags, x0
fcvt.lu.s x20, f18, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x14, f18, f18
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x15, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 16(x8)
csrrs x16, fflags, x0
cpop x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x19, x13, x13
fsqrt.d f16, f15, dyn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x13
feq.s x14, f19, f13
csrrs x20, fflags, x0
c.addi x15, -12
slti x16, x13, -170
fence.i
slt x15, x14, x17
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x17, x15
fmadd.d f20, f13, f15, f19, rdn
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x16, x17, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x15, (x11)
li x2, 2415919035
c.swsp x16, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f13, f15, rup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x14, x14
c.or x15, x15
li x10, 2415919038
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x15, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x20, x15, -294
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x16, x13
fence rw, irw
c.ebreak
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x16
binvi x13, x17, 29
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 10(x10)
fmsub.s f14, f20, f13, f13, dyn
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 7
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 972
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x14, 9
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x14, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x19, (x11)
fcvt.wu.s x14, f18, rdn
csrrs x19, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x13, x17
sh3add x18, x13, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6620810975511580988 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -3250964707665529764 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 30
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, rmm
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x17, fflags, x0
lui x20, 876544
li x14, -1 # SDModel boundary_value: integer boundary operand
slt x20, x14, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rdn
csrrs x14, fflags, x0
fround.d f17, f16, rne
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x14, 26
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x19
fmadd.d f20, f19, f20, f15, rne
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x17, x13, (x12)
rem x15, x16, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
add x13, x19, x19
fence r, ior
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2363663448774372686 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2391057359697019588 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x14, x14, 11
li x14, 1 # SDModel boundary_value: integer boundary operand
add x18, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 3413112574097402389
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x19, (x8)
fcvt.s.d f13, f14, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f19, 1.75
csrrs x15, fflags, x0
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 8(x9)
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 6(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x15
addw x15, x20, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x13, (x11)
fence r, orw
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x20, x18, (x11)
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
minu x16, x15, x14
ori x13, x13, 1250
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 27
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
feq.d x19, f15, f13
csrrs x17, fflags, x0
fcvt.lu.s x13, f20, dyn
csrrs x20, fflags, x0
srl x18, x20, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x18, x18, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 34
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919060
c.lw x13, 16(x9)
bclri x20, x16, 29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
fli.d f18, 128.0
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x17, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x14, x14
mul x19, x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, dyn
csrrs x14, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 15(x12)
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 2(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x19, 40
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, rtz
csrrs x17, fflags, x0
flt.d x20, f19, f14
csrrs x17, fflags, x0
c.ebreak
li x9, 2415919060
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x16, (x9)
li x17, 3
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x20, frm, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
srliw x17, x13, 22
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x13, (x11)
fltq.s x14, f20, f16
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
divuw x16, x17, x13
fmaxm.d f18, f20, f15
csrrs x17, fflags, x0
c.nop
li x13, 1 # SDModel boundary_value: integer boundary operand
bext x14, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033
lwu x17, 11(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x15, (x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x15, x20, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
divuw x15, x16, x17
sh1add x20, x18, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x17
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 14(x10)
fsgnjx.d f15, f18, f17
csrrs x19, fflags, x0
fltq.s x16, f18, f19
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 6(x12)
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 2(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x16
srli x17, x13, 59
divw x18, x15, x16
fmul.s f15, f13, f18, rdn
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x13
li x8, 2415919046
amomin.w.aq x14, x19, (x8)
fence.tso
li x9, 2415919034
amominu.d x18, x17, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x19, 0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x15, 1300
fsgnj.s f14, f13, f14
csrrs x13, fflags, x0
li x8, 2415919061
amoadd.w x19, x19, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x16, x14, 21
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x18, x14, (x9)
fminm.d f20, f19, f20
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
c.nop
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 12(x10)
csrrs x17, fflags, x0
fcvt.s.l f13, x15, rup
csrrs x16, fflags, x0
cpopw x13, x13
fmsub.d f20, f19, f15, f14, rne
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrwi x14, fcsr, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3138614604 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x13, 0xffff4
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 2(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x16, 27
c.lui x16, 0x1b
c.add x13, x19
fmul.s f14, f14, f13, rmm
csrrs x13, fflags, x0
li x11, 2415919058
c.ld x14, 0(x11)
divw x15, x14, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, rtz
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x16, x13
lui x20, 884736
srl x19, x19, x19
fltq.d x20, f13, f20
csrrs x18, fflags, x0
csrrwi x20, cycle, 19
fmaxm.s f15, f16, f13
csrrs x13, fflags, x0
fleq.s x14, f16, f15
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x15, 1194
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x15, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, dyn
csrrs x18, fflags, x0
fminm.d f18, f20, f15
csrrs x13, fflags, x0
fsgnjn.s f20, f20, f14
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919063
fsw f19, 16(x8)
csrrs x16, fflags, x0
li x16, 5125511366597475633
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x19
sraw x15, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x20, x13, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x14
fcvt.l.d x13, f16, rtz
csrrs x20, fflags, x0
srlw x13, x20, x17
li x8, 2415919049
li x15, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x19, (x8)
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x16, x18, 58
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f18, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
slli x17, x16, 55
slti x14, x14, -1891
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x16, x13, 48
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x14, fflags, x0
li x9, 2415919042
amoand.d.rl x13, x20, (x9)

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