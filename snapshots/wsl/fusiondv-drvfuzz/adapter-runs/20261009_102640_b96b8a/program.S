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
li x13, 0xa78edb99c0b3c8ed
li x14, 0xd1d87e990f26577f
li x15, 0x22ac8111755637e
li x16, 0xaed49ef46ed0d665
li x17, 0xa2e282f1d17150db
li x18, 0x4558e7cdad9661f7
li x19, 0x4f0bed58e5684e21
li x20, 0xe05371be6be67c40
li x8, 0x4fc3a3b52f5f106c
fmv.d.x f13, x8
li x8, 0xd6c9c20e17d2a0b9
fmv.d.x f14, x8
li x8, 0xc849ba6d78df670a
fmv.d.x f15, x8
li x8, 0xd7eee2737e304530
fmv.d.x f16, x8
li x8, 0x34985b5ad887a83f
fmv.d.x f17, x8
li x8, 0xbbc0b01d6df8713f
fmv.d.x f18, x8
li x8, 0x7ba5eae3dc25636f
fmv.d.x f19, x8
li x8, 0x27ad79cd492b5895
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa7eb14a902f54349
sd x10, 0(x9)
li x10, 0x635e5a9f3caf5e04
sd x10, 8(x9)
li x10, 0x60521035b9f63476
sd x10, 16(x9)
li x10, 0x28570569ca32dd88
sd x10, 24(x9)
li x10, 0xe43f3222931509e3
sd x10, 32(x9)
li x10, 0x6e15db321d4850d3
sd x10, 40(x9)
li x10, 0x9aee1c9d7a033006
sd x10, 48(x9)
li x10, 0x4012f3a0d92b5ac4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x20, fflags, x0
addiw x15, x14, -962
fminm.d f15, f20, f20
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x17, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 337
sraw x17, x17, x18
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x16, x17, 9
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x15, x15
li x11, 2415919044
lhu x17, 4(x11)
srl x13, x16, x17
ctzw x15, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x15, x13, x13
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add x18, x15, x17
fcvt.l.d x17, f13, rup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x20, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x17, x19, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x16, x17, x13
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 9(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x16
c.subw x14, x15
li x2, 2415919041
c.lwsp x17, 4(sp)
remu x18, x16, x15
li x12, 2415919059
c.sd x13, 16(x12)
li x8, 2415919061
lwu x13, 0(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x14, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x15, f19, f19
csrrs x13, fflags, x0
li x10, 2415919063
amomin.w.aqrl x20, x19, (x10)
fadd.s f17, f16, f16, rdn
csrrs x15, fflags, x0
fltq.d x15, f14, f15
csrrs x15, fflags, x0
fcvt.d.s f20, f14
csrrs x18, fflags, x0
fcvt.s.wu f15, x14, dyn
csrrs x15, fflags, x0
cpopw x18, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 42
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence rw, rw
fmax.d f19, f18, f13
csrrs x19, fflags, x0
remw x17, x20, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x14
clz x14, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x18, rne
csrrs x17, fflags, x0
sext.b x13, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x14, x18
fnmsub.d f14, f17, f17, f14, dyn
csrrs x14, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x19, x13
slliw x16, x17, 8
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
orc.b x17, x14
fence.i
mulhsu x14, x13, x19
binv x13, x17, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 27
c.srai x14, 23
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 5
fsgnjx.d f18, f16, f16
csrrs x18, fflags, x0
binvi x20, x16, 27
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f13, f16, f18, f14, rne
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fmul.s f19, f13, f17, dyn
csrrs x13, fflags, x0
li x2, 2415919046
c.ldsp x14, 0(sp)
li x12, 2415919041
amoadd.d.aqrl x15, x20, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rdn
csrrs x19, fflags, x0
clz x16, x16
remu x14, x16, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x12, 2415919059
amoor.d.aq x14, x20, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f17, f16, f17, f19, rmm
csrrs x15, fflags, x0
fcvt.s.lu f15, x18, rne
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x14, (x10)
bexti x14, x19, 7
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x13, 8
fsqrt.d f17, f15, rmm
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x20, (x12)
div x15, x13, x15
fcvt.s.wu f15, x13, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.lu f20, x19, rmm
csrrs x20, fflags, x0
c.subw x14, x13
srlw x17, x13, x16
divuw x17, x18, x17
cpop x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x16, x19, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 16(x10)
bset x16, x16, x15
or x13, x14, x17
fmax.s f14, f20, f20
csrrs x19, fflags, x0
fcvt.d.lu f20, x15, rtz
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x14, x19, x20
bexti x15, x17, 22
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.d x17, f14
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x20, x16
li x8, 2415919046
amoor.d.rl x13, x18, (x8)
c.li x18, -10
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, rdn
csrrs x14, fflags, x0
bexti x18, x20, 58
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x18, fflags, x0
mulh x20, x16, x18
fnmadd.s f15, f18, f19, f14, rmm
csrrs x19, fflags, x0
lui x15, 753664
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
divu x16, x20, x17
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x10, 2415919066
amominu.d.aq x17, x17, (x10)
fnmsub.d f15, f13, f16, f14, dyn
csrrs x16, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 7(x11)
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x14, 356352
li x17, 1377482051416548582
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch1, x17
fleq.d x18, f17, f16
csrrs x13, fflags, x0
slti x14, x19, -1649
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x20, x20, (x10)
li x2, 2415919040
c.ldsp x15, 0(sp)
fmsub.d f18, f20, f20, f13, dyn
csrrs x15, fflags, x0
fround.d f16, f20, rne
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2654379345 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1208801381 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x9, 2415919035
fsw f13, 14(x9)
csrrs x16, fflags, x0
fcvt.s.d f13, f19, rdn
csrrs x18, fflags, x0
li x10, 2415919057
lhu x15, 7(x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 50
feq.d x18, f15, f18
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 9(x10)
slliw x18, x13, 15
mulh x13, x14, x17
fltq.s x18, f15, f14
csrrs x18, fflags, x0
fleq.s x16, f20, f18
csrrs x20, fflags, x0
fence.i
addi x17, x17, 1142
li x11, 2415919043
fld f16, 10(x11)
csrrs x20, fflags, x0
li x10, 2415919049
ld x20, 12(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f18, f16, f17, f16, dyn
csrrs x20, fflags, x0
fleq.s x19, f17, f13
csrrs x20, fflags, x0
fle.s x14, f14, f15
csrrs x18, fflags, x0
sllw x15, x20, x18
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 8(x8)
zext.h x17, x18
fence.i
binvi x16, x13, 54
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x17
li x9, 2415919052
c.sd x13, 16(x9)
ori x16, x20, 332
fminm.s f16, f14, f17
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f13, f17, f13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f13, f17, f18
csrrs x14, fflags, x0
divw x15, x16, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 63
sllw x20, x20, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x14
fclass.s x19, f20
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x13, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x15, -1641
sllw x17, x16, x20
li x9, 2415919060
lb x13, 2(x9)
addi x20, x14, -431
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x16, x14, (x9)
fence.i
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 11(x10)
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x17
li x10, 2415919054
c.sw x15, 8(x10)
fmv.x.d x16, f17
csrrs x18, fflags, x0
fence.tso
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f17, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f13, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x16, x18, x15
li x9, 2415919034
li x15, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x16, (x9)
srlw x13, x20, x15
froundnx.s f18, f14, rdn
csrrs x18, fflags, x0
li x8, 2415919033
amoxor.w x18, x16, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 7
fcvt.d.lu f20, x16, dyn
csrrs x14, fflags, x0
froundnx.s f15, f17, rmm
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rtz
csrrs x18, fflags, x0
li x10, 2415919062
amoxor.w.rl x19, x20, (x10)
li x14, 5177975653176554152
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, mscratch, x14
c.or x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh2add x18, x16, x19
min x15, x16, x15
sraiw x16, x19, 24
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x18, x13
fmaxm.s f15, f13, f16
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 4(x9)
csrrs x18, fflags, x0
fmsub.s f15, f15, f16, f18, dyn
csrrs x13, fflags, x0
fmv.w.x f13, x15
csrrs x14, fflags, x0
slti x15, x16, 1448
div x20, x17, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x18, -1471
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 25
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919058
amoadd.d.rl x20, x18, (x9)
li x11, 2415919051
sw x18, 8(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f14, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhsu x13, x16, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x19, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.s x13, f16, rmm
csrrs x15, fflags, x0
c.addw x15, x13
sraw x17, x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 29
li x11, 2415919049
amomin.w.rl x19, x18, (x11)
add x17, x14, x18
fclass.s x19, f13
csrrs x14, fflags, x0
fmsub.d f15, f19, f20, f20, dyn
csrrs x18, fflags, x0
c.xor x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 8(x11)
li x8, 2415919043
fld f15, 16(x8)
csrrs x19, fflags, x0
li x11, 2415919062
amoand.w.aqrl x16, x15, (x11)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 13(x9)
sltu x18, x15, x19
li x10, 2415919033
ld x13, 13(x10)
ori x19, x17, -1036
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x11)
li x2, 2415919059
c.sdsp x16, 16(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 0(x10)
add.uw x18, x19, x20
fcvt.lu.d x20, f14, rne
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x13, (x8)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rne
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 4
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x15, x16
lui x19, 1040384
c.and x15, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x16, x18, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x19, -938
fround.d f13, f14, rmm
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 338461870 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f17, f20, f14, rne
csrrs x15, fflags, x0
add x19, x13, x20
fence.i
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 42
fle.s x13, f18, f14
csrrs x17, fflags, x0
fleq.d x16, f16, f20
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4900113591297979232 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8787995334521051611 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x17, f19, f19
csrrs x18, fflags, x0
maxu x14, x15, x16
li x8, 2415919063
sw x16, 10(x8)
csrrsi x19, mscratch, 12
feq.s x17, f13, f14
csrrs x19, fflags, x0
sra x13, x15, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x18, x18, 30
c.addi x15, 17
li x11, 2415919071
amoand.d.aq x19, x17, (x11)
fmv.d.x f19, x16
csrrs x15, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 16(x12)
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 16(x10)
sh3add x15, x17, x15
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 16(x10)
li x12, 2415919042
fld f18, 11(x12)
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x13
fcvt.d.w f17, x18
csrrs x16, fflags, x0
fsub.s f19, f13, f20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x15, x16, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x20, x15
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x20, x19, x14
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x14, x14
max x19, x16, x18
li x8, 2415919056
c.lw x15, 8(x8)
li x12, 2415919041
lh x19, 3(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 22
or x16, x14, x13
addiw x14, x17, 617
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
or x13, x17, x14
ctzw x15, x13
sltu x14, x16, x16
fclass.s x14, f13
csrrs x15, fflags, x0
li x8, 2415919058
amoadd.w.aq x17, x16, (x8)
c.lui x13, 0xffff5
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x14, x15, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x17, x17, (x8)
fence ow, io
fsub.s f16, f20, f16, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x19, (x9)
li x2, 2415919067
c.sdsp x15, 8(sp)
fltq.d x13, f14, f18
csrrs x18, fflags, x0
li x11, 2415919033
amoadd.w x18, x18, (x11)
fleq.s x14, f16, f20
csrrs x17, fflags, x0
fmv.x.w x14, f19
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x17, x18
c.slli x20, 2
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
mulh x20, x13, x16
fence.i
srl x15, x20, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x20, x16, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence o, w
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpopw x18, x15
mul x16, x17, x18
slli.uw x19, x20, 60
c.or x15, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 0
feq.d x19, f13, f14
csrrs x14, fflags, x0
li x8, 2415919053
fsd f16, 3(x8)
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f17, f14, f17, f18, rne
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x17, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x16, rup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x14, x14, x14
feq.s x16, f13, f18
csrrs x13, fflags, x0
remu x17, x13, x16
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 9(x10)
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
bclr x18, x15, x20
cpopw x13, x18
ctzw x17, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x16, (x8)
fminm.d f16, f13, f14
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 48
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
flt.s x17, f16, f13
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x18
fence.i
fence.i
fmax.d f13, f16, f18
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 8(x12)
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919060
sh x18, 0(x11)
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x14, x19, 13
fsgnj.s f16, f15, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3327312827 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1143371666 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 7
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 4(x12)
fence.tso
fcvt.w.d x16, f19, rup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x13, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f17, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919039
amominu.d.aq x14, x20, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x19, x13, 353
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x19, 46
c.srli x13, 31
and x20, x18, x17
li x9, 2415919057
amoxor.w.aqrl x13, x16, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh3add.uw x13, x15, x15
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
c.srai x14, 21
c.addi16sp sp, 16
li x11, 2415919032
amomaxu.w.rl x20, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.d f18, f14, dyn
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 15(x10)
csrrs x14, fflags, x0
fcvt.l.d x19, f16, rmm
csrrs x20, fflags, x0
fcvt.d.lu f14, x17, rne
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x16, x13
fmaxm.s f13, f15, f18
csrrs x18, fflags, x0
mulhsu x17, x14, x19
fcvt.d.s f14, f13
csrrs x20, fflags, x0
slti x19, x20, 1205
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919047
amoswap.d.rl x14, x14, (x12)
fltq.s x15, f18, f16
csrrs x17, fflags, x0
fmv.w.x f20, x18
csrrs x14, fflags, x0
addw x15, x14, x15
csrrsi x20, mtval2, 6
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x20, x17
li x15, -7301935262445299848
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval2, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh2add.uw x17, x13, x20
li x9, 2415919067
amoxor.d.aqrl x18, x13, (x9)
li x13, 492374368525945546
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval, x13
sext.b x16, x20
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
xor x17, x17, x17
li x11, 2415919065
lw x20, 9(x11)
li x9, 2415919059
sw x18, 13(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x19
slli.uw x19, x20, 33
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fcvt.d.l f13, x20, rne
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x20, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f18, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f17, f17, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919054
c.ld x14, 0(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x13, (x12)
li x10, 2415919037
c.sd x14, 0(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x17
sh1add x20, x17, x13
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 11(x9)
fence.i
fdiv.s f16, f15, f16, rne
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bext x18, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919061
amoswap.d x14, x20, (x12)
fmaxm.d f15, f17, f19
csrrs x18, fflags, x0
slli x14, x14, 2
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x16
li x8, 2415919052
amoor.w.aqrl x20, x19, (x8)
li x8, 2415919049
lhu x17, 9(x8)
c.srli x14, 56
li x12, 2415919068
c.lw x15, 12(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x20, x20
fmsub.s f17, f18, f18, f15, dyn
csrrs x20, fflags, x0
mulhsu x17, x19, x19
li x12, 2415919045
li x15, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x16, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x11, 2415919037
amominu.w.aqrl x16, x14, (x11)
fence.tso
srlw x13, x13, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x14
fli.d f19, 0x1.0p-7
csrrs x19, fflags, x0
li x10, 2415919055
lb x20, 12(x10)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x11)
bclr x13, x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919062
amoadd.w.aqrl x18, x17, (x10)
fcvt.lu.d x19, f15, rne
csrrs x13, fflags, x0
c.or x14, x14
feq.s x14, f15, f15
csrrs x14, fflags, x0
c.nop
ctz x15, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x17
mulh x19, x14, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x17
fleq.s x15, f18, f14
csrrs x18, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 31
fcvt.d.w f19, x14
csrrs x20, fflags, x0
sraw x19, x20, x20
fmaxm.d f19, f13, f13
csrrs x18, fflags, x0
zext.h x20, x17
slliw x18, x20, 6
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x9)
fmin.s f19, f19, f15
csrrs x15, fflags, x0
fleq.s x15, f15, f13
csrrs x13, fflags, x0
fence.i
li x9, 2415919058
amoadd.w.aqrl x17, x13, (x9)
fence w, orw
c.nop
fsgnjx.s f16, f19, f15
csrrs x19, fflags, x0
sh2add x16, x18, x13
li x9, 2415919062
flw f18, 15(x9)
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x17, x19, (x12)
fmsub.d f18, f14, f20, f15, dyn
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 10(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x13, x15, x17
ori x18, x17, 204
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x17, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x18, x17
fcvt.s.w f13, x13, rtz
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x15, x18, 970
flt.s x15, f20, f20
csrrs x13, fflags, x0
zext.h x17, x19
c.andi x14, 12
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x18, (x12)
binv x17, x15, x17
li x16, 3751357784967116520
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrw x14, instret, x16
fminm.d f15, f18, f17
csrrs x17, fflags, x0
fmadd.d f13, f17, f13, f19, dyn
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x16, x17
slliw x20, x19, 1
fmin.s f19, f18, f18
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x14, -674
li x8, 2415919058
lw x15, 15(x8)
fcvt.s.w f15, x20, rtz
csrrs x20, fflags, x0
fcvt.d.lu f19, x16, dyn
csrrs x14, fflags, x0
fsub.s f19, f16, f14, dyn
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, rtz
csrrs x15, fflags, x0
li x10, 2415919065
sw x16, 15(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
min x14, x15, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x20, x14, (x11)
c.li x17, 9
fsgnjx.s f19, f16, f14
csrrs x14, fflags, x0
fleq.s x15, f18, f14
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x17
fround.s f14, f14, rne
csrrs x17, fflags, x0
li x9, 2415919051
amomaxu.d x13, x17, (x9)
divuw x18, x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x16, (x9)
c.li x14, -26
addw x16, x17, x17
sh1add x16, x15, x16
fcvt.s.lu f13, x14, rmm
csrrs x18, fflags, x0
fcvt.d.s f16, f19
csrrs x18, fflags, x0
feq.s x17, f15, f15
csrrs x18, fflags, x0
add x13, x16, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x14, x14, (x8)
fclass.d x13, f15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.d f16, f15, rup
csrrs x14, fflags, x0
sh3add.uw x17, x16, x18
fmax.d f14, f15, f18
csrrs x19, fflags, x0
li x9, 2415919054
li x20, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x17, (x9)
c.andi x14, -16
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -15
csrrci x20, dpc, 5
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
sh1add x20, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x18, f13, f18
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x19, x17, x15
fmadd.s f17, f16, f16, f18, rtz
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x20, x14
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 16(x10)
csrrs x20, fflags, x0
li x16, 5857408220362056372
csrrs x18, dpc, x16
sh2add x18, x14, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x8)
csrrs x17, fflags, x0
fminm.d f18, f20, f20
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x20, (x12)
fmadd.s f16, f20, f20, f18, dyn
csrrs x20, fflags, x0
li x8, 2415919048
amomax.w.aqrl x16, x20, (x8)
li x9, 2415919071
lh x15, 5(x9)
fleq.d x19, f16, f19
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bset x16, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f16, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919062
fsd f16, 13(x9)
csrrs x16, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 62
fminm.s f16, f18, f19
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, 11
c.mv x20, x20
fli.d f15, 1.25
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x18, (x8)
srliw x18, x17, 28
fcvt.d.wu f17, x17
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x14, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fnmsub.s f19, f15, f16, f20, dyn
csrrs x18, fflags, x0
sext.h x18, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x20, x16, x20
feq.s x20, f17, f14
csrrs x16, fflags, x0
fmul.d f19, f20, f13, rne
csrrs x16, fflags, x0
min x14, x20, x20
srlw x19, x20, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x17, 17
mulw x15, x19, x14
c.nop
c.ebreak
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
c.subw x15, x15
c.slli x16, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x14, x14, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x14
fcvt.l.d x19, f15, rmm
csrrs x13, fflags, x0
fmv.w.x f16, x14
csrrs x20, fflags, x0
fsgnjn.s f16, f18, f18
csrrs x14, fflags, x0
remuw x13, x20, x19
fmax.d f14, f13, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -7581526076048068983
csrrs x18, mtval2, x19
fence.tso
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x15, x15
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 15(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x15, x13, x13
fmaxm.s f16, f20, f14
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 8(x12)
csrrs x15, fflags, x0
mulh x13, x18, x19
flt.s x16, f13, f15
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f13, f16, f20, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x19, x13, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x16, x20, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, 23
li x8, 2415919058
amoor.w x17, x13, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x15, x19
fli.s f15, 0.4375
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032
li x17, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x14, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x14, x15
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rtz
csrrs x14, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 5(x10)
fcvt.w.s x15, f20, dyn
csrrs x17, fflags, x0
fli.s f19, -1.0
csrrs x20, fflags, x0
li x16, 1
csrrw x13, frm, x16
fcvt.l.s x15, f15, rtz
csrrs x16, fflags, x0
fltq.d x17, f14, f15
csrrs x18, fflags, x0
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -2
fsgnjx.d f13, f15, f20
csrrs x14, fflags, x0
fence r, rw
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x16, x19, x13
fnmsub.s f20, f13, f15, f16, rdn
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x14
fence.i
li x8, 2415919033
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x13, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slt x13, x13, x13
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 14(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
flt.d x13, f16, f18
csrrs x16, fflags, x0
mul x19, x17, x20
li x12, 2415919048
amoor.d.rl x13, x17, (x12)
fmv.x.d x18, f14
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