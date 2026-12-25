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
li x13, 0xa94bf45dd6e62710
li x14, 0x260b0e3e7f0c3747
li x15, 0xa48016f1407e7f97
li x16, 0x5798ba86cc964db3
li x17, 0xf8e0554e481cd4bf
li x18, 0x2b7d722c9efbccb4
li x19, 0x27e18792379a2645
li x20, 0x2f3a7c9a22fbc993
li x8, 0x66a9622f0372b8a5
fmv.d.x f13, x8
li x8, 0x3d9ce232f5cfcd29
fmv.d.x f14, x8
li x8, 0x36a8c0701e4a4c03
fmv.d.x f15, x8
li x8, 0xd2188ae35fb29cce
fmv.d.x f16, x8
li x8, 0x3bc5b0da2c67fc83
fmv.d.x f17, x8
li x8, 0xf6d91b31369fc305
fmv.d.x f18, x8
li x8, 0xe9bdef854cf34364
fmv.d.x f19, x8
li x8, 0xfe544b6b1cdac8aa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x14b78cd73b2ebb7c
sd x10, 0(x9)
li x10, 0xa774edd451e4b028
sd x10, 8(x9)
li x10, 0xe27c98eeb2cdd087
sd x10, 16(x9)
li x10, 0xb2ccf93f50584df0
sd x10, 24(x9)
li x10, 0x998862f1f66c9a75
sd x10, 32(x9)
li x10, 0x77a4d44ec0bed488
sd x10, 40(x9)
li x10, 0xcacd1ceaf1fcdc77
sd x10, 48(x9)
li x10, 0xa43981fc9ea8d577
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x15
zext.h x20, x19
slli.uw x14, x14, 13
fcvt.s.l f17, x14, dyn
csrrs x15, fflags, x0
fltq.s x19, f16, f19
csrrs x13, fflags, x0
slli x18, x13, 30
fminm.d f19, f15, f20
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
orc.b x20, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 14
fli.d f14, nan
csrrs x20, fflags, x0
fnmsub.s f19, f15, f13, f16, rne
csrrs x18, fflags, x0
li x2, 2415919033
c.sdsp x20, 0(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 29
li x9, 2415919040
amoswap.d.aq x15, x19, (x9)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 1(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x19, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x14, x17
orc.b x18, x18
fle.d x18, f13, f16
csrrs x13, fflags, x0
flt.s x20, f19, f16
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x2, 2415919059
c.lwsp x18, 16(sp)
fclass.d x16, f16
csrrs x17, fflags, x0
bset x16, x15, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x19, x14, x18
slt x20, x17, x14
li x12, 2415919068
c.sw x15, 8(x12)
sh3add x15, x17, x19
fleq.d x17, f15, f14
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x15, 1078
fcvt.s.w f19, x15, rmm
csrrs x15, fflags, x0
fcvt.wu.s x17, f16, dyn
csrrs x18, fflags, x0
fmv.d.x f16, x14
csrrs x14, fflags, x0
c.nop
fcvt.d.s f18, f19
csrrs x18, fflags, x0
c.and x14, x14
li x11, 2415919056
li x19, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x14, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x19
c.and x15, x14
fence.i
addiw x18, x19, 200
fmaxm.s f16, f15, f18
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x18
fmax.d f20, f20, f13
csrrs x19, fflags, x0
fcvt.d.l f15, x20, rdn
csrrs x18, fflags, x0
bexti x17, x14, 22
fsqrt.d f18, f20, rne
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rup
csrrs x19, fflags, x0
li x12, 2415919058
c.sd x15, 8(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2033209537991690762 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -7401800184043680222 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
remu x15, x20, x16
fadd.d f18, f17, f17, dyn
csrrs x16, fflags, x0
divw x19, x20, x15
li x12, 2415919039
fsd f18, 10(x12)
csrrs x14, fflags, x0
li x2, 2415919056
c.lwsp x13, 8(sp)
addiw x13, x15, 470
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x17, x16, (x9)
fsub.s f19, f17, f17, dyn
csrrs x18, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 6(x12)
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -13
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x17, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x18, (x11)
slli x15, x13, 33
li x11, 2415919056
sh x17, 13(x11)
clzw x15, x20
fmv.x.d x20, f20
csrrs x19, fflags, x0
fltq.d x18, f20, f13
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
cpop x16, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 11
fround.d f15, f17, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x17, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f15, f16, f19
csrrs x14, fflags, x0
li x2, 2415919033
c.sdsp x13, 8(sp)
li x2, 2415919034
c.lwsp x15, 4(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 9
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -26
froundnx.s f13, f19, dyn
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x20
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 40
csrrsi x14, mtval, 9
fmadd.d f20, f16, f14, f13, rtz
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
srlw x18, x15, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x16
c.slli x15, 26
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, rtz
csrrs x14, fflags, x0
c.addw x14, x14
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 10(x12)
li x8, 2415919034
amomaxu.d x15, x19, (x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x19, x16
fsqrt.d f17, f13, rmm
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
fle.d x18, f17, f18
csrrs x14, fflags, x0
fmsub.d f14, f14, f13, f20, rup
csrrs x19, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x17, x20, x19
fmul.s f18, f19, f17, rtz
csrrs x14, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x18, x16, (x12)
fminm.d f13, f14, f15
csrrs x16, fflags, x0
mul x14, x15, x13
fence.i
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sext.b x20, x16
li x12, 2415919051
c.sd x15, 0(x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x18, fflags, x0
flt.s x18, f16, f14
csrrs x17, fflags, x0
cpop x15, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x18, 30
sraiw x15, x16, 15
fcvt.wu.d x15, f18, rmm
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x18, 880640
fcvt.s.l f18, x19, rdn
csrrs x15, fflags, x0
li x9, 2415919034
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x17, (x9)
c.add x17, x18
fsgnj.d f18, f16, f14
csrrs x19, fflags, x0
li x10, 2415919044
amoadd.w.aqrl x15, x19, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
li x12, 2415919036
amoadd.w.rl x14, x14, (x12)
fcvt.s.lu f17, x14, dyn
csrrs x16, fflags, x0
li x9, 2415919063
sb x13, 9(x9)
bset x17, x13, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x15, 230
fmv.w.x f18, x16
csrrs x16, fflags, x0
fadd.d f19, f17, f19, rne
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x20, (x12)
li x12, 2415919037
fld f18, 12(x12)
csrrs x20, fflags, x0
clzw x19, x17
remu x17, x20, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x14
fnmsub.d f15, f20, f17, f18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x13, x20
fadd.s f20, f18, f19, dyn
csrrs x15, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
sll x15, x20, x16
li x9, 2415919062
c.sw x13, 8(x9)
fence.i
bset x14, x15, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x18, fflags, x0
sra x18, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.s f14, f19, f16, f20, dyn
csrrs x20, fflags, x0
li x9, 2415919037
flw f19, 1(x9)
csrrs x15, fflags, x0
fmul.d f16, f17, f20, dyn
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x14, (x9)
binv x17, x17, x15
bseti x18, x18, 63
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x15
fadd.s f20, f20, f19, rne
csrrs x18, fflags, x0
li x11, 2415919042
sb x14, 10(x11)
fminm.s f18, f15, f15
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x17, 1686
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x19
li x10, 2415919068
sb x15, 9(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x20, (x11)
bclr x15, x19, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x16, 32
fminm.s f18, f17, f14
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 7(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x13, x13, x20
zext.h x16, x16
csrrsi x19, mcause, 27
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x20
fltq.d x13, f14, f17
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 2(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x18, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x18, -468
cpopw x15, x20
li x8, 2415919051
amominu.d.aq x14, x17, (x8)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x19
c.addi16sp sp, 16
li x9, 2415919045
amomaxu.w.aqrl x18, x18, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 2
c.srli x14, 29
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
fmaxm.s f20, f15, f16
csrrs x20, fflags, x0
flt.d x14, f16, f16
csrrs x13, fflags, x0
fltq.s x18, f19, f16
csrrs x18, fflags, x0
fcvt.w.s x17, f16, rne
csrrs x15, fflags, x0
li x10, 2415919055
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x17, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x16, (x9)
divw x16, x16, x16
li x9, 2415919059
lwu x14, 6(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x16, (x9)
fmv.w.x f15, x14
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 51
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x16, x19, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x19, x20
sraiw x16, x20, 18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1861706099 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3804798827 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x14, x17, x18
fsgnj.d f14, f18, f17
csrrs x16, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 10(x9)
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 0(x9)
ctzw x18, x13
ctzw x20, x16
fence.i
fle.s x13, f19, f15
csrrs x18, fflags, x0
fclass.d x15, f13
csrrs x18, fflags, x0
fmax.d f19, f14, f17
csrrs x18, fflags, x0
bclr x13, x15, x16
slli.uw x20, x14, 18
remu x16, x20, x18
slli x16, x16, 9
slli x16, x17, 32
li x10, 2415919055
sw x14, 4(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x19, (x8)
fminm.d f15, f20, f17
csrrs x16, fflags, x0
srai x17, x17, 17
c.sub x14, x14
andi x15, x16, -605
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x16, x17, 29
li x2, 2415919060
c.swsp x17, 0(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f13, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.d f18, f16, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli x19, x19, 38
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x14, x16
fdiv.s f17, f13, f17, rne
csrrs x15, fflags, x0
fcvt.lu.d x13, f15, dyn
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x16, fflags, x0
li x10, 2415919062
c.lw x13, 12(x10)
feq.s x17, f15, f16
csrrs x18, fflags, x0
fcvt.d.l f13, x16, rmm
csrrs x18, fflags, x0
fence.i
slliw x20, x13, 30
c.li x13, 3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x20, f17, rdn
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x14, x19, (x9)
c.addiw x13, -18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f20, f19, f19, rne
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 16(x11)
sh3add x20, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.s f17, f19, rup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x14, x14
and x20, x17, x20
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 15(x12)
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
c.or x15, x15
mulhsu x20, x14, x15
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x17, (x10)
xori x20, x13, -1084
sh3add.uw x14, x14, x17
cpop x13, x16
addiw x19, x13, 1682
flt.s x20, f16, f19
csrrs x17, fflags, x0
c.addiw x20, -1
fsgnjn.d f18, f19, f13
csrrs x14, fflags, x0
c.or x13, x14
li x10, 2415919071
fsw f18, 10(x10)
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmaxm.d f15, f19, f20
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3963479916 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1258043704 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bext x20, x20, x18
fcvt.w.s x17, f15, rdn
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x16
slli x19, x15, 19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x16, 24
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x14, (x11)
li x10, 2415919038
amominu.d.aqrl x20, x17, (x10)
clz x13, x14
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x18, x20, (x9)
flt.s x17, f19, f19
csrrs x13, fflags, x0
li x9, 2415919039
lh x15, 3(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 346179512539905284 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -2163580236193925860 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.add x15, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, dyn
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x14, x17, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 13
divu x15, x16, x13
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x12)
csrrs x20, fflags, x0
remuw x14, x18, x15
li x11, 2415919056
fsw f16, 6(x11)
csrrs x13, fflags, x0
c.addi16sp sp, 16
fsgnjn.s f20, f18, f15
csrrs x18, fflags, x0
flt.d x14, f18, f15
csrrs x18, fflags, x0
mulhsu x16, x17, x17
fmaxm.s f18, f19, f19
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x19
li x9, 2415919065
amoand.w.rl x14, x14, (x9)
or x20, x16, x15
li x10, 2415919058
amomin.d.rl x17, x17, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x18, x18, (x12)
fmv.d.x f17, x18
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x16
fle.d x14, f15, f20
csrrs x13, fflags, x0
c.addw x13, x13
fclass.s x13, f20
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x13, x14, x15
mul x18, x17, x14
slliw x13, x17, 14
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 7(x9)
fmul.d f17, f16, f13, rdn
csrrs x15, fflags, x0
li x11, 2415919042
amomax.w.aq x18, x15, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x14, x19, x19
fminm.d f20, f15, f15
csrrs x13, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x8)
c.xor x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add.uw x17, x19, x19
fsgnjn.d f14, f17, f17
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x13, x15, (x12)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x13
csrrs x19, fflags, x0
fcvt.lu.s x17, f16, rne
csrrs x15, fflags, x0
divuw x15, x15, x14
c.slli x20, 36
fsgnjn.s f13, f15, f15
csrrs x16, fflags, x0
fcvtmod.w.d x19, f17, rtz
csrrs x15, fflags, x0
fsub.s f20, f15, f13, rne
csrrs x16, fflags, x0
fadd.d f13, f14, f14, rtz
csrrs x20, fflags, x0
fcvt.lu.d x13, f19, dyn
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 20
li x17, 1 # SDModel boundary_value: integer boundary operand
bext x17, x17, x20
li x11, 2415919040
fsw f13, 7(x11)
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 4(x10)
csrrs x16, fflags, x0
li x8, 2415919049
lw x19, 15(x8)
fcvt.l.s x15, f14, dyn
csrrs x16, fflags, x0
sllw x13, x19, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
or x19, x17, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fence.i
li x10, 2415919065
sh x17, 7(x10)
li x9, 2415919057
amoadd.d x15, x20, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x14, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x16, -747
mulw x15, x18, x17
slti x14, x18, 903
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x15, x14
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919040
li x20, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x14, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x14, x16
froundnx.d f15, f18, dyn
csrrs x13, fflags, x0
andi x19, x17, 1775
fdiv.d f18, f19, f14, dyn
csrrs x18, fflags, x0
fmadd.s f14, f17, f20, f20, rmm
csrrs x19, fflags, x0
fleq.s x17, f18, f17
csrrs x15, fflags, x0
sh1add.uw x19, x20, x18
fcvt.s.lu f16, x16, dyn
csrrs x17, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 6(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f14, f13, f15
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x17, fflags, x0
fsgnj.s f13, f14, f16
csrrs x13, fflags, x0
c.sub x15, x15
csrrsi x15, instret, 7
fcvtmod.w.d x19, f20, rtz
csrrs x17, fflags, x0
li x9, 2415919048
fsd f18, 7(x9)
csrrs x13, fflags, x0
fcvt.s.d f15, f18, rne
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x9, 2415919047
lb x20, 16(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x18, x13, 62
c.ebreak
li x20, -1 # SDModel boundary_value: integer boundary operand
ctz x14, x20
fminm.s f14, f17, f13
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 5(x12)
fnmadd.d f17, f17, f17, f19, rup
csrrs x14, fflags, x0
li x9, 2415919068
fld f16, 1(x9)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x19, x15, (x10)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 5(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x14, x13, (x8)
fsgnjn.s f13, f19, f16
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x16, fflags, x0
li x10, 2415919050
amomax.w.aqrl x20, x15, (x10)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 9(x8)
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
max x14, x14, x18
li x9, 2415919038
amoor.d x16, x18, (x9)
fcvt.s.lu f20, x20, dyn
csrrs x15, fflags, x0
sra x18, x13, x16
fmv.d.x f15, x18
csrrs x16, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x15, x17, x13
fmaxm.d f20, f16, f18
csrrs x17, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 9(x8)
csrrs x13, fflags, x0
li x12, 2415919071
amomaxu.d.aq x17, x16, (x12)
fnmsub.s f17, f17, f17, f16, rup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 43
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x17
li x10, 2415919064
li x20, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x15, (x10)
fmul.d f14, f17, f19, rne
csrrs x13, fflags, x0
fcvt.s.wu f14, x18, dyn
csrrs x18, fflags, x0
csrrsi x16, dpc, 25
li x10, 2415919048
c.lw x15, 16(x10)
fsgnjn.d f18, f16, f16
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x20, f14, f16
csrrs x13, fflags, x0
fence.i
sra x13, x16, x14
fleq.s x20, f17, f13
csrrs x17, fflags, x0
slli.uw x20, x20, 52
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x19, f14, f19
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x16, x18
fcvt.wu.d x19, f15, dyn
csrrs x19, fflags, x0
fltq.d x18, f14, f17
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 1
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x17, x17
bext x13, x20, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x18, x13, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x13, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919067
lw x13, 4(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fence.tso
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, dyn
csrrs x16, fflags, x0
clzw x16, x18
li x11, 2415919039
lw x14, 16(x11)
sh2add.uw x20, x18, x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 16(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x13, x13
srl x19, x17, x18
fence.i
sltu x15, x18, x14
cpop x15, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x18, x16, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x18
csrrwi x16, cycle, 25
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 898
fmin.d f15, f19, f14
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x19, x19, 16
div x15, x14, x19
slliw x17, x14, 12
li x11, 2415919037
lw x20, 13(x11)
fsgnj.s f14, f14, f14
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 8
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x16, 28
fcvt.s.wu f20, x17, dyn
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 1502
li x9, 2415919063
amomaxu.d.rl x13, x16, (x9)
li x9, 2415919047
amomin.d.rl x14, x13, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x20, x14, x13
fence rw, ow
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
zext.h x14, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
fleq.s x19, f15, f14
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, dyn
csrrs x14, fflags, x0
li x12, 2415919056
sd x20, 14(x12)
add x20, x13, x16
fcvt.lu.s x13, f14, dyn
csrrs x14, fflags, x0
fltq.d x14, f19, f13
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x18, x14
slli.uw x17, x14, 55
li x12, 2415919040
lbu x13, 0(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x19, x15, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x13
add x20, x16, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 57
div x15, x13, x14
fminm.s f18, f16, f16
csrrs x20, fflags, x0
fcvt.d.lu f19, x20, rdn
csrrs x14, fflags, x0
fmaxm.d f16, f20, f13
csrrs x17, fflags, x0
lui x13, 421888
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x17, fflags, x0
binv x15, x15, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh3add x19, x16, x13
fmsub.d f16, f18, f20, f20, dyn
csrrs x18, fflags, x0
ctzw x15, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x15, x20, 49
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 2(x10)
sh3add x13, x13, x16
c.ebreak
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x13, x20, 24
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 11(x8)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
clzw x16, x16
fminm.d f18, f18, f20
csrrs x13, fflags, x0
fli.s f17, 256.0
csrrs x14, fflags, x0
c.andi x13, 0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
sh1add x15, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
c.sub x15, x14
fmsub.s f18, f17, f19, f18, dyn
csrrs x17, fflags, x0
min x18, x16, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x15, x17
mulhsu x14, x15, x20
li x8, 2415919032
lb x13, 0(x8)
addw x20, x15, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x16, x20, x19
fminm.d f14, f16, f15
csrrs x17, fflags, x0
fmaxm.s f15, f14, f13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f18, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033
amoor.d.rl x20, x13, (x10)
binv x18, x17, x19
fmv.x.w x13, f13
csrrs x18, fflags, x0
sraiw x13, x18, 11
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
addiw x19, x15, 1232
li x8, 2415919040
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x14, (x8)
c.srli x13, 46
li x10, 2415919053
amomin.w x15, x15, (x10)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 4(x9)
li x16, 73
csrrs x18, fcsr, x16
c.nop
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x17, (x11)
srliw x17, x15, 19
fmax.s f19, f17, f20
csrrs x19, fflags, x0
c.nop
li x10, 2415919039
amoor.d.aqrl x18, x18, (x10)
li x8, 2415919060
amomax.d.aqrl x14, x19, (x8)
fminm.s f17, f17, f16
csrrs x16, fflags, x0
li x11, 2415919064
fld f20, 6(x11)
csrrs x15, fflags, x0
fsgnjn.d f19, f19, f20
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -25
li x12, 2415919044
amoor.w.aq x15, x13, (x12)
minu x17, x14, x15
fltq.s x17, f18, f20
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
srai x13, x18, 62
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x13, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x14, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x17, x16, (x11)
srli x14, x20, 61
fcvt.wu.d x15, f19, rne
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
fence.tso
fcvt.l.d x19, f19, rmm
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x20, x17, x18
bclr x13, x14, x13
andi x15, x16, -890
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x20, x17, x20
c.nop
or x20, x18, x17
ctzw x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3974515589 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f17, f15, f14, dyn
csrrs x19, fflags, x0
lui x14, 774144
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x16
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 11(x11)
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x15
add x15, x14, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 2(x9)
li x12, 2415919037
amoxor.d.aq x17, x13, (x12)
fleq.d x14, f13, f18
csrrs x15, fflags, x0
max x14, x13, x13
sltiu x20, x19, 659
c.li x20, 18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x14, (x10)
fmadd.s f19, f16, f18, f16, dyn
csrrs x18, fflags, x0
li x9, 2415919049
amominu.w.aqrl x15, x20, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x13, x19
clz x20, x13
fnmsub.s f14, f15, f18, f18, dyn
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x18, x13
fround.s f14, f14, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.wu f19, x17, rmm
csrrs x17, fflags, x0
subw x18, x19, x14
maxu x16, x19, x20
ctz x13, x18
c.addi x15, -4
fence.i
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f18, f13, f15, f13, dyn
csrrs x13, fflags, x0
c.li x15, -11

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