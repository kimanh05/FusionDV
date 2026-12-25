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
li x13, 0xc56cb61583ef1a99
li x14, 0xec56cc409adca065
li x15, 0x2a84bbb3d1c9015d
li x16, 0xc470ba875c8289b7
li x17, 0xc591074943297dd5
li x18, 0xf72eb28cccf55b7c
li x19, 0xa186d1a2f9e6824d
li x20, 0xd53b0f30ca553c0d
li x8, 0xae39ed753afc39e5
fmv.d.x f13, x8
li x8, 0x92ca172507c58452
fmv.d.x f14, x8
li x8, 0x72cd1409c3443a85
fmv.d.x f15, x8
li x8, 0x55d3615f5401dbbd
fmv.d.x f16, x8
li x8, 0xa0f36b16d6a13eef
fmv.d.x f17, x8
li x8, 0x132cafb5725f9aed
fmv.d.x f18, x8
li x8, 0x5e58b1fcd5c5aa8e
fmv.d.x f19, x8
li x8, 0x65489e78a2c088cc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf368e322aeea69d
sd x10, 0(x9)
li x10, 0xf2a4b52643a95c60
sd x10, 8(x9)
li x10, 0x4d3b3b82f8b25738
sd x10, 16(x9)
li x10, 0x50cf6ee2777cb22c
sd x10, 24(x9)
li x10, 0xedd4053eea8ab222
sd x10, 32(x9)
li x10, 0x91879e60d237420
sd x10, 40(x9)
li x10, 0xfb0381586b09d1f0
sd x10, 48(x9)
li x10, 0x5cbb1f9b44e00117
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f19, f19, rne
csrrs x18, fflags, x0
csrrwi x14, mcause, 11
rem x13, x19, x16
fmax.d f14, f18, f20
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
min x19, x20, x15
c.srai x15, 31
li x8, 2415919063
amoor.w x19, x18, (x8)
fcvt.d.lu f20, x18, rne
csrrs x18, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x15, 51
li x12, 2415919054
sw x17, 14(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rmm
csrrs x15, fflags, x0
c.andi x15, -10
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x9)
fmaxm.s f18, f19, f18
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rdn
csrrs x19, fflags, x0
bclri x20, x13, 8
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x14, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 15(x8)
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x16
li x9, 2415919049
amoand.d.aq x17, x17, (x9)
fli.d f16, 2.5
csrrs x15, fflags, x0
c.lui x15, 0x7
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 6(x12)
fmadd.s f15, f19, f14, f15, dyn
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x19, x16, 56
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919053
c.ld x14, 8(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x17, x18, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
ctzw x20, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x17, (x9)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x14
fclass.s x16, f16
csrrs x19, fflags, x0
cpop x20, x15
li x8, 2415919041
lw x14, 12(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, rmm
csrrs x17, fflags, x0
fdiv.s f15, f19, f19, rdn
csrrs x16, fflags, x0
li x11, 2415919053
amominu.w.aqrl x20, x17, (x11)
fltq.s x13, f16, f14
csrrs x15, fflags, x0
add x19, x13, x17
fcvt.d.wu f13, x19
csrrs x19, fflags, x0
li x9, 2415919060
amomaxu.w x14, x19, (x9)
li x9, 2415919049
c.ld x13, 8(x9)
ctz x15, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x13
fround.s f16, f14, rtz
csrrs x16, fflags, x0
flt.s x16, f19, f17
csrrs x14, fflags, x0
fdiv.d f17, f14, f14, dyn
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
sh3add x13, x15, x18
li x11, 2415919062
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x19, (x11)
clz x15, x13
srl x16, x20, x14
li x11, 2415919033
ld x20, 10(x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x19, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x19, (x11)
fcvt.d.l f13, x19, dyn
csrrs x15, fflags, x0
ctzw x18, x15
fence.i
fmaxm.s f18, f18, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x8)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 3(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x13, x13, (x12)
fcvt.lu.d x17, f19, rmm
csrrs x17, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 13(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x13, x15, (x10)
sltu x13, x15, x19
li x10, 2415919048
lhu x17, 9(x10)
fcvt.d.wu f19, x15
csrrs x19, fflags, x0
divuw x15, x17, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
sh1add.uw x17, x15, x16
sh2add.uw x15, x19, x16
fence ior, iw
csrrsi x19, fflags, 5
li x2, 2415919033
c.swsp x17, 8(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x16, (x9)
srl x20, x17, x19
li x10, 2415919070
flw f13, 0(x10)
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
fcvt.s.w f16, x17, dyn
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -13
fli.d f14, 1.0
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmv.w.x f14, x18
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rdn
csrrs x19, fflags, x0
fcvt.d.s f13, f17
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x19, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
min x14, x20, x20
add x18, x13, x13
bclri x17, x15, 0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x20
c.ebreak
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 6(x12)
c.lui x13, 0xffff8
li x14, 8565934622527428235
csrrw x14, dscratch0, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x14
fmaxm.s f19, f17, f16
csrrs x15, fflags, x0
li x8, 2415919061
amoswap.d.rl x14, x16, (x8)
cpopw x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x14, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
maxu x17, x19, x13
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x14
fmadd.d f14, f17, f17, f18, dyn
csrrs x13, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x19, -2044
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f14, f19, f14
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x20
c.li x19, -11
fltq.d x18, f17, f14
csrrs x17, fflags, x0
fsgnj.d f20, f16, f19
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x14, x15, (x9)
sra x14, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
bseti x14, x13, 11
minu x16, x16, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, 29
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x18
li x10, 2415919043
amoxor.w.rl x14, x18, (x10)
slt x20, x16, x13
fmsub.d f20, f19, f14, f16, dyn
csrrs x15, fflags, x0
mulw x13, x20, x16
mulhsu x15, x13, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x19, x20, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x18, x20, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
rem x20, x16, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 30
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f19, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x15, x20, (x9)
c.xor x15, x15
clzw x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x19, f19, rdn
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
ctzw x20, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x18
c.or x14, x13
slli x16, x13, 47
ctz x17, x16
remu x19, x19, x17
bclr x20, x19, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x19, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f16, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x19, fflags, x0
fmsub.d f19, f14, f13, f19, rtz
csrrs x17, fflags, x0
c.srli x15, 23
remuw x13, x17, x14
c.ebreak
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f18, f19, f13, f17, rne
csrrs x16, fflags, x0
minu x15, x20, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x14, (x8)
fsgnjx.s f20, f19, f14
csrrs x19, fflags, x0
li x8, 2415919035
flw f13, 5(x8)
csrrs x15, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 16(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
min x14, x20, x13
li x12, 2415919072
c.sd x15, 0(x12)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 14(x11)
csrrs x16, fflags, x0
li x11, 2415919068
amominu.w.aq x17, x14, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 41
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
and x19, x16, x16
andi x19, x16, 1693
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srliw x17, x14, 18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 29
fcvt.s.d f20, f18, rdn
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x18, x17
li x2, 2415919042
c.swsp x14, 16(sp)
fmv.x.w x18, f15
csrrs x20, fflags, x0
fence.i
fcvt.d.s f19, f17
csrrs x13, fflags, x0
fcvt.w.s x18, f16, rup
csrrs x19, fflags, x0
srli x16, x14, 1
li x11, 2415919062
amoxor.d.aq x17, x19, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -10
xor x20, x14, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 33
clzw x15, x17
li x12, 2415919053
amominu.d.rl x13, x18, (x12)
li x12, 2415919072
lw x16, 15(x12)
remw x18, x18, x17
sub x14, x19, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srli x13, 59
c.addw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x14
sub x16, x16, x18
sltu x14, x13, x18
li x12, 2415919046
sb x14, 5(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x13, (x10)
fleq.d x16, f15, f19
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f14, f20, f14
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x13
fence.i
li x8, 2415919058
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x18, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x19
fmul.s f16, f15, f16, rne
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x17, x17, x13
fmin.d f13, f16, f18
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x19, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x16, fflags, x0
li x11, 2415919068
amoswap.w.rl x19, x19, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x16, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 7
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x14, x13, 304
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f17, f18, f15, f16, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f16, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 3(x8)
csrrs x17, fflags, x0
fmsub.d f13, f18, f13, f17, rtz
csrrs x16, fflags, x0
fence.i
clzw x16, x16
mul x19, x13, x14
sh2add.uw x16, x15, x18
max x20, x14, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, rup
csrrs x13, fflags, x0
li x11, 2415919046
amomaxu.w.aq x14, x17, (x11)
fmsub.s f17, f19, f19, f15, rdn
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 1
fsub.d f16, f19, f19, rtz
csrrs x15, fflags, x0
fmadd.d f15, f15, f18, f14, dyn
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x16
sh3add.uw x17, x15, x16
binv x14, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 26
li x20, -1 # SDModel boundary_value: integer boundary operand
ori x15, x20, 1392
sh1add.uw x16, x17, x16
fcvt.s.w f18, x15, dyn
csrrs x20, fflags, x0
feq.d x17, f13, f16
csrrs x14, fflags, x0
fmax.d f14, f20, f17
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 0(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x17
lui x14, 966656
c.or x13, x13
li x9, 2415919040
amoand.w.aq x15, x16, (x9)
divu x20, x14, x18
li x9, 2415919035
amominu.d x16, x18, (x9)
sh3add x19, x16, x16
c.lui x20, 0x11
fence.i
fli.d f17, 0x1.0p-15
csrrs x17, fflags, x0
fcvtmod.w.d x20, f20, rtz
csrrs x17, fflags, x0
fminm.s f13, f17, f16
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.d f14, f19, f19
csrrs x13, fflags, x0
li x10, 2415919040
amominu.d.rl x18, x13, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4196042838 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5153101 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x14, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x19
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bset x19, x18, x14
div x20, x13, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x13
li x8, 2415919046
amoxor.w.rl x17, x17, (x8)
li x10, 2415919042
flw f19, 12(x10)
csrrs x17, fflags, x0
fcvt.d.lu f18, x14, rtz
csrrs x18, fflags, x0
sh1add.uw x18, x18, x20
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x13, x15
andi x18, x18, -397
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x16, x16
fsub.s f17, f13, f14, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x11)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 3(x11)
csrrs x15, fflags, x0
fclass.s x14, f19
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
sltu x18, x17, x16
sh1add.uw x17, x15, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x14, x17, (x10)
fmadd.d f18, f15, f15, f20, rup
csrrs x19, fflags, x0
li x10, 2415919032
fsw f18, 12(x10)
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.s f20, f18, rmm
csrrs x20, fflags, x0
slli x15, x19, 12
c.mv x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x18
and x20, x15, x20
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 16(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x16, x18, (x9)
min x17, x19, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 41
fminm.d f16, f14, f18
csrrs x14, fflags, x0
fadd.d f17, f14, f18, rtz
csrrs x14, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 10(x12)
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 31
csrrci x14, dscratch1, 1
sra x19, x19, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x13, fflags, x0
fcvt.d.w f19, x20
csrrs x16, fflags, x0
fltq.s x18, f15, f13
csrrs x17, fflags, x0
fsub.d f18, f14, f17, rdn
csrrs x13, fflags, x0
li x10, 2415919044
lhu x17, 6(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x18, 1
fcvt.s.w f19, x16, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919071
amomin.w x13, x15, (x10)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 9(x11)
sltu x20, x13, x19
fence.i
max x14, x19, x15
mulhsu x19, x13, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x13, fflags, x0
sh2add x19, x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, rne
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 1099
bset x15, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
slt x19, x15, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rne
csrrs x13, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 10(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f15, f14, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.lu f19, x17, rtz
csrrs x15, fflags, x0
c.subw x15, x14
slt x20, x15, x16
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 11(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x13, 49
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 3(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x14, -478
fence.tso
add x14, x14, x14
slti x20, x17, -1703
fli.d f13, 0x1.0p-4
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x13, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 14
li x9, 2415919032
amoand.d.aq x20, x15, (x9)
divw x20, x20, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 0(x10)
csrrs x20, fflags, x0
li x8, 2415919065
sd x13, 2(x8)
fcvt.wu.d x15, f14, rtz
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3063564238 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bset x17, x16, x19
c.mv x20, x13
fmaxm.s f13, f14, f19
csrrs x17, fflags, x0
fence.tso
fcvt.d.lu f16, x19, rmm
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x17, x15
fcvt.d.lu f16, x19, rup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x20, x13
fmv.d.x f20, x14
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
slliw x15, x18, 31
mulhsu x18, x18, x16
c.xor x15, x15
mulw x17, x13, x15
fltq.d x17, f16, f18
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x16
fminm.s f15, f15, f20
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
add x18, x20, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x15, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x18, 16
c.add x18, x20
fclass.s x20, f18
csrrs x14, fflags, x0
sraiw x15, x20, 28
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 30
fleq.d x16, f19, f15
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x19, x19, 51
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 25
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x13, x14, x13
maxu x15, x17, x16
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 15(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x17, x13
c.ebreak
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x15, x16
srliw x15, x17, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f20, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f18, f20, f17
csrrs x14, fflags, x0
fsgnjn.d f16, f17, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.s f18, f13, f14
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
fnmadd.s f13, f15, f19, f19, rmm
csrrs x14, fflags, x0
ori x18, x20, 1484
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi16sp sp, 16
fmsub.s f15, f19, f14, f13, rne
csrrs x14, fflags, x0
li x10, 2415919045
c.sd x15, 8(x10)
fnmsub.d f19, f16, f16, f15, rmm
csrrs x16, fflags, x0
fcvt.l.d x19, f18, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919040
c.sdsp x18, 16(sp)
fmv.w.x f17, x15
csrrs x18, fflags, x0
fcvt.d.lu f17, x13, dyn
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 7(x8)
fsqrt.d f15, f17, rtz
csrrs x18, fflags, x0
sll x14, x14, x16
fcvt.wu.d x13, f19, rdn
csrrs x15, fflags, x0
li x2, 2415919053
c.swsp x17, 12(sp)
li x10, 2415919034
amomaxu.w.aqrl x15, x20, (x10)
mul x18, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919053
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x15, (x11)
fmsub.d f13, f13, f15, f14, dyn
csrrs x17, fflags, x0
li x12, 2415919058
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x13, (x12)
li x9, 2415919046
sb x15, 7(x9)
xori x18, x16, -70
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
fmsub.d f15, f19, f14, f15, rup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x14, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
slti x13, x16, -1485
sll x18, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f13, f13, f20, rdn
csrrs x18, fflags, x0
srai x20, x18, 46
li x8, 2415919064
amoand.w.rl x13, x17, (x8)
li x13, 6099437947027855746
csrrw x19, dscratch0, x13
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919038
amoadd.w.rl x17, x18, (x12)
c.lui x13, 0x4
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8194462604692938204 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8622661775336757605 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.s x13, f19, f19
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x14
fminm.d f18, f15, f13
csrrs x18, fflags, x0
li x2, 2415919045
c.ldsp x16, 16(sp)
slli x19, x19, 38
li x2, 2415919060
c.sdsp x14, 0(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
fence orw, r
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 27
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x15, x20, (x11)
fadd.s f17, f14, f15, dyn
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x16, x13, (x11)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 0(x8)
ctz x13, x18
fminm.d f14, f16, f13
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x17, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919061
amoxor.d.rl x18, x17, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x16, 1193
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f19, f19, rup
csrrs x17, fflags, x0
fmadd.d f20, f19, f14, f18, rtz
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add x14, x20, x16
li x2, 2415919046
c.sdsp x19, 0(sp)
divuw x18, x16, x19
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x10)
li x18, 5088507537670452378
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch0, x18
feq.s x16, f18, f19
csrrs x16, fflags, x0
fence w, ow
fleq.s x15, f13, f14
csrrs x20, fflags, x0
froundnx.s f16, f20, dyn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x13, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.l f17, x15, dyn
csrrs x18, fflags, x0
slli.uw x18, x15, 20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.h x19, x14
slt x15, x13, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 60
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x19, x14, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 33
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 51
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x17, x16, x17
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 3(x12)
bset x15, x20, x15
fmin.d f15, f17, f17
csrrs x20, fflags, x0
slliw x17, x14, 24
feq.s x17, f15, f20
csrrs x16, fflags, x0
li x8, 2415919038
flw f20, 12(x8)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f13, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 15(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x15, x20, 38
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fclass.s x20, f20
csrrs x13, fflags, x0
li x11, 2415919054
amominu.d x15, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
mulhu x14, x19, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x13, x15, (x8)
fence.tso
c.ebreak
fence.i
fcvt.lu.d x15, f13, dyn
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x17, (x9)
froundnx.d f17, f15, rne
csrrs x14, fflags, x0
fcvt.d.l f20, x15, dyn
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x19, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 13
fltq.s x14, f20, f18
csrrs x15, fflags, x0
fsub.d f15, f13, f20, dyn
csrrs x13, fflags, x0
fmsub.d f19, f20, f19, f20, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f16, f19, f17
csrrs x20, fflags, x0
binv x18, x13, x16
c.srai x15, 4
li x2, 2415919047
c.sdsp x18, 0(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x16, fflags, x0
li x12, 2415919063
amoxor.d.aqrl x18, x18, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
fence iw, i
fnmsub.d f17, f16, f16, f15, dyn
csrrs x20, fflags, x0
c.addi16sp sp, 16
fltq.s x19, f16, f14
csrrs x15, fflags, x0
c.xor x15, x15
maxu x16, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f18, f19, f20, f20, rne
csrrs x19, fflags, x0
sraiw x15, x14, 15
add.uw x16, x17, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x16, x20
fcvt.d.l f16, x13, dyn
csrrs x15, fflags, x0
fround.s f15, f17, rne
csrrs x19, fflags, x0
li x10, 2415919040
lhu x17, 3(x10)
fleq.d x14, f17, f17
csrrs x15, fflags, x0
sltu x15, x14, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x15
zext.h x20, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x15
fcvt.d.wu f16, x16
csrrs x15, fflags, x0
li x11, 2415919053
lh x19, 12(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x18, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f19, f16, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f15, f13, f13, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919067
li x20, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x19, (x10)
li x11, 2415919059
sb x18, 14(x11)
xori x14, x14, 841
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 16(x12)
li x2, 2415919061
c.swsp x17, 8(sp)
li x8, 2415919045
lhu x16, 0(x8)
remuw x18, x13, x18
li x18, 26
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, fflags, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x19, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x20, x15, x18
fdiv.d f18, f18, f13, rup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x17, x17, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x15, x18, 1515
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2090774498 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3229775947 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x20, (x9)
fmaxm.s f19, f20, f14
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x18, 618
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
addw x14, x14, x19
bset x13, x14, x17
c.srli x14, 50
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
slliw x17, x18, 23
remu x13, x14, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x16
fmv.w.x f16, x18
csrrs x16, fflags, x0
c.srli x13, 50
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x15
c.and x15, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.s f16, f16, f14, rne
csrrs x17, fflags, x0
c.or x14, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x15
rem x15, x19, x19
fcvtmod.w.d x13, f15, rtz
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x15, x16, x14
fmul.s f19, f18, f16, dyn
csrrs x17, fflags, x0
fcvt.d.w f20, x14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.w.x f20, x17
csrrs x18, fflags, x0
fadd.d f15, f15, f20, rne
csrrs x20, fflags, x0
fence.i
fleq.d x14, f13, f17
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x18
fence.i
fsgnjx.d f17, f20, f20
csrrs x20, fflags, x0
fsub.s f20, f17, f20, rtz
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x13, x20, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
maxu x18, x15, x15
bext x13, x13, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 22
andi x14, x19, -76
maxu x18, x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x16, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x17, fflags, x0
fmaxm.s f15, f18, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919070
lhu x20, 1(x12)
li x11, 2415919060
amoswap.w.aqrl x19, x17, (x11)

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