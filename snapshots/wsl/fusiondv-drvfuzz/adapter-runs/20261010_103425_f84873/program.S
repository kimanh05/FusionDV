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
li x13, 0x454a6360216bd638
li x14, 0xd5065bef7b7a211f
li x15, 0x1061b66bbab24275
li x16, 0x920de6a6e60c5fd7
li x17, 0xf1152eecdd6eb468
li x18, 0x923a3f43e237d08a
li x19, 0x2f7050c0d11bbcb5
li x20, 0x3d5bc4ff095fdd7d
li x8, 0x48d42c59cdaab304
fmv.d.x f13, x8
li x8, 0x4143c4060593b0a9
fmv.d.x f14, x8
li x8, 0xbb283b7073e704f1
fmv.d.x f15, x8
li x8, 0xbc0703bc3ea8d411
fmv.d.x f16, x8
li x8, 0x6faef654544cd6e2
fmv.d.x f17, x8
li x8, 0x69e813472b4a6032
fmv.d.x f18, x8
li x8, 0x9cd72d87f505f928
fmv.d.x f19, x8
li x8, 0x7bfaec3cdb61228f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4dc03470ef28f07b
sd x10, 0(x9)
li x10, 0xf27a96d4f961a0a5
sd x10, 8(x9)
li x10, 0xf0f4f665ba7a6ff7
sd x10, 16(x9)
li x10, 0x2575de705fda6d6f
sd x10, 24(x9)
li x10, 0x63605b6b23b2fdff
sd x10, 32(x9)
li x10, 0x657b148d5ab8e96a
sd x10, 40(x9)
li x10, 0x87bf68d38c5266d7
sd x10, 48(x9)
li x10, 0x35adc8e266dbbfdf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x14, x18, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x18, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rtz
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rdn
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, 414
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 8
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 31
li x10, 2415919041
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x18, (x10)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 21
fleq.d x18, f20, f17
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x17
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919060
li x17, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x20, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x8)
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x13, (x10)
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 16(x9)
csrrs x18, fflags, x0
li x18, 2236902614461424386
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrw x19, cycle, x18
li x10, 2415919059
li x19, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
ori x17, x16, 1477
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x20, x15, -823
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -59221153683630072 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8170841817730595290 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 1(x8)
csrrs x20, fflags, x0
c.lui x14, 0xfffff
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x19, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x13, x14, (x10)
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f16, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x18, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x19, f20, f17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x20, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x19, (x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f13, f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x14, x15, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x15, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 0(x9)
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 31
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x13, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 33
fence.i
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 3(x10)
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x19, x13, (x11)
fmaxm.d f13, f17, f18
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x17, x18, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x14, x13
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 1(x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x16, f20, f18
csrrs x15, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x18, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
bext x20, x17, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -527
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x14
c.ebreak
fsgnj.d f13, f14, f14
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x15, x14, x18
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 12(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x20, x15, x16
fleq.d x17, f17, f20
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x19, x18, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 43
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x13
c.ebreak
li x9, 2415919034
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x14, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x14
li x12, 2415919045
li x20, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x16, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x19, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x15, x19
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 6(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x14, x17, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
bexti x14, x13, 62
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x20, x13, 45
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, 1891
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1694884230962646442 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x19, x15, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x15, (x10)
fli.d f17, 0x1.0p-3
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x17
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x19
fleq.s x16, f14, f18
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x13, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x14, (x11)
c.nop
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x19, x13, 60
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, 18
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add x13, x16, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rmm
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x18, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2640880882 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 16(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f20, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 6(x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 1(x8)
fmaxm.s f15, f15, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x14, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x17, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x14, x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x15, x16, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, dyn
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x18, x15, (x12)
csrrsi x19, dscratch1, 18
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 4(sp)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 5(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x14, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 14(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f16, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x13, x15, x14
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x14
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 13(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.li x15, 9
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x15, x16, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x16, x19, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x19, x17, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x20, x18, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x16, fflags, x0
li x10, 2415919054
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x15, (x10)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x15, x17, -1063
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x19, x16
li x9, 2415919033
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x17, (x9)
c.lui x19, 0xfffe8
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x14
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 7(x8)
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x14, x20, -1513
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x20, (x8)
fminm.d f14, f15, f13
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x17, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 6(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x16, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3322495439 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 690166491 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x13, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x16, x15, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x19, x16, x15
fmaxm.s f15, f20, f20
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rdn
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 4(x8)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f19, f18, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x19
li x12, 2415919046
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x15, (x12)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 12(x10)
fli.d f13, 0.25
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x20, x17
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f13, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4944863916308654256 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x14, x14, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 49
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x20, 117
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x13, x15, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1552034305 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 0(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x14, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f17, f17, f18, f18, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4365659141389915043 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4336450567517116244 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x16, f19, f16
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rmm
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 6(x8)
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bext x19, x19, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x17, x17, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x18
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 11(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x17, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 31
li x9, 2415919041
li x13, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x19, (x9)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 16(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x20
fmsub.s f13, f14, f13, f13, dyn
csrrs x13, fflags, x0
fsgnjx.d f19, f19, f19
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bext x13, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 54
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x17
fence.tso
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 7(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x20, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x20, x13, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence r, irw
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 30
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x14, -995
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fli.d f19, -1.0
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x14, (x12)
fltq.s x20, f15, f16
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x16, x13, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x13, 21
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 60
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x15, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x19, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x20, x20, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
c.ebreak
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
fli.s f14, 0x1.0p-7
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x17, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x16, x17, 613
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x14, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x20, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 12(x9)
fmaxm.s f20, f19, f20
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x14, x17, -216
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x14, x14, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x20, x14, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 54
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x14, x18
fmin.s f17, f19, f19
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addw x19, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rdn
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x18, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
or x17, x16, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x20, 609
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x17, 38
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f17, f19, f19
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x17
fence iorw, irw
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f20, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x20, -368
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 12(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x17, x19, x16
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 5(x8)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x13, (x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x17, x16, 31
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x19, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fleq.d x20, f13, f18
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bext x14, x14, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x15, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x20, -777
fmadd.s f19, f18, f17, f17, dyn
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x16
fsub.s f16, f20, f20, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x14, 6
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x18, x13, 38
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 9(x12)
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
fence.i
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 1(x10)
csrrs x14, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 2(x9)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 5(x10)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x14, (x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -11
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x20, x18, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x15, x15, -1569
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmaxm.s f20, f18, f13
csrrs x14, fflags, x0
fminm.d f20, f14, f18
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 8(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 25
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 4(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
fence o, w
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f15, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bexti x17, x16, 23
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x20, 50
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x13, x16, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x10, 2415919039
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x20, x17, (x10)
c.ebreak
fleq.d x17, f16, f16
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fleq.s x19, f17, f13
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x16, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -1362
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x18
fle.d x20, f19, f19
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rmm
csrrs x13, fflags, x0
fmsub.s f14, f17, f17, f13, rmm
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
addi x18, x13, 852
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x14, (x9)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 12(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rtz
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x15, x20, (x12)
fence.i
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 7(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3714229267 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 47
li x18, 1 # SDModel boundary_value: integer boundary operand
zext.h x15, x18
c.lui x19, 0xffffe
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x13, 1589
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rtz
csrrs x18, fflags, x0
li x15, 2608568927734335265
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch1, x15
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x13
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2541365948 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4151353180 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x15, x15, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x17
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f14, f14, f18
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 7
fltq.s x18, f18, f19
csrrs x14, fflags, x0
fmaxm.d f15, f14, f13
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x18, 59
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x20, x20, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 14(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f19, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919037
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x13, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x15, 21
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, 13
c.nop
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x13
li x10, 2415919050
li x17, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919068
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x18, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x14, 1
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x20, 1155
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x17, x15, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x11)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 25
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x13, (x8)
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x15, x20, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 0(x8)
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x18, x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x19, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x18, x15, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x20, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
c.ebreak
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x18, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 5244327442904373020 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x13, x17, (x11)
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 10(x11)
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f15, f19, f20, f20, dyn
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x17, x19, -1745
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x13, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x17
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x16
fmaxm.d f16, f20, f18
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x19, -1684
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x14, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 4(x10)
fleq.d x16, f14, f18
csrrs x18, fflags, x0
fence.i
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x18, x14
li x11, 2415919036
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x14, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
bseti x16, x14, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x14, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x19, (x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
min x18, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
fmul.s f20, f18, f18, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
and x17, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x19, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x13, x15, 23
fltq.s x16, f17, f14
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x13, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x19, -984
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x20, x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x14, 52
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 14(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x13, 261
li x14, -1 # SDModel boundary_value: integer boundary operand
min x16, x14, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x16, f19, f15
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x17, x19, (x11)
li x10, 2415919037
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16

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