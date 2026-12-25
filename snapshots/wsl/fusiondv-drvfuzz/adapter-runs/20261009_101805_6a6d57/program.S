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
li x13, 0x8791420774816638
li x14, 0x145dedcfb6a5c442
li x15, 0x180f08ad3c1c1b6
li x16, 0x3b770876208025f6
li x17, 0x1e85213b472634dc
li x18, 0x4d076b1c74e4a38d
li x19, 0x95ec0c2a87c16297
li x20, 0xddc382e9272f7e11
li x8, 0x7d6c027efc9b26c4
fmv.d.x f13, x8
li x8, 0xb50796a3c4a2251e
fmv.d.x f14, x8
li x8, 0xc1a198fa685195d0
fmv.d.x f15, x8
li x8, 0xdff7ea1ee47740d8
fmv.d.x f16, x8
li x8, 0xb7eb73959aa4d417
fmv.d.x f17, x8
li x8, 0x77181102f64a58f4
fmv.d.x f18, x8
li x8, 0xb7d26f3792cb4c7f
fmv.d.x f19, x8
li x8, 0x884594f307a1d269
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x21a8964e4684248d
sd x10, 0(x9)
li x10, 0x4d2df7faf0daa7db
sd x10, 8(x9)
li x10, 0x46a833484df8d4f
sd x10, 16(x9)
li x10, 0x7abb9c818b3eae64
sd x10, 24(x9)
li x10, 0xf1934cb0a408cf17
sd x10, 32(x9)
li x10, 0xd9e7857fb5b13ad8
sd x10, 40(x9)
li x10, 0xc875b8775e3d5a6f
sd x10, 48(x9)
li x10, 0x1c3ff55764c42649
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 11
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 14(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919045
li x19, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x19, (x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x20, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 7(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f17, f18, f18, dyn
csrrs x14, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 4(x12)
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, rne
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x17, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x14, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 14(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x17, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 17
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slti x18, x18, 1841
li x11, 2415919067
li x20, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x13, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x17, (x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x20
li x10, 2415919058
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x16, (x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, -10
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, rmm
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 16(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 9(x9)
csrrs x15, fflags, x0
fleq.s x13, f19, f18
csrrs x16, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x20, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x15, x15, 39
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 48
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 1(x8)
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x15, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x19, -566
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x18, 47
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 13(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x17, (x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x17, x18, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
fence.tso
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f16, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x17, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
fence ior, ow
csrrsi x19, frm, 3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919065
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x20
flt.d x16, f19, f19
csrrs x17, fflags, x0
li x8, 2415919070
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x19, (x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x16, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x17, x17, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x18
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 13(x11)
csrrs x13, fflags, x0
li x9, 2415919040
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x16, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x16, x20, x13
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 14(x9)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3229098423 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3152004862 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -8
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, dyn
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.nop
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 7(x10)
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x15, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
flt.s x19, f18, f18
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
ctz x20, x18
li x11, 2415919061
li x19, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x16, (x11)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x10)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x16, 60
fli.s f20, 8.0
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 13
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x13, x17, 59
fnmadd.s f20, f15, f15, f20, rtz
csrrs x16, fflags, x0
li x8, 2415919061
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x13, (x8)
li x11, 2415919054
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x20, x17, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x18, (x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x17, 49
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f14, f17, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x17, x17, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, -18
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 11(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 14(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x17, x20, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x16, x16, x16
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 13(x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rtz
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 2
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x8)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x12)
fminm.d f15, f14, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add x14, x17, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x20, 60
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x17, x20, x15
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f15, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x13
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -1515
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 5(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x19, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
min x14, x16, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x14, frm, 29
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 4(x12)
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 4(x12)
li x8, 2415919038
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x16, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x15, x16, 39
fminm.s f13, f17, f14
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x20, x15, 56
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 14(x11)
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
fmaxm.d f15, f19, f16
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
fminm.d f15, f17, f20
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 50
fsgnjx.d f13, f13, f13
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x15, x15, (x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 6(x11)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 8(x11)
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x13, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x17, 63
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x18, x17, -1031
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x13, x15, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x18, x16, 1809
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x17, -1423
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x15, x20, (x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x19, x17, -14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 3(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -26
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f16, f15, f16
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x18, x13, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f16, 16.0
csrrs x17, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x13, x18, 2
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
or x16, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x14, x14, 49
c.li x18, -14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x16, -1102
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x20, (x11)
c.li x18, -10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f17, -1.0
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, rdn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 28
li x8, 2415919068
li x16, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x18, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f18, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 5(x11)
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 3
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1090658244
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, dcsr, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x17
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x13
csrrci x18, dpc, 22
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 7(x10)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
csrrci x17, mcause, 21
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 1(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 36
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 11
li x14, 1 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 34
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, rtz
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x13, x18, x17
fli.s f14, 0.625
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x14, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x14, x18
c.lui x17, 0xffff9
fli.s f17, 2.0
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 10(x10)
li x10, 2415919042
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x14, (x10)
li x9, 2415919060
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x16, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x15, (x11)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 7(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x18, x19, -1829
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 2
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rne
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5278916249934748895 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5155820914331827583 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x19, x13
csrrsi x13, cycle, 19
fltq.s x14, f19, f17
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x20
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 5(x12)
csrrs x19, fflags, x0
fle.d x15, f13, f13
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 8(x11)
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x13
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x14, x16, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 12(sp)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x13, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 6
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 22
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x19, x15, x13
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 9(x12)
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, -108
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x17, x16, -956
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 5(x9)
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x20, -978
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x20, x19
fleq.d x14, f16, f18
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6360209689913747395 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 529246891970631319 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, rup
csrrs x17, fflags, x0
c.li x20, 0
fmaxm.s f20, f17, f20
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x17, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
bseti x20, x20, 47
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x16, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x18
fli.d f15, min
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x16, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x14, 54
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x13, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 11(x8)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x18, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x15, x20
fence ir, orw
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 12(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
or x16, x17, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x17, x19, (x12)
fnmadd.s f14, f14, f15, f15, dyn
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 8(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x20
li x12, 2415919040
li x18, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x16, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x18, x17, -1025
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 6(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x19, (x9)
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x13
fmaxm.d f16, f16, f14
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f20, f18, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, dyn
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
or x16, x17, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fsub.d f15, f16, f16, rdn
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x20, x14
fmaxm.d f17, f14, f20
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 52
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x20, x14, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fli.d f13, 0.875
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x15, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x16, f17, f13
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x14, x14, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x17, (x9)
fleq.s x20, f18, f20
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 1(x10)
csrrs x18, fflags, x0
c.li x19, -32
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x19, x16, -1008
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 1066
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x14, x20, x18
fltq.s x20, f20, f13
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 5
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 15(x10)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 38
c.li x18, 28
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x20, x13, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x19, x16, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x17, (x12)
fence.i
li x12, 2415919071
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x14, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
or x15, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 2(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
min x19, x14, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x13, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x20, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f14, f20, f17
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x17, x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x15, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x16
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x15, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x14, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x16
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 11(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, rmm
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
fminm.s f15, f18, f15
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x16, x15, x20
csrrsi x20, frm, 18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x15, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x16, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
and x18, x14, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x19, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 8(x12)
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 14(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x19, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, dyn
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x16
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3175175761 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4079677286 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f18, f13, f13, f16, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x16, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x18, 1877
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x16, 995328
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
and x14, x15, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x16, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x20, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x16, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x18, 1169
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x17, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x16, 58
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f19, f18, f18, rdn
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 59
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 12(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x15, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x15, 1463
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 10
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x13, x14, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x16, (x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919042
li x19, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x20, (x11)
fmul.d f13, f14, f14, rmm
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x14, f20, f13
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x16, x17, 47
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 33
fence r, iow
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 6(x9)
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x15, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 15(x9)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x15, 721
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x16, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 55
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f20, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x17, -519
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x14, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x18, -1815
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 52
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 31
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rne
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x20, f18, f14
csrrs x20, fflags, x0
fmin.s f14, f14, f14
csrrs x18, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 1(x10)
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 6(x10)
csrrs x13, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 13(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 20
fminm.s f14, f15, f16
csrrs x13, fflags, x0
lui x18, 745472
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x17
fence iw, iw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 4(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x16, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x19, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x17, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x17, 4
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rtz
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x19
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 7(x10)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x16, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x20, x14, 38
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, rup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x19, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 1(x10)
csrrs x17, fflags, x0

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