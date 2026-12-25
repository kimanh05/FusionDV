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
li x13, 0xfc45f7f174c317fd
li x14, 0x16a4ca5190534a81
li x15, 0xcb43a6565a4bc703
li x16, 0x45272e89586925ed
li x17, 0xe4016c2bb8d812c9
li x18, 0xaf51e5decce0f3cb
li x19, 0x50bb7571b1d50fcc
li x20, 0x8fe4dfe608264970
li x8, 0x70bfd9f689047d2
fmv.d.x f13, x8
li x8, 0x469c7a73e99a443
fmv.d.x f14, x8
li x8, 0x8740d91b8a331b52
fmv.d.x f15, x8
li x8, 0x9b4f83a663d8a62a
fmv.d.x f16, x8
li x8, 0xe5ab6ad1db3e18ae
fmv.d.x f17, x8
li x8, 0xc7d81fd14b8cddb
fmv.d.x f18, x8
li x8, 0x4ac19ec0a8d77a4d
fmv.d.x f19, x8
li x8, 0xd71ea282dd986e0b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3473c6ebd7e84e9e
sd x10, 0(x9)
li x10, 0x362bcf356259084e
sd x10, 8(x9)
li x10, 0x5f532b5d87683d0e
sd x10, 16(x9)
li x10, 0xfbb32c0c7d4dd87f
sd x10, 24(x9)
li x10, 0x89f299f362b1c766
sd x10, 32(x9)
li x10, 0xe91cc01eeca1dd69
sd x10, 40(x9)
li x10, 0x3512732004d6b512
sd x10, 48(x9)
li x10, 0xee0e3f7467358f84
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919072
c.sdsp x18, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2656652288 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x13, x13
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x13, x18
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 11(x12)
fsgnjx.d f15, f20, f14
csrrs x20, fflags, x0
fmax.s f17, f17, f14
csrrs x14, fflags, x0
li x12, 2415919062
flw f13, 16(x12)
csrrs x16, fflags, x0
li x2, 2415919064
c.swsp x19, 16(sp)
li x8, 2415919035
lwu x19, 14(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x13
mulh x19, x16, x19
fmadd.d f18, f14, f19, f16, rdn
csrrs x17, fflags, x0
xori x17, x17, -705
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x17, (x10)
sh3add x19, x20, x14
fence.i
fcvt.s.lu f17, x14, dyn
csrrs x14, fflags, x0
c.srli x15, 34
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
c.lui x20, 0xffff2
li x10, 2415919036
ld x18, 11(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x19, f19, rdn
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x18
c.mv x20, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x13
li x9, 2415919072
lwu x16, 5(x9)
froundnx.s f16, f13, rne
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x18, 63
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 1(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919045
c.ld x14, 16(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x20, 28
fmaxm.d f19, f19, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x16, x13
fleq.d x16, f19, f19
csrrs x14, fflags, x0
fmadd.s f15, f20, f20, f16, rtz
csrrs x14, fflags, x0
li x2, 2415919063
c.ldsp x16, 0(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x20, x18, (x8)
fcvt.wu.s x13, f14, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f20, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f15, f19, f15, dyn
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -18
li x11, 2415919032
amoxor.w x13, x13, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x18, x16
fcvt.d.wu f13, x20
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x16
remuw x18, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x14
c.addw x13, x14
li x12, 2415919032
amoadd.w.aqrl x20, x17, (x12)
fmin.s f13, f13, f19
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x14
li x9, 2415919037
sh x19, 10(x9)
li x10, 2415919062
amominu.w.aq x17, x15, (x10)
minu x18, x20, x18
fcvt.w.d x19, f13, rmm
csrrs x18, fflags, x0
li x9, 2415919061
c.sd x14, 8(x9)
sraw x16, x16, x14
fround.s f20, f19, rmm
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x15, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x18, x15, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
binv x20, x18, x13
fltq.d x14, f14, f20
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2787952499 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2644903310 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x18, f16, f20
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x16, x18, -1163
c.subw x15, x13
froundnx.d f20, f20, dyn
csrrs x17, fflags, x0
li x10, 2415919062
lbu x16, 1(x10)
li x11, 2415919071
fld f15, 10(x11)
csrrs x18, fflags, x0
fminm.d f20, f18, f19
csrrs x18, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 14(x11)
csrrs x16, fflags, x0
c.addi x14, -26
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919066
amominu.d.aqrl x16, x16, (x11)
bclr x17, x19, x15
divw x20, x20, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x17, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x20, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x15, fflags, x0
li x8, 2415919054
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x17, (x8)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fmin.s f19, f16, f20
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x17, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x16, 9
fence.i
andi x14, x15, -96
sext.b x13, x15
subw x18, x20, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, -18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919041
fsw f14, 12(x10)
csrrs x14, fflags, x0
sltu x13, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919042
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x14, (x9)
li x9, 2415919036
amoadd.d.rl x20, x15, (x9)
li x10, 2415919051
amomax.w x14, x13, (x10)
c.nop
li x10, 2415919052
ld x16, 15(x10)
rem x13, x19, x14
c.ebreak
fsub.d f16, f17, f20, dyn
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x10, 2415919054
lh x20, 11(x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x17, x13
min x16, x17, x14
fsgnjn.s f14, f18, f14
csrrs x15, fflags, x0
li x9, 2415919052
fld f14, 2(x9)
csrrs x17, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, rmm
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x14, x20, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 8
c.slli x14, 9
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpop x17, x19
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x16, -484
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x14, x17
bclri x14, x20, 60
li x9, 2415919037
fsw f20, 8(x9)
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x15, -579
binvi x13, x16, 63
li x12, 2415919038
lw x17, 13(x12)
fround.d f16, f19, rdn
csrrs x18, fflags, x0
srliw x14, x18, 4
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
sh3add.uw x19, x20, x14
li x8, 2415919047
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x13, (x8)
fmadd.s f14, f13, f19, f17, rup
csrrs x17, fflags, x0
fltq.s x16, f15, f16
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x13, x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 0(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x13
fle.d x20, f15, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
bset x16, x16, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x13
c.lui x14, 0xffffb
li x12, 2415919046
li x19, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x17, (x12)
xori x19, x15, 1089
li x9, 2415919054
amoswap.w x14, x18, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2628675274562312448 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -7590335923543989207 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh1add.uw x14, x13, x13
li x11, 2415919068
c.lw x14, 4(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rne
csrrs x19, fflags, x0
li x10, 2415919061
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x16, (x10)
fcvt.d.wu f14, x14
csrrs x18, fflags, x0
li x10, 2415919058
amomaxu.w.aq x19, x19, (x10)
divw x14, x18, x20
fcvt.d.l f16, x13, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f17, f20, f17, rup
csrrs x19, fflags, x0
fcvt.d.l f14, x18, rmm
csrrs x17, fflags, x0
li x12, 2415919060
lbu x15, 14(x12)
fsub.d f20, f13, f20, dyn
csrrs x14, fflags, x0
srl x19, x20, x14
fmul.d f16, f18, f17, dyn
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x16
binv x18, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1269566497 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 2415919054
c.sd x14, 0(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 58
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x19, x18
slliw x20, x17, 16
fclass.s x20, f13
csrrs x18, fflags, x0
froundnx.d f14, f19, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x19, 13
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x20
fltq.d x18, f14, f20
csrrs x16, fflags, x0
bclr x20, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x19, f13, rdn
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x18, x16, (x9)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 2(x9)
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x18, (x12)
add x20, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x17
lui x16, 184320
c.li x16, -13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x19, fflags, x0
sllw x16, x13, x13
zext.h x16, x18
cpopw x18, x14
li x11, 2415919034
amoxor.d x18, x16, (x11)
fltq.s x15, f14, f20
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
minu x18, x20, x13
fli.s f17, 1.25
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x19, x20, x13
sraiw x19, x17, 22
fmax.d f20, f20, f18
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fle.s x16, f16, f20
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 7(x11)
csrrs x15, fflags, x0
c.lui x13, 0xfffff
fli.d f16, 0.625
csrrs x18, fflags, x0
srai x14, x19, 2
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x20
fence.i
li x11, 2415919048
lbu x17, 5(x11)
c.li x20, -26
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 3(x12)
c.addiw x13, 9
fmul.d f15, f13, f13, rdn
csrrs x20, fflags, x0
lui x20, 905216
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x13
li x10, 2415919070
amoor.w.aqrl x19, x19, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
lui x13, 815104
fsgnjn.d f14, f17, f17
csrrs x17, fflags, x0
fcvt.d.l f20, x13, dyn
csrrs x20, fflags, x0
fmul.s f16, f14, f15, rup
csrrs x14, fflags, x0
fnmsub.s f16, f14, f20, f16, rdn
csrrs x15, fflags, x0
sext.b x20, x18
li x9, 2415919035
amominu.w.aqrl x18, x17, (x9)
li x10, 2415919034
amomax.d.aq x18, x20, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x18, 47
fle.d x14, f16, f18
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x14, x20
srai x15, x14, 50
srlw x16, x17, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x18, 6
froundnx.d f13, f19, rdn
csrrs x17, fflags, x0
li x11, 2415919037
sd x13, 9(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
fdiv.d f19, f19, f17, rup
csrrs x19, fflags, x0
add.uw x19, x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x14
sraiw x20, x15, 12
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3365477875382548562 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -3511266209092823900 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f20, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919048
amoor.w.aqrl x13, x13, (x12)
fmadd.d f14, f13, f13, f14, dyn
csrrs x17, fflags, x0
or x15, x13, x18
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f17, 2.0
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2547831863 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x19, x18, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
c.li x19, -24
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
srliw x18, x16, 8
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x18
addi x16, x16, -457
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 14(x8)
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f16, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.slli x13, 29
sh3add.uw x13, x16, x20
min x15, x15, x20
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
li x11, 2415919050
amoand.d x13, x19, (x11)
li x2, 2415919058
c.lwsp x18, 16(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
maxu x17, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f16, f16, f14
csrrs x14, fflags, x0
fmin.s f18, f19, f19
csrrs x20, fflags, x0
orc.b x15, x14
fclass.d x20, f14
csrrs x14, fflags, x0
lui x20, 61440
li x17, -1 # SDModel boundary_value: integer boundary operand
sll x19, x17, x14
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 9(x10)
c.slli x16, 27
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, dyn
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x17, x19, (x8)
slli.uw x13, x15, 10
fmaxm.s f20, f15, f17
csrrs x15, fflags, x0
fcvt.w.d x18, f17, rmm
csrrs x18, fflags, x0
fleq.s x15, f19, f14
csrrs x19, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x13, -456
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mul x13, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
c.li x13, -10
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919049
c.sd x13, 16(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x19
fsub.d f13, f17, f14, dyn
csrrs x19, fflags, x0
fcvt.d.wu f18, x17
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x20, x14
srlw x18, x15, x16
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 15(x10)
csrrs x17, fflags, x0
li x11, 2415919046
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x20, 53
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x19, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x13, x20, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x19, x20
fadd.d f17, f15, f16, rdn
csrrs x14, fflags, x0
li x10, 2415919050
c.lw x15, 4(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x17, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x15, x13, 1964
fnmadd.s f13, f14, f13, f16, rne
csrrs x18, fflags, x0
sltu x15, x20, x17
li x11, 2415919052
amoadd.w x16, x17, (x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x19
li x10, 2415919072
amoand.w.rl x15, x14, (x10)
li x9, 2415919063
amomax.d.aqrl x14, x13, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 0(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x20
sh2add x14, x13, x16
li x9, 2415919064
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x19, (x9)
srl x20, x15, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
srliw x13, x16, 4
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x19, x15
bset x18, x17, x14
bclr x19, x17, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x13, x19
li x9, 2415919055
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x19, (x9)
mulw x16, x16, x20
li x11, 2415919046
fsd f14, 2(x11)
csrrs x17, fflags, x0
fence.tso
fence.i
bext x14, x13, x13
li x2, 2415919057
c.sdsp x17, 0(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x17, x14, x16
li x20, 525225100595011664
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch0, x20
li x10, 2415919036
lw x19, 7(x10)
sh2add x16, x18, x20
li x11, 2415919069
amoand.w.aqrl x16, x19, (x11)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.d f19, f14, f15, f15, rtz
csrrs x17, fflags, x0
c.ebreak
andi x19, x15, 213
fcvt.d.wu f18, x20
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binv x14, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x13, 552960
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x16, x14, x20
fminm.s f16, f17, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
orc.b x19, x13
feq.s x13, f19, f19
csrrs x13, fflags, x0
c.nop
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 2(x9)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 13(x10)
csrrs x19, fflags, x0
fcvt.d.wu f19, x15
csrrs x20, fflags, x0
lui x18, 933888
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, dyn
csrrs x14, fflags, x0
divuw x17, x19, x14
fnmsub.d f16, f20, f17, f19, dyn
csrrs x16, fflags, x0
fdiv.s f14, f18, f16, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 5(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 5(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x15
fence.i
fmul.s f14, f13, f13, rmm
csrrs x13, fflags, x0
c.addi16sp sp, 16
fmaxm.d f17, f18, f13
csrrs x19, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x17, x14
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x17, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x16, (x8)
li x11, 2415919058
amominu.w.aqrl x16, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, rne
csrrs x19, fflags, x0
fcvt.s.d f14, f13, dyn
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x19
fmax.s f17, f13, f16
csrrs x17, fflags, x0
li x8, 2415919050
li x20, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x20, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f15, f17, f18, f14, rup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x16, x14
sltu x14, x15, x19
fcvt.w.d x16, f14, rne
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x20
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 8
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 2(x10)
fcvt.d.wu f16, x15
csrrs x13, fflags, x0
orc.b x15, x16
fmax.d f14, f13, f13
csrrs x19, fflags, x0
binvi x17, x13, 7
fli.s f14, 16.0
csrrs x17, fflags, x0
remw x15, x20, x18
sh2add x18, x20, x15
c.add x19, x17
binv x16, x16, x13
li x8, 2415919042
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x14, (x8)
fence.i
fli.s f20, 0.3125
csrrs x19, fflags, x0
or x16, x18, x16
fsqrt.s f16, f13, rmm
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x14, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fsgnjn.s f13, f16, f13
csrrs x17, fflags, x0
fence.i
c.or x15, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f13, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f20, f15, f20
csrrs x19, fflags, x0
fleq.s x18, f19, f20
csrrs x13, fflags, x0
fadd.s f14, f13, f20, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x13
fsub.s f15, f16, f13, rup
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x8)
sh3add x20, x16, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
sext.b x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srl x18, x16, x20
fmadd.d f18, f16, f15, f19, rmm
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sra x16, x14, x15
li x20, -1352293647167440458
csrrw x15, dscratch0, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x16, 976
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, dyn
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x13, -1147
fcvtmod.w.d x16, f19, rtz
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, rdn
csrrs x17, fflags, x0
c.mv x13, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x13, -191
sh3add x13, x18, x17
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x18
rem x19, x20, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 3(x8)
sh1add.uw x13, x15, x16
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 1(x12)
li x8, 2415919050
c.sd x14, 0(x8)
csrrsi x13, mtval, 20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f18, f13, f13
csrrs x18, fflags, x0
c.li x16, -29
lui x17, 692224
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, rup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 60
fround.s f15, f20, rtz
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x13, x18, (x12)
or x14, x16, x20
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f13, f20, f15
csrrs x14, fflags, x0
fnmadd.d f17, f13, f17, f16, rmm
csrrs x15, fflags, x0
fcvt.s.lu f13, x20, dyn
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 9
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x20, x20
c.nop
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
or x18, x17, x14
li x10, 2415919070
amomaxu.w.aq x13, x18, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x18, -642
addi x14, x14, -888
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x13, x15
or x20, x14, x15
li x10, 2415919063
fsw f16, 8(x10)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919072
c.ld x15, 16(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x20, x20
sltu x13, x18, x13
addiw x14, x20, -683
fmv.x.d x15, f19
csrrs x14, fflags, x0
fcvt.s.w f15, x17, dyn
csrrs x19, fflags, x0
bclr x17, x15, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
fence.i
zext.h x18, x17
fence.i
csrrwi x19, dscratch0, 19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
fcvt.d.l f20, x15, rtz
csrrs x19, fflags, x0
srli x18, x20, 56
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x13, x16
fsub.s f17, f18, f19, rdn
csrrs x17, fflags, x0
li x8, 2415919054
c.ld x13, 0(x8)
slliw x13, x14, 30
sraw x20, x19, x16
bseti x19, x13, 49
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x20, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
clz x20, x16
mulhu x15, x16, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f13, f19, f15, f14, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3852086397 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3765341537 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x13, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 0(x8)
fcvt.lu.d x20, f20, rmm
csrrs x13, fflags, x0
fleq.s x14, f15, f15
csrrs x20, fflags, x0
fmadd.d f20, f16, f16, f15, rdn
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x14, x20, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x18, x13, x20
li x12, 2415919067
amominu.w.aq x18, x14, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fcvt.d.w f19, x16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f20, f18, f19, rne
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x18, x13, (x11)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 10(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x19, (x11)
c.or x15, x13
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x14
bseti x14, x13, 41
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x19
slliw x16, x13, 12
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 2(x10)
fadd.s f17, f13, f18, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.lu f15, x19, rne
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x15, (x12)
bext x20, x18, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x14, (x11)
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x19, x20, (x8)
fcvt.d.wu f15, x15
csrrs x19, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 13(x9)
fmsub.d f18, f18, f20, f16, rdn
csrrs x19, fflags, x0
fround.s f17, f15, rtz
csrrs x17, fflags, x0
c.addi16sp sp, 16
addw x13, x20, x14
fsqrt.s f17, f14, rtz
csrrs x17, fflags, x0
fence.tso
slt x18, x19, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
srliw x16, x19, 14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032
amoor.w.aqrl x19, x17, (x8)
fdiv.s f15, f15, f18, dyn
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 54
fmaxm.d f19, f17, f14
csrrs x13, fflags, x0
addiw x20, x17, -1990
fence.i
fli.s f19, 1.0
csrrs x16, fflags, x0
li x11, 2415919036
amoadd.w.aq x17, x16, (x11)
c.li x19, 20
fround.s f15, f17, dyn
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x15
li x9, 2415919054
lh x14, 0(x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 0(sp)
c.xor x13, x15
fcvt.wu.s x19, f18, dyn
csrrs x19, fflags, x0
c.nop
li x8, 2415919038
amomax.d x15, x18, (x8)
ctz x19, x20
cpop x15, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x15, x15, x15
fmul.s f20, f14, f16, rtz
csrrs x19, fflags, x0
li x8, 2415919072
flw f17, 2(x8)
csrrs x20, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 5(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x16
sh1add x16, x13, x16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
sll x15, x14, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
addw x14, x18, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, rdn
csrrs x16, fflags, x0
fcvt.l.s x19, f15, dyn
csrrs x18, fflags, x0
remuw x13, x15, x17
fence.tso
li x16, 18
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrc x20, fflags, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x19
li x10, 2415919038
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x15, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x18, x14
fmsub.s f17, f20, f15, f14, rtz
csrrs x18, fflags, x0
c.lui x17, 0xfffe9
fence.i
fmv.x.d x18, f20
csrrs x14, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x9)
li x9, 2415919035
flw f18, 13(x9)
csrrs x14, fflags, x0
divu x20, x16, x14
fence.i
li x10, 2415919061
fsw f18, 13(x10)
csrrs x14, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 5(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x17, x14
fence r, o
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x15, (x8)
fminm.d f17, f16, f16
csrrs x13, fflags, x0
li x8, 2415919067
sd x15, 12(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f17, f20, f14
csrrs x20, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 2(x8)
fsgnj.s f14, f14, f14
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x18, x14, (x10)
fle.s x20, f14, f14
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add x13, x20, x20
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 9(x8)
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x17
li x10, 2415919050
lwu x16, 15(x10)
bseti x17, x16, 36
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x17
fle.s x19, f18, f17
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