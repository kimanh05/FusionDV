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
li x13, 0x903b816e5e823703
li x14, 0xc197f70b803626e7
li x15, 0xf92bcbe59b894a44
li x16, 0x5d99a72ce4c96079
li x17, 0x96fdccc1c838a8cb
li x18, 0xca9e4619fa54541c
li x19, 0x43be90599c7dd6d6
li x20, 0xffcae81f62dfb91e
li x8, 0x935478716f9ed3a3
fmv.d.x f13, x8
li x8, 0xb04e00feb0946e8f
fmv.d.x f14, x8
li x8, 0x11b44148c5361479
fmv.d.x f15, x8
li x8, 0x8ec8e50265f33457
fmv.d.x f16, x8
li x8, 0xab51ce59ee09ff1a
fmv.d.x f17, x8
li x8, 0xcc3f340a462c19ca
fmv.d.x f18, x8
li x8, 0x7897fb7e3bfd72ac
fmv.d.x f19, x8
li x8, 0xc6c407d4075f5442
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x208ce9b7000044c7
sd x10, 0(x9)
li x10, 0x87ab74fec807b131
sd x10, 8(x9)
li x10, 0x3a9d2dd14bbfef8b
sd x10, 16(x9)
li x10, 0x1bdff8f87b148764
sd x10, 24(x9)
li x10, 0x860abd35669676fa
sd x10, 32(x9)
li x10, 0x9ad8e8f2241de839
sd x10, 40(x9)
li x10, 0xf07e4eae2d079b5c
sd x10, 48(x9)
li x10, 0xcc013c0d4806d355
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x16, x17, (x12)
c.lui x19, 0xc
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x14, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x17, x13, 1
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x18, -31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fli.s f19, 0.875
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x20, -83
lui x13, 671744
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x14, x18, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x14, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 1
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rmm
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x15
li x9, 2415919052
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x14, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 53
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x17
feq.s x13, f17, f17
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x18, -8
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 9(x10)
csrrs x20, fflags, x0
fltq.s x18, f19, f14
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x19, f16, f14
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x19, 46
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x18, -1244
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x18, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x20, x20, 3
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x18
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x18
li x12, 2415919043
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x20, (x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x19, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x16, x14, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
min x13, x13, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
and x13, x15, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
subw x18, x20, x19
flt.d x13, f17, f17
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 24
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 10(x9)
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x19, (x11)
fli.d f16, 0.625
csrrs x18, fflags, x0
fltq.d x13, f19, f16
csrrs x20, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 12(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 9(x9)
c.nop
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x13, x13, (x10)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x17, f20, f18
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
or x16, x18, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 49
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 11
li x10, 2415919072
li x16, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x20, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
lui x14, 753664
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x17, x17
fnmsub.s f19, f16, f18, f18, rne
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 63
fence rw, or
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x18, x20, 1660
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f17, nan
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x14, x14, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x15, x20, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f15, f20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x14, x16, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x14, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x18, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f17, f14, f14
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x19, 27
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f14, 16.0
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x19
fmsub.s f14, f14, f14, f13, dyn
csrrs x17, fflags, x0
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4241949738316131103 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -2230129242165123719 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bexti x14, x18, 5
fleq.s x18, f19, f16
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x19, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 16(x8)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 46
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 48
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x16, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x13, (x10)
fli.s f18, 0.875
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f20, f14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 5(x8)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 2(x9)
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x17, x19
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 10(x11)
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x18, x13, (x10)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x18, x20, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 34
li x20, 1 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 28
csrrci x20, time, 3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 42
fminm.s f19, f17, f14
csrrs x15, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rmm
csrrs x18, fflags, x0
c.nop
fmaxm.s f18, f17, f15
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
clz x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x14, x16
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 14(x9)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 8(x8)
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x20, x14, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x10)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 5(x11)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x20
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 5(x12)
csrrwi x15, time, 24
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 6(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x17, x18, (x12)
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x14, x17, x20
c.lui x13, 0x17
fli.s f18, -1.0
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 1961
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x17, x15
fltq.d x19, f17, f16
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 2
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x19, x16, 15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x19
fminm.s f14, f13, f19
csrrs x19, fflags, x0
fminm.d f15, f14, f14
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
sra x14, x18, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x18, x14, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 34
fminm.d f13, f19, f16
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f19, f13, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x20, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 28
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x13, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x17, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x15, x17
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 5(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f14, f20, f13
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x14, (x9)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 5(x12)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x13, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x16, x19, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x19, x15, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 8
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x19, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 6(x11)
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x19
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x19, x16, 50
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x18, x17, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f19, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x16, 32
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 7(x11)
csrrs x16, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x20, x15, -125
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 14
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 11(x12)
csrrs x17, fflags, x0
lui x20, 503808
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 7(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, 73
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 5(x11)
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
csrrsi x13, cycle, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x18, 19
fminm.d f17, f16, f13
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 8
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.d f15, f19, f19
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x15, -1711
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence iorw, iorw
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x19, x19, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x16, x15, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x13, 12
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x20, x17, 10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 21
fmsub.d f14, f13, f13, f16, rup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x14, (x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x17, 59
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 27
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -40
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x15
fmax.d f17, f16, f16
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 7
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 15(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x18, x14, x15
li x8, 2415919072
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x17, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x15, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 8(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 27
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 12(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5313157163512315764 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4469298633110013799 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919061
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x15, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f15, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 3(x10)
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x18, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x14, 51
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 1(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 4(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 3
li x13, 1 # SDModel boundary_value: integer boundary operand
subw x18, x13, x15
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x14, x14
fleq.d x16, f15, f15
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 13(x12)
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x15, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x15, (x11)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 9(x8)
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 23
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 46
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 0(x9)
csrrs x18, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x18, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x13, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x15, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f16, f19, f18
csrrs x20, fflags, x0
li x12, 2415919034
li x14, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 14(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919050
li x20, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x17, (x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
and x14, x14, x13
lui x17, 999424
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x16, -15
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 13(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f13, f16, f17
csrrs x20, fflags, x0
li x10, 2415919060
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x16, (x10)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 1(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919065
li x13, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x14, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x15, x14
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x12)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 5(x11)
fleq.d x13, f18, f16
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x19, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 24
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 3(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x16, x15, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
fsgnj.d f18, f15, f15
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x8)
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, -789
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f14, f17, f13
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 22
fmul.s f14, f19, f19, rne
csrrs x15, fflags, x0
fminm.d f18, f17, f13
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x15, x15, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x19, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
c.li x14, 14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x17, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x18, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f17, f14, f20
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, rup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 11(x8)
li x10, 2415919056
li x14, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x18, (x10)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 9(x12)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2198894179 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3283609255 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x14, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clz x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x15
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x20, (x11)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 8(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x20, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f16, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 13(x11)
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x20, (x10)
li x16, -4689783155857860689
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, dscratch0, x16
fleq.s x18, f18, f17
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x17, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, rmm
csrrs x19, fflags, x0
li x16, -7649702632647779612
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, mscratch, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, 872
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x15, x15, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x20
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 8(x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
bset x16, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 38
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x18, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
addi x19, x14, -1416
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f15, f20, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x14, 37
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 11(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 23
li x20, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 16(x11)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 6(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x16, x20, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x15
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 7(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x17, x16
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 15(x12)
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x13, x15, -1477
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fence.tso
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x19, x15
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
max x18, x13, x14
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 3(x10)
fence.tso
li x13, 0 # SDModel boundary_value: integer boundary operand
slt x20, x13, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x14, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x18
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 12(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 5(x8)
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f14, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slti x20, x20, 145
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x19, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x18, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x14, (x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x20, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x13, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x16, (x11)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 9(x12)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x18, x18, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
max x18, x15, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
minu x15, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x14, -1 # SDModel boundary_value: integer boundary operand
clzw x14, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x15, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x18, x15, x14
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 8(x12)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919040
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x16, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x15, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x20, f15, f14
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x19, x16, (x12)
fmadd.d f19, f13, f17, f17, rne
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add x13, x19, x18
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 1(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x16, x20, 1743
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x17
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 4(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, -7
fence.tso
fnmadd.d f20, f17, f17, f20, rup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.li x13, -20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 9
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rmm
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 22
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 46
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, -19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f18, f15, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rdn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x14, x16, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x17, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x18
li x11, 2415919035
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x13, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x16, (x10)
fence iow, o
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.li x19, -28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x17, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.d f13, f14, f14, dyn
csrrs x16, fflags, x0
fminm.s f13, f14, f16
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 15
fli.s f16, 128.0
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x14, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x15, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, rup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x13, x17, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
li x16, -7294471106618403113
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x19, mscratch, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 42
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 46
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 5
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 8(x9)
c.li x14, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fli.s f16, 1.0
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 7(x11)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1136075015 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1530576719 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x15, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x15, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x16, x15, x17
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 15(x11)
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