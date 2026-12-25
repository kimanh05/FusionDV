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
li x13, 0xb1185de19d3e4de1
li x14, 0x1fabf2469aa3589c
li x15, 0x452a79aae3eb6881
li x16, 0xa9271a347fd8aaaf
li x17, 0x5ed0bd8e10128f8e
li x18, 0xa6befe2b4c176049
li x19, 0xf91dd52cfa074b23
li x20, 0x6ecf4aeca9dd233
li x8, 0xce6f14a35748ff78
fmv.d.x f13, x8
li x8, 0x2476069f35b3af9a
fmv.d.x f14, x8
li x8, 0xbb338699e277aa7e
fmv.d.x f15, x8
li x8, 0x6759edf6307cae04
fmv.d.x f16, x8
li x8, 0x55ada27993f84ca6
fmv.d.x f17, x8
li x8, 0xa0225f34792d14d7
fmv.d.x f18, x8
li x8, 0xcb6e5331a3d30b25
fmv.d.x f19, x8
li x8, 0xf89b189343a4b7e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3ed81f602c1f5094
sd x10, 0(x9)
li x10, 0xc03ee544e0838aaa
sd x10, 8(x9)
li x10, 0x2e029702899b9cae
sd x10, 16(x9)
li x10, 0xb95cce76d8abcc89
sd x10, 24(x9)
li x10, 0xb765cf5085bce360
sd x10, 32(x9)
li x10, 0x5ccb18301a9c6db5
sd x10, 40(x9)
li x10, 0x9c1b7a3f41ed937
sd x10, 48(x9)
li x10, 0x9fc1f6ce7e503040
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919058
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x16, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x19, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x18, x13
li x10, 2415919054
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x14
fli.d f20, 0x1.0p-8
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x19, x13, 23
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 4
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sub x17, x20, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x14, x13, (x12)
csrrwi x20, time, 5
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 359
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x18, x19, (x12)
fltq.d x17, f13, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x19, -1435
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.lui x16, 0xfffe3
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f19, 0.75
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x18, 11
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x18, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x20
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x12)
fmsub.d f18, f20, f15, f15, dyn
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bext x14, x15, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 0(x9)
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 307121057115359382
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x20, time, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x20, 62
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x15
fmaxm.d f20, f15, f17
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x19, x13, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x14, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 56
fnmsub.s f20, f20, f15, f15, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 13(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rne
csrrs x14, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x17, x15, 49
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x16, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f17, f19, f15
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x13
li x10, 2415919042
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x13, (x10)
c.ebreak
li x17, -1 # SDModel boundary_value: integer boundary operand
add x19, x17, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x14, x16, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x16
fmaxm.s f16, f14, f17
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 5(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f14, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x20, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x16, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x14, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, 6
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x13, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 29
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x20, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
binv x16, x16, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, rup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
min x19, x15, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
max x19, x19, x18
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 1(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x17
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 4(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x19, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, 944
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x13, x16, -1756
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x17, x17, -1409
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rup
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 8(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 16(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x20, fflags, x0
c.li x14, -26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f17, f19, f19
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x17
li x19, 3474912499657511119
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, mtval2, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 28
fadd.d f18, f13, f13, rdn
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x14, x18, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fmaxm.s f15, f16, f18
csrrs x13, fflags, x0
fence.i
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 13(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x17, x19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f19, f19, f15
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x13, x20, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x17, x18, 1198
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x17, x13, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 369537812 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3295396447 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x20
fminm.d f15, f18, f17
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x20, x16, (x11)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 1(x10)
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 9(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x13, x16, -491
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x15, x14, x13
fmadd.s f14, f14, f18, f18, rne
csrrs x16, fflags, x0
fence.i
c.lui x17, 0x1c
li x18, -1 # SDModel boundary_value: integer boundary operand
addi x14, x18, -1046
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x16, 630784
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rdn
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x17, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 61
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x20, x18, 25
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -1116
fltq.d x18, f20, f18
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 12(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x19, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 0(x8)
c.li x16, -7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x12)
li x11, 2415919063
li x13, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x18, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x18, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x20, 916
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x14, x20, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x20, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x16, x16
fli.s f13, 32768.0
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x15
fmaxm.d f18, f13, f16
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x15, x20, x13
c.lui x13, 0xfffe1
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, dyn
csrrs x14, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x16, 29
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 44
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x13
fli.s f16, 256.0
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x15, x19, x13
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 1(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x16, (x8)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 2(x12)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919070
li x18, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x18, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
minu x17, x20, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x19, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x14, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 53
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x10, 2415919041
li x18, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x14, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x13, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x14
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x20, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x19, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x16, x13, (x10)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 14(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x16
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f13, f14, f18
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rne
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x14, x17, x15
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x14, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x17, x13, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x19
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 15(x12)
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x16, 1432
fli.d f13, 0x1.0p-16
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x20, x14, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x15, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x16
fnmadd.d f18, f19, f19, f13, rne
csrrs x19, fflags, x0
fence.tso
csrrsi x20, instret, 9
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x18, x16, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x18, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 7(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 9
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2160267504 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 790233106 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x11, 2415919059
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x18, (x11)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 12(x11)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x8)
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, rup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x16, x17
fli.d f17, 256.0
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 10
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 16(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x17, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x17, 0xfffe5
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x13, x20, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addw x15, x15, x17
fmax.d f16, f18, f18
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x19, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x16, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3286073747733808959 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6573131184819934031 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x12)
fnmsub.s f18, f16, f15, f15, dyn
csrrs x18, fflags, x0
c.lui x14, 0xfffe0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x16, (x11)
c.ebreak
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x16, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x16, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -12
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
c.li x18, 31
fence.i
fence.tso
li x20, 0 # SDModel boundary_value: integer boundary operand
or x20, x20, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x19, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 1
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x15, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x15, x13, 1564
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 13(x12)
csrrs x19, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 3(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
fmaxm.s f19, f15, f20
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 5(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x18, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x14, x13, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x20, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 27
fleq.s x17, f17, f16
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x14, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 0(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x19, (x8)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 7(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 3(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x13, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x15, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x18, x14, 10
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 8(x12)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 5(x12)
fsgnj.s f18, f20, f20
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x15, f19, f14
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x14, x15, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
fli.s f15, 0.4375
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x15, x20, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 60
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
min x17, x16, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x19, x14
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x18
fli.d f18, 0.5
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 15(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f17, 8.0
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f16, f13, f13, f17, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x19, x20, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slt x15, x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x17, (x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x18, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x20, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 12(x9)
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
binvi x16, x16, 26
li x12, 2415919054
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x15, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x18, x20, -1325
fmaxm.s f17, f18, f18
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x20
fminm.s f19, f17, f20
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 49
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033
li x15, 0 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x19, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x15, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x14, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, dyn
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 2000
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bset x14, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x19, dcsr, 13
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 2(x8)
li x8, 2415919062
li x20, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence i, iorw
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x16, (x10)
fminm.s f13, f19, f19
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x18, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5868968731908939510 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2090248957612724889 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 16(x11)
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 1(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x14, x20, 59
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x18, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x19, fflags, x0
c.li x13, -23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x19, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
add x15, x17, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x16
fence.i
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 3(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, dyn
csrrs x15, fflags, x0
fence.i
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 3(x9)
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
fence ow, r
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x17, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x17, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x18, x14, 1256
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x19, 238
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 14(x10)
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 52
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f18, f13, f15
csrrs x19, fflags, x0
fmaxm.d f20, f15, f18
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 11
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 20
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x17, x15, 42
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 10(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x14, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x18, frm, 28
fmin.d f19, f13, f13
csrrs x20, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 6(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x14, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 8(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 15(x9)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x10)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x20, x13, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, 14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -6
li x17, 1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rne
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f16, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 9(x11)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f14, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x14, (x12)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 7(x10)
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 31
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x19, x14, (x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
fleq.s x16, f15, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x19, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 9(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x16, x18
fence.i
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 10(x12)
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 8(x10)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 33
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 112
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x15, x14, 1
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 4(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x17, x16, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x18, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x17, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
andi x14, x13, 1120
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x15, f14, f15
csrrs x14, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f14, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x14, x17, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x19, x18, -727
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 10(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x15, x17, (x12)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 219
flt.d x20, f20, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f13, f18, f14
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x19, (x12)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 15(x10)
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x15, x14, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 13
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
binv x15, x17, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 60
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x18, -754
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x15
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 15(x12)
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x18, (x11)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 2(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x15, x16
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 11(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x19, x20, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x16, x20
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 14(x10)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f17, f17, f17, dyn
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x19, x14, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x14, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 20
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 13(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x15, x14, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x18, x14
fence.i
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 11(x8)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x10)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 10(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, dyn
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, dyn
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 9(x8)
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0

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