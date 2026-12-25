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
li x13, 0x4428ea07e526213a
li x14, 0xa3ebca9e0905c02f
li x15, 0x3fac245db8953f49
li x16, 0xf85796fc80266932
li x17, 0x8def3bcd0572d474
li x18, 0xe6bcd7407761e5b2
li x19, 0x3f6ba3505de1ba6
li x20, 0xc59d17ad436a996a
li x8, 0xdbe1ee608bc4c62a
fmv.d.x f13, x8
li x8, 0xe7f175fd1e5c6ced
fmv.d.x f14, x8
li x8, 0x129a7f19fe81e679
fmv.d.x f15, x8
li x8, 0xeef7fad99b1d7233
fmv.d.x f16, x8
li x8, 0x63e8a87ec5250dd3
fmv.d.x f17, x8
li x8, 0xf0543e73d4378d58
fmv.d.x f18, x8
li x8, 0xa8821365222eeb9e
fmv.d.x f19, x8
li x8, 0x573b233b9ef7bc4b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf475398839fc3dcc
sd x10, 0(x9)
li x10, 0x350efe528dc41a93
sd x10, 8(x9)
li x10, 0x80fe135011fae322
sd x10, 16(x9)
li x10, 0x3df7ad8a1ef42d9
sd x10, 24(x9)
li x10, 0x8dfe5bc8dfcab8b7
sd x10, 32(x9)
li x10, 0x8133d8db6c8b0eb4
sd x10, 40(x9)
li x10, 0x3e634b131d4ee2b9
sd x10, 48(x9)
li x10, 0x148eda3431f8682c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x19, -337
fle.s x18, f16, f16
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x19
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x20, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x13, x18, x16
fence.i
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
sll x17, x15, x15
li x9, 2415919052
li x20, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x15, (x9)
fmadd.s f19, f19, f19, f14, dyn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x16, x17, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x19, x19, 1469
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x14, x19, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x18, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, -1280
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x17
fminm.s f17, f18, f14
csrrs x16, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 10(x10)
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 15(x12)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919068
li x18, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x18, (x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rmm
csrrs x16, fflags, x0
li x8, 2415919067
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x14, (x8)
lui x20, 806912
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, -16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x17, (x11)
fnmadd.s f18, f16, f16, f19, rtz
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x18, x20, 11
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 7
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x19
c.ebreak
fleq.s x17, f16, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2708154023506000202 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x18, x19, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x16, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f14, f15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x16, 200
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 5(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x19, (x11)
c.ebreak
li x16, 7481121268529961408
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x18, dpc, x16
lui x20, 471040
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x18, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x19, x18, (x10)
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 3(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x13, x14
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x20, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x19, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x17, x18, (x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 0(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x14, x17
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rmm
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 0(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x14, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 27
fleq.d x19, f20, f15
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x17, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x17, 63
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 0(x12)
c.li x18, 6
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 11(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x15, x17, 30
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x19, x16, x17
fence.i
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 9(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x13, f13, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rup
csrrs x17, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x18
fminm.d f18, f17, f17
csrrs x13, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 10(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
slli x18, x18, 8
fence.tso
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 10(x9)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 16(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x18, f13, f16
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 12(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x14, -1753
flt.s x14, f20, f20
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x20, x19
li x9, 2415919051
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x19, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x14, x14, 62
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x18, -1695
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x17, 1332
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919043
li x20, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x14, (x10)
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 5(x10)
fminm.d f16, f14, f17
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x19, 32
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 11
fli.d f14, 1.0
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bset x17, x13, x14
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 1(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x14, x16, 1574
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 16(x12)
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x13, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x14, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 12(x9)
csrrwi x20, fflags, 8
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 4(x8)
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 4(x8)
fli.s f20, 4.0
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, 28
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x13, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x19, 47
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
c.li x16, 18
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 6(x9)
csrrs x19, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 16(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f13, f13, f13
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x18, (x8)
li x10, 2415919059
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x13, (x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binv x19, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 7(x10)
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 12(x9)
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fadd.s f15, f19, f19, rmm
csrrs x16, fflags, x0
fmaxm.d f17, f19, f16
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x20, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x13, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 49
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x17, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x20, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f20, f13, f13
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rdn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
fnmsub.s f14, f14, f18, f18, dyn
csrrs x20, fflags, x0
fminm.s f13, f16, f13
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x17, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -20317073323606841 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -8937091159970220336 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f19, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x18, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x16, -982
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 16(x11)
fltq.d x20, f17, f18
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x13, 0x10
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x19, x14, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f20, 0x1.0p-16
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f18, 0.4375
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
bclri x14, x14, 6
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 12(x9)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 8(x9)
fsgnjn.d f14, f16, f16
csrrs x20, fflags, x0
fminm.s f16, f17, f17
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 3(x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x20, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x13, x16
fdiv.s f18, f20, f20, rtz
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f13, f20, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x17, 39
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, 1584
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1751450450460496282 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1708997791114272744 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x20
c.lui x15, 0x2
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x18, x20, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x17, x18, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x17, x19, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x13, -941
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
li x12, 2415919038
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x19, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 1969
li x13, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x17, x20, x20
fleq.s x15, f20, f19
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x19, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x17, x14
fnmadd.s f13, f15, f15, f19, dyn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x14, x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x16, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x19, (x11)
fminm.s f15, f14, f19
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 9(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x13
fmaxm.s f14, f16, f20
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x18, x17, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x16, x18
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x19, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x18, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x17, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fmadd.d f19, f18, f18, f16, rmm
csrrs x13, fflags, x0
li x12, 2415919049
li x17, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x18, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x20, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x13, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x13, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 9(x9)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x15, fflags, x0
li x10, 2415919052
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x13, (x10)
fence.i
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x19, 26
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x17, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x18
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x15, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fli.s f16, 4.0
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 10(x12)
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, -17
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 9(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fmadd.s f20, f19, f19, f20, dyn
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 57
c.ebreak
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 7(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6699063613086279008 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 0(x12)
fleq.d x13, f18, f18
csrrs x18, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 10(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x14, (x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x13, x17, x15
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 7(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919040
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x14, (x11)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 9(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x17, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 46
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x15, x16, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x17, x16, 13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x20, x19, 7
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x11)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 1(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x13, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x20, fflags, x0
li x12, 2415919063
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x15, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1741594637 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1907520881 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x14, f13, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x17, 33
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rdn
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x20, -872
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x16, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fli.s f14, 1.0
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x16, x19, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x20, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 22
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 10
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
min x19, x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x15, (x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f16, 0.25
csrrs x20, fflags, x0
fence.i
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 10(x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
and x14, x18, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add x13, x17, x15
flt.d x13, f15, f15
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 5(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 6(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x18, x14, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x18, (x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x15, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
or x20, x17, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence ior, i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f14, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x13, x14
fence.i
lui x19, 40960
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x14, x14, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 63
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x15, x19, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x17, x19, -778
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f18, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 7(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x15, dpc, 28
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x18, f13, f15
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f20, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x20, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bext x14, x20, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f15, f17, f17, f14, rup
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 1(x11)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 3(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x15, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 23
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rdn
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x19, x19, -1440
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x19, x13, (x10)
li x11, 2415919038
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x16, (x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 61
lui x13, 483328
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x18
fminm.s f16, f16, f17
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 20
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x16, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x17, -442
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x18, (x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x18, x20
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f17, f16, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x19
li x10, 2415919059
li x19, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x18, (x10)
li x8, 2415919042
li x14, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x19, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 8
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 12(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x16, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x13, x15, 61
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 12(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x18, 41
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -3
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x20, -1258
fminm.d f13, f16, f17
csrrs x15, fflags, x0
fnmadd.d f14, f17, f17, f18, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x18, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x18
csrrsi x13, time, 9
fli.d f14, 0x1.0p-7
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x14, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x20, x20
c.nop
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fsub.s f18, f19, f19, rne
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bext x20, x17, x13
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 13(x10)
fltq.d x16, f17, f17
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f16, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x15, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x14, x14, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 28
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
sub x13, x14, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x19, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x18, x19, (x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 5(x10)
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x18, fflags, x0
li x8, 2415919041
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x16, (x8)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 7(x8)
fli.d f14, 1.0
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3455688106 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 92991114 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x15, 0xffff3
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x18, x17
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 1(x10)
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x17, x14, 1072
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x17, x16, x15
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x17, x16
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 4(x12)
c.nop
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, dyn
csrrs x15, fflags, x0
fleq.s x20, f16, f19
csrrs x15, fflags, x0
fltq.s x15, f15, f18
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x15, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x19, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
min x17, x14, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, 5
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x19, x14, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 2
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x13, (x12)
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 1(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
clz x16, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x15, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x20, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x15, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x15, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x15, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x18, x14
li x11, 2415919039
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x13, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x15, -1093
feq.s x17, f15, f15
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 8(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x17, (x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x17, x16, (x8)
flt.s x19, f15, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x20, (x12)
fli.s f17, 0.5
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x18, 38
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 6(x8)
c.ebreak
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x17, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f13, 1.0
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x20, x19, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)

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