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
li x13, 0xa15bd388049eada1
li x14, 0x38f1f5569a5584df
li x15, 0x4cb033bb2be5eb41
li x16, 0x41285b72ffc852dc
li x17, 0xf2e0dbf7058cf74f
li x18, 0x41fba10fa2917411
li x19, 0x346b834fd11e422e
li x20, 0xb1568efc0b9cef2d
li x8, 0xa0f0518e8e10cf86
fmv.d.x f13, x8
li x8, 0xe206a97330096ef8
fmv.d.x f14, x8
li x8, 0xf4c52c20db9a862a
fmv.d.x f15, x8
li x8, 0x827081643654e696
fmv.d.x f16, x8
li x8, 0x9f3c70c221730f1e
fmv.d.x f17, x8
li x8, 0x2f1dcef1b6bf5050
fmv.d.x f18, x8
li x8, 0x4a65df1d58aeec56
fmv.d.x f19, x8
li x8, 0x66d99ec08df56f3d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd23b6d7a28302e65
sd x10, 0(x9)
li x10, 0x656d24eab50ae39c
sd x10, 8(x9)
li x10, 0x622048251862ae9e
sd x10, 16(x9)
li x10, 0x89c075bf67680126
sd x10, 24(x9)
li x10, 0xc9e1d76778749ef0
sd x10, 32(x9)
li x10, 0xee1271438efe6b68
sd x10, 40(x9)
li x10, 0xa157189c230eea91
sd x10, 48(x9)
li x10, 0xbbe7ff4ca8f19285
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divuw x20, x15, x19
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 13(x12)
binvi x13, x20, 37
fence.i
fcvt.w.d x17, f18, rdn
csrrs x17, fflags, x0
li x10, 2415919068
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x20, (x10)
fcvt.s.w f14, x18, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x17, 1653
fadd.d f19, f13, f19, rdn
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, 25
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x16, 986
fcvt.s.w f18, x15, rmm
csrrs x16, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x20
c.add x13, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
fmaxm.s f14, f17, f14
csrrs x17, fflags, x0
remu x15, x16, x14
fsgnjx.s f14, f13, f14
csrrs x19, fflags, x0
fcvt.d.wu f16, x13
csrrs x15, fflags, x0
li x11, 2415919047
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x17, (x11)
addiw x15, x16, 1145
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x2, 2415919057
c.ldsp x15, 16(sp)
fle.s x17, f15, f15
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slti x19, x14, -655
sh2add x15, x13, x14
fence.i
c.ebreak
add.uw x20, x19, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f19, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
bset x16, x20, x20
li x8, 2415919036
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x20, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
li x8, 2415919072
ld x13, 10(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x13
c.addiw x16, 15
binv x14, x14, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x20, 1247
li x9, 2415919033
sd x20, 6(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x14, 63
sh3add x18, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f16, f19, f19, rmm
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
fcvt.d.w f17, x16
csrrs x15, fflags, x0
c.addi16sp sp, 16
flt.s x13, f15, f16
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x18, 46
minu x18, x13, x17
fround.s f15, f20, rne
csrrs x15, fflags, x0
fli.s f17, 1.0
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 32
c.slli x19, 14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 5
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 62
fcvt.d.s f19, f15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x19, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x14
mulhsu x20, x18, x15
c.xor x14, x15
fminm.s f14, f20, f18
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f18, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x13, x13
bclr x17, x16, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x18, x20, 977
min x19, x17, x20
froundnx.s f16, f18, rne
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x20, -1085
remuw x18, x13, x18
fleq.d x19, f20, f15
csrrs x19, fflags, x0
fmv.x.d x20, f20
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x17, -1216
fminm.s f16, f20, f19
csrrs x20, fflags, x0
srlw x20, x13, x17
fnmsub.d f20, f20, f17, f16, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
bset x17, x14, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x18, 1261
slli x15, x19, 52
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
minu x18, x16, x16
fle.d x15, f19, f17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x19
li x9, 2415919049
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x15, (x9)
fminm.s f15, f13, f20
csrrs x20, fflags, x0
add x13, x15, x18
addiw x16, x14, 1473
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 0(x12)
rem x15, x19, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x16
fsgnjn.s f13, f20, f15
csrrs x19, fflags, x0
srli x18, x20, 2
addiw x16, x18, 745
li x17, 20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, mcause, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f19, f13, f17, f16, rtz
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 166249848 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2498762933 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f16, f19, f14
csrrs x17, fflags, x0
fle.d x17, f14, f19
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919059
amomaxu.d.aq x15, x19, (x8)
bclr x15, x19, x19
li x12, 2415919051
amomax.d.aqrl x15, x17, (x12)
feq.s x20, f18, f15
csrrs x20, fflags, x0
li x12, 2415919060
fld f16, 12(x12)
csrrs x13, fflags, x0
c.mv x20, x16
sll x17, x14, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, dyn
csrrs x13, fflags, x0
fnmsub.s f15, f14, f15, f15, rne
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
bset x17, x17, x19
ori x20, x14, -1680
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, dyn
csrrs x17, fflags, x0
li x12, 2415919034
lwu x15, 5(x12)
fmv.x.d x14, f16
csrrs x19, fflags, x0
c.xor x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f14, x19
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 50
froundnx.s f18, f16, rne
csrrs x17, fflags, x0
fcvt.w.d x15, f16, rdn
csrrs x18, fflags, x0
andi x16, x17, -1771
fnmadd.s f19, f17, f14, f20, dyn
csrrs x15, fflags, x0
fmax.s f17, f14, f14
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 0(x9)
fnmsub.d f14, f20, f19, f19, rup
csrrs x13, fflags, x0
li x11, 2415919041
lw x15, 14(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x17, x19, (x12)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f18, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 9(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x14, x16, (x8)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x8)
fnmadd.s f17, f16, f17, f15, dyn
csrrs x15, fflags, x0
fdiv.d f17, f18, f16, dyn
csrrs x17, fflags, x0
bseti x13, x16, 23
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x13
fence.i
slt x14, x16, x13
mulhsu x16, x15, x13
cpopw x20, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x17, (x10)
c.xor x14, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
addw x16, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, dyn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 48
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x20, 1391
fnmsub.d f13, f18, f16, f17, dyn
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
fleq.s x13, f17, f18
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 469
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 12(x11)
csrrs x14, fflags, x0
li x9, 2415919037
amomaxu.d x16, x20, (x9)
li x9, 2415919060
flw f15, 4(x9)
csrrs x16, fflags, x0
ori x16, x14, -121
fmaxm.s f15, f14, f18
csrrs x15, fflags, x0
fsgnjn.s f20, f13, f13
csrrs x20, fflags, x0
c.addi x17, 25
fnmsub.s f16, f19, f14, f14, rmm
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, dyn
csrrs x16, fflags, x0
fltq.d x18, f20, f20
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f16, f14, f20, rup
csrrs x16, fflags, x0
sh2add.uw x20, x19, x20
sll x15, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
mulhu x14, x20, x16
fcvt.d.wu f15, x13
csrrs x14, fflags, x0
li x11, 2415919052
amoand.d x20, x15, (x11)
or x15, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f15, f20, f18
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, dyn
csrrs x14, fflags, x0
sext.b x18, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
slli x16, x17, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919072
lw x17, 8(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
c.slli x20, 9
fadd.s f18, f14, f16, dyn
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rne
csrrs x18, fflags, x0
fmaxm.s f13, f17, f18
csrrs x17, fflags, x0
mulw x16, x15, x20
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 8(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x13, x15, x13
li x12, 2415919065
lh x15, 5(x12)
sub x13, x14, x14
li x9, 2415919042
amoand.w.rl x14, x13, (x9)
fli.d f20, 0.5
csrrs x16, fflags, x0
fsgnjx.s f13, f15, f18
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 22
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x15
li x8, 2415919050
lbu x15, 9(x8)
fmax.s f20, f15, f19
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -20
fnmsub.d f13, f14, f18, f14, dyn
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 47
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x14
li x8, 2415919057
amoadd.d.aq x16, x16, (x8)
maxu x14, x19, x20
fence.i
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 5(x11)
csrrs x14, fflags, x0
fnmadd.s f16, f16, f17, f17, dyn
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x13, x13, 61
fmadd.s f13, f19, f16, f19, rmm
csrrs x20, fflags, x0
fmadd.s f17, f13, f20, f17, rup
csrrs x19, fflags, x0
fcvt.l.s x20, f17, rtz
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 16(x10)
fli.d f19, 0.625
csrrs x16, fflags, x0
fsub.s f15, f17, f13, dyn
csrrs x17, fflags, x0
fsgnjn.s f17, f14, f20
csrrs x14, fflags, x0
sra x16, x13, x19
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x14
feq.d x13, f18, f13
csrrs x14, fflags, x0
ctzw x17, x20
c.addw x13, x15
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x10)
fcvtmod.w.d x15, f19, rtz
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
or x16, x15, x20
sext.b x13, x16
slliw x19, x17, 29
fmaxm.d f17, f20, f13
csrrs x17, fflags, x0
fminm.s f15, f14, f20
csrrs x18, fflags, x0
sltiu x13, x20, 798
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.d f13, f14, f14, dyn
csrrs x20, fflags, x0
li x2, 2415919055
c.ldsp x20, 16(sp)
c.ebreak
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x18
li x10, 2415919038
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x14, (x10)
li x2, 2415919046
c.sdsp x20, 16(sp)
addw x14, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x13, x13, 1692
remuw x13, x13, x19
max x20, x16, x14
add.uw x19, x20, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 10
li x10, 2415919052
li x13, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x19, (x10)
bclri x14, x13, 8
fli.s f19, 0.75
csrrs x14, fflags, x0
flt.s x18, f17, f16
csrrs x20, fflags, x0
andi x20, x19, 1108
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x16
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsqrt.s f19, f15, rmm
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919034
amoor.w x19, x14, (x10)
remu x15, x13, x14
slt x14, x14, x19
li x12, 2415919064
amoxor.w.aqrl x17, x20, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x15, x15, -513
fmaxm.s f19, f13, f20
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f18, f17, f18
csrrs x14, fflags, x0
fcvt.w.d x16, f15, rtz
csrrs x18, fflags, x0
sh1add x14, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919047
lwu x17, 13(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 12(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x10, 2415919032
amomin.d x16, x13, (x10)
li x8, 2415919033
sd x19, 2(x8)
fmv.d.x f15, x17
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x18, x20
sh2add x19, x14, x17
fleq.s x18, f13, f16
csrrs x19, fflags, x0
fmaxm.s f18, f14, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x19, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x20, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
ctz x13, x20
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x17, 5
feq.d x13, f14, f13
csrrs x16, fflags, x0
feq.d x16, f20, f19
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x13, 1526
zext.h x20, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x18, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x15, (x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x18, x19, x19
fmadd.s f20, f20, f14, f19, dyn
csrrs x19, fflags, x0
sltiu x15, x14, 1053
li x12, 2415919046
li x13, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x17, (x12)
li x8, 2415919059
amoand.w.aqrl x13, x18, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f17, f15, f17, rtz
csrrs x14, fflags, x0
add.uw x18, x17, x18
li x10, 2415919036
amoor.w.aq x17, x13, (x10)
bseti x18, x13, 45
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 16(x9)
c.add x16, x15
bclr x13, x17, x14
li x2, 2415919034
c.ldsp x13, 8(sp)
fcvt.w.d x17, f16, rdn
csrrs x18, fflags, x0
froundnx.d f15, f19, rtz
csrrs x20, fflags, x0
sh3add x17, x17, x20
li x11, 2415919066
c.lw x13, 16(x11)
add.uw x17, x19, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919054
lbu x13, 12(x8)
c.srli x13, 29
li x2, 2415919037
c.swsp x14, 12(sp)
c.andi x14, 0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, 3
cpop x20, x18
remw x16, x20, x18
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1112494254 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x17, (x8)
fsqrt.d f14, f18, dyn
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
mulhsu x17, x18, x14
fli.d f20, 0.625
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x19
c.nop
fli.d f20, 1.5
csrrs x17, fflags, x0
li x8, 2415919071
amoand.d.aqrl x14, x15, (x8)
fcvtmod.w.d x20, f16, rtz
csrrs x15, fflags, x0
c.and x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpopw x20, x14
c.addiw x19, -5
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x18, x16, (x10)
c.srli x13, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f19, f17, dyn
csrrs x16, fflags, x0
fence.i
minu x18, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x15, fflags, x0
mul x18, x19, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x15, x20
li x9, 2415919059
amoxor.w.rl x13, x18, (x9)
li x2, 2415919042
c.swsp x19, 0(sp)
flt.d x17, f17, f18
csrrs x15, fflags, x0
fcvt.d.s f19, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x16, x17, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f18, f19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f19, x13, dyn
csrrs x14, fflags, x0
flt.s x15, f16, f16
csrrs x19, fflags, x0
slt x14, x16, x15
fnmsub.d f16, f17, f13, f13, rmm
csrrs x20, fflags, x0
andi x18, x16, 970
sllw x14, x20, x17
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x17
fltq.d x17, f16, f18
csrrs x13, fflags, x0
c.nop
li x10, 2415919037
amoswap.d.aq x17, x17, (x10)
fmv.w.x f20, x19
csrrs x19, fflags, x0
fcvt.s.l f17, x16, rtz
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 138
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 6(x10)
csrrs x17, fflags, x0
csrrci x14, dpc, 24
fcvt.wu.d x18, f16, rne
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh3add x14, x15, x14
li x11, 2415919047
c.sd x14, 8(x11)
orc.b x18, x18
li x12, 2415919061
amominu.d.aqrl x17, x20, (x12)
c.lui x15, 0xb
fltq.d x13, f15, f15
csrrs x15, fflags, x0
froundnx.d f18, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919058
amoadd.d x16, x14, (x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 40
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x15, x13, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x16, 38
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x17, x19
and x20, x16, x20
c.ebreak
sra x13, x18, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x13
li x11, 2415919035
fsw f18, 14(x11)
csrrs x18, fflags, x0
sh3add x17, x13, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x19, x13, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x16, 41
li x8, 2415919037
amomaxu.d.aq x14, x16, (x8)
li x10, 2415919036
sh x20, 15(x10)
fmv.x.d x19, f19
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x14, (x8)
fmv.d.x f15, x18
csrrs x18, fflags, x0
c.srli x14, 34
sll x13, x18, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x20, x13, 1378
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x19, (x10)
or x18, x18, x20
fmadd.s f18, f16, f16, f14, dyn
csrrs x19, fflags, x0
mulw x20, x16, x19
fmaxm.s f18, f13, f17
csrrs x14, fflags, x0
fence.i
fmax.d f20, f17, f17
csrrs x18, fflags, x0
fence.i
xori x13, x13, -778
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 16(x12)
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x18, x19, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x17, x14
fround.s f13, f13, rdn
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x15, -638
fmaxm.d f20, f14, f17
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
max x13, x15, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
fcvt.s.lu f15, x19, rdn
csrrs x16, fflags, x0
fence.i
c.slli x20, 26
c.sub x14, x13
fsub.s f18, f19, f17, dyn
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
fcvt.wu.d x17, f19, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
srl x16, x16, x15
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x16
fle.s x18, f16, f13
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x17, x17, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x18, (x11)
addw x18, x17, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x16, x13
srlw x19, x20, x15
c.xor x15, x13
fle.s x20, f14, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x16, x13, 120
fli.d f13, 2.0
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x12, 2415919045
lh x16, 3(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x17
fence.i
froundnx.d f19, f14, rup
csrrs x13, fflags, x0
li x10, 2415919041
fsd f19, 11(x10)
csrrs x20, fflags, x0
fcvt.lu.s x19, f13, dyn
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 57
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 9(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x13, 1163
li x8, 2415919037
sb x19, 14(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
c.nop
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 9(x12)
csrrs x16, fflags, x0
fcvt.s.lu f16, x16, dyn
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x14
sltiu x20, x14, -385
fmsub.s f18, f20, f19, f15, rmm
csrrs x15, fflags, x0
froundnx.d f16, f18, rdn
csrrs x17, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 11(x9)
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x18, x14
fmv.x.d x17, f13
csrrs x15, fflags, x0
divw x14, x14, x14
li x10, 2415919046
amoand.d x20, x19, (x10)
remu x19, x18, x17
clzw x13, x18
fsgnj.s f19, f18, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 12(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
add x20, x18, x18
li x9, 2415919055
lw x14, 4(x9)
fmaxm.d f17, f16, f14
csrrs x18, fflags, x0
fmax.d f18, f17, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x15, x13, 1200
clzw x13, x13
fnmsub.s f15, f16, f16, f19, rne
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x15, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x18, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -803105969964442089 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5886493408142102633 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f16, f15, f20, rtz
csrrs x16, fflags, x0
c.ebreak
li x12, 2415919038
amoswap.w.rl x14, x20, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f13, f13, f20
csrrs x20, fflags, x0
li x11, 2415919071
amomin.w.aq x20, x17, (x11)
mulh x16, x16, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 0(x8)
srli x20, x19, 20
fcvt.d.w f14, x15
csrrs x18, fflags, x0
c.srai x14, 54
feq.s x19, f14, f15
csrrs x13, fflags, x0
sh2add x20, x18, x18
li x2, 2415919035
c.lwsp x13, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x17, (x8)
add x16, x14, x14
remuw x13, x19, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x19, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x15, x20, 426
c.and x13, x14
fence.i
li x8, 2415919039
ld x18, 0(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x8, 2415919068
lh x20, 4(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x13, (x11)
subw x13, x17, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
fcvt.w.s x14, f15, dyn
csrrs x13, fflags, x0
slli.uw x19, x15, 53
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x20
fcvt.wu.d x19, f13, rtz
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x19, x15
add.uw x13, x20, x14
sub x18, x16, x17
divw x16, x14, x16
srli x20, x16, 44
fmax.d f15, f20, f20
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x20
fle.s x18, f13, f13
csrrs x14, fflags, x0
li x9, 2415919054
sw x14, 14(x9)
li x9, 2415919066
amoadd.w.aqrl x14, x19, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fadd.d f18, f20, f19, rdn
csrrs x15, fflags, x0
li x8, 2415919050
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x20, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 36
slliw x16, x19, 22
froundnx.s f14, f14, rdn
csrrs x19, fflags, x0
sext.b x15, x15
addi x14, x18, 1600
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x15
li x11, 2415919052
c.sw x15, 0(x11)
fli.s f14, 1.5
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919039
c.swsp x15, 12(sp)
fence.i
li x11, 2415919055
fld f14, 7(x11)
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x17
fence.tso
li x13, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, dyn
csrrs x18, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 11(x12)
fminm.s f14, f20, f13
csrrs x19, fflags, x0
li x10, 2415919049
fsw f16, 5(x10)
csrrs x13, fflags, x0
fli.s f14, 128.0
csrrs x16, fflags, x0
sraw x13, x20, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x14, x18, 253
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x19, f15, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x14, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
bclr x17, x17, x16
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x20
fminm.d f16, f13, f20
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x16, x14
mulh x20, x20, x16
fmaxm.s f14, f17, f15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
cpopw x16, x19
li x10, 2415919048
amomin.w x20, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
maxu x18, x20, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
sll x18, x19, x13
li x9, 2415919064
fsd f15, 6(x9)
csrrs x14, fflags, x0
li x11, 2415919063
amoadd.d x18, x16, (x11)
li x12, 2415919032
amoand.w.aq x17, x13, (x12)
c.ebreak
srai x20, x19, 25
fsub.s f14, f17, f16, rdn
csrrs x16, fflags, x0
li x2, 2415919044
c.swsp x14, 8(sp)
fdiv.d f20, f15, f14, rmm
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 6(x9)
csrrs x20, fflags, x0
c.nop
sext.b x20, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x13, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 6
li x9, 2415919033
amoxor.d x14, x19, (x9)
li x11, 2415919058
amominu.w.aq x18, x17, (x11)
c.xor x13, x14
li x8, 2415919049
c.sd x15, 8(x8)
remw x15, x20, x14
li x11, 2415919034
amomin.d.aq x17, x20, (x11)
fcvt.wu.d x18, f19, dyn
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -16
c.addi16sp sp, 16
mul x20, x19, x15
sraw x19, x17, x14
li x10, 2415919046
amominu.d.aqrl x14, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f14, f20, f13, f17, rup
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