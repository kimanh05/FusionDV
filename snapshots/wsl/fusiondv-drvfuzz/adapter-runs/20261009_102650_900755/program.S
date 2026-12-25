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
li x13, 0xa20d57603890b245
li x14, 0x273a6084eb431ed3
li x15, 0xfc48391534ce3cfb
li x16, 0x430d3e1160b3f496
li x17, 0x7cb10ebe1f33ea5f
li x18, 0x340406b05c228249
li x19, 0x8d943c4b88645b1d
li x20, 0x1e8fb3f1c994db6f
li x8, 0xe0b40184de5e049e
fmv.d.x f13, x8
li x8, 0xb59218bca9a1a9e0
fmv.d.x f14, x8
li x8, 0x8dd8f24732bff299
fmv.d.x f15, x8
li x8, 0x8bcc85103363c96a
fmv.d.x f16, x8
li x8, 0x8055a0fe921f2dbe
fmv.d.x f17, x8
li x8, 0xf830b43c5928afb9
fmv.d.x f18, x8
li x8, 0x46b7d0cab8be6984
fmv.d.x f19, x8
li x8, 0xa6b5467d9917c70
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x24b38dd0100054b3
sd x10, 0(x9)
li x10, 0xd07aa68af85f04d7
sd x10, 8(x9)
li x10, 0x44f2ce7413ad70ff
sd x10, 16(x9)
li x10, 0xd13344bad6631999
sd x10, 24(x9)
li x10, 0x17ae411e30708d41
sd x10, 32(x9)
li x10, 0xac99ca8d614a630f
sd x10, 40(x9)
li x10, 0x960e79d6ef00104c
sd x10, 48(x9)
li x10, 0x525e8140b131c6e2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 12(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x19, 35
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x13, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 39
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x16, -135
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 37
c.nop
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -15
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x18, 883
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
add.uw x14, x16, x17
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x18, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x17, f13, f20
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x14, x18, -528
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x19, x13, (x10)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 9(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x17, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 9(x9)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 12(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x13, (x8)
c.ebreak
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 15(x10)
fltq.d x15, f14, f14
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 0(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
max x15, x16, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x20, x20, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 6(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x13, 0
fmin.s f13, f18, f18
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x14, x14, -1819
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x19, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x15, x13, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x16, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f13, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x19, x16, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, -969
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x15, x18, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f18, f16, f20
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 57
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add.uw x17, x20, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x16, x13, (x8)
fadd.s f15, f15, f15, rne
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
fsgnj.d f13, f13, f13
csrrs x13, fflags, x0
c.nop
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rne
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 0(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 10
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 6(x9)
fminm.s f19, f14, f13
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x16, x20
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 5(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 10(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 57
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x19, x14, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x15, -916
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x18, x15, 334
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x16, 969
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f14, f17, f17
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x19, x16, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x14, x19
fmaxm.d f15, f17, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 6(x8)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rmm
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x20, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x16, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 38
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x18, (x8)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 11(x12)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
fnmsub.d f14, f17, f16, f16, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x13, x16, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x13, x14, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4018573468 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 637428163 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 2(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x14, x15, (x8)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 14(x11)
fli.d f16, 0.75
csrrs x14, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x17, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 8(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x16, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x14, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f15, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x15, x16, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x17, x15, 55
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x13, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 9(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, -12
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x19, x16
c.lui x19, 0xb
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x14
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fminm.d f17, f18, f17
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
min x13, x15, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x17, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x15, f18, f18
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x16, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x16, 2035
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x15, x14, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f18, f13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x13, x18, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, 1449
csrrwi x13, mtval2, 12
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, 22
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x20, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f16, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x18, x17, -217
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, -5
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x14, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 0(x12)
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x19, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x14, x20, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, rup
csrrs x16, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 5(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
add x19, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rmm
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x20, (x10)
csrrci x19, mtval2, 2
li x14, 8784021699047105176
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, dpc, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x19, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x15, x14, x15
fltq.d x19, f16, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -6
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x18, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x16, x20, 1184
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x13, x18, 1386
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x20, x20
fmaxm.d f16, f15, f20
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x17, x16, x15
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 12(x8)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 9(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, -1
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x15, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x18, x19, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x17, 18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x15, 2009
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x20
csrrs x17, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 11(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x20, x18, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
sub x18, x13, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 34
csrrsi x13, mscratch, 4
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binv x18, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 0(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 2
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x19, x17, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x14, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 41
fmaxm.s f15, f19, f20
csrrs x16, fflags, x0
fltq.s x20, f19, f20
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 2
fleq.d x13, f14, f18
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 36
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f18, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -27
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x14
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 12(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x16, x16, x17
fmaxm.d f14, f13, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7680060119237179520 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8070647866580521623 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x18, x19, (x11)
li x11, 2415919059
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x13, (x11)
fsub.d f13, f14, f14, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1633942200441025376 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -8977263984343928630 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 149
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrs x20, fcsr, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x19, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x12, 2415919045
li x17, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x13, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x16, x20
li x8, 2415919046
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x14, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
minu x13, x14, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
srl x15, x15, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x13, x16, 39
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x18, x13, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
fminm.d f20, f17, f15
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x20, 1544
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x13, x20, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x18, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 3(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 7(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f19, f13, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x20, 535
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x14, x17, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 7
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x14, x14, x13
fence.i
fleq.s x19, f15, f14
csrrs x14, fflags, x0
fence.i
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x16, x19, 638
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x16, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1763715224 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 774317556 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x14, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x14, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x16, (x11)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 12(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x14, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 10
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 39
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x17, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
ctz x14, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x17, x15, x18
fence.tso
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 0(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x17, x13
fli.d f14, 0x1.0p-4
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 7(x11)
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x14
li x12, 2415919058
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x19, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x17, 1261
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 7(x12)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x17, x13
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 1(x12)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x20, 1831
li x15, -1 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
fence.i
fmadd.s f18, f17, f17, f17, rmm
csrrs x18, fflags, x0
fltq.s x19, f15, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x13, 32
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x15, 27
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x15, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x19, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 5(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x17, 729
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x14, x13, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x15, x13, (x9)
fli.s f16, 1.75
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f17, f18, f18, f13, dyn
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x20, x19, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, dyn
csrrs x15, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 11(x10)
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x16
fmaxm.s f14, f13, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x18, x14
li x9, 2415919068
li x14, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x15, (x9)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x15, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, dyn
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x20
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 9(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x17, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x14, x18
csrrci x20, dcsr, 31
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
csrrci x16, dcsr, 7
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 15(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x17, -1407
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
fle.s x19, f18, f18
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x19, x15, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 30
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x17, x14, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x15, 135
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 0(x12)
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x13, x20
li x8, 2415919044
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x14, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 23
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, dyn
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x14, 59
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x18, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x10)
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x14, x14, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f13, f14, f14
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x15
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 2415919061
li x20, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x20, (x8)
c.li x17, 14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x14, x19, -1723
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binv x20, x20, x19
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 1(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x14
li x8, 2415919053
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x19, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x19, x18, 5
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x14, (x12)
li x12, 2415919044
li x18, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2122897264 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x15, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 5(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f13, f13, f13
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x18, -1446
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x20
fnmadd.s f16, f16, f19, f19, rup
csrrs x15, fflags, x0
lui x19, 958464
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x14, x17, 54
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x13, 1816
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 2(x9)
li x8, 2415919041
li x14, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x18, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 8(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
or x19, x20, x15
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 13(x11)
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x16, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 49
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x18
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x13, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x20
li x9, 2415919051
li x20, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x13, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x20, x17, (x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x17, -1613
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x17, x15, x15
fleq.s x19, f18, f15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f16, 0.25
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 9
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 4(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x17, x14, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x18, x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x18, x16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
c.nop
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 26
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x13, x13, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 6(x12)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x17, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, rtz
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x20, x19, x16
c.lui x13, 0xb
fli.d f19, 0.3125
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rne
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 5
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x18, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x16, f13, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 1(x12)
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, 1327
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x12)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 30
fmaxm.d f18, f15, f20
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x14, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x15, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
c.ebreak
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 27
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 2(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919069
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x14, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x17, (x11)
fminm.d f14, f20, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x13, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x20, 43
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x19, x17
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x14, x13
li x12, 2415919041
li x13, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x15, (x12)
fence.i
csrrsi x17, dcsr, 31
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, -1679
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x15, 1239
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, dyn
csrrs x20, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x12)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x18, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x15, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 29
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x14, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 16
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x16, x15, -1236
fence.tso
li x13, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x15, (x9)
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x17, x13, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x14, -930
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x16, x19
li x10, 2415919057
li x17, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x16, (x10)
fminm.d f17, f15, f13
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x15, 1769
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x15, x14, 137
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x17
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rdn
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