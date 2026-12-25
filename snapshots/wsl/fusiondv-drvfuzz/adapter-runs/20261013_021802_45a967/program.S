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
li x13, 0xea3f3cff0794f8c
li x14, 0xa35095a36d3b9a9
li x15, 0x12a9e7a74e18a0f9
li x16, 0x85535c3ce70e7f16
li x17, 0xcc70c5ffebcfe917
li x18, 0xe05be1bc0a2d5080
li x19, 0x3c84e6cb9cabc6b5
li x20, 0x9b4f227d434c580a
li x8, 0xd6e20508739ebb7f
fmv.d.x f13, x8
li x8, 0xa19fa01437a380c9
fmv.d.x f14, x8
li x8, 0x95d26c76a056f9a2
fmv.d.x f15, x8
li x8, 0xdbe23ac4165a5749
fmv.d.x f16, x8
li x8, 0x40a606d0e7007d3d
fmv.d.x f17, x8
li x8, 0xf03d5a6c04d68a88
fmv.d.x f18, x8
li x8, 0xab1366f2845017ad
fmv.d.x f19, x8
li x8, 0xb6026242edf91867
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa6092aa5927bc72e
sd x10, 0(x9)
li x10, 0xac662e2e778ee6ff
sd x10, 8(x9)
li x10, 0x1dd6f60960e9b57b
sd x10, 16(x9)
li x10, 0xfec228edc8a7ba54
sd x10, 24(x9)
li x10, 0xe97885890ea8fcef
sd x10, 32(x9)
li x10, 0x3c7bff2d59983689
sd x10, 40(x9)
li x10, 0xa97c74810a86284
sd x10, 48(x9)
li x10, 0x60f0e530961c9e0f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 31
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 6(x11)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x14, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x13, (x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x15, x15
li x12, 2415919042
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x14, (x12)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 3(x8)
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x13, 56
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 274498981 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1211434388 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x18
fltq.d x15, f18, f19
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x20, 20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 0(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x13, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x13, x18, (x11)
fltq.s x17, f14, f14
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 842
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x17, 0x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rmm
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x20, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
c.nop
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 10(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 63
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x14, (x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 8(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x13, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x19, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x14, x18, 33
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x18, x18
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x19
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 1(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
fleq.s x19, f20, f20
csrrs x14, fflags, x0
fmaxm.s f19, f13, f20
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x18, (x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence i, rw
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 13(x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x16, x16, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x18, -1924
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f13, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x16
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 9(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -15
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 14(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x13
c.lui x16, 0x16
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 8(x10)
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 14(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x16, 4
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x20, -19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x17, 41
fmsub.d f16, f17, f17, f15, dyn
csrrs x19, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 12(x10)
fleq.s x17, f19, f13
csrrs x14, fflags, x0
fli.d f15, 1.75
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x18, x19
fsgnj.d f18, f20, f20
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x15
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 5(x12)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f13, f15, f20
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fle.d x14, f18, f18
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x18, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 3(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x19, 39
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 14(x8)
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srai x13, x20, 25
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 1(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x15, x13, 645
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 10(x11)
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x15, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x19, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x15, (x8)
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x14, x20
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x15
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x17
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 6(x12)
fle.s x19, f19, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 51
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f17, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 3(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x13, 44
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x19, x17, 48
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x15, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x19
li x12, 2415919039
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f15, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919064
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x13, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x14, x15, 45
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 21
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x17, (x8)
li x8, 2415919061
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x20, (x8)
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 6(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fminm.d f15, f19, f20
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x13, x13, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x14, (x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
and x19, x19, x15
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 10(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x16, x20, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 15(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x20, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x19, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x14, (x10)
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 263
fence.tso
fmaxm.s f15, f17, f13
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
minu x14, x18, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 49
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x14, x20
fltq.s x20, f15, f16
csrrs x17, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 4
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x20, x17
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 105
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, fcsr, x18
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x14, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x13, x14, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 8(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x16, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -1362
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f20, f15, f15, rdn
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, 28
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x20, 28
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 12(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x20, 689
li x8, 2415919057
li x19, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x13, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
binv x15, x18, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x19
li x10, 2415919049
li x16, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x15, (x10)
li x11, 2415919058
li x13, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x13, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, 14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binv x18, x18, x15
fli.d f13, min
csrrs x18, fflags, x0
fleq.s x13, f19, f13
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x18, x19
li x19, -9223372036854775807
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, mcause, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
fleq.s x18, f17, f19
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x14, x13, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 46
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x16, x19, -1508
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x18, f15, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 10(x8)
csrrs x16, fflags, x0
fence r, irw
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x15, x17, (x8)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 3(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x18, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x17, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x20, 186
fsub.d f17, f17, f17, rne
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, 8
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x18, x15
fltq.s x20, f20, f14
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f20, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x20, -17
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x17, x15, 23
li x17, 0 # SDModel boundary_value: integer boundary operand
or x19, x17, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x16
fleq.s x18, f16, f18
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x14
fence.i
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 7(x8)
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
fli.d f17, 0.5
csrrs x14, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 7(x11)
fence.i
fmaxm.d f14, f18, f17
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x18, x14
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x17, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, dyn
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x20, (x11)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1470369897 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3263790897 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8238454129495618648 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x20, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f13, f19, f15
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fence io, io
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x14, -1529
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x14
fmaxm.s f18, f18, f15
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 4(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x14, x20, (x10)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, dyn
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x18, x17, 50
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 9(x9)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f13, f16, f16
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 9(x12)
csrrs x19, fflags, x0
fence.i
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x17, x17, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x15, (x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 31
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 30
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x17
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 5(x10)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x18
li x12, 2415919056
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x19, (x12)
fltq.d x18, f15, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 33
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4580279052763756521 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x19, x20, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x15
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 15(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 8(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 43
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 14(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x18, f18, f14
csrrs x20, fflags, x0
li x11, 2415919065
li x20, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x18, (x11)
fmaxm.s f18, f18, f18
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x14, f15, f14
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
and x13, x13, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x18, 60
fsub.s f13, f18, f18, rtz
csrrs x17, fflags, x0
fltq.s x14, f13, f14
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srli x13, x17, 39
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -6
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x18, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3438793838 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x17, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x15, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 58
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x17, x18, (x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
fnmadd.d f20, f20, f20, f16, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 40
csrrci x14, time, 29
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x13, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x19, x16, 7
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 53
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x14
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 32
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 2(x9)
fsgnjn.s f14, f16, f16
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x19, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x20, x17, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
fmaxm.d f18, f13, f19
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x19, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x14, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 19
li x11, 2415919068
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x13, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x17, x20
fmin.s f18, f18, f18
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 25
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x19, 4
li x10, 2415919069
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x15, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, 1
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x19
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 6(x10)
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x20, x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, -1165
li x17, 1 # SDModel boundary_value: integer boundary operand
bext x19, x17, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x16
li x12, 2415919068
li x18, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x14, (x12)
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 2
li x9, 2415919035
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 52
fleq.d x16, f15, f18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f13, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2512377436184009817 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
and x15, x19, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x16, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x18, 78
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 5(x8)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 16(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 0(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -25
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 16(x8)
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x19, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 38
c.li x19, -11
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x13
fmadd.s f17, f18, f13, f13, rup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x15, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 4(x12)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 3(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f14, f19, f13, f13, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x19, x17, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, rdn
csrrs x15, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 6(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x20, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x19, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x17, -1136
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x16, (x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, dyn
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f16, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fli.s f16, 0x1.0p-15
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x18
fltq.d x18, f20, f15
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
or x20, x20, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x14, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x20, -41
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rne
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
sll x20, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x14, x18, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x20, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x20, 1869
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x14, 29
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, -19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x14, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x15, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
srl x18, x15, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x17, x18
fnmadd.d f17, f17, f17, f13, dyn
csrrs x19, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 14(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x13, x20
fmaxm.s f18, f19, f16
csrrs x13, fflags, x0
fli.s f16, 128.0
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x13, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x16, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
addw x14, x17, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fence.tso
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x19, x17
fminm.d f15, f18, f16
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x16, 48
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x18, x17
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x16, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x16
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x12)
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 801046500942035576 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 7736587004266339283 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x18, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x20, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x13
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 14(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x16, x20, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x18, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 12
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 0(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f17, f20, f20, f13, dyn
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 21
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7784242700543791898 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 6941000775021596788 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 9
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x14, x14, x17
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.nop
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x18, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
li x18, -6308399404493918696
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, dpc, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4372832510039066180 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x16, x18
fmaxm.d f18, f16, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x17, x20, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rtz
csrrs x14, fflags, x0
fmadd.d f16, f19, f13, f13, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence rw, rw
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0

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