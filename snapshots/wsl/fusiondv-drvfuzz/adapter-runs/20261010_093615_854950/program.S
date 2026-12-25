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
li x13, 0xbea146d77e57dc67
li x14, 0x1797604830d71b93
li x15, 0xaa29b6f32b36f90f
li x16, 0xab176088ca2fa494
li x17, 0x3ee93a76d79f1ae5
li x18, 0x586ab117fe681088
li x19, 0xe5a16b56c97c160f
li x20, 0xa1364ac48283e237
li x8, 0xb375a09c221eff18
fmv.d.x f13, x8
li x8, 0x7d63c609c1c0c0ae
fmv.d.x f14, x8
li x8, 0x33883887e63c873b
fmv.d.x f15, x8
li x8, 0x32e53f19cf9fd45c
fmv.d.x f16, x8
li x8, 0xe3ddbe2163562815
fmv.d.x f17, x8
li x8, 0xf72b2e144e5fdfc
fmv.d.x f18, x8
li x8, 0x165fdbde4a00802
fmv.d.x f19, x8
li x8, 0x80bd30b3e74f0b13
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xda1683c1b10c7cbd
sd x10, 0(x9)
li x10, 0x6ce61cb024ea4a64
sd x10, 8(x9)
li x10, 0xa3059bdbd85f070a
sd x10, 16(x9)
li x10, 0xc1de17476434663b
sd x10, 24(x9)
li x10, 0xe11d27409955b49
sd x10, 32(x9)
li x10, 0x481c3966ea4ea1b5
sd x10, 40(x9)
li x10, 0x69376a4ae1a4b8e
sd x10, 48(x9)
li x10, 0xc1e1615f1ee4219e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 10(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 7
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x19, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x17, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x20, mscratch, 25
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x19, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 0(x10)
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 1(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x20, -877
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x16, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x14, (x12)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 14(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 12
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x17, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x13
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x15, (x9)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x18
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 1(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 27
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 10(x9)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 13(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rmm
csrrs x18, fflags, x0
li x8, 2415919051
li x16, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x16, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 15
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 2
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence io, orw
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x14, x19, (x9)
li x12, 2415919039
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x16, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x16, x14
fence.i
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 11(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x15, x19
fltq.s x14, f19, f13
csrrs x13, fflags, x0
fnmadd.d f20, f18, f18, f14, rmm
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x16, 1890
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8153224492504118669 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 6595330690353377750 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 13(x12)
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 12(x10)
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x19
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 4(x11)
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x20, fflags, x0
fence.i
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x15, x14, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x17, x20
fminm.d f17, f14, f14
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x19, 1800
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 11(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, dyn
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 63
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x20
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f19, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f19, f17, f18
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x17, 7924279789710800647
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binv x16, x18, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
max x20, x15, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x15, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x13, x15, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 50
csrrci x17, mscratch, 12
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 1(x9)
csrrs x16, fflags, x0
fadd.s f14, f16, f16, rdn
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x13
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 4(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x15
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 8(x11)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 9(x12)
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x14, x13
li x11, 2415919034
li x18, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x14, f13, f13
csrrs x20, fflags, x0
lui x19, 729088
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x18
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f18, f14, f13, f13, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bext x16, x14, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x19, x18
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x11)
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x16, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x18, x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x13, x13, 5
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 10
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x13, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x13, 51
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x16, x16, 14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x17, 29
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f15, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x17
fence r, w
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
c.lui x19, 0x6
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rne
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x17, x20, 1893
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x14, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x17, (x9)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 35
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x16, x16, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x15
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x18, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
bext x18, x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1655
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 22
fmadd.d f19, f15, f15, f20, rdn
csrrs x14, fflags, x0
fmadd.d f15, f15, f16, f16, rdn
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, dyn
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x18, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 14(x8)
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x13, mtval2, 0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x15, 18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x19, (x9)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bset x20, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 968554133 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3255238549 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x14, (x9)
csrrci x17, fflags, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x13, x20, 1524
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 49
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rne
csrrs x18, fflags, x0
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 5(x9)
fence rw, or
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x15, x17, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x20, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 17
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 4(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f18, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f19, 4.0
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x13, x13, 62
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919037
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x14, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 58
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x15, (x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x16, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x19, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x16, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x15, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f17, f19, f16
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x15, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x14, x20
li x8, 2415919058
li x20, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x15, (x8)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 10(x12)
csrrs x13, fflags, x0
fmax.d f13, f15, f15
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x19, x18, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x13
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 13(x10)
csrrs x20, fflags, x0
fli.d f14, -1.0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x13
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 14(x11)
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rdn
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x20, x19
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x18, -1264
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 30
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x18, x19
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x17, x14
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 15(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x14, x13, 60
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x19, 358
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x18, x17, x13
c.li x13, -25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x14, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 11(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x20
c.ebreak
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x16
fmaxm.d f20, f15, f19
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x15, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x17, 1
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x13, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x18, x17, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xor x13, x15, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x20, x14
fnmadd.d f19, f17, f18, f18, rup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x20, x16
li x10, 2415919056
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x16, 270336
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x14, x17, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 39
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.h x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f15, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x16, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x13, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 14(x11)
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ctzw x18, x13
fleq.s x15, f17, f14
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x20, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x13, x14, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, 24
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x19, x16, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x20, x13, 42
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x19, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 6
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x13, x15, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
c.lui x17, 0xfffe0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 25
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.b x15, x14
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 2(x12)
c.li x16, -22
li x15, 1 # SDModel boundary_value: integer boundary operand
ctz x14, x15
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 12(x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x16, fflags, x0
fli.s f17, 0x1.0p-7
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rdn
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x17, (x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x16, 22
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x16, x13
lui x13, 294912
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x17, (x9)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 12(x8)
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x18, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x18, f20, f18
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x16, (x9)
c.li x15, -14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x20, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x18, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x18, x18, 50
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x13, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x14, -448
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x19, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x18, (x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x19, x19, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x13, x13, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x14
fence.i
fence iw, iorw
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x16, 55
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x18, x14, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x17, x13
c.lui x15, 0xffff3
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919069
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x13, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x20, -234
fence.i
c.li x14, 26
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
addw x17, x20, x20
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x16
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x12)
li x9, 2415919064
li x13, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x20, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
fmin.d f17, f16, f16
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x18
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fminm.d f18, f17, f19
csrrs x18, fflags, x0
c.lui x19, 0x8
fminm.d f17, f17, f17
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
add x17, x15, x20
fence.i
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x18, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x17, 5519725470705909988
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f20, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 61
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bext x18, x18, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x17, x18, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x17, x19, 63
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 8(x10)
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6087809204928882153 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4009701840731517497 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2877327104 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 20578770 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x17, -23
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x14, (x10)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x13
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 12(x12)
csrrs x15, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 13(x9)
fminm.s f17, f14, f19
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f17, 3.0
csrrs x15, fflags, x0
fence.tso
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, rtz
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x18, 39
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f18, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x17, x17, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x20, f15, f16
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 6(x10)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x17, x15, -114
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x17, 1115
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 54
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x20, f17, f17
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 4(x10)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 9(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x14, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x19, f13, f15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x13, (x9)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x14, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 15(x10)
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x19, x15, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x13, x18
fnmadd.s f16, f18, f18, f15, rmm
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 9(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 1(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, rmm
csrrs x14, fflags, x0
c.nop
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x14
fleq.s x19, f19, f16
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x15, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x15, x20, x18
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 15(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f17, f16, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919072
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x19, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rmm
csrrs x13, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 4(x11)
c.ebreak
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x20, x19, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f18, f14, f18
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 4(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f19, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 43
li x19, -1 # SDModel boundary_value: integer boundary operand
add x19, x19, x19
fli.d f13, 128.0
csrrs x20, fflags, x0
fleq.s x13, f19, f15
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x15, x17, -1672
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
c.li x17, 8
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x17, x16, (x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x14
c.ebreak
fmaxm.d f18, f15, f14
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x17, x17, (x8)
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
minu x16, x14, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x17, 195
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x20, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f14, 1.25
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x15, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f16, 128.0
csrrs x19, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence irw, iow
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x14, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x16, (x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x14, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x13, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
fmaxm.d f17, f18, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x16, f20, f18
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x17
fleq.d x20, f16, f19
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x15, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x16, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x19, x19, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rne
csrrs x19, fflags, x0
c.li x15, 25
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x20, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -26
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 5(x10)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 10(x8)
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x14, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x13, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x19
fli.s f15, 0.875
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x15
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 7(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x20, x15, 43
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x14, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x20, x15
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 10(x11)
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 0(x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, rtz
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x17, fflags, x0
li x10, 2415919060
li x13, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x18, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 24
li x18, 1 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f20, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x14, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 14(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
xor x20, x19, x16
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x14
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 15(x12)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 8(x8)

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