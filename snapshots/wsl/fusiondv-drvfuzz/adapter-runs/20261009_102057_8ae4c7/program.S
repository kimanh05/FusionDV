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
li x13, 0xe107c6effcd682f6
li x14, 0xb258305ad30e10c7
li x15, 0x6217bbf99108d2dc
li x16, 0xf2e02e26007cdc61
li x17, 0xa45e983cf3674f34
li x18, 0xd76e91fdb05d50b6
li x19, 0x89a704218deafd32
li x20, 0x6d2e8cae0fcbb3ba
li x8, 0x76a03b9fb37073b8
fmv.d.x f13, x8
li x8, 0xa4a1e8609fc49fe4
fmv.d.x f14, x8
li x8, 0x53e6a3b5efe9b700
fmv.d.x f15, x8
li x8, 0xad4e88bc67387195
fmv.d.x f16, x8
li x8, 0xd25bcb42816239eb
fmv.d.x f17, x8
li x8, 0xe7112c7448224dbb
fmv.d.x f18, x8
li x8, 0x85b95ee2f50eeb5b
fmv.d.x f19, x8
li x8, 0xcab1d44a487f83a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x756aed21ab8a5d98
sd x10, 0(x9)
li x10, 0x223d3b32e2bb250b
sd x10, 8(x9)
li x10, 0x20df16dc734fc8da
sd x10, 16(x9)
li x10, 0xb3e8116c2e482f2a
sd x10, 24(x9)
li x10, 0xff8337de4d6a5eac
sd x10, 32(x9)
li x10, 0x6b0d3e9ed41909fd
sd x10, 40(x9)
li x10, 0xf8d0b5e03c152562
sd x10, 48(x9)
li x10, 0x5a521e460b8577db
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 10(x11)
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x16, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x15, x18, 1534
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x14, x19, x20
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 1(x10)
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x15, x19, -1612
li x18, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rtz
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 11(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 13
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 35
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 380
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x19, x16, 1479
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, dyn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x15, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x17
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 14(x8)
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x13, 35
lui x16, 577536
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x13, x16, 114
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 23
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x16, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f17, f20, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2798781117 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1905303694 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 9
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x15, x14, (x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x18, x17, x17
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 6(x11)
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x13, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f17, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence ior, r
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x13, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 13(x10)
csrrs x16, fflags, x0
fle.s x14, f14, f14
csrrs x19, fflags, x0
fltq.s x17, f18, f19
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x18, x20, x19
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
lui x17, 77824
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 50
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 62
fmsub.s f20, f18, f18, f14, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1115595457992992468 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x15, 1485
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x17, x17, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x13, x16, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, dyn
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x19, (x11)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 12(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 4
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x15, time, 10
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 2(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f15, f14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x16, x18, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x14
fle.d x15, f14, f14
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x16, (x9)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 3(x12)
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x8)
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x15, x14
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 2(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 2(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x18, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 2(x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x19, x19
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 8(x11)
fmsub.d f17, f15, f19, f19, rdn
csrrs x14, fflags, x0
csrrci x14, mtval, 5
fli.s f17, 0.25
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919045
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x19, (x10)
fleq.s x16, f19, f19
csrrs x19, fflags, x0
fltq.d x14, f15, f19
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 58
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f14, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x19, x13, (x12)
fli.s f15, 4.0
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x17, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 8(x8)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x13, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 29
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
and x16, x20, x19
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 14(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x15, x19, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x17, x18, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 25
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x20
fsgnjn.d f19, f17, f17
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 48
lui x13, 200704
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x16, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x18, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclr x15, x19, x19
fmaxm.d f17, f14, f14
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x20, f18, f20
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f16, f19, f19, rup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x17, x16, x19
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x19, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x19
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x20
fli.d f13, 256.0
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x16, f20, f18
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x18, x16
c.nop
li x10, 2415919066
li x16, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x16, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x16
fli.s f17, 0.625
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f20, f19, f19, f18, dyn
csrrs x18, fflags, x0
fleq.s x19, f14, f19
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 22
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x14, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x20, x13, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x19, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x16
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 4(x8)
li x8, 2415919038
li x19, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x19, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 29
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x14
li x17, 1091184708
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, dcsr, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
c.ebreak
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x14, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 9(x9)
fence.i
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 9(x9)
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x19, x18, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x14, x13, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x16, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x15, -1590
csrrsi x20, dpc, 28
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x13
fmaxm.s f19, f13, f17
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 28
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x20, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x14, (x11)
li x10, 2415919050
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x13, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, 31
li x13, -1 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x14, x17, -1507
li x10, 2415919072
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x15, (x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 7
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 7(x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x15
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x16, f15, f20
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rtz
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x20, x14
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x16
lui x17, 471040
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x18, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x19, x20
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 8(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x14, x18
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x14, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x20, 26
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x20, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x17, f19, f16
csrrs x14, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919064
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x14, (x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x20, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x15, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 47
fsgnjn.d f13, f14, f14
csrrs x18, fflags, x0
fmul.s f18, f16, f16, rtz
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x18, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 11(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919069
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x17, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x18, x19
li x10, 2415919054
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x15, (x10)
li x9, 2415919034
li x15, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x18, (x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x13, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x20
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x20, x14
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x20, 52
li x11, 2415919067
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x16, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x14, 52
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x20, x13, 563
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 2(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x15, 36
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 14(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -5
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x16, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 8(x10)
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
min x16, x20, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x14, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x18, 1795
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x14, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x19
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 9(x10)
li x18, 8313051230309698506
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, instret, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 20
fmaxm.d f19, f16, f16
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 21
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x19, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
max x16, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x15, x14, -983
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x16, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x18
fli.d f18, 2.5
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 21
li x14, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add x16, x19, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x15, x13, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x19, x18, -25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x18, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x18, x15, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f17, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f13, f20, f17
csrrs x14, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fmin.d f16, f20, f20
csrrs x15, fflags, x0
li x12, 2415919046
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x18, (x12)
fleq.d x14, f18, f16
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x20, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x17, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x16, x13, x13
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 37
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 1(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x15, x20, x16
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x20
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 12(x11)
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x17, x13, 1808
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x17, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1579366082840847920 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -5108010075934789854 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919037
li x19, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x19, (x8)
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 10(x12)
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fdiv.s f17, f20, f20, rup
csrrs x20, fflags, x0
lui x16, 237568
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x19
fli.d f14, 8.0
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x18, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 5(x10)
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
c.lui x16, 0x12
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x18, x18, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f13, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 2(x10)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x17, 22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919054
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x13, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 13(x9)
li x9, 2415919056
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x16, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x13, x13, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x15
fnmsub.s f16, f16, f16, f15, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8271096273528331707 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -8748370426245726236 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, dyn
csrrs x16, fflags, x0
fltq.s x18, f16, f17
csrrs x17, fflags, x0
li x11, 2415919036
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x13, (x11)
feq.s x15, f19, f19
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x13, x14, 1961
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919038
li x15, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x17, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x15, x20
csrrwi x18, frm, 2
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 11(x12)
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
minu x14, x14, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x14, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x14, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 12
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 12(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x15, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x17, 1910
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x20, 61
li x16, -1 # SDModel boundary_value: integer boundary operand
clz x17, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x16, 6
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x19, f16, f20
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 12(x12)
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x13, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 1
fleq.d x19, f16, f19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x16, x15
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 9(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x14, x17, x16
c.lui x13, 0xfffe9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 16(x8)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x17, 38
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 11(x8)
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x16
c.lui x15, 0xa
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x16, 1756
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x13, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x15, x19, 27
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fli.s f14, -1.0
csrrs x19, fflags, x0
li x19, 1423341681561298736
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 27
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x17, -784
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x15, -842
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x17, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x20
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x20, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 14(x8)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rdn
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x20, x16, 6
li x11, 2415919065
li x14, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x13, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 915581498 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -30
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 38
csrrsi x14, fcsr, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x14, fflags, x0
fminm.d f18, f19, f16
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x13
fleq.s x20, f17, f16
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 19
li x12, 2415919065
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x19, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x18, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.slli x18, 39
li x17, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x15, x16, (x8)
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x15, x17, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x17
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f20, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919038
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x14, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x17, x16
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 5(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x18, x16, x15
csrrsi x16, fcsr, 26
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 0(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x19
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x17, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rup
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 4(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x20, x20
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x14, -1513
li x17, -1 # SDModel boundary_value: integer boundary operand
clz x17, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x18, 30
fsgnj.s f13, f17, f17
csrrs x19, fflags, x0
lui x17, 851968
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
fence.tso
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 3(x12)
fnmsub.s f16, f15, f15, f20, rup
csrrs x16, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x20, -1468
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 8(x10)
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 32
fltq.d x19, f20, f20
csrrs x17, fflags, x0
fence rw, or
fence.tso
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x15, -1417
fence.i
fleq.s x16, f15, f19
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
fsgnj.s f15, f14, f14
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x17, -45
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x15, x19, -1551
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x9)
fli.s f14, 65536.0
csrrs x15, fflags, x0
li x12, 2415919071
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 1(x10)
li x12, 2415919068
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x15, (x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x19, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x17, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3086901925 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4214343618 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x16, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, rtz
csrrs x13, fflags, x0
fence.i
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 3(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x19, x18, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1074402964
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, dcsr, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x17, x20, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x16
fnmadd.d f18, f20, f20, f15, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x15, x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x17, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, 1441
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x14, fflags, x0
fleq.d x19, f14, f19
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, dyn
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x17
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
clzw x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rmm
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f16, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.d f14, f20, f14, f14, rup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
max x16, x14, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x14, x20, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 54
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 13(x10)
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binv x13, x15, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rmm
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x16, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x13, (x9)
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)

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