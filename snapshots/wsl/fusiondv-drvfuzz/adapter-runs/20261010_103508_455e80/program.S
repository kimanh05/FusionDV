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
li x13, 0x9b7e5af2ed0d1bca
li x14, 0x16a05b4e907be045
li x15, 0x1b6322ca6e7e9434
li x16, 0x6f38f11e06556bc2
li x17, 0x5ff75796d509b2eb
li x18, 0x7852e9670daafb24
li x19, 0x3f8d7eb91e8417c0
li x20, 0xf57a2e2a09ad4bf5
li x8, 0xe5b554fd94422d25
fmv.d.x f13, x8
li x8, 0xea13b1b22054ba4b
fmv.d.x f14, x8
li x8, 0x14ad5112547e91e4
fmv.d.x f15, x8
li x8, 0x1951b6d33b8c4c9d
fmv.d.x f16, x8
li x8, 0xd750e2701672ac94
fmv.d.x f17, x8
li x8, 0x653a04a7502c6c99
fmv.d.x f18, x8
li x8, 0xf11bc11aac612ef
fmv.d.x f19, x8
li x8, 0x319277cdf07b8d83
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5f6fddc85266688a
sd x10, 0(x9)
li x10, 0x6619bca0430bb5aa
sd x10, 8(x9)
li x10, 0x9247350b10f57c1a
sd x10, 16(x9)
li x10, 0xf280b2ca64c872b9
sd x10, 24(x9)
li x10, 0x829b5610f297fd4
sd x10, 32(x9)
li x10, 0x6db50cd6c9fd2306
sd x10, 40(x9)
li x10, 0x6ff2b30ade8b52ed
sd x10, 48(x9)
li x10, 0x4470e34655f0912b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x13
fli.d f16, -1.0
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 40
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fence.tso
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f17, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rdn
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x20, x19, x15
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x12)
fmaxm.d f14, f17, f18
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x17, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 591064041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f20, f15, f20, f20, rmm
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x20, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x17, 1048
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x14
fsgnj.s f14, f20, f20
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence orw, ir
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x15, x16, x17
c.lui x19, 0x15
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x11)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 1(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 62
li x12, 2415919054
li x19, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x15, (x12)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x18, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x19, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x19
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 10(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x20
c.li x14, 4
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, dyn
csrrs x18, fflags, x0
fltq.d x18, f15, f18
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 7
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x19
fence ir, i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
minu x17, x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rne
csrrs x19, fflags, x0
fmaxm.d f15, f20, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f13, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919061
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x17, (x8)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 9(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4844133002001948589 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 600389354091389210 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x19, x15, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x12)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 7(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x17, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f19, f18, f18
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
min x20, x14, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 62128093 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 189843354 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x18, (x11)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 47
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 2
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x20, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x14, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x17, x19, (x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 10
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x13, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 50
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x16, fflags, x0
fli.d f14, 8.0
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 15(x9)
csrrs x13, fflags, x0
csrrwi x14, mcause, 27
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x16, -9
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x19, x13, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x13, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x20, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x20
fltq.d x20, f16, f14
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x13, x14, 22
li x12, 2415919060
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x14, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 49
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x20
fltq.s x20, f15, f19
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x16, -1996
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1036
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
or x14, x13, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x16, x18, 701
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x16, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x20, x20, (x12)
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 1(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, rne
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x14, dyn
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x18, 48
fence.i
fsgnjx.s f19, f13, f13
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x17, x15
lui x20, 659456
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x15, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 1
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -1816
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, -5
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x13, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x18, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 12(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 31
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, -22
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 15(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x20, x19
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x16, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x14, mcause, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -884090617238123689 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -8358147388764517800 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, rup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, dyn
csrrs x18, fflags, x0
c.li x15, -11
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x16, (x11)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x15
fminm.d f13, f18, f16
csrrs x16, fflags, x0
fminm.d f14, f15, f13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 28
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 42
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f16, f16, f16, dyn
csrrs x17, fflags, x0
fli.d f18, 0x1.0p-4
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 16(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x15, x19, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 60
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
fence.i
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 3(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x20, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x20, x20, 592
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x16, (x12)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x13, f16, f19
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f13, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f19, f13, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x20, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 6(x9)
c.lui x16, 0xd
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binv x18, x20, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x19, x20
fmaxm.s f14, f19, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, rne
csrrs x13, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x13, x14, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x16, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rne
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x13, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x15, -1020
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x16
li x9, 2415919043
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x16, (x9)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x18, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x19, x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 26
fli.d f18, 128.0
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 2(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 16(x12)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 8(x11)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 11(x9)
fltq.s x16, f17, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x18, x19
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 4(x11)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x20, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
clz x16, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x16
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 38
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 24
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x14
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 13(x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x14, fflags, x0
li x8, 2415919034
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x18, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 36
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3595843591 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3811822959 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x20, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x16, x14, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x19, x16, -813
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3532501731 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x15, -1 # SDModel boundary_value: integer boundary operand
max x15, x15, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 2(x12)
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x19, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x14, x16, -1422
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x17, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x13
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 10(x9)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x18
lui x19, 413696
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x13, x13, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919035
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x15, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 37
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x19, x16
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x14, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x17, x14, -1457
li x9, 2415919046
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x17, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, 31
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 48
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 7(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x17, x15, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 14(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x17
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x13, x17
c.nop
li x12, 2415919065
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x15, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x15, 0xfffe5
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x13, (x12)
c.nop
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.b x18, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x19, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 2(x10)
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x18, x18, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 52
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x18, x13, 26
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f13, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x13
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x20, (x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 8(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x18, x14
fltq.d x14, f19, f18
csrrs x14, fflags, x0
csrrci x19, frm, 19
li x15, 0 # SDModel boundary_value: integer boundary operand
and x18, x15, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x16, x16, 788
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -7
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x14, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, rup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, -3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 3(x11)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 5(x9)
fence iow, iw
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6185614729808576480
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x18, dpc, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x15, x13, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 12(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 10
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 15(x10)
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x15, 155
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.d x13, f13, f13
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x14, x18, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x13, -1239
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x14, x18, 31
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x14, (x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x13, (x11)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f17, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x13, -24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, 19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x17, (x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x16, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x14, -76
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, 13
fence.tso
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f15, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x11)
flt.d x17, f14, f14
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x14, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -7
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 59
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f14, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 4(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x15, 36
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f13, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x13, f19, f16
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x15, x20, x19
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 16(x11)
li x10, 2415919037
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x17, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x20, x14, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 0(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x16, 42
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x13, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x18, 50
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 3(x9)
csrrs x17, fflags, x0
li x19, 29
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, mcause, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x13, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x19, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 52
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919054
li x20, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x15, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f13, f20, f20, rmm
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x15, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x20, x17, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x15, x16
fadd.s f14, f13, f13, rne
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x17, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x19, x15, x20
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f16, f13, f20
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x18, -852
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x19, (x11)
c.li x15, -6
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 3(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x16, x15, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x20, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x20, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x13, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
slli x15, x14, 15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x18, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x18, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x18, x13, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x18, -657
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x19, x20, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x14, x14, 38
fleq.d x13, f18, f13
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 62
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x16, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 0(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x13, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
bset x14, x16, x20
fadd.s f18, f13, f13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x13, -1188
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x13, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, -29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x17, x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f13, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x14, -1764
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x19, 269
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x13, x18, 7
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x13, 1589
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 7(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x13, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x14, 0
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x18, frm, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x8, 2415919059
li x17, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x20, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x17, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x13, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 0(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
c.li x17, 4
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f13, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 11(x11)
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 0(x11)
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x19
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 1(x9)
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 40
lui x19, 466944
li x16, 0 # SDModel boundary_value: integer boundary operand
binv x16, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x15, x13, (x8)
fminm.d f18, f15, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0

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