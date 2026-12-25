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
li x13, 0xb1c7f92be678204d
li x14, 0x8ffe19677c577303
li x15, 0x875554b76ebbd914
li x16, 0xcaf27635befde36f
li x17, 0x9a719701f46dfbf1
li x18, 0x1a714a4648736658
li x19, 0x7f03738ae5b2d410
li x20, 0x3bd17c6b7455124a
li x8, 0xd34ce4c75884b943
fmv.d.x f13, x8
li x8, 0xc18cce37579e50e6
fmv.d.x f14, x8
li x8, 0x299ef8d2694cd1b7
fmv.d.x f15, x8
li x8, 0x19061e99368d613e
fmv.d.x f16, x8
li x8, 0x4d8e931a44433f77
fmv.d.x f17, x8
li x8, 0xc4f0bc81fd9386fc
fmv.d.x f18, x8
li x8, 0xc42cd8eea92d979b
fmv.d.x f19, x8
li x8, 0x5d61807df3f70f1e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb162fe76dc184e65
sd x10, 0(x9)
li x10, 0x75f82df312c3ab1
sd x10, 8(x9)
li x10, 0x1c355bd9ee341ce1
sd x10, 16(x9)
li x10, 0xba811e2066d5cfee
sd x10, 24(x9)
li x10, 0x8c4a551cc05e18f6
sd x10, 32(x9)
li x10, 0xc15013b30adcbc21
sd x10, 40(x9)
li x10, 0x696b75317d4b0c2
sd x10, 48(x9)
li x10, 0x8986f9837fd3f871
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
orc.b x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x16, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x16, 1805
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 738006475 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 497604875 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x13, (x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, 1330
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.d f20, f20, f20, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 1559
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rmm
csrrs x17, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 14(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 42
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 42
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x13, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x16, 1003520
fli.d f15, 0.75
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 58
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x20, x14, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -474
csrrsi x15, time, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x16, x17, 39
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919037
li x13, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x13, (x8)
fminm.d f13, f13, f14
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, -8
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
fmaxm.s f17, f15, f13
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x17, x20, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x17, x14, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x16, 1928
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x13, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x16, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x13, x16, (x10)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 13(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x13, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x17, fflags, x0
fnmsub.d f17, f17, f18, f18, dyn
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x18, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x20, x13, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x18, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x13, x17, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
ctz x15, x14
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 27
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x16
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x14, 156
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 6(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x18, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x14, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x13
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x18, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x18, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 30
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f17, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x14, 1636
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x13
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 3(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x15, x19, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f15, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x14, x17
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 8(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x16
li x9, 2415919072
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x16, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rmm
csrrs x14, fflags, x0
fmsub.d f20, f20, f14, f14, rup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 50
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 7(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x19, 1592
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 0(x12)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.d f20, f13, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x18, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x20, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x14, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x13, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 43
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 15(x12)
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ori x15, x13, 302
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 45
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
or x17, x14, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 21
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x20, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x16, x19, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x14, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x16
li x17, -5640043828100115545
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrc x18, cycle, x17
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 7(x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
binv x14, x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f20, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f15, f16, f13
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, rdn
csrrs x18, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 12(x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x19, 505
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x19, (x10)
fmsub.s f15, f14, f18, f18, rtz
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x16, x17, (x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x16, x15
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 5(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, rne
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
clzw x16, x14
fli.s f14, 0.25
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, dyn
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 3(x8)
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 52
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, -25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x18, x17, (x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -7
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 15(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x14, 1835
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f19, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f16, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x18, x18, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
csrrsi x17, dpc, 29
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x14, -853
li x16, 0 # SDModel boundary_value: integer boundary operand
bext x20, x16, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x15, x16, (x10)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f14, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 10(x10)
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 49
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 2(x9)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 13(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
ctz x17, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -9
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x19, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x19, x17, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 49
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f14, f15, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x17, (x12)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 10(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, rtz
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x13, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x20
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 10(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
add x19, x15, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 2(x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x19
li x20, 2
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x18, frm, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x14, (x8)
li x10, 2415919051
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x17, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f16, f18, f18, dyn
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 53
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x14
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 12(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x17, x19, x16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x16
fli.d f14, 0.5
csrrs x14, fflags, x0
fli.s f19, 0x1.0p-4
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3897247384 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1760641825 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -260
fleq.d x15, f19, f20
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bext x15, x17, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x18, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x13, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x19, (x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x16, x20, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x14, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
xor x13, x20, x16
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x15, x13
fence.tso
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x15, x14, 32
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x14, x16, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x19, -43
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x17, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, -16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
add x16, x20, x16
fminm.s f14, f17, f17
csrrs x20, fflags, x0
fence.i
fli.d f14, 0.5
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 8(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x20, x15
fli.s f17, 2.5
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x13, 1
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x18, -1139
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fence o, or
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x13, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x20, x18
csrrsi x20, instret, 11
fli.s f13, 65536.0
csrrs x16, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 12(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x20, x19, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x16
fminm.s f18, f13, f20
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x13, x13, x16
fence.i
c.lui x13, 0xfffe4
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x15, x20, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 4
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x17
c.lui x13, 0x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x19, x17, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x16, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 11(x10)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 15(x8)
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x14, x13, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x19, x19, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 9
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032
li x13, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x19, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x13, x19, -1710
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 2
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 12(x12)
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
ori x18, x20, -62
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 2(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x15, x14
c.li x18, -22
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 2
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 10(x9)
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x16, x17, 26
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x19, (x12)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 15(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 6(x11)
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 10(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x14, x18, 57
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x13, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 27
li x18, 1 # SDModel boundary_value: integer boundary operand
add x20, x18, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -25
fltq.s x13, f14, f17
csrrs x15, fflags, x0
fminm.s f16, f15, f16
csrrs x15, fflags, x0
c.lui x14, 0xfffe8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, rtz
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x16
fence.i
c.nop
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4281647290 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x14, instret, 5
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x16, (x11)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 4(x10)
csrrs x18, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x15, 1
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -30
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x19, (x11)
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 3(x10)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x18, x18, x18
fminm.d f13, f15, f16
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
lui x13, 774144
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 13(x11)
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x19, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, dyn
csrrs x19, fflags, x0
fminm.d f14, f16, f20
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x17
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x20, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x16, -3103284161130062307
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch0, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fence irw, r
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x16, (x11)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 7(x8)
fmaxm.s f16, f18, f19
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x13, x14, (x10)
fli.d f19, 16.0
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x17
fleq.s x18, f19, f15
csrrs x18, fflags, x0
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 2(x11)
fmaxm.d f20, f14, f14
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, dyn
csrrs x17, fflags, x0
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x17, 373
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x17, x18, -2042
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x17, x18
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x14
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x14, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x18, (x8)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, -8
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 0(x9)
fmaxm.s f17, f18, f17
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 44
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x19, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f19, f15, f14
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x15, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x14, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, rdn
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x15, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -356
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x15, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, dyn
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x20, 444
fnmadd.s f15, f13, f13, f18, rdn
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x16, x20
fnmadd.d f13, f14, f14, f16, rne
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 16
li x20, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x13, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x13, x14
fmsub.s f16, f13, f20, f20, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 2(x8)
csrrs x13, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 14(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x13, f18, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x18, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f15, f13, f13
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x20, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x18, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x17, x18, x20
fsgnjn.d f14, f14, f14
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, 1433
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x15, x16
li x9, 2415919071
li x19, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x13, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x13, x14, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x20, x14, x20
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x13, x13, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
orc.b x17, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x13, x15, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 12(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x19, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x14, x17, 16
li x17, 1 # SDModel boundary_value: integer boundary operand
slt x20, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 5(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
addi x19, x13, -1226
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
min x20, x16, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x20, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x14, x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 31
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
and x16, x14, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x20, x17, 43
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x20, (x10)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x18, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 15
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, rup
csrrs x17, fflags, x0
c.lui x14, 0xfffff
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2415919057
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x20, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x18, x14
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x13, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x14, -1759
fli.d f14, 16.0
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f20, f20, f15
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x17, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 35
c.lui x15, 0x17
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x20, -397
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x20
fence.tso
li x12, 2415919064
li x18, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x15, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, rdn
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 1(x12)
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 19
fence w, rw
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 16(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
addw x19, x13, x17
c.lui x17, 0xffff1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f13, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x18, f16, f19
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 4
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x15, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2424307143377865902 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6576430217315784188 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f19, 0x1.0p-3
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x14, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 3
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 5
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x13, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3755703059215105045 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4184679412751303208 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f16, f18, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 8(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x16, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x15, 442368
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f17, f15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x19
fence r, irw
csrrsi x18, dpc, 5
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x20, x19, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 7(x8)
csrrs x18, fflags, x0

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