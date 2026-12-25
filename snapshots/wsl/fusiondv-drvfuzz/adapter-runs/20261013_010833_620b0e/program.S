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
li x13, 0xfb5fb54f87003b7e
li x14, 0x9e929bb69cdbfb5f
li x15, 0x7c2cafd654541831
li x16, 0x93443c8054b45bbb
li x17, 0xe09f3c79cacd4667
li x18, 0x8dd8bdaef43bd37c
li x19, 0x54d91483bdeb5f68
li x20, 0x9eddc197fcf48a79
li x8, 0x680cf0fc0f6ebe2c
fmv.d.x f13, x8
li x8, 0xa3164e99b0264fe9
fmv.d.x f14, x8
li x8, 0xf822f0caf742d96d
fmv.d.x f15, x8
li x8, 0xe88f51066e7cd8e7
fmv.d.x f16, x8
li x8, 0x6ceb41c6ddc389fb
fmv.d.x f17, x8
li x8, 0x59a555b4e43c1862
fmv.d.x f18, x8
li x8, 0xecd4ae28a8fe14c
fmv.d.x f19, x8
li x8, 0xd6a716aa86d191cd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaec149515456722b
sd x10, 0(x9)
li x10, 0x8482f11b9bdbb480
sd x10, 8(x9)
li x10, 0x72acbfdc8ca4275f
sd x10, 16(x9)
li x10, 0x71d98ca72d57bbea
sd x10, 24(x9)
li x10, 0xe961edfd2f932b4
sd x10, 32(x9)
li x10, 0x48419f728775563
sd x10, 40(x9)
li x10, 0xa6236869c6ea5511
sd x10, 48(x9)
li x10, 0x675eacbfb6d52c0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x20, 50
li x14, -1 # SDModel boundary_value: integer boundary operand
cpop x17, x14
c.lui x18, 0xffff2
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x17, x16
fli.s f17, 0x1.0p-3
csrrs x18, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, 6
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f16, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x18, x17, x19
fence.i
fle.d x17, f14, f14
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f20, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, 30
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x13, -935
fmaxm.d f15, f20, f13
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x19, (x9)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x18, x20, -284
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 58
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x13, (x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 16(x9)
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x14, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x14
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x15
li x8, 2415919032
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x19, (x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x18, 852
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x18, (x11)
fmaxm.s f20, f20, f20
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x18, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x18, 561152
fminm.d f19, f16, f16
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sll x18, x20, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -8
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rne
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x16, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x13, dyn
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x19, x19, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x20, x20, 9
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 11(x10)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 13(x8)
fmaxm.d f19, f17, f16
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x15, x18, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 31
fmax.d f17, f18, f18
csrrs x15, fflags, x0
c.li x14, -13
csrrci x19, fcsr, 4
li x13, 0 # SDModel boundary_value: integer boundary operand
add x17, x13, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x19, x20
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 10(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x16, 0xfffe9
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x20
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, -788
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -512
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 41
li x16, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x16, 48
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 210917737 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 19
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x16, x15, 15
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 25
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x15, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x20
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x14, f17, f16
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x13, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 15
fminm.s f17, f15, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrsi x15, dcsr, 25
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x18
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x20, x15, (x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 24
fmaxm.d f19, f18, f16
csrrs x16, fflags, x0
li x10, 2415919050
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x13, (x10)
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x15
fmaxm.s f15, f17, f13
csrrs x17, fflags, x0
fmax.d f13, f16, f16
csrrs x19, fflags, x0
fence r, ior
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x13, x20, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x13, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x19, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 37
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x13, x17, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x19, (x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x19, 37
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x13, 6
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x18, x17, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x16
fli.d f14, 1.25
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x14, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 1(x12)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 3(x12)
c.ebreak
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x15, 982
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, dyn
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 3
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x14, x19, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x19, x16
li x20, 540780109756256054
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, instret, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -2023
flt.s x18, f14, f14
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x15, 3
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x16
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 14(x8)
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, -22
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x14
li x9, 2415919063
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x19, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f15, f20, f16
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x16, x14
lui x14, 503808
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x17, x13
fence.tso
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 5(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
li x17, 3748837001767133213
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f18, f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x13, (x10)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x17, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7876656081211671493 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2453338665462022867 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f19, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x15, x16
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 13(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x13, fflags, x0
fnmadd.d f20, f16, f16, f13, rmm
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fminm.d f17, f19, f19
csrrs x13, fflags, x0
li x15, 3851216160468017948
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, rup
csrrs x15, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 3(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, rmm
csrrs x16, fflags, x0
fminm.s f16, f18, f19
csrrs x13, fflags, x0
fence.i
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 5(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x13, (x11)
fmaxm.d f20, f17, f13
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x15, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x17, 63
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 1(x8)
csrrs x16, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919072
li x16, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x19, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x14, (x12)
fence rw, iorw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x13, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x16, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x17
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 10(x9)
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 13(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x14, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f19, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x16, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x18, x19, 1303
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 14
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x13
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x11)
c.ebreak
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 47
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x20, 1056
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
add x15, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x18
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x18, x17, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x15, x20, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 8(x9)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x15
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 13(x11)
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x17
fltq.d x15, f20, f18
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x15, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x15, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x18, f13, f20
csrrs x19, fflags, x0
fmaxm.s f16, f20, f15
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x14, x17, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x13, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x14
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x16
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 1(x10)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 8(x10)
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x13, (x12)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x17, (x9)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x17
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x13, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x13, x19, 55
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
and x19, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f16, f18, f15, f15, rmm
csrrs x20, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x18
fdiv.d f15, f14, f14, rmm
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 6(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x20, f17, f15
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x16, x18, 19
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 7(x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x16, x19, (x12)
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x18, -1170
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x18, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x20, (x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 3
li x13, 1 # SDModel boundary_value: integer boundary operand
addw x13, x13, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x18
fmaxm.d f13, f17, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slli.uw x18, x15, 27
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 1(x11)
fmin.s f13, f19, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x20, x15, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x15, x19, -1345
li x17, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x16, (x10)
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x20, 55
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x17, x16, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x18
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 14(x11)
li x8, 2415919042
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x20, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x15, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
max x14, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f15, 1.5
csrrs x14, fflags, x0
csrrwi x19, fcsr, 18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x18, x18, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x20, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 3(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3065131531 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2000196196 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x17, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 543
li x13, 6547652236495917065
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x16, time, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 6
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 13(x9)
li x12, 2415919056
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x20, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 2009
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 12(x8)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x19, 10
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 6(x8)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x11, 2415919037
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x16, (x11)
li x9, 2415919049
li x18, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x13, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x20, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x20, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x18, -118
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x15, x19, x15
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x16, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -485155883619327178 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -2193297488222941769 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x16, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x13, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x14, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x20, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x13, x19, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x13, 50
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x13, (x12)
li x11, 2415919068
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x15, (x11)
li x9, 2415919056
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x15, (x9)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 15(x9)
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x15, x15, 14
c.li x14, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919055
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x17, (x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x15, x20, 49
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x17, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x17, x14, x18
flt.s x17, f13, f13
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x8)
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x15
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 16(x10)
c.ebreak
fmaxm.d f20, f14, f13
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x15, 1991
li x13, 0 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 1
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x13, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x16, x15, 57
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 30
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x18, x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x19, x19
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x15, -150
fli.d f14, 3.0
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f20, f18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 6
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x18, x13, (x9)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 14(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x18, (x11)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 13(x10)
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, -26
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x12)
fence.tso
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x20, x20, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x18, (x10)
lui x14, 479232
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x15, x18, x17
fleq.d x14, f13, f17
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 31
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 7(x12)
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f17, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f17, f13, f13
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x13, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 47
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, rne
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, rmm
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, dyn
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x17, (x12)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x15, 17
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 10(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x18, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 12(x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x20, x20, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x18, x16, -231
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x16, f20, f19
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 2415919069
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x20, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x17, (x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 11(x11)
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, 23
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x20, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f13, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x19, x20
fltq.d x19, f19, f13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x18, x17, -1626
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addi x16, x15, -226
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x13, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
c.ebreak
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x17
fence.i
c.nop
fence iow, iow
c.li x14, -30
fmaxm.s f17, f18, f15
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 25
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x20, -412
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x16, -1288
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x19, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x18, x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x18, f15, f15
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x20, 41
lui x19, 249856
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x18, x17, 1028
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 40
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x13, x13, 331
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 14(x11)
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 10(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x15, x17, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x19, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x18
fence rw, i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f20, f18, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f17, f18, f18
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x18, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 37
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x15, x17, x15
fence iow, iow
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 8(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 14(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 1(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 1
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x15, x17, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x13, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x18, x18, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x15, 402
fleq.d x20, f14, f14
csrrs x13, fflags, x0
fmaxm.d f14, f13, f19
csrrs x14, fflags, x0
feq.s x18, f16, f16
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 45
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x17, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 8(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 6(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -8
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0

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