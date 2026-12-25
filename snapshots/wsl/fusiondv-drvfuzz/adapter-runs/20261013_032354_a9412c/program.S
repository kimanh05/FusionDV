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
li x13, 0x355ee0a61ce2b84a
li x14, 0xa71a14e54ae309fb
li x15, 0x8e0cfbed71630024
li x16, 0x11f8878a3011534d
li x17, 0xeb5044d08551f6ab
li x18, 0x85a6fb29acd01b2a
li x19, 0xc89f9a741c5fcef7
li x20, 0x6243563584b18a21
li x8, 0x88a9be2325555359
fmv.d.x f13, x8
li x8, 0x60a7e88ff98237de
fmv.d.x f14, x8
li x8, 0x7ee63eea81caf70
fmv.d.x f15, x8
li x8, 0x689f0ad875bbb1d8
fmv.d.x f16, x8
li x8, 0x655037f4304af638
fmv.d.x f17, x8
li x8, 0x2521280d7b2bcedd
fmv.d.x f18, x8
li x8, 0xc1581988612e403d
fmv.d.x f19, x8
li x8, 0x264526d22d2ea23b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf430b59c4a173a34
sd x10, 0(x9)
li x10, 0xfe6f2f4917aaf04f
sd x10, 8(x9)
li x10, 0x3eb9e43c729d144d
sd x10, 16(x9)
li x10, 0x724297d018d80162
sd x10, 24(x9)
li x10, 0xe011aeafc3ef0d46
sd x10, 32(x9)
li x10, 0x874f0fe5396d759a
sd x10, 40(x9)
li x10, 0xe67e7477787f633d
sd x10, 48(x9)
li x10, 0x3e5db1aaefb036de
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x15, 40
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 53
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 14(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x17
fminm.s f13, f20, f20
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x15, x15, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 3(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, 9
li x19, -9223372036854775794
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x13, mcause, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x13, x16, 104
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x15
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 2(x8)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 11(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x9)
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x19, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x15, x14, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x13, 1179
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x14, x17, (x12)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 2(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x13, f14, f14
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 11(x10)
fmaxm.d f18, f20, f16
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
fnmsub.d f20, f16, f16, f18, rmm
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
fmaxm.d f19, f16, f18
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x18, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x14, 42
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x16, x20, x15
li x9, 2415919062
li x15, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x19, (x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x15, x16, (x9)
fltq.d x18, f15, f18
csrrs x13, fflags, x0
fence rw, iow
li x13, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 59
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x20, x16, 7
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x20, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 6(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
max x13, x17, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f16, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x15, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x16, fflags, x0
fltq.d x17, f20, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f16, f18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f15, f15, f18
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x18, x18, -1309
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x14, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 8(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 16(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x13
fltq.d x19, f14, f17
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x20
lui x13, 319488
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x20, x19, (x10)
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x18, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 4
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x19, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
slli.uw x19, x17, 25
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 24
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, dyn
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 24
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x20, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f13, f18, f15
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 7(x8)
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x19, (x12)
li x11, 2415919049
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x16, (x11)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 14(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 8
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 1(x8)
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 1
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x19, x16, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 0(x10)
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 1(x8)
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x17, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8652189313503737424 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1613427761394918818 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3874466868207070323 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 15(x10)
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x16
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x20
fmsub.s f15, f15, f15, f18, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x14, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x13, 79
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x19
fmaxm.s f18, f13, f15
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 1(x9)
fence.i
fli.s f15, 65536.0
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rmm
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x13, (x12)
fli.d f14, 256.0
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x20, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x17, x14
fleq.s x14, f13, f15
csrrs x17, fflags, x0
fltq.s x13, f20, f17
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x17, fflags, x0
fence irw, orw
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x16, x17, x16
fadd.s f18, f13, f13, rup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f18, f13, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x14, x19, (x11)
fence.tso
li x10, 2415919069
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x16, (x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x15, x19, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x19, x15, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x18, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f14, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 38
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 14(x12)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 7(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x15, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x17, 1355
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 4(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x19, (x9)
fminm.d f14, f13, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919056
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x15, (x11)
fmaxm.d f15, f20, f18
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x16, x14, (x12)
flt.s x14, f19, f19
csrrs x17, fflags, x0
c.nop
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 14(x8)
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x16, x16, 1043
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, rtz
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x13, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x15, x18
li x10, 2415919046
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x13, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rtz
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x18, 302
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x13
fltq.d x18, f14, f13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 54
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x14, x20, (x11)
fleq.s x14, f15, f15
csrrs x17, fflags, x0
fmul.s f16, f18, f18, rup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x17, -275
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 29
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 0(sp)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 3(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x18, x19, 48
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x13, x18, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 7(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
slliw x19, x15, 11
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x18, (x11)
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binv x14, x16, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 9(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x20, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 1
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
fleq.d x16, f14, f18
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, dyn
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x15, x17, (x9)
li x13, -9223372036854775781
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, mcause, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rmm
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x14, x14, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x19, x16, 38
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fli.d f16, 0x1.0p-15
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x16, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 12
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 10(x8)
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x15, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 11(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bset x19, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x14, x17, (x8)
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x17, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
or x17, x17, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 28
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 11(x9)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x13, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x15, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2426380234 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 370463285 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f18, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x13, x18, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
subw x17, x13, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 5
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x17, x19
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 13(x9)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 10(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x20, x16
li x8, 2415919069
li x20, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x18, (x8)
fence.tso
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x15, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x16, x19, 50
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x19, x19, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x16, x14
fmaxm.d f19, f14, f14
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x19, x17
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 14(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x15, x13, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, rne
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x18, 47
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x13
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x16, f17, f18
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
subw x20, x19, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 0(x8)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 16(x11)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 5(x12)
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 32
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x13, x16, x17
fence.i
fleq.s x18, f17, f17
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
minu x13, x13, x19
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f15, f13, f13, dyn
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x16, x17, -600
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x17, x20, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x20, 1526
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x14
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
fli.s f18, 0.875
csrrs x16, fflags, x0
fsgnjx.s f20, f13, f13
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 4
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 7(x11)
c.ebreak
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x16, x15
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 6(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 13
li x11, 2415919059
li x19, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x15, (x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x13
fmaxm.d f20, f15, f15
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x18, 16
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x16
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
max x19, x15, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x18, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x20, x18
csrrsi x17, frm, 10
li x18, 0 # SDModel boundary_value: integer boundary operand
clzw x17, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 26
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x15, 723
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x15, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x15, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, dyn
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x13, fflags, x0
fmul.d f18, f17, f17, rup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x18, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
slt x13, x13, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x8)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 21
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, dyn
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x15, x13, (x8)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 8(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x17, x20, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x20, x16, x19
fltq.d x20, f14, f18
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 0(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x16, 1
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x19, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x18, (x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, rtz
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x17, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x14, x17, 24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x17, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x14, x19
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 16(x8)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x20, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x19, x16, (x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rmm
csrrs x19, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 13(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x16, x14, 39
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f14, f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3740444350 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3249028102 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 26
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 23
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f17, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f14, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmadd.d f19, f19, f14, f14, dyn
csrrs x14, fflags, x0
fmaxm.d f15, f16, f15
csrrs x14, fflags, x0
fli.s f16, min
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x16, x16, (x10)
fle.s x18, f17, f17
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x15, x15, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 26
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x15, -1398
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 0(x10)
csrrci x15, dscratch0, 28
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x20, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x17, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 34
fli.s f14, 1.75
csrrs x15, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 13(x8)
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x20, x17, (x12)
fmadd.d f14, f14, f14, f14, rtz
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f13, f16, f15, f15, rne
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 2(x10)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x20, x14
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f19, f15, f15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919068
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x13, (x12)
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x18, x18
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 2(x12)
fmul.s f14, f20, f20, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f13, f16, f20
csrrs x19, fflags, x0
li x8, 2415919063
li x19, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x17, (x8)
li x10, 2415919050
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x15, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x14, x15, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 4(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 32
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x20
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 9(x8)
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
cpopw x16, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x13
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 9(x9)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, -20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x12)
c.lui x16, 0xffffe
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x14, fflags, x0
fltq.d x19, f13, f13
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x16, dyn
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x19, 37
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x20, 0xfffed
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
min x18, x20, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8249274164586524636 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -913211497150000337 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x15, x14, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 6(x9)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x15, x13
fnmadd.s f13, f16, f16, f15, rup
csrrs x13, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 1(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 4(x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x13, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.d f18, f16, f16
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x15
li x19, -9223372036854775781
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, mcause, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rmm
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x13, x18, 58
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1493308454 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x18, x16, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x19, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
or x15, x14, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x14, -1670
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x17, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
fmaxm.d f19, f18, f16
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x16, x13, 55
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 6(x12)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x13, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x16, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x19, x17, 26
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x14, x18, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919067
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x17, (x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x16, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x16, 1420
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fltq.s x14, f13, f18
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f19, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 49
csrrsi x13, dscratch1, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f20, 16.0
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, -372
fence.i
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 11(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x13, fflags, x0
li x9, 2415919040
li x16, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x13, (x9)
fence.tso
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x13, 2
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3072253884 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x16
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 3(x12)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x12)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 2(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x14, x19, (x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x15, x18, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f15, f20, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x14, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x13, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0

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