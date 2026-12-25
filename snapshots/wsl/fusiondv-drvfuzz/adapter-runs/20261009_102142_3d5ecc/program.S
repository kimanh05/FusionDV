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
li x13, 0xa2333651d102b487
li x14, 0x3887759ef5798a45
li x15, 0xa236d6408f83c6e
li x16, 0xbe1a97b8fdc5a1bf
li x17, 0xd094f0fb67954fbf
li x18, 0xce441a3ff7a7f62
li x19, 0xf8344bbd347d7fd6
li x20, 0x8221c4cb82848a2d
li x8, 0x284727e5176de72a
fmv.d.x f13, x8
li x8, 0x784df3fad12f930c
fmv.d.x f14, x8
li x8, 0x9dd23583e0dab404
fmv.d.x f15, x8
li x8, 0x59d054db8aeb490
fmv.d.x f16, x8
li x8, 0xcb9323ada98025e2
fmv.d.x f17, x8
li x8, 0x783948aacd956b4
fmv.d.x f18, x8
li x8, 0x30473c23a79f298a
fmv.d.x f19, x8
li x8, 0x53671e6633775d0a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa8d2e5581ce031e5
sd x10, 0(x9)
li x10, 0xf2d7ffe2f9d43153
sd x10, 8(x9)
li x10, 0xface1de4e5d8d880
sd x10, 16(x9)
li x10, 0xe66c3b48d53e9c1
sd x10, 24(x9)
li x10, 0xa1d23afca0ea2dcf
sd x10, 32(x9)
li x10, 0xd6a28f57833b7898
sd x10, 40(x9)
li x10, 0x4976cb2390d82f2
sd x10, 48(x9)
li x10, 0xcab55d111d6762b1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x2, 2415919047
c.ldsp x15, 0(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x19
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 24
srai x16, x15, 58
slli x16, x15, 63
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x14
remuw x13, x13, x17
li x10, 2415919064
amomin.d.rl x20, x19, (x10)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, -11
fminm.d f19, f17, f18
csrrs x15, fflags, x0
sraw x14, x17, x18
fmv.d.x f15, x13
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 10(x8)
fcvt.l.d x13, f20, rne
csrrs x15, fflags, x0
fleq.s x20, f14, f19
csrrs x15, fflags, x0
slti x13, x14, 749
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x20, 299008
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 3(x12)
csrrs x18, fflags, x0
fsgnjn.s f16, f13, f18
csrrs x15, fflags, x0
fmv.x.w x20, f19
csrrs x15, fflags, x0
slliw x19, x20, 2
orc.b x17, x18
sub x18, x20, x17
li x8, 2415919032
amoadd.d x14, x20, (x8)
fle.d x15, f17, f13
csrrs x13, fflags, x0
lui x17, 995328
bclr x16, x20, x14
bclri x14, x19, 4
remw x17, x13, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x19
fltq.d x18, f15, f17
csrrs x14, fflags, x0
li x10, 2415919049
amoand.d x18, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 12(x12)
csrrs x17, fflags, x0
remw x17, x17, x18
fsgnjx.s f13, f16, f17
csrrs x14, fflags, x0
addi x13, x16, -916
mulhsu x15, x17, x15
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 8(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x14, 41
li x12, 2415919043
lwu x14, 8(x12)
li x12, 2415919064
amominu.w.rl x19, x20, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 25
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x13, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x14, x18, (x12)
remw x18, x16, x18
fsgnj.s f15, f14, f17
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
c.add x18, x14
fence.tso
fsqrt.d f20, f17, rdn
csrrs x13, fflags, x0
fsub.s f14, f14, f17, rdn
csrrs x16, fflags, x0
binv x18, x20, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x14, 1826
fsqrt.s f18, f19, rup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 10(x10)
fmv.x.w x18, f18
csrrs x16, fflags, x0
fli.d f16, 8.0
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919042
amoor.d.rl x17, x18, (x11)
c.addi16sp sp, 16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
slli.uw x14, x18, 6
srai x16, x20, 21
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x20
c.li x14, -4
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x15, x19
fence.i
fminm.s f16, f20, f13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
fsgnjx.d f13, f20, f15
csrrs x16, fflags, x0
fmin.d f16, f17, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh3add x15, x20, x17
slliw x18, x16, 19
c.srli x15, 40
fcvt.l.s x18, f16, dyn
csrrs x20, fflags, x0
ctzw x14, x14
fnmadd.d f17, f15, f13, f16, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919047
amoswap.d.aqrl x16, x15, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x13, x13
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x16, x13, (x10)
sh3add x15, x18, x19
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x14, 1
fence.i
c.lui x13, 0xfffed
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x16, x20, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 11(x12)
fence.i
sh1add.uw x14, x16, x14
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 3(x9)
li x12, 2415919035
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x13, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f15, f16, f20, f20, dyn
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 15(x10)
fcvt.s.lu f16, x20, dyn
csrrs x13, fflags, x0
fsgnjx.s f17, f13, f20
csrrs x14, fflags, x0
bclri x14, x20, 26
sltu x18, x15, x15
fcvt.s.w f17, x20, rdn
csrrs x15, fflags, x0
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x14
li x2, 2415919071
c.sdsp x17, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x19, x19, (x12)
fence o, rw
li x11, 2415919071
amomin.w.aqrl x14, x14, (x11)
minu x19, x19, x13
li x10, 2415919053
sd x13, 1(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 23
li x8, 2415919063
li x16, 0 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x15, (x8)
sllw x13, x13, x17
li x2, 2415919032
c.ldsp x19, 0(sp)
fleq.d x18, f16, f13
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x14, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x13
fle.s x14, f19, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, rtz
csrrs x15, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x17, 1208
li x14, -2485463657048408253
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, cycle, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x16, fflags, x0
fli.d f15, 256.0
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x14, (x9)
fltq.s x18, f16, f17
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x18, (x9)
fcvt.d.wu f16, x15
csrrs x18, fflags, x0
subw x14, x13, x17
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x8)
clzw x17, x18
li x18, -9223372036854775803
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, mcause, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 10(x11)
csrrs x15, fflags, x0
fcvt.w.d x20, f14, rmm
csrrs x13, fflags, x0
li x9, 2415919045
c.sd x14, 8(x9)
sltiu x19, x16, 313
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x17, -2033
remu x19, x19, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
feq.s x18, f20, f14
csrrs x13, fflags, x0
mulh x19, x20, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919066
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x13, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
andi x16, x20, 1031
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x13
ori x19, x20, -1811
fmin.s f16, f16, f20
csrrs x19, fflags, x0
li x8, 2415919072
fld f19, 9(x8)
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x13, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 2(x12)
fence.i
c.andi x13, 4
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, dyn
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x16, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
xor x14, x14, x14
fsgnjx.s f18, f15, f19
csrrs x17, fflags, x0
fmaxm.s f15, f15, f20
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, dyn
csrrs x13, fflags, x0
fence.i
fmsub.s f14, f18, f16, f13, rmm
csrrs x14, fflags, x0
sub x19, x17, x19
fcvt.d.l f19, x13, rdn
csrrs x14, fflags, x0
fli.s f14, 0.25
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x16, x14
zext.h x14, x17
fcvt.s.w f17, x17, dyn
csrrs x13, fflags, x0
fcvt.d.s f18, f15
csrrs x20, fflags, x0
li x9, 2415919033
amoor.d.rl x18, x18, (x9)
li x12, 2415919041
c.lw x13, 4(x12)
froundnx.d f20, f18, rup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x19, (x10)
fle.d x14, f20, f19
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x18, x18
fmaxm.s f20, f20, f13
csrrs x18, fflags, x0
fli.d f20, 0.625
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
ori x20, x17, -84
fltq.s x13, f17, f14
csrrs x19, fflags, x0
slti x20, x20, -747
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x16, f19
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919071
amominu.w.rl x18, x17, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 11(x12)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 7(x8)
zext.h x16, x14
c.sub x14, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x19, (x10)
c.and x15, x15
cpopw x14, x14
addw x16, x14, x14
bset x18, x19, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, 1238
fence irw, o
orc.b x18, x19
li x11, 2415919053
c.sd x15, 16(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, rtz
csrrs x20, fflags, x0
li x11, 2415919032
sb x19, 5(x11)
divw x18, x18, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fle.s x19, f18, f18
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, 2
fence.i
rem x19, x13, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x16
fmul.s f20, f20, f17, rmm
csrrs x14, fflags, x0
minu x19, x17, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x17
fround.d f13, f18, dyn
csrrs x20, fflags, x0
fli.d f14, 0.375
csrrs x18, fflags, x0
fsub.d f20, f19, f16, rne
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x19, x14
div x20, x17, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x18, 62
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
feq.s x17, f15, f17
csrrs x18, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 3(x10)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x14
andi x13, x19, 1910
cpop x19, x14
li x9, 2415919034
amominu.w.aq x16, x14, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x19, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x16, x16
bexti x19, x13, 59
sh1add.uw x14, x15, x17
fsqrt.d f16, f19, dyn
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x13, 776
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, rmm
csrrs x17, fflags, x0
fcvt.s.lu f17, x19, rtz
csrrs x16, fflags, x0
fence iorw, orw
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x16, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x15, (x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f14, f19, f17
csrrs x14, fflags, x0
li x10, 2415919049
fsd f16, 2(x10)
csrrs x19, fflags, x0
fleq.s x15, f17, f14
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x18, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919054
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x16, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x17, x16, (x10)
fle.d x15, f14, f17
csrrs x13, fflags, x0
fcvt.d.lu f19, x14, dyn
csrrs x16, fflags, x0
bclr x17, x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x19, fflags, x0
fmadd.s f20, f18, f17, f17, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919043
flw f19, 4(x12)
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 9(x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
li x9, 2415919032
amoand.w.aqrl x17, x18, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
rem x15, x20, x19
lui x19, 217088
fmax.s f13, f16, f13
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x18, x17, x19
fcvt.w.s x19, f19, rne
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.s f15, f14
csrrs x13, fflags, x0
fmaxm.s f13, f18, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x14, mcause, 3
fcvt.s.wu f19, x14, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f18, f14, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x15, x13
li x9, 2415919039
c.sd x13, 8(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919062
c.sd x15, 0(x12)
fdiv.d f17, f13, f19, dyn
csrrs x13, fflags, x0
fsgnjx.s f16, f14, f17
csrrs x20, fflags, x0
min x20, x20, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 39
c.nop
c.lui x16, 0x12
li x8, 2415919049
amoor.w x20, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919064
lbu x16, 14(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x8)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 38
sra x18, x13, x15
c.slli x16, 23
fcvt.s.lu f13, x15, dyn
csrrs x16, fflags, x0
fnmsub.s f19, f15, f16, f18, dyn
csrrs x18, fflags, x0
fli.s f15, 32768.0
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x16, x18, x20
fmv.x.w x14, f20
csrrs x18, fflags, x0
fleq.d x15, f20, f19
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 18
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -3
ctz x16, x13
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 10(x11)
slli x13, x19, 53
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x13, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f13, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 9
fence.i
c.addiw x16, -5
clz x15, x15
andi x13, x17, -887
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 38
fence.i
li x12, 2415919054
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x15, x13
minu x17, x13, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x13
c.li x16, 20
li x2, 2415919070
c.lwsp x13, 0(sp)
addi x17, x14, -1177
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.lu f14, x20, rne
csrrs x14, fflags, x0
fcvt.lu.d x20, f14, rup
csrrs x18, fflags, x0
sh3add.uw x15, x18, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -13
sh2add x16, x13, x15
fcvt.s.l f20, x15, rdn
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919069
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x19, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x16
c.nop
c.ebreak
slliw x13, x19, 29
li x10, 2415919048
lbu x20, 13(x10)
fdiv.d f18, f18, f13, rmm
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 24
sll x17, x18, x17
li x10, 2415919054
amoor.d.aqrl x16, x16, (x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x19
slti x18, x18, 1568
li x11, 2415919055
amoadd.d.rl x16, x14, (x11)
li x2, 2415919064
c.ldsp x15, 0(sp)
fnmadd.d f20, f18, f19, f19, rmm
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x15, fflags, x0
zext.h x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f16, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x16, -1401
li x12, 2415919055
lhu x16, 13(x12)
fmaxm.s f15, f15, f19
csrrs x16, fflags, x0
addi x16, x19, -2006
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x20, x14, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x20
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x14, x19, (x9)
fcvtmod.w.d x19, f13, rtz
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x15, x18
cpopw x13, x18
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 4(x12)
fsgnj.d f14, f15, f15
csrrs x16, fflags, x0
fence ior, o
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x14, x18, 3
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x19, x14, (x8)
or x19, x17, x19
sh2add.uw x14, x18, x18
srliw x15, x18, 24
fcvt.d.s f13, f14
csrrs x14, fflags, x0
flt.d x16, f15, f14
csrrs x17, fflags, x0
c.lui x15, 0xffffb
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f17, x18, dyn
csrrs x20, fflags, x0
bclr x16, x20, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x14, x19
binv x17, x13, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
srli x15, x17, 43
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
bext x17, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x19, (x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x18, x20
sltu x20, x20, x13
bclr x15, x14, x20
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
srl x13, x13, x20
li x9, 2415919068
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x20, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x16, f18
csrrs x17, fflags, x0
sh2add x15, x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
div x13, x16, x15
froundnx.s f20, f20, rup
csrrs x14, fflags, x0
fsgnjn.d f17, f18, f18
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 0(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 727119568 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1570376354 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f17, f13, f14
csrrs x14, fflags, x0
fmul.d f19, f16, f19, dyn
csrrs x13, fflags, x0
li x2, 2415919036
c.lwsp x20, 12(sp)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 4(x10)
li x12, 2415919050
amoxor.w x14, x16, (x12)
li x8, 2415919066
ld x20, 5(x8)
fli.s f16, 65536.0
csrrs x13, fflags, x0
fmv.x.d x18, f19
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rtz
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x17
li x8, 2415919058
lhu x17, 14(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x16, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 56
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x20, x20
sub x20, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f18, f14, f20, f13, dyn
csrrs x19, fflags, x0
fmaxm.d f19, f14, f14
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x14, x16, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, 1
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x18, -1189
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srlw x18, x16, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x14, x19, x20
lui x17, 516096
li x11, 2415919038
lbu x15, 9(x11)
add.uw x17, x18, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x15, x17, (x12)
li x19, -4864515655924033933
csrrs x14, cycle, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x17, x20, (x9)
li x8, 2415919048
amoxor.w.aq x14, x18, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
min x14, x15, x14
li x11, 2415919059
amomin.d.rl x17, x18, (x11)
fsgnj.s f17, f18, f20
csrrs x19, fflags, x0
bseti x15, x16, 55
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f15, f14, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x17
li x11, 2415919051
amomaxu.w.rl x17, x18, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
srai x16, x13, 51
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x13, (x11)
li x10, 2415919063
c.sw x15, 4(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x19, x18, 35
csrrsi x16, time, 12
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x19, x13
c.subw x14, x15
c.lui x16, 0xfffec
slli.uw x20, x14, 25
fround.d f18, f15, rne
csrrs x14, fflags, x0
fdiv.s f14, f20, f17, rtz
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x14, (x10)
li x9, 2415919049
sw x15, 10(x9)
divw x13, x13, x18
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919056
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f18, f17, f15, f17, rdn
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x19, x15, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5704144064083430843 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8532475942387458778 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
add x19, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x16, f16, dyn
csrrs x20, fflags, x0
sh1add.uw x13, x13, x20
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 15(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919034
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x17, (x8)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x19
li x10, 2415919062
amomax.d.aqrl x16, x13, (x10)
fsgnjx.d f15, f19, f14
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x16, 46
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x18, x14
and x16, x13, x13
fcvt.s.wu f17, x14, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x19
fltq.s x17, f17, f16
csrrs x19, fflags, x0
fmsub.d f13, f16, f20, f18, dyn
csrrs x13, fflags, x0
sh2add x19, x13, x17
clz x20, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x17, (x10)
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 6(x10)
sltiu x15, x19, 535
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 42
li x8, 2415919051
lb x18, 2(x8)
li x10, 2415919035
amoxor.w x16, x15, (x10)
fcvt.lu.d x19, f19, dyn
csrrs x13, fflags, x0
c.li x16, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f17, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919060
amoxor.d.rl x18, x18, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
min x20, x14, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x20, x17, 18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x15
c.li x14, 25
add x19, x15, x19
fclass.d x13, f18
csrrs x13, fflags, x0
minu x16, x18, x15
add x16, x14, x20
sh2add.uw x14, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919070
c.sdsp x20, 16(sp)
li x8, 2415919049
lbu x15, 8(x8)
c.ebreak
froundnx.s f20, f14, rne
csrrs x14, fflags, x0
li x11, 2415919070
c.sd x13, 8(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
fcvt.s.wu f13, x18, dyn
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f16, f14, f14
csrrs x19, fflags, x0
fsqrt.d f18, f14, rmm
csrrs x14, fflags, x0
c.nop
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 13(x10)
csrrs x20, fflags, x0
li x10, 2415919067
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x19, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x19
fmin.s f18, f13, f20
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x20
fclass.d x18, f14
csrrs x15, fflags, x0
fmax.s f19, f17, f19
csrrs x15, fflags, x0
mulh x19, x15, x15
maxu x20, x19, x15
zext.h x17, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8818305626342996177 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x9)
fleq.d x13, f16, f20
csrrs x13, fflags, x0
li x11, 2415919043
sh x15, 10(x11)
c.srai x13, 63
fence.i
li x10, 2415919061
amomin.w.rl x17, x20, (x10)
fclass.d x16, f14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f15, x20
csrrs x18, fflags, x0
fsub.s f14, f16, f17, dyn
csrrs x16, fflags, x0
fli.s f19, 2.5
csrrs x18, fflags, x0
froundnx.s f14, f20, rdn
csrrs x17, fflags, x0
csrrsi x18, mtval, 20
fsqrt.d f17, f16, rmm
csrrs x16, fflags, x0
li x16, -3413175657219118240
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x13, dscratch0, x16
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 7(x9)
csrrs x15, fflags, x0
li x12, 2415919037
sd x18, 9(x12)
fli.d f17, inf
csrrs x13, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 2(x9)
fmul.s f15, f13, f20, rne
csrrs x20, fflags, x0
fcvt.d.lu f18, x19, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1506940612 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3285307089 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919054
amoxor.w.aq x20, x18, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fcvt.l.d x17, f17, rdn
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 49
fclass.d x19, f20
csrrs x15, fflags, x0
remu x20, x20, x14
c.srai x15, 56
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rmm
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, rtz
csrrs x17, fflags, x0
li x8, 2415919067
amoand.d.rl x15, x13, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x20
add.uw x14, x13, x15
fcvt.l.s x16, f13, dyn
csrrs x15, fflags, x0
li x11, 2415919058
flw f16, 7(x11)
csrrs x18, fflags, x0
or x16, x16, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x18, x18
add.uw x16, x16, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rne
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x14, x13
bset x20, x20, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
mulhu x14, x19, x15
fmsub.d f18, f13, f13, f20, rmm
csrrs x13, fflags, x0
fminm.s f18, f18, f19
csrrs x19, fflags, x0
c.subw x14, x14
fmv.x.d x15, f15
csrrs x13, fflags, x0
li x11, 2415919062
lwu x14, 8(x11)
fsgnjn.s f17, f15, f13
csrrs x15, fflags, x0
fence.i
bclr x17, x16, x13
maxu x20, x14, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x17
fence.i
fli.d f16, 0.5
csrrs x16, fflags, x0
li x8, 2415919053
amoadd.w.aqrl x20, x13, (x8)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 9(x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
c.addi16sp sp, 16
fence.i
c.ebreak
li x10, 2415919034
sh x17, 16(x10)
li x8, 2415919061
c.ld x15, 0(x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 12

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