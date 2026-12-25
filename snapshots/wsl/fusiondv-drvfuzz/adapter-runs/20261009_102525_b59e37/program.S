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
li x13, 0xbea28ad1065fd321
li x14, 0xf467a20a8afe9cc2
li x15, 0x247676c335ce369
li x16, 0xdbe51b41445bb1af
li x17, 0x1ef55afeb3aa46f2
li x18, 0xe26ae7106961a23e
li x19, 0xce747993ec64a574
li x20, 0xc6cbcb677e80c948
li x8, 0x656642ecb147e11f
fmv.d.x f13, x8
li x8, 0x27398fb6616999a0
fmv.d.x f14, x8
li x8, 0x388b266203686e09
fmv.d.x f15, x8
li x8, 0x87effcb72c50dc60
fmv.d.x f16, x8
li x8, 0x3aba1f02b0b75675
fmv.d.x f17, x8
li x8, 0x31c58977972b693b
fmv.d.x f18, x8
li x8, 0xf71878d1970f5079
fmv.d.x f19, x8
li x8, 0x8f165befa524a626
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xafdd88f81e6e28a9
sd x10, 0(x9)
li x10, 0xb5f5b8f955c640ee
sd x10, 8(x9)
li x10, 0x6357e9b2e99ab373
sd x10, 16(x9)
li x10, 0xd35629e38966de6f
sd x10, 24(x9)
li x10, 0xe7d3eae0a237924e
sd x10, 32(x9)
li x10, 0xf5dbc4d777c43460
sd x10, 40(x9)
li x10, 0x193751f1de3a1788
sd x10, 48(x9)
li x10, 0x3d2d8ce39c10cc58
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmaxm.s f18, f19, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 1891
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x17, rmm
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 2
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x13, 1763
csrrwi x19, mtval2, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x17, x13, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x18, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x15, x18, (x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 32
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 47
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f14, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x19, f15, f20
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x15, (x10)
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 60
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f13, f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x15, x13
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x19, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x19, 13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, rup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x13, x20, -992
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x13, x14, 7
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f14, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x14, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x14, 21
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
min x16, x19, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x18, fflags, x0
c.ebreak
fleq.d x14, f17, f18
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1426766768 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3859023543 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
andi x14, x18, -995
li x10, 2415919057
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x14, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x15, fflags, x0
fence.tso
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x20, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, -528
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x13
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 13(x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x15, x20, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 10(x12)
fmaxm.s f20, f19, f13
csrrs x16, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x14, x16, 35
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, -1684
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x20, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x14, (x11)
li x10, 2415919060
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x20, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x13, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f19, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, rtz
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 11(x8)
fmaxm.s f16, f19, f16
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -10
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 39
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 6
fltq.s x17, f16, f16
csrrs x13, fflags, x0
li x8, 2415919047
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x13, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x16, x16, 15
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 8(x8)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
sra x19, x13, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x20, (x12)
li x12, 2415919032
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x16, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x13, x18, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x15, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f16, f13, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 16(x12)
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x14, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x16, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x19, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x18, x15, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x17, 1 # SDModel boundary_value: integer boundary operand
sub x14, x17, x14
fnmadd.d f14, f14, f14, f15, rdn
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x12, 2415919047
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x18, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
max x17, x20, x17
fmsub.s f15, f13, f13, f18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 0(x10)
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x19, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f18, f19
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x16, x16
fnmsub.d f13, f13, f19, f19, dyn
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x18, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x20
fleq.s x15, f17, f13
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f15, f14, f16
csrrs x16, fflags, x0
li x14, -1887324075161704116
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x14
fli.s f14, 0.75
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x20, x15
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 63
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x13
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x19, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x14
fmaxm.d f17, f17, f15
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x20, (x12)
fence orw, o
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x20, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f17, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x14, f18, f19
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x14
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x20, x18, (x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x17, 42
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 0(x12)
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x13, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x18, (x9)
fadd.d f17, f15, f15, dyn
csrrs x14, fflags, x0
fence.i
fleq.s x18, f17, f18
csrrs x14, fflags, x0
fleq.s x18, f13, f19
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
min x17, x14, x20
fence i, or
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919059
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x16, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x15, x13, -1831
fli.d f16, 1.75
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x12)
li x8, 2415919038
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x14, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 8(x12)
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x13, -673
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f17, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, -23
fmaxm.s f16, f16, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, dyn
csrrs x15, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 5(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x15, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x14, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f13, 0.875
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x20, x14, (x12)
fltq.s x18, f20, f13
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x15, x19, -960
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x18, 56
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 0(x10)
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7712824468465424193 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6467417853142196629 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x16, x14, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x14, x19
li x9, 2415919034
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x13
c.nop
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x15, x19, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rne
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x19, x20, (x8)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f18, f16, f13
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 11(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f13, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addi x15, x13, 1545
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 16(x8)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x16, x18
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f20, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f18, f15, f15
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x16, x20, (x11)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 7(x12)
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 8(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x17, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 11(x9)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x16, x20, 37
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 24
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x14, x15, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
add x18, x16, x13
fence.i
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x14
fmsub.s f18, f14, f16, f16, rtz
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 22
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x13, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919065
li x20, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x17, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 27
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x19, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rdn
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 1(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x17, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x13, x19, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x20, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
min x18, x19, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -3141455923586505350 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4355594042661077461 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
or x14, x16, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x14, -237
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, 534
fminm.s f19, f15, f14
csrrs x13, fflags, x0
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, dyn
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x20, x14, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x13, x17
csrrwi x18, time, 8
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x19, (x10)
li x18, 3
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, frm, x18
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 10(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence ior, w
fmin.d f20, f20, f20
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x18, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x20
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 38
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x16, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f19, f14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x17, x18, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 19
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x15, x14, 25
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x15, x18
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 4(x12)
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x20, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x19, 19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x14
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 9(x12)
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 31
lui x16, 421888
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x13
li x12, 2415919041
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x14, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x16, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmsub.d f18, f14, f14, f16, rdn
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 40
fence iow, irw
li x11, 2415919033
li x13, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x15, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rmm
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x20, x20
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x14, x20, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
c.li x16, -27
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x20, x17, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x15, 1674
fmul.s f15, f19, f19, rup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addw x16, x18, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x15
csrrsi x16, fcsr, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x14, 52
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, -231
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x8)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 19
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add x14, x18, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
c.lui x15, 0xfffe6
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, rmm
csrrs x14, fflags, x0
fence.tso
li x15, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x14, x17, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x14, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 6(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x13, x20, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 49
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x16, x15
fli.s f13, min
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x11, 2415919065
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x18, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 8
fence.i
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 6(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x20, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x16, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rmm
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x20
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 16(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x16, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x19, x13, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x16, x13, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x15, 26
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x20, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 6
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 15(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x17, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 853365210 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3732865545 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f15, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f13, 0x1.0p-8
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x17, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 47
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919045
li x16, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x13, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x14, x20, (x11)
c.li x20, -5
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 12(x11)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 8(sp)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 1(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x15, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 7
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 14(x10)
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x17, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, -63537944347539696
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f20, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f16, f20, f20
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x18, x14
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 10(x8)
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 24
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 12(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919065
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f20, f17, f20
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x19, x15, x20
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 4(x10)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x20, x15, -1616
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 7(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x14, x20, x19
c.li x14, -32
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 57
fle.s x13, f20, f20
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x13, x13, 50
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 6(x8)
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 15(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x18, x14, (x10)
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, rmm
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 1
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x17, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x18, 778
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 12
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, -29
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 12(x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x19, x18
fence.i
fadd.s f17, f17, f17, rmm
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x20
li x10, 2415919033
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x20, (x10)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 5(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f16, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x14, dyn
csrrs x19, fflags, x0
lui x14, 880640
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 11(x12)
c.ebreak
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
bext x19, x15, x15
fence iw, ow
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 4(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919050
li x17, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x20, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 4(x10)
li x10, 2415919037
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x14, (x10)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x18
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x18, -1271
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x15, x15
csrrwi x13, mtval2, 26
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x13, 1503
li x20, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x20, 1683
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x19, x13, 18
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x19, x19, 22
fltq.d x14, f19, f19
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x19
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x16, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, dyn
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x14
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
li x14, 6993651536864807353
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval, x14
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 8(x10)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f15, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 13(x8)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x14, x20, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x16, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
fence.i
fli.s f19, 128.0
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x19, x16
feq.d x13, f18, f18
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x14
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 36
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x19, x20, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919048
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x17, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x20
fminm.s f13, f15, f14
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f16, 2.0
csrrs x20, fflags, x0
fltq.s x16, f20, f19
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
srai x20, x17, 14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 17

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