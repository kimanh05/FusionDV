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
li x13, 0x50752f632cc2945e
li x14, 0x7093e87daa1634dd
li x15, 0xafddfb3f54000dc2
li x16, 0xba8737e3c3c272ed
li x17, 0x590622a73c318b95
li x18, 0x2cbe9d9b6d4a6dfe
li x19, 0xef451e93e0685bff
li x20, 0xe71ba1b5bcfd70af
li x8, 0xafbb0a251e7f676b
fmv.d.x f13, x8
li x8, 0x1aecf4d467cffb5e
fmv.d.x f14, x8
li x8, 0xa4c3b24748076bce
fmv.d.x f15, x8
li x8, 0xb78f24b1c646326e
fmv.d.x f16, x8
li x8, 0x5abccf7792e5dd73
fmv.d.x f17, x8
li x8, 0x7c9f012c89fa7c18
fmv.d.x f18, x8
li x8, 0xc4743c9cdf077698
fmv.d.x f19, x8
li x8, 0x7a52019ad6ae587b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5a86bd1ba3afb768
sd x10, 0(x9)
li x10, 0x6616195bb32551cb
sd x10, 8(x9)
li x10, 0xabcd8f3672b2c663
sd x10, 16(x9)
li x10, 0x3b4a69b8bc64892a
sd x10, 24(x9)
li x10, 0xbdd465da5f989906
sd x10, 32(x9)
li x10, 0xb366320fb1e85f84
sd x10, 40(x9)
li x10, 0xd4db533c6b3ef5aa
sd x10, 48(x9)
li x10, 0x96eca0daa21376b1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 4840188126873140596
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, mscratch, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f15, f19, f15, f15, rup
csrrs x14, fflags, x0
fmv.x.d x14, f20
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x19
fsgnjx.s f18, f18, f15
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x10, 2415919062
li x19, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x20, (x10)
c.addw x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, dyn
csrrs x18, fflags, x0
li x11, 2415919056
lhu x18, 13(x11)
sh2add.uw x13, x17, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x18, x19
fmv.x.d x14, f19
csrrs x15, fflags, x0
fcvt.wu.d x17, f15, dyn
csrrs x13, fflags, x0
sll x20, x16, x16
max x15, x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x14, x20, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 0(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x17, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
bseti x16, x14, 39
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
clz x18, x18
sext.b x20, x20
li x9, 2415919042
amoand.d.aq x17, x14, (x9)
fence.i
fcvt.lu.s x18, f13, dyn
csrrs x13, fflags, x0
fcvt.s.d f13, f19, rne
csrrs x14, fflags, x0
mulh x20, x20, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x17, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -4238704784720638911 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -310669202266587853 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x15, x13
addi x19, x14, -1769
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
li x2, 2415919058
c.swsp x17, 8(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x19
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 6(x11)
fmin.d f13, f19, f20
csrrs x13, fflags, x0
slliw x16, x16, 22
fltq.s x13, f16, f18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x11, 2415919055
lw x20, 2(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x19, x19
li x8, 2415919056
amoand.d.rl x18, x20, (x8)
min x17, x14, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x20, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 10(x11)
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x20, (x10)
divw x16, x20, x13
divuw x20, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f18, f15, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x20, x20, x16
fadd.s f15, f20, f20, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919048
fld f19, 11(x8)
csrrs x13, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 13(x9)
fmaxm.d f15, f17, f20
csrrs x16, fflags, x0
c.andi x14, -3
c.lui x15, 0xfffe2
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x16, x20
fence irw, r
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x15, x16, (x11)
c.nop
fence.tso
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x18
fltq.s x15, f19, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f15, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f17, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f16, 8.0
csrrs x18, fflags, x0
max x14, x19, x17
fence.i
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, -22
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
c.addi16sp sp, 16
fle.s x15, f18, f15
csrrs x19, fflags, x0
c.addi16sp sp, 16
clz x18, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh1add.uw x15, x20, x17
fcvt.d.s f15, f19
csrrs x18, fflags, x0
c.ebreak
fence.i
sh2add.uw x14, x18, x13
li x8, 2415919067
lw x17, 5(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x15, x14
slti x16, x15, 2016
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f17, f13, f19
csrrs x20, fflags, x0
fmul.s f17, f18, f17, rmm
csrrs x19, fflags, x0
fence.tso
c.srli x13, 46
li x10, 2415919038
ld x15, 4(x10)
fnmsub.s f15, f15, f13, f18, dyn
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x11, 2415919058
lh x17, 11(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x18, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x13, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x17, (x9)
fcvt.wu.d x17, f13, rne
csrrs x15, fflags, x0
sub x19, x18, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
fcvt.d.lu f16, x20, rtz
csrrs x14, fflags, x0
cpop x14, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x15
fcvt.d.l f18, x13, rtz
csrrs x15, fflags, x0
li x11, 2415919071
amominu.d.aq x20, x18, (x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x15
fli.s f18, 0.375
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 4(x12)
csrrs x16, fflags, x0
sh3add.uw x17, x18, x19
fleq.d x17, f19, f16
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x15, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x18, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f14, x15, rtz
csrrs x15, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 3(x12)
fcvt.d.lu f17, x16, dyn
csrrs x19, fflags, x0
fmsub.s f14, f18, f17, f14, rdn
csrrs x19, fflags, x0
cpop x13, x15
addw x13, x17, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x15, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x15, x15
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 9(x10)
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x14, x17
xori x13, x17, -1083
feq.d x18, f16, f13
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x16, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919068
amoswap.w.rl x16, x18, (x9)
fmul.s f18, f15, f20, rup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x13, 7
fsqrt.d f16, f19, rtz
csrrs x15, fflags, x0
fcvt.l.d x18, f13, rmm
csrrs x18, fflags, x0
fcvt.s.d f17, f19, dyn
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x19
c.add x17, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 5
srl x13, x17, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x18, x20, x20
sext.h x15, x13
fcvt.l.d x20, f13, rup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
addiw x18, x16, 1600
fltq.s x16, f14, f18
csrrs x16, fflags, x0
fence.i
addi x20, x14, 1988
c.ebreak
li x12, 2415919051
sw x18, 2(x12)
c.ebreak
fmadd.d f17, f17, f14, f18, dyn
csrrs x20, fflags, x0
fcvt.l.s x14, f14, dyn
csrrs x19, fflags, x0
divw x13, x18, x17
fmaxm.d f19, f20, f19
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x14, x17, -30
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x20, (x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x16, 301
fmsub.s f17, f15, f14, f15, rup
csrrs x17, fflags, x0
ctzw x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f19, f13, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919043
lhu x14, 14(x8)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 13(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x13, x14
fnmsub.d f14, f18, f18, f14, dyn
csrrs x19, fflags, x0
bseti x13, x17, 2
fdiv.s f19, f16, f19, dyn
csrrs x19, fflags, x0
li x2, 2415919048
c.swsp x14, 4(sp)
li x9, 2415919041
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x16, (x9)
fsqrt.s f13, f20, rdn
csrrs x15, fflags, x0
li x8, 2415919038
lw x19, 1(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x15, 9
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 15(x11)
fcvt.lu.d x18, f19, rup
csrrs x20, fflags, x0
fmadd.d f15, f17, f14, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919043
ld x17, 10(x8)
divuw x18, x20, x16
ctz x14, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x18, x18, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x17, x14, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x16, x16
divu x16, x18, x18
c.lui x15, 0x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fadd.d f19, f15, f15, rne
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
li x12, 2415919040
amoand.w.aqrl x17, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f14, f20, f20, rmm
csrrs x17, fflags, x0
li x12, 2415919037
sd x13, 7(x12)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 6(x9)
cpop x20, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x16, x15, x16
c.li x20, -2
li x11, 2415919067
lwu x14, 11(x11)
fcvt.d.lu f14, x20, dyn
csrrs x14, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 7(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f15, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.d f18, f16, f16
csrrs x15, fflags, x0
fence rw, r
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f13, x13, dyn
csrrs x20, fflags, x0
fnmadd.s f19, f13, f14, f14, rmm
csrrs x19, fflags, x0
feq.d x15, f16, f17
csrrs x16, fflags, x0
li x12, 2415919064
sb x16, 9(x12)
fence ir, i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f16, 0x1.0p-16
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x13, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 41
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x16, x13
add.uw x16, x14, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919042
fsd f13, 2(x8)
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x16, x15
li x8, 2415919039
lhu x19, 15(x8)
sraw x17, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.andi x14, 9
slli x19, x15, 56
fence.i
fmaxm.s f17, f16, f13
csrrs x16, fflags, x0
li x12, 2415919039
amoxor.w.aq x14, x19, (x12)
cpopw x13, x15
fence.i
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 7(x8)
srl x15, x20, x20
fmaxm.d f14, f20, f13
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x16, x17, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x14
c.li x14, -5
li x8, 2415919034
lwu x20, 2(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x14, 42
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, 570
fmsub.s f14, f19, f18, f14, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2656214931 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4080345892 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x20
li x8, 2415919044
amomax.d.aqrl x14, x16, (x8)
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x8)
csrrs x14, fflags, x0
li x12, 2415919068
amoadd.d.aqrl x17, x15, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x20, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, 24
c.addi x20, -24
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x20, x19
li x11, 2415919071
fsw f15, 0(x11)
csrrs x13, fflags, x0
li x12, 2415919036
li x20, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x13, (x12)
binv x19, x14, x16
fmv.d.x f19, x14
csrrs x15, fflags, x0
fminm.d f13, f13, f17
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x14, x16, 85
li x11, 2415919048
li x19, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x20, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x16
fltq.s x19, f16, f16
csrrs x16, fflags, x0
fcvt.wu.s x15, f13, rne
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x18, x20
li x10, 2415919056
amoand.w x20, x19, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x18, x14
li x8, 2415919068
amomax.w.aqrl x19, x16, (x8)
fsgnjn.s f18, f20, f20
csrrs x19, fflags, x0
andi x16, x17, 101
srai x15, x18, 28
fnmadd.d f20, f19, f16, f15, rtz
csrrs x13, fflags, x0
fmaxm.s f14, f13, f19
csrrs x14, fflags, x0
fli.d f20, 0.375
csrrs x20, fflags, x0
fle.d x16, f15, f19
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
binv x15, x13, x15
c.add x17, x19
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x20, x16
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x18, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpop x18, x13
li x12, 2415919048
lwu x20, 10(x12)
flt.d x16, f16, f16
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x20, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, rup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x14, x17, 59
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 58
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x16
sh3add.uw x19, x19, x19
fltq.d x19, f20, f17
csrrs x13, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 14(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x15
fcvt.w.s x14, f14, dyn
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x19, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x19, x16, x19
fence.i
li x12, 2415919067
amoor.w.rl x20, x14, (x12)
fence.tso
fmadd.s f20, f13, f16, f16, rup
csrrs x19, fflags, x0
li x10, 2415919044
lw x20, 5(x10)
c.li x20, -29
li x12, 2415919060
amominu.d.rl x16, x17, (x12)
csrrsi x15, fcsr, 12
and x15, x19, x18
fence.tso
li x2, 2415919058
c.swsp x16, 4(sp)
fnmadd.d f19, f19, f20, f19, dyn
csrrs x14, fflags, x0
lui x13, 393216
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 33
bclr x19, x18, x13
sh1add.uw x17, x13, x17
li x10, 2415919060
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x18, (x10)
bset x13, x20, x17
fcvt.s.l f17, x14, rup
csrrs x16, fflags, x0
ori x13, x15, -340
fence.i
sh3add.uw x17, x13, x14
srliw x15, x16, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x14, -24
bseti x17, x13, 35
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f16, f18, f18, f13, rtz
csrrs x20, fflags, x0
mul x19, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x14, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x14, 37
lui x14, 81920
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x17, x18
fmul.d f18, f16, f13, rup
csrrs x16, fflags, x0
fli.d f17, 0.75
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 7(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x13, x16, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 52
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.d f13, f14, rup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x16, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f18, 65536.0
csrrs x16, fflags, x0
fcvt.d.wu f19, x15
csrrs x14, fflags, x0
slli.uw x16, x19, 47
c.xor x13, x14
fsub.d f18, f19, f13, rmm
csrrs x16, fflags, x0
bclri x20, x15, 51
c.nop
li x8, 2415919047
amoswap.d.rl x17, x17, (x8)
fcvt.d.wu f15, x19
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
fcvt.wu.d x20, f18, rup
csrrs x14, fflags, x0
fnmsub.s f13, f13, f20, f19, dyn
csrrs x20, fflags, x0
li x9, 2415919059
amominu.d.aqrl x13, x18, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
subw x13, x20, x19
li x2, 2415919036
c.sdsp x13, 16(sp)
li x9, 2415919069
amomin.w.aqrl x14, x17, (x9)
slli.uw x18, x18, 14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x15, x20, 29
fltq.d x19, f17, f20
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x17, x15, 446
fnmsub.d f20, f15, f13, f15, dyn
csrrs x13, fflags, x0
mulw x19, x13, x13
mul x14, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f16, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f14, x16, dyn
csrrs x18, fflags, x0
fli.s f18, 3.0
csrrs x15, fflags, x0
cpopw x15, x13
fli.d f15, 0x1.0p-4
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x18, (x12)
fsgnjn.s f20, f16, f17
csrrs x20, fflags, x0
fmsub.s f14, f17, f18, f15, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f19, x20
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919057
amoor.w.aqrl x15, x17, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x17
fence.tso
fcvt.s.d f18, f18, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
fltq.d x20, f14, f18
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x14, (x9)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x18
c.subw x15, x13
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
li x12, 2415919038
lh x19, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x15, x15
li x11, 2415919043
amoxor.d.aqrl x16, x20, (x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addiw x20, -8
li x17, -1 # SDModel boundary_value: integer boundary operand
and x17, x17, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x16, x13, 1
srliw x20, x19, 11
fcvt.w.d x13, f15, rmm
csrrs x18, fflags, x0
or x16, x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x15, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 6
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x17
fmaxm.s f17, f14, f15
csrrs x13, fflags, x0
feq.s x14, f18, f14
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x19, x14
sltiu x13, x18, -1323
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x16, x16, 58
fnmsub.d f19, f19, f18, f14, rup
csrrs x14, fflags, x0
fsgnj.s f20, f17, f17
csrrs x16, fflags, x0
fmin.d f20, f17, f14
csrrs x13, fflags, x0
li x8, 2415919045
amomin.d x16, x17, (x8)
fnmadd.d f20, f15, f18, f18, dyn
csrrs x20, fflags, x0
fmin.d f14, f18, f18
csrrs x17, fflags, x0
bclri x16, x19, 52
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x13
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919064
amomin.d.rl x15, x15, (x11)
mulw x17, x18, x19
fcvt.d.lu f13, x20, rtz
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x15, 45
ctzw x17, x17
add.uw x16, x19, x16
li x8, 2415919057
amomax.d.rl x20, x18, (x8)
fnmsub.s f13, f20, f17, f15, rup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x14, x16
fcvt.s.l f20, x13, rmm
csrrs x15, fflags, x0
li x9, 2415919058
flw f19, 15(x9)
csrrs x15, fflags, x0
remw x16, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.s f19, f15, f15, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919063
lbu x16, 16(x12)
fsgnjx.d f16, f14, f19
csrrs x14, fflags, x0
fsgnjx.d f13, f20, f16
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f20, f19, f17, f14, rdn
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x19, (x12)
sltu x15, x18, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli x19, x18, 25
ori x18, x20, -1680
c.srai x14, 4
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rup
csrrs x16, fflags, x0
c.slli x17, 63
li x11, 2415919038
lhu x13, 7(x11)
fli.s f19, 0.25
csrrs x16, fflags, x0
fmv.x.d x19, f19
csrrs x14, fflags, x0
li x12, 2415919063
sd x19, 9(x12)
rem x13, x17, x17
mul x13, x17, x15
c.addiw x20, 10
li x9, 2415919057
amoor.w x15, x18, (x9)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 15(x9)
mulw x16, x20, x13
li x9, 2415919047
flw f17, 11(x9)
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
li x12, 2415919034
li x14, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x15, (x12)
flt.s x17, f16, f17
csrrs x20, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 6(x9)
csrrs x17, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x17, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x16, x16, x13
fsgnjn.d f18, f17, f17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x17, f13, f14
csrrs x17, fflags, x0
fli.s f14, 0x1.0p-7
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x16, -1746
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.s f19, f18, rmm
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
mulh x14, x17, x14
minu x19, x16, x20
flt.s x13, f16, f16
csrrs x16, fflags, x0
c.lui x18, 0xfffe7
xori x14, x16, -1628
li x17, -1 # SDModel boundary_value: integer boundary operand
srai x17, x17, 62
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 571864502 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 5
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x16, x15, x18
fdiv.s f14, f16, f20, dyn
csrrs x17, fflags, x0
fcvt.l.s x18, f16, dyn
csrrs x15, fflags, x0
fmaxm.s f18, f20, f19
csrrs x18, fflags, x0
csrrsi x17, dscratch0, 0
li x9, 2415919057
amoor.d.rl x19, x19, (x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 9(x9)
fmadd.s f16, f20, f18, f18, dyn
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x14, x19, x20
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 14(x9)
li x8, 2415919059
lh x13, 10(x8)
fmaxm.s f17, f20, f13
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence irw, ior
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x18
remw x19, x15, x15
fmax.d f17, f16, f17
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x14, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x19, 28
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x20
max x13, x18, x20
fcvt.l.s x14, f20, dyn
csrrs x20, fflags, x0
fnmsub.s f15, f16, f16, f13, dyn
csrrs x15, fflags, x0
fsqrt.s f18, f17, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rdn
csrrs x19, fflags, x0
fcvt.lu.s x14, f13, rup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f15, x19
csrrs x13, fflags, x0
fminm.s f16, f13, f15
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 53
binvi x17, x17, 52
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x20, rne
csrrs x13, fflags, x0
c.addw x13, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x16, -1368
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x20, fflags, x0
slti x17, x14, -2032
addiw x13, x14, 732
clz x18, x14
fround.d f14, f20, rtz
csrrs x17, fflags, x0
fltq.d x18, f17, f17
csrrs x17, fflags, x0
fcvt.d.wu f19, x17
csrrs x19, fflags, x0
fround.s f17, f18, dyn
csrrs x16, fflags, x0
froundnx.s f14, f13, rup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x17, x14
li x11, 2415919035
ld x17, 9(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x15, (x12)
li x12, 2415919066
c.sd x15, 16(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x14, 536
li x20, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 0(sp)
bset x18, x20, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x20, x14, 765
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x20, (x11)
srli x19, x13, 58
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
bseti x13, x15, 2
fcvt.d.l f13, x19, dyn
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x20, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1841
or x18, x13, x16
div x14, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x14, x19, 9
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 10(x12)
csrrs x19, fflags, x0
csrrwi x18, fflags, 11
c.ebreak
c.addi x16, 17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x18, fflags, x0
fmaxm.s f20, f16, f20
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x17, (x11)
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x15, (x9)
fleq.d x15, f14, f19
csrrs x19, fflags, x0
c.li x17, -25
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4256627737 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1257227326 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f19, f17, f14
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x16, (x10)
li x12, 2415919070
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x14, (x12)
fence.i
li x11, 2415919035
amoor.d.aqrl x20, x15, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
addiw x20, x18, -1643
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
ctz x20, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rmm
csrrs x14, fflags, x0
bexti x19, x13, 43
mulh x20, x16, x17
li x10, 2415919032
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x16, (x10)
max x16, x17, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x19, x16
fltq.s x14, f14, f16
csrrs x17, fflags, x0
fcvt.w.s x17, f19, rmm
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
addi x14, x19, -735
sh2add x13, x18, x14
srl x19, x18, x18
li x11, 2415919072
amominu.w x18, x20, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
and x15, x16, x15
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x13, x16, (x12)
fcvt.lu.d x19, f17, dyn
csrrs x14, fflags, x0
remw x19, x13, x14
c.addw x13, x15
fltq.d x19, f19, f19
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919039
lh x18, 3(x8)
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
xor x19, x19, x20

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